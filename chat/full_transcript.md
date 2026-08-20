# Full Transcript: 20260206-dired-create-new-vym-file


# PROMPT 1
I would like to make a utility function in emacs for dired.  There is an application in linux which I like called vym.  But making a new file in vym is cumbersome as it provides a GUI file chooser / file namer and it's slow.  In dired, I could quickly get to a working folder where I want to make a new vym file.  I could then m-x my/dired-create-vym-file.  A simple thing would be to have a blank / template vym file in my home folder /home/dad84.  Then the utility function could just copy that to the working folder.  Let's say the blank vym file is /home/dad84/new.vym.  Lastly the function could launch vym with that new file. 

you might also get ideas from the man page:

VYM(1)                         Mind mapping tool                         VYM(1)
NAME
       VYM - View Your Mind
SYNOPSIS
       vym [ options ] [ file1 file2 ...  ]
DESCRIPTION
       VYM  (View  Your  Mind)  is a tool to generate and manipulate maps which
       show your thoughts. Such maps can help you to  improve  your  creativity
       and  effectivity.  You  can  use  them  for time management, to organize
       tasks, to get an overview over complex contexts, to sort your ideas etc.
       Some people even think it is fun to work with such maps...
OPTIONS
       -b, --batch
              Batch mode: hide graphical windows
       -c, --commands
              Show all available commands
       -d, --debug
              Show debugging output
       -h, --help
              Show this help text
       -L, --load
              Load script
       -l, --local
              Run with ressources in current directory. (Only needed for devel‐
              opment)
       --locale
              Override system locale setting to select languag
       -n, --name <STRING>
              Set name of this vym instance to STRING.  This is used  to  iden‐
              tify this instance on DBus.
       -q, --quit
              Quit immediatly after start for benchmarking
       -r, --run <FILE>
              Run script FILE.
       -R, --restore
              Restore last session
       -s, --shortcuts
              Show Keyboard shortcuts on start
       -sl, --shortcutsLaTeX
              Show Keyboard shortcuts in LaTeX format on start
       -t --test
              Test mode, e.g. no autosave and changing of its setting
       -v, --version
              Show vym version
FILES
       /usr/bin/vym
              Main Executable
       $HOME/.config/InSilmaril/vym.conf
              Configuration file
       /tmp/vym-XXXXXX
              Runtime  data for each vym instance, including undo-/redo history
              and clipboard
EXIT STATUS
       0      Successful program execution.
AUTHOR
       Uwe Drechsel <vym@insilmaril.de>
SEE ALSO
       Main documentation in /usr/share/doc/packages/vym/vym.pdf
vym                                July 2012                             VYM(1)

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_164311_capture.md")

---

# RESPONSE 1
Here's an Emacs Lisp function that will do exactly what you want:

```elisp
(defun my/dired-create-vym-file ()
  "Create a new VYM file in the current dired directory and open it.
Copies the template file from ~/new.vym and prompts for a new filename."
  (interactive)
  (let* ((default-directory (dired-current-directory))
         (template-file (expand-file-name "~/new.vym"))
         (new-filename (read-string "VYM filename (without .vym): "))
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
```

**How to use it:**

1. Add this function to your `.emacs` or `init.el` file
2. Optionally, bind it to a key in dired mode by adding:

```elisp
(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "C-c v") 'my/dired-create-vym-file))
```

3. In dired, navigate to your desired folder
4. Run `M-x my/dired-create-vym-file` (or press `C-c v` if you added the keybinding)
5. Enter the name for your new file (you can include or omit the `.vym` extension)

**Features:**

- Prompts for a filename (automatically adds `.vym` if you forget)
- Checks if the template file exists
- Warns you if the target file already exists
- Copies the template file
- Refreshes the dired buffer so you can see the new file
- Launches vym with the new file in the background

The function uses `start-process` to launch vym asynchronously, so Emacs won't block while vym is running.

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_164318_capture.md")

---

# PROMPT 2
Let's allow the user, when prompted for a filename, to optionally hit Enter to take a default new.vym.  Let the prompt message notify the user what they get if they just hit enter to move rapidly ahead.

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_164323_capture.md")

---

# RESPONSE 2
Here's the updated function with a default filename option:

```elisp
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
```

**Changes:**

- Added `default-name` variable set to `"new.vym"`
- Updated the prompt to show `"VYM filename (default: new.vym): "`
- Used the fourth argument of `read-string` to provide the default value, so pressing Enter without typing anything will use `"new.vym"`

Now when you run the function, you can just hit Enter to quickly create `new.vym` in the current directory, or type a custom name if you want something else.

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_164328_capture.md")

---

# PROMPT 3
let's make a change to the lisp function, a change to how we enter the filename of the new vym file.  Typically I create filenames-that-look-like-this.vym.  But I would rather type when prompted: filenames that look like this.  I would like the lisp function to replace spaces with dashes and to add the .vym if it is not already typed by the user.

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_165336_capture.md")

---

# RESPONSE 3
Here's the updated function with space-to-dash conversion:

```elisp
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
```

**What changed:**

- Added `dashed-name` which replaces all spaces with dashes using `replace-regexp-in-string`
- The `.vym` suffix check now happens on the dashed version

So now if you type `my project ideas`, it becomes `my-project-ideas.vym`. If you type `my project ideas.vym`, it becomes `my-project-ideas.vym` too (spaces before the extension get dashed as well, which is what you want since you're typing the whole thing naturally).

Edit: (find-file "/home/dad84/Documents/2026/20260206-dired-create-new-vym-file/chat/captures/20260820_165341_capture.md")

---
