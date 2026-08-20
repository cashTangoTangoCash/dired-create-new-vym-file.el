(defun my/dired-create-vym-file ()
  "Create a new VYM file in the current dired directory and open it.
Copies the template file from ~/new.vym and prompts for a new filename.
Spaces in the entered name are converted to dashes.
Press Enter to use default filename 'new.vym'."
  (interactive)
  (let* ((default-directory (dired-current-directory))
         (template-file (expand-file-name "~/new.vym"))
         (default-name "new.vym")
         (raw-input (read-string 
                     (format "VYM filename (default: %s): " default-name)
                     nil nil default-name))
         (dashed-name (replace-regexp-in-string " " "-" raw-input))
         (new-filename (if (string-suffix-p ".vym" dashed-name)
                            dashed-name
                          (concat dashed-name ".vym")))
         (new-file (expand-file-name new-filename default-directory)))
    
    ;; Check if template exists
    (unless (file-exists-p template-file)
      (error "Template file %s does not exist" template-file))
    
    ;; Check if target file already exists
    (when (file-exists-p new-file)
      (unless (y-or-n-p (format "File %s already exists. Overwrite? " new-file))
        (error "Aborted")))
    
    ;; Copy template to new file
    (copy-file template-file new-file t)
    (message "Created %s" new-file)
    
    ;; Refresh dired buffer to show the new file
    (revert-buffer)
    
    ;; Launch vym with the new file
    (start-process "vym" nil "vym" new-file)
    (message "Launched vym with %s" new-file)))

(provide 'dired-create-new-vym-file)
;;; dired-create-new-vym-file.el ends here
