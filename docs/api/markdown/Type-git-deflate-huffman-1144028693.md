# `git.deflate.Huffman`

[Home](README.md) · [Source file](File-src-git-deflate-ml-1200560269.md)

<a id="struct-struct-git-deflate-huffman-struct-huffman-src-git-deflate-ml-1945099616"></a>
## Huffman

```ml
struct Huffman
```

Canonical Deflate Huffman decoding table.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L33)

## Members

<a id="field-field-git-deflate-huffman-counts-counts-src-git-deflate-ml-562424995"></a>
### counts

```ml
counts
```

Number of symbols for each bit length.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L35)

<a id="field-field-git-deflate-huffman-symbols-symbols-src-git-deflate-ml-673709159"></a>
### symbols

```ml
symbols
```

Symbols ordered by bit length and canonical code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L37)

<a id="field-field-git-deflate-huffman-valid-valid-src-git-deflate-ml-921258387"></a>
### valid

```ml
valid
```

Whether the table is valid.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L39)
