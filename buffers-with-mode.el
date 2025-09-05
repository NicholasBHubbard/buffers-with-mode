;;; buffers-with-mode --- Find buffers with a mode -*- lexical-binding: t; -*-

;; Copyright (C) 2025 Nicholas Hubbard <nicholashubbard@posteo.net>
;;
;; Licensed under the same terms as Emacs and under the MIT license.

;; SPDX-License-Identifier: MIT

;; Author: Nicholas Hubbard <nicholashubbard@posteo.net>
;; URL: https://github.com/NicholasBHubbard/buffers-with-mode
;; Package-Requires: ((emacs "25.1"))
;; Version: 0.1
;; Created: 2025-09-04
;; By: Nicholas Hubbard <nicholashubbard@posteo.net>
;; Keywords: convenience

;;; Commentary:

;; Provides the function BUFFERS-WITH-MODE to find all buffers with some
;; major, minor, or derived mode.

;;; Code:

(defun buffers-with-mode (mode &optional frame)
  "Returns a list of all buffers with mode MODE.

MODE can be either a major, minor, or derived mode.

If the optional arg FRAME is a frame, return the buffer list in the
proper order for that frame: the buffers shown in FRAME come first,
followed by the rest of the buffers."
  (let ((buffers (buffer-list frame))
        (buffers-with-mode))
    (dolist (buf buffers)
      (with-current-buffer buf
        (when (or (eq major-mode mode)
                  (derived-mode-p mode)
                  (and (boundp mode) (symbol-value mode)))
          (add-to-list 'buffers-with-mode buf t))))
    buffers-with-mode))

(provide 'buffers-with-mode)

;; Local Variables:
;; indent-tabs-mode: nil
;; End:

;;; buffers-with-mode.el ends here
