(defun my/dired-create-vym-file ()
  "Create a new VYM file in the current dired directory and open it.
Copies the template file from ~/new.vym and prompts for a new filename.
Press Enter to use default filename 'new.vym'."
  (interactive)
  (let* ((default-directory (dired-current-directory))
         (template-file (expand-file-name "~/new.vym"))
         (default-name "new.vym")
         (new-filename (read-string 
                        (format "VYM filename (default: %s): " default-name)
                        nil nil default-name))
         (new-file (expand-file-name 
                    (concat new-filename 
                            (if (string-suffix-p ".vym" new-filename) "" ".vym"))
                    default-directory)))
    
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
