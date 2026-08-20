# dired-vym

Quickly create new [VYM (View Your Mind)](http://www.insilmaril.de/vym/) mind map files from Emacs dired.

## What it does

VYM's GUI file chooser is slow. This lets you create new VYM files
instantly from dired using a template file. Type a name naturally with
spaces (e.g. `project ideas`) and it's automatically converted to
`project-ideas.vym` - or just press Enter for the default name. VYM
launches automatically.

## Quick start

1. Create a blank VYM file and save it as `~/new.vym`
2. Incorporate `dired-create-new-vym-file.el` in your Emacs configuration (consult your chatbot of choice for help)
3. In dired, run `M-x my/dired-create-vym-file`

## Need help setting it up?

**The easiest way**: Copy this README and the `.el` file into Claude,
ChatGPT, or your preferred LLM and ask it to help you set it up for
your specific Emacs configuration. It can walk you through exactly
what to do.

## Requirements

- Emacs with dired
- VYM installed on Linux
- A template file at `~/new.vym` (customizable)

## How it was Developed

This script was built through an iterative dialogue with Claude. For a
detailed look at the logic, the alternative approaches considered, and
the evolution of the code, check the contents of the chat/
folder in this repository.

## License

See LICENSE file
