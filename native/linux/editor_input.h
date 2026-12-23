// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
// Called after lookup of the MiniGui node and before default GTK key handling.
// Queue only the characters that may need an edit transaction. GTK owns all
// other input, including clipboard, dead keys and IME composition.
static gboolean editor_multi;
void ide_editor_multi(I enabled) { editor_multi = enabled != 0; }

// GTK can dispatch several keystrokes per MiniGui pump. Keep following
// characters behind any pending pair/indent operation on the same buffer.
static gboolean editor_deferred(N n) {
  for (GList *p = pending.tail; p; p = p->prev) {
    IdeEvent *ev = p->data;
    if (ev->source == n && ev->type == 0x7f01) return TRUE;
  }
  return FALSE;
}

static gboolean editor_input(N n, GdkEventKey *ev, int key) {
  if (!GTK_IS_TEXT_VIEW(n->widget) || !gtk_text_view_get_editable(GTK_TEXT_VIEW(n->widget))) return FALSE;
  if (ev->state & (GDK_CONTROL_MASK | GDK_MOD1_MASK)) return FALSE;
  guint ch = gdk_keyval_to_unicode(ev->keyval);
  if (key == 13 || key == 8) ch = key;
  else if (ch < 32 || ch >= 127 ||
           (!editor_multi && !strchr("()[]{}\"'", ch) && !editor_deferred(n))) return FALSE;
  enqueue(n, 0x7f01, ch, 0, 0, ev->state);
  return TRUE;
}
