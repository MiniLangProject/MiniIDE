// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
// Build into MiniGui's backend so widgets, event queue and lifetime are shared.
#include "minigui_gtk.c"

typedef Node *N;
typedef const char *S;
typedef int64_t I;
typedef int64_t B;
typedef GtkWidget *W;
typedef void *Buffer;

// Small, copied event records. No callbacks into MiniLang from GTK signals.
typedef struct { N source; I type, arg, x, y, state; } IdeEvent;
static GQueue pending;
static IdeEvent last_event;

static void enqueue(N n, I type, I arg, I x, I y, I state) {
  IdeEvent e = {n, type, arg, x, y, state};
  g_queue_push_tail(&pending, g_memdup2(&e, sizeof e));
}
void ide_post_event(N n, I type, I arg, N child) {
  enqueue(n, type, arg, 0, 0, 0);
}
B ide_take(Buffer data) {
  IdeEvent *e;
  while ((e = g_queue_pop_head(&pending))) {
    last_event = *e;
    g_free(e);
    if (!mg_alive(last_event.source)) continue;
    memcpy(data, &last_event, sizeof last_event);
    return TRUE;
  }
  last_event = (IdeEvent){0};
  return FALSE;
}
N ide_msg_hwnd(Buffer data) { return ((IdeEvent *)data)->source; }
I ide_msg_message(Buffer data) { return ((IdeEvent *)data)->type; }
I ide_msg_wparam_u32(Buffer data) { return ((IdeEvent *)data)->arg; }
I ide_msg_lparam_x(Buffer data) { return ((IdeEvent *)data)->x; }
I ide_msg_lparam_y(Buffer data) { return ((IdeEvent *)data)->y; }
B ide_key_down(I key) {
  if (key == 17) return !!(last_event.state & GDK_CONTROL_MASK);
  if (key == 16) return !!(last_event.state & GDK_SHIFT_MASK);
  if (key == 18) return !!(last_event.state & GDK_MOD1_MASK);
  return last_event.type == 256 && last_event.arg == key;
}
#include "editor_input.h"

static gboolean completion_keys;
void ide_completion_keys(B active) { completion_keys = active; }

static int key_code(guint k) {
  if (k >= GDK_KEY_F1 && k <= GDK_KEY_F12) return k - GDK_KEY_F1 + 112;
  switch (k) {
  case GDK_KEY_period: return 190;
  case GDK_KEY_slash: case GDK_KEY_KP_Divide: return 191;
  case GDK_KEY_backslash: return 220;
  case GDK_KEY_Tab: case GDK_KEY_ISO_Left_Tab: return 9;
  case GDK_KEY_Escape: return 27;
  case GDK_KEY_Return: case GDK_KEY_KP_Enter: return 13;
  case GDK_KEY_BackSpace: return 8;
  case GDK_KEY_Delete: return 46;
  case GDK_KEY_Page_Up: return 33;
  case GDK_KEY_Page_Down: return 34;
  case GDK_KEY_End: return 35;
  case GDK_KEY_Home: return 36;
  case GDK_KEY_Left: return 37;
  case GDK_KEY_Up: return 38;
  case GDK_KEY_Right: return 39;
  case GDK_KEY_Down: return 40;
  default: return k == ' ' || g_unichar_isalpha(k) ? gdk_keyval_to_upper(k) : 0;
  }
}
static gboolean ide_key(W window, GdkEventKey *ev, N owner) {
  W focus = gtk_window_get_focus(GTK_WINDOW(window));
  N n = NULL;
  for (W w = focus; w && !n; w = gtk_widget_get_parent(w))
    n = g_object_get_data(G_OBJECT(w), "ide-control");
  if (!n) n = owner;
  int key = key_code(ev->keyval);
  enqueue(n, 256, key, 0, 0, ev->state);
  if (gtk_window_get_modal(GTK_WINDOW(window))) return key == 27;
  if ((ev->state & GDK_CONTROL_MASK) && (key == 190 || key == 191 || key == 220 || key == 'D' || key == 'H')) return TRUE;
  gboolean primary = g_object_get_data(G_OBJECT(n->widget), "ide-editor") != NULL;
  gboolean split = g_object_get_data(G_OBJECT(n->widget), "ide-split") != NULL;
  if ((primary || split) && !(ev->state & (GDK_CONTROL_MASK | GDK_MOD1_MASK)) &&
      (key == 9 || (split && key == 13))) return TRUE;
  if (primary && completion_keys && !(ev->state & (GDK_CONTROL_MASK | GDK_MOD1_MASK | GDK_SHIFT_MASK)) &&
      (key == 13 || key == 38 || key == 40)) return TRUE;
  if (primary && editor_input(n, ev, key)) return TRUE;
  if (key >= 112 && key <= 123) return TRUE;
  if ((ev->state & GDK_MOD1_MASK) && key >= 37 && key <= 40) return TRUE;
  if ((ev->state & GDK_CONTROL_MASK) && key > 0 && key < 128) {
    if (key == 'I' && (ev->state & GDK_SHIFT_MASK)) return TRUE;
    if (strchr("OESFGPRT ZY", key)) return TRUE;
    if (primary && focus && GTK_IS_TEXT_VIEW(focus) && gtk_text_view_get_editable(GTK_TEXT_VIEW(focus)))
      return strchr("XCVA", key) != NULL;
  }
  return FALSE;
}
static gboolean ide_mouse(W w, GdkEventButton *e, N n) {
  gboolean release = e->type == GDK_BUTTON_RELEASE;
  int type = e->button == 1 ? (release ? 514 : e->type == GDK_2BUTTON_PRESS ? 515 : 513)
           : e->button == 3 ? (release ? 517 : 516) : release && e->button == 2 ? 520 : 0;
  if (type) enqueue(n, type, 0, e->x, e->y, e->state);
  return e->button == 3 && !GTK_IS_ENTRY(w);
}
static gboolean ide_motion(W w, GdkEventMotion *e, N n) {
  enqueue(n, 512, 0, e->x, e->y, e->state);
  return FALSE;
}
// Only forward events from the workspace background. Child controls already
// deliver their own events, with coordinates relative to that control.
static gboolean divider_event(W w, GdkEvent *e, N n) {
  if (gtk_get_event_widget(e) != w) return FALSE;
  if (e->type == GDK_MOTION_NOTIFY) return ide_motion(w, &e->motion, n);
  if (e->type == GDK_BUTTON_PRESS && e->button.button == 1)
    return ide_mouse(w, &e->button, n);
  if (e->type == GDK_ENTER_NOTIFY)
    enqueue(n, 512, 0, e->crossing.x, e->crossing.y, e->crossing.state);
  if (e->type == GDK_LEAVE_NOTIFY) enqueue(n, 512, 0, -1, -1, 0);
  return FALSE;
}
// A tree view can consume the first motion as the pointer leaves its bin
// window. Use the crossing position so even a stationary hover updates.
static gboolean divider_crossing(W w, GdkEventCrossing *event, gpointer unused) {
  W top = gtk_widget_get_toplevel(w);
  N owner = g_object_get_data(G_OBJECT(top), "ide-control");
  if (owner && GTK_IS_WINDOW(top)) {
    int x, y;
    gdk_window_get_origin(gtk_widget_get_window(top), &x, &y);
    enqueue(owner, 512, 0, event->x_root-x, event->y_root-y, event->state);
  }
  return FALSE;
}
static void ide_changed(GtkTextBuffer *buf, N n) {
  if (!n->muted) enqueue(n, 258, 0, 0, 0, 0);
}
void ide_button_icon(N n, S name) {
  if (!GTK_IS_BUTTON(n->widget)) return;
  GtkIconTheme *theme = gtk_icon_theme_get_default();
  if (!gtk_icon_theme_has_icon(theme,name)) name = "system-run";
  GtkWidget *image = gtk_image_new_from_icon_name(name, GTK_ICON_SIZE_BUTTON);
  gtk_button_set_image(GTK_BUTTON(n->widget), image);
  gtk_button_set_always_show_image(GTK_BUTTON(n->widget), TRUE);
}
void ide_watch(N n, S role) {
  W w = n->widget;
  g_object_set_data(G_OBJECT(w), "ide-control", n);
  if (GTK_IS_WINDOW(w)) {
    g_signal_connect(w, "key-press-event", G_CALLBACK(ide_key), n);
    if (!strcmp(role, "window")) {
      gtk_widget_add_events(w, GDK_POINTER_MOTION_MASK | GDK_BUTTON_PRESS_MASK |
                              GDK_ENTER_NOTIFY_MASK | GDK_LEAVE_NOTIFY_MASK);
      g_signal_connect(w, "enter-notify-event", G_CALLBACK(divider_event), n);
      g_signal_connect(w, "motion-notify-event", G_CALLBACK(divider_event), n);
      g_signal_connect(w, "button-press-event", G_CALLBACK(divider_event), n);
      g_signal_connect(w, "leave-notify-event", G_CALLBACK(divider_event), n);
    }
    return;
  }
  if (GTK_IS_SCROLLED_WINDOW(n->mount))
    gtk_scrolled_window_set_overlay_scrolling(GTK_SCROLLED_WINDOW(n->mount), FALSE);
  if (GTK_IS_TEXT_VIEW(w)) {
    gtk_text_view_set_wrap_mode(GTK_TEXT_VIEW(w), GTK_WRAP_NONE);
    if (!strcmp(role, "split")) g_object_set_data(G_OBJECT(w), "ide-split", GINT_TO_POINTER(1));
    if (!strcmp(role, "editor")) g_object_set_data(G_OBJECT(w), "ide-editor", GINT_TO_POINTER(1));
    if (!strcmp(role, "editor"))
      g_signal_connect(gtk_text_view_get_buffer(GTK_TEXT_VIEW(w)), "changed", G_CALLBACK(ide_changed), n);
    if (!strcmp(role, "gutter") && GTK_IS_SCROLLED_WINDOW(n->mount))
      gtk_scrolled_window_set_policy(GTK_SCROLLED_WINDOW(n->mount), GTK_POLICY_EXTERNAL, GTK_POLICY_EXTERNAL);
    gtk_widget_add_events(w, GDK_POINTER_MOTION_MASK);
    g_signal_connect(w, "motion-notify-event", G_CALLBACK(ide_motion), n);
  }
  if (GTK_IS_TREE_VIEW(w)) {
    gtk_widget_add_events(w, GDK_LEAVE_NOTIFY_MASK);
    g_signal_connect(w, "leave-notify-event", G_CALLBACK(divider_crossing), NULL);
  }
  if (GTK_IS_NOTEBOOK(w)) gtk_notebook_set_scrollable(GTK_NOTEBOOK(w), TRUE);
  gtk_widget_add_events(w, GDK_BUTTON_PRESS_MASK | GDK_BUTTON_RELEASE_MASK);
  g_signal_connect(w, "button-press-event", G_CALLBACK(ide_mouse), n);
  g_signal_connect(w, "button-release-event", G_CALLBACK(ide_mouse), n);
}
void ide_modal(N n, N owner) {
  gtk_window_set_transient_for(GTK_WINDOW(n->widget), GTK_WINDOW(owner->widget));
  gtk_window_set_modal(GTK_WINDOW(n->widget), TRUE);
}
void ide_open_external(N n, S path) {
  GFile *f = g_file_new_for_commandline_arg(path);
  char *uri = g_file_get_uri(f);
  GError *err = NULL;
  if (!g_app_info_launch_default_for_uri(uri, NULL, &err)) {
    mg_message(n, "MiniIDE", err->message, "ok", "error");
    g_error_free(err);
  }
  g_free(uri);
  g_object_unref(f);
}
I ide_dimension(N n, B height) {
  W w = n->host ? n->host : n->widget;
  if (!gtk_widget_get_realized(w)) return height ? n->physical_bounds.height : n->physical_bounds.width;
  return height ? gtk_widget_get_allocated_height(w) : gtk_widget_get_allocated_width(w);
}
static GdkDevice *pointer_device(void) {
  return gdk_seat_get_pointer(gdk_display_get_default_seat(gdk_display_get_default()));
}
static GdkCursor *divider_shape(GdkWindow *w, I mode) {
  if (!mode) return NULL;
  return gdk_cursor_new_from_name(gdk_window_get_display(w), mode == 1 ? "ew-resize" : "ns-resize");
}
void ide_divider_cursor(N n, I mode) {
  GdkWindow *w = gtk_widget_get_window(n->widget);
  if (!w) return;
  GdkCursor *cursor = divider_shape(w, mode);
  gdk_window_set_cursor(w, cursor);
  if (cursor) g_object_unref(cursor);
}
void ide_divider_capture(N n, I mode) {
  GdkWindow *w = gtk_widget_get_window(n->widget);
  if (!w) return;
  GdkSeat *seat = gdk_display_get_default_seat(gdk_window_get_display(w));
  if (mode) {
    GdkCursor *cursor = divider_shape(w, mode);
    gdk_seat_grab(seat, w, GDK_SEAT_CAPABILITY_POINTER, FALSE, cursor, NULL, NULL, NULL);
    if (cursor) g_object_unref(cursor);
  } else {
    gdk_seat_ungrab(seat);
    gdk_window_set_cursor(w, NULL);
  }
}
B ide_has_focus(N n) { return mg_alive(n) && gtk_widget_has_focus(n->widget); }
B ide_pressed(N n) {
  GdkModifierType state = 0;
  GdkWindow *w = gtk_widget_get_window(n->widget);
  if (w) gdk_window_get_device_position(w, pointer_device(), NULL, NULL, &state);
  return (state & GDK_BUTTON1_MASK) && gtk_window_is_active(GTK_WINDOW(n->widget));
}
I ide_pointer_pos(N n, B vertical) {
  int x = 0, y = 0;
  GdkWindow *w = gtk_widget_get_window(n->widget);
  if (w) gdk_window_get_device_position(w, pointer_device(), &x, &y, NULL);
  return vertical ? y : x;
}
void ide_cursor(S name) {
  GdkWindow *w = gdk_device_get_window_at_position(pointer_device(), NULL, NULL);
  if (!w) return;
  GdkCursor *c = gdk_cursor_new_from_name(gdk_window_get_display(w), name);
  gdk_window_set_cursor(w, c);
  if (c) g_object_unref(c);
}
void ide_focus_control(N n) { if (mg_alive(n)) gtk_widget_grab_focus(n->widget); }
void ide_raise_control(N n) {
  GdkWindow *w = gtk_widget_get_window(n->mount);
  if (w) gdk_window_raise(w);
}
void ide_invalidate(N n, N rect, B erase) { gtk_widget_queue_draw(n->widget); }
void ide_show_window(N n, I mode) {
  GtkWindow *w = GTK_WINDOW(n->widget);
  if (mode == 3) gtk_window_maximize(w);
  else if (mode == 6) gtk_window_iconify(w);
  else { gtk_window_deiconify(w); gtk_window_unmaximize(w); }
}
I ide_ticks_ms(void) { return g_get_monotonic_time() / 1000; }
void ide_sleep_ms(I ms) { g_usleep(ms * 1000); }

static void style(W w, S key, S rules) {
  GtkStyleContext *ctx = gtk_widget_get_style_context(w);
  GtkCssProvider *p = g_object_get_data(G_OBJECT(w), key);
  if (!p) {
    p = gtk_css_provider_new();
    g_object_set_data_full(G_OBJECT(w), key, p, g_object_unref);
    gtk_style_context_add_provider(ctx, GTK_STYLE_PROVIDER(p), GTK_STYLE_PROVIDER_PRIORITY_APPLICATION + 2);
  }
  gtk_css_provider_load_from_data(p, rules, -1, NULL);
}
static guint rgb24(I v) { return ((v & 255) << 16) | (v & 65280) | ((v >> 16) & 255); }
void ide_set_window_dark_mode(N n, B dark) {
  g_object_set(gtk_settings_get_default(), "gtk-application-prefer-dark-theme", (gboolean)dark, NULL);
  // Menu and tab labels are grandchildren, so use a screen provider for
  // their descendant selectors. Reuse it across workspace and dialog windows.
  static GtkCssProvider *chrome;
  if (!chrome) {
    chrome = gtk_css_provider_new();
    gtk_style_context_add_provider_for_screen(gtk_widget_get_screen(n->widget),
      GTK_STYLE_PROVIDER(chrome), GTK_STYLE_PROVIDER_PRIORITY_APPLICATION + 4);
  }
  gtk_css_provider_load_from_data(chrome, dark ?
    "notebook header, notebook tab, .ide-menu button {background:#2b2d30; color:#d9dce2; border-color:#404249;}"
    "notebook header tab:checked, .ide-menu button:hover {background:#42454e; color:white;}"
    "notebook header tab, .ide-menu button {min-height:16px; padding:2px 6px;}"
    ".ide-menu button label, notebook label {color:#d9dce2;}" :
    "notebook header tab, .ide-menu button {min-height:16px; padding:2px 6px; color:#1f2328;}", -1, NULL);
  style(n->widget, "ide-bg", dark ? "window {background: #2b2d30;}" : "window {background: #f2f4f7;}");
}
void ide_set_control_dark_theme(N n, B dark) {
  GtkStyleContext *ctx = gtk_widget_get_style_context(n->widget);
  if (dark) gtk_style_context_add_class(ctx, "dark");
  else gtk_style_context_remove_class(ctx, "dark");
}
void ide_set_control_font(N n, I font) {
  if (is(n, "MenuBar")) gtk_style_context_add_class(gtk_widget_get_style_context(n->widget), "ide-menu");
  style(n->widget, "ide-font", font == 3 ? "* {font: 4px monospace;}" : font == 2 ? "* {font: 15px monospace;}" :
    "* {font: 13px sans-serif;} button {padding: 1px 5px; min-height: 16px; min-width: 10px;}");
}
void ide_tree_set_colors(N n, I bg, I fg, I line) {
  char *css = g_strdup_printf("treeview.view {background-color:#%06x; color:#%06x; border-color:#%06x;}"
    "treeview.view:selected {background-color:#35649b; color:white;}", rgb24(bg),rgb24(fg),rgb24(line));
  style(n->widget, "ide-tree", css);
  g_free(css);
}
void ide_edit_set_background(N n, I bg) {
  char *css = g_strdup_printf("textview, textview text {background-color:#%06x;}", rgb24(bg));
  style(n->widget, "ide-bg", css);
  g_free(css);
}
static GtkTextBuffer *buffer_for(N n) { return gtk_text_view_get_buffer(GTK_TEXT_VIEW(n->widget)); }
static GtkTextIter at(N n, I pos) {
  GtkTextIter it;
  gtk_text_buffer_get_iter_at_offset(buffer_for(n), &it, pos);
  return it;
}
void ide_set_window_text(N n, S text) {
  if (!mg_alive(n)) return;
  if (!GTK_IS_TEXT_VIEW(n->widget)) { mg_text(n, text); return; }
  GString *s = g_string_new(text);
  g_string_replace(s, "\r\n", "\n", 0);
  n->muted++;
  gtk_text_buffer_set_text(buffer_for(n), s->str, s->len);
  n->muted--;
  g_string_free(s, TRUE);
}
S ide_edit_get_text(N n) {
  if (!GTK_IS_TEXT_VIEW(n->widget)) return mg_get_text(n);
  GtkTextIter a, b;
  gtk_text_buffer_get_bounds(buffer_for(n), &a, &b);
  g_free(n->cache);
  n->cache = gtk_text_buffer_get_text(buffer_for(n), &a, &b, TRUE);
  return n->cache;
}
void ide_append_output(N n, S text) {
  GtkTextIter end;
  GtkTextBuffer *buf = buffer_for(n);
  gtk_text_buffer_get_end_iter(buf,&end);
  GString *chunk = g_string_new(text);
  g_string_replace(chunk,"\r\n","\n",0);
  gtk_text_buffer_insert(buf,&end,chunk->str,chunk->len);
  g_string_free(chunk,TRUE);
}
I ide_selection_end(N n, B end) {
  int x, y;
  if (GTK_IS_EDITABLE(n->widget)) gtk_editable_get_selection_bounds(GTK_EDITABLE(n->widget), &x, &y);
  else {
    GtkTextIter a,b;
    gtk_text_buffer_get_selection_bounds(buffer_for(n), &a, &b);
    x = gtk_text_iter_get_offset(&a);
    y = gtk_text_iter_get_offset(&b);
  }
  return end ? y : x;
}
void ide_edit_setsel(N n, I x, I y) {
  if (GTK_IS_EDITABLE(n->widget)) { gtk_editable_select_region(GTK_EDITABLE(n->widget), x, y); return; }
  GtkTextIter a = at(n,x), b = at(n,y);
  gtk_text_buffer_select_range(buffer_for(n), &b, &a);
}
void ide_output_bottom(N n) {
  gtk_text_view_scroll_to_mark(GTK_TEXT_VIEW(n->widget), gtk_text_buffer_get_insert(buffer_for(n)), 0, TRUE, 0, 1);
}
void ide_edit_scroll_caret(N n) {
  gtk_text_view_scroll_mark_onscreen(GTK_TEXT_VIEW(n->widget), gtk_text_buffer_get_insert(buffer_for(n)));
}
static GtkAdjustment *adjustment(N n, B vertical) {
  GtkScrollable *s = GTK_SCROLLABLE(n->widget);
  return vertical ? gtk_scrollable_get_vadjustment(s) : gtk_scrollable_get_hadjustment(s);
}
I ide_scroll_pos(N n, B vertical) { return gtk_adjustment_get_value(adjustment(n,vertical)); }
void ide_edit_set_scroll_pos(N n, I x, I y) {
  gtk_adjustment_set_value(adjustment(n,0),x);
  gtk_adjustment_set_value(adjustment(n,1),y);
}
void ide_edit_scroll_lines(N n, I dx, I dy) {
  GtkTextIter a = at(n,0);
  int h;
  gtk_text_view_get_line_yrange(GTK_TEXT_VIEW(n->widget), &a, NULL, &h);
  ide_edit_set_scroll_pos(n, ide_scroll_pos(n,0)+dx, ide_scroll_pos(n,1)+dy*h);
}
B ide_edit_is_modified(N n) { return gtk_text_buffer_get_modified(buffer_for(n)); }
void ide_edit_set_modified(N n, B value) { gtk_text_buffer_set_modified(buffer_for(n), value); }
void ide_edit_set_readonly(N n, B value) {
  if (GTK_IS_EDITABLE(n->widget)) gtk_editable_set_editable(GTK_EDITABLE(n->widget), !value);
  else gtk_text_view_set_editable(GTK_TEXT_VIEW(n->widget), !value);
}
I ide_editor_length(N n) { return gtk_text_buffer_get_char_count(buffer_for(n)); }
I ide_edit_line_count(N n) { return gtk_text_buffer_get_line_count(buffer_for(n)); }
I ide_edit_line_index(N n, I line) {
  if (line < 0 || line >= ide_edit_line_count(n)) return -1;
  GtkTextIter it;
  gtk_text_buffer_get_iter_at_line(buffer_for(n), &it, line);
  return gtk_text_iter_get_offset(&it);
}
I ide_edit_line_from_char(N n, I pos) {
  GtkTextIter it = at(n, pos < 0 ? ide_selection_end(n,0) : pos);
  return gtk_text_iter_get_line(&it);
}
I ide_edit_char_from_pos(N n, I x, I y) {
  GtkTextView *v = GTK_TEXT_VIEW(n->widget);
  GtkTextIter it;
  int bx, by;
  gtk_text_view_window_to_buffer_coords(v, GTK_TEXT_WINDOW_TEXT, x, y, &bx, &by);
  gtk_text_view_get_iter_at_location(v, &it, bx, by);
  return gtk_text_iter_get_offset(&it);
}
I ide_edit_line_from_pos(N n, I x, I y) { return ide_edit_line_from_char(n,ide_edit_char_from_pos(n,x,y)); }
I ide_edit_first_visible_line(N n) { return ide_edit_line_from_pos(n,0,0); }
I ide_edit_line_offset(N n, I line) {
  GtkTextIter it;
  int y;
  gtk_text_buffer_get_iter_at_line(buffer_for(n), &it, line);
  gtk_text_view_get_line_yrange(GTK_TEXT_VIEW(n->widget), &it, &y, NULL);
  return MAX(0, ide_scroll_pos(n,1) - y);
}
S ide_edit_row(N n, I line) {
  GtkTextIter a,b;
  gtk_text_buffer_get_iter_at_line(buffer_for(n), &a, line);
  b = a;
  if (!gtk_text_iter_ends_line(&b)) gtk_text_iter_forward_to_line_end(&b);
  g_free(n->cache);
  n->cache = gtk_text_buffer_get_text(buffer_for(n), &a, &b, TRUE);
  return n->cache;
}
static GtkClipboard *clip(void) { return gtk_clipboard_get(GDK_SELECTION_CLIPBOARD); }
void ide_edit_copy(N n) { gtk_text_buffer_copy_clipboard(buffer_for(n),clip()); }
void ide_edit_cut(N n) { gtk_text_buffer_cut_clipboard(buffer_for(n),clip(),TRUE); }
void ide_edit_paste(N n) { gtk_text_buffer_paste_clipboard(buffer_for(n),clip(),NULL,TRUE); }
void ide_edit_select_all(N n) { ide_edit_setsel(n,0,-1); }
void ide_edit_replace_sel(N n, S text) {
  GtkTextBuffer *b = buffer_for(n);
  gtk_text_buffer_delete_selection(b, TRUE, TRUE);
  gtk_text_buffer_insert_at_cursor(b, text, -1);
}
void ide_edit_set_redraw(N n, B enabled) {
  if (enabled) gtk_widget_queue_draw(n->widget);
}
void ide_rich_set_all_color(N n, I color) {
  GtkTextIter a,b;
  gtk_text_buffer_get_bounds(buffer_for(n), &a, &b);
  gtk_text_buffer_remove_all_tags(buffer_for(n), &a, &b);
  char *css = g_strdup_printf("textview, textview text {color:#%06x; caret-color:#%06x;}", rgb24(color),rgb24(color));
  style(n->widget, "ide-fg", css);
  g_free(css);
}
void ide_rich_set_format(N n, I x, I y, I color, I twips, B bold, B italic, B underline) {
  GtkTextBuffer *buf = buffer_for(n);
  char name[96];
  g_snprintf(name, sizeof name, "ide-%06x-%d-%d%d%d", rgb24(color), (int)twips, !!bold, !!italic, !!underline);
  GtkTextTag *tag = gtk_text_tag_table_lookup(gtk_text_buffer_get_tag_table(buf),name);
  if (!tag) {
    char fg[8];
    g_snprintf(fg,sizeof fg,"#%06x",rgb24(color));
    tag = gtk_text_buffer_create_tag(buf,name,"foreground",fg,NULL);
    if (twips > 0) g_object_set(tag,"size-points",twips / 20.0,NULL);
    if (bold) g_object_set(tag,"weight",PANGO_WEIGHT_BOLD,NULL);
    if (italic) g_object_set(tag,"style",PANGO_STYLE_ITALIC,NULL);
    if (underline) g_object_set(tag,"underline",PANGO_UNDERLINE_SINGLE,NULL);
  }
  GtkTextIter a = at(n,x), b = at(n,y);
  gtk_text_buffer_apply_tag(buf,tag,&a,&b);
}
void ide_rich_set_color(N n, I x, I y, I color) {
  GtkTextIter a = at(n,x), b = at(n,y);
  gtk_text_buffer_remove_all_tags(buffer_for(n), &a, &b);
  ide_rich_set_format(n,x,y,color,0,0,0,0);
}
static I item_id(N n, GtkTreeIter *it) {
  if (n->tree_items)
    for (guint i = 0; i < n->tree_items->len; i++)
      if (g_array_index(n->tree_items,GtkTreeIter,i).user_data == it->user_data)
        return n->first_tree_item + i;
  return 0;
}
static GtkTreePath *item_path(N n, I id) {
  I i = id - n->first_tree_item;
  if (!n->tree_items || i < 0 || i >= n->tree_items->len) return NULL;
  return gtk_tree_model_get_path(gtk_tree_view_get_model(GTK_TREE_VIEW(n->widget)),
                                &g_array_index(n->tree_items,GtkTreeIter,i));
}
I ide_tree_insert(N n, I parent, S text, I param, I image) {
  return mg_add_tree_item(n,text,parent > 0 ? parent : 0);
}
I ide_tree_get_selection(N n) {
  GtkTreeIter it;
  GtkTreeSelection *sel = gtk_tree_view_get_selection(GTK_TREE_VIEW(n->widget));
  return gtk_tree_selection_get_selected(sel,NULL,&it) ? item_id(n,&it) : 0;
}
I ide_tree_hit_test(N n, I x, I y) {
  GtkTreeView *v = GTK_TREE_VIEW(n->widget);
  GtkTreePath *p = NULL;
  if (!gtk_tree_view_get_path_at_pos(v,x,y,&p,NULL,NULL,NULL)) return 0;
  GtkTreeIter it;
  I id = gtk_tree_model_get_iter(gtk_tree_view_get_model(v),&it,p) ? item_id(n,&it) : 0;
  gtk_tree_path_free(p);
  return id;
}
void ide_tree_expand(N n, I id) {
  GtkTreePath *p = item_path(n,id);
  if (!p) return;
  gtk_tree_view_expand_row(GTK_TREE_VIEW(n->widget),p,FALSE);
  gtk_tree_path_free(p);
}
B ide_tree_expanded(N n, I id) {
  GtkTreePath *p = item_path(n,id);
  if (!p) return FALSE;
  B result = gtk_tree_view_row_expanded(GTK_TREE_VIEW(n->widget),p);
  gtk_tree_path_free(p);
  return result;
}
void ide_tree_select(N n, I id) {
  GtkTreePath *p = item_path(n,id);
  if (!p) return;
  GtkTreeView *v = GTK_TREE_VIEW(n->widget);
  n->muted++;
  gtk_tree_view_expand_to_path(v,p);
  gtk_tree_selection_select_path(gtk_tree_view_get_selection(v),p);
  gtk_tree_view_scroll_to_cell(v,p,NULL,FALSE,0,0);
  n->muted--;
  gtk_tree_path_free(p);
}
void ide_tab_clear(N n) {
  GtkNotebook *book = GTK_NOTEBOOK(n->widget);
  n->muted++;
  while (gtk_notebook_get_n_pages(book)) gtk_notebook_remove_page(book,-1);
  n->muted--;
}
I ide_tab_hit_test(N n, I x, I y) {
  GtkNotebook *b = GTK_NOTEBOOK(n->widget);
  for (int i = 0; i < gtk_notebook_get_n_pages(b); i++) {
    W label = gtk_notebook_get_tab_label(b,gtk_notebook_get_nth_page(b,i));
    int left,top;
    if (gtk_widget_translate_coordinates(label,n->widget,0,0,&left,&top) &&
        x >= left - 8 && x < left + gtk_widget_get_allocated_width(label) + 8) return i;
  }
  return -1;
}

W ide_create_menu(void) { return g_object_ref_sink(gtk_menu_new()); }
W ide_create_popup_menu(void) { return ide_create_menu(); }
static void choose_item(W item, W menu) {
  g_object_set_data(G_OBJECT(menu),"selected",g_object_get_data(G_OBJECT(item),"command"));
}
static W append_item(W menu, I flags, S title) {
  char *label = g_strdelimit(g_strdup(title),"&",'_');
  W item = (flags & 2048) ? gtk_separator_menu_item_new() : gtk_menu_item_new_with_mnemonic(label);
  g_free(label);
  gtk_menu_shell_append(GTK_MENU_SHELL(menu),item);
  gtk_widget_show(item);
  return item;
}
void ide_menu_item(W menu, I flags, I id, S title) {
  W item = append_item(menu,flags,title);
  g_object_set_data(G_OBJECT(item),"command",GINT_TO_POINTER(id));
  g_signal_connect(item,"activate",G_CALLBACK(choose_item),menu);
}
void ide_menu_submenu(W menu, I flags, W sub, S title) {
  gtk_menu_item_set_submenu(GTK_MENU_ITEM(append_item(menu,flags,title)),sub);
  g_object_unref(sub);
}
I ide_menu_offset(N bar, I index) {
  GList *items = gtk_container_get_children(GTK_CONTAINER(bar->widget));
  W button = g_list_nth_data(items, index);
  gint x = 0, y = 0;
  if (button) gtk_widget_translate_coordinates(button, bar->widget, 0, 0, &x, &y);
  g_list_free(items);
  return x;
}
I ide_track_popup(N n, W menu, I x, I y) {
  GdkRectangle r = {x,y,1,1};
  GdkEvent *trigger = gdk_event_new(GDK_BUTTON_PRESS);
  trigger->button.window = g_object_ref(gtk_widget_get_window(n->widget));
  trigger->button.button = 1;
  trigger->button.time = GDK_CURRENT_TIME;
  gdk_event_set_device(trigger,pointer_device());
  g_object_set_data(G_OBJECT(menu),"selected",NULL);
  gtk_menu_popup_at_rect(GTK_MENU(menu),trigger->button.window,&r,GDK_GRAVITY_SOUTH_WEST,GDK_GRAVITY_NORTH_WEST,trigger);
  gdk_event_free(trigger);
  while (gtk_widget_get_visible(menu)) g_main_context_iteration(NULL,TRUE);
  return GPOINTER_TO_INT(g_object_get_data(G_OBJECT(menu),"selected"));
}
void ide_DestroyMenu(W menu) {
  if (!menu) return;
  gtk_widget_destroy(menu);
  g_object_unref(menu);
}
