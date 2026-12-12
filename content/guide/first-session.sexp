(:h1 (:id "first-session") "First session")

(:ol nil
  "
"
  (:li nil (:strong nil "Connect a model provider.") " To use ChatGPT, run " (:code (:class "verbatim") "autolith auth chatgpt") " and follow the prompts. If you use " (:code (:class "verbatim") "nix run") ", run " (:code (:class "verbatim") "nix run github:lambda-symbolics/autolith -- auth chatgpt") " instead. You can also " (:a (:href "/autolith/docs/run-a-local-model") "run a local model with Ollama") ".")
  "
"
  (:li nil (:strong nil "Start Autolith.") " Run " (:code nil "autolith") " or " (:code nil "nix run github:lambda-symbolics/autolith") " in your project directory.")
  (:li nil (:strong nil "Choose a model.") " On a fresh installation, select a model during onboarding. If you skip the tour or see " (:code nil "no model") " in the modeline, enter " (:code nil "(model)") " at the prompt. See " (:a (:href "/autolith/docs/models-and-providers#model-catalogs-and-sign-in") "Models and providers") " if you need to sign in.")
  "
"
  (:li nil (:strong nil "Send your first request.") " Try " (:em nil "List the files in this workspace and tell me where to start.") " To see commands, enter " (:code (:class "verbatim") "(help)") " in the same prompt.")
  "
")

(:p nil "Enter a request or a Lisp form such as " (:code nil "(+ 2 3)") " at the startup prompt to create a channel. To return to an existing channel, select it in the sidebar. From the shell, use " (:code nil "autolith open") " for the most recent top-level channel in this workspace or " (:code nil "autolith open ID") " for a specific channel.")

(:ul nil
  "
"
  (:li nil "Type an opening parenthesis, bracket, or brace to insert a pair. Type the closing delimiter to move past it, or press Backspace inside an empty pair to delete both delimiters.")
  "
"
  (:li nil "Press Tab to complete a command, option, path, or " (:code (:class "verbatim") "@") " mention. If you complete a mention, press Tab again to cycle through candidates. Use Shift-Tab to cycle backward.")
  "
"
  (:li nil "If there is nothing to complete, Tab submits the prompt or queues it during a turn. Finish an open Lisp form before submitting it.")
  "
")

(:p nil "Enter " (:code nil "(help :keybinds)") " to see your current shortcuts. You can " (:a (:href "/autolith/docs/talk-to-autolith#keybindings") "change the shortcuts") " in " (:code nil "init.lisp") ".")
(:h2 (:id "onboarding") "Onboarding")

(:ol nil
  "
"
  (:li nil "Press Space or Enter on the boot screen to start the tour. To go straight to the prompt, press Esc or start typing. Any text you type or paste appears at the prompt.")
  "
"
  (:li nil "Try the exercises on the prompt, " (:code (:class "verbatim") "(help)") ", background Lisp, and " (:code (:class "verbatim") "(settings)") ". Edit the exercise input and press Enter to submit it.")
  "
")

(:ul nil
  "
"
  (:li nil "Use Page Up and Page Down to scroll.")
  "
"
  (:li nil "Press Shift-Tab to go back or Tab to skip one slide, including an exercise.")
  "
"
  (:li nil "Press Esc to skip the tour. Press Ctrl-C to interrupt it without marking unfinished lessons as skipped.")
  "
")

(:p nil "On later launches, you see only new or revised lessons. Enter " (:code (:class "verbatim") "(onboard)") " to replay the full tour. To disable the automatic tour, enter " (:code (:class "verbatim") "(settings :onboarding-p nil)") " or set " (:code (:class "verbatim") "AUTOLITH_ONBOARDING") " to " (:code (:class "verbatim") "off") ".")

(:h2 (:id "boot-screen") "Boot screen")

(:p nil "You can see the Autolith version and startup progress on the boot screen. Press Space or Enter once the channel is ready.")

(:p nil "To continue as soon as the channel is ready, use " (:code nil "(settings :boot-screen-linger-p nil)") " or set " (:code nil "AUTOLITH_BOOT_LINGER") " to " (:code nil "off") " for one launch.")
