# buffers-with-mode

This is a library that provides a single function named `buffers-with-mode` that returns a list of all buffers with some major, minor, or derived mode.

### Example Usage

```
ELISP> (buffers-with-mode 'comint-mode)
(#<buffer *ielm*> #<buffer *shell*>)

ELISP> (buffers-with-mode 'shell-mode)
(#<buffer *shell*>)

ELISP> (buffers-with-mode 'flymake-mode)
(#<buffer scratch.py> #<buffer config.py>)
```
