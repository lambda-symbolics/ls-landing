(:h1 (:id "customise-autolith") "Customise commands, skills and Lisp")

(:h2 (:id "commands") "Write a command")

(:p nil "Define commands in " (:code nil "init.lisp") " with "
 (:code nil "define-application-command") ". This example adds " (:code nil "(my-version)")
 " and accepts an optional label:")

(:div (:class "window code-window") "
"
 (:div (:class "window-titlebar") "
Common Lisp
")
 "
"
 (:div (:class "window-body") "
"
  (:div (:class "sourceCode" :id "cb38" :data-org-language "lisp")
   (:pre (:class "sourceCode commonlisp")
    (:code (:class "sourceCode commonlisp")
     (:span (:id "cb38-1") (:a (:href "#cb38-1" :aria-hidden "true" :tabindex "-1"))
      "(define-application-command my-version-command")
     "
"
     (:span (:id "cb38-2") (:a (:href "#cb38-2" :aria-hidden "true" :tabindex "-1")) "    ("
      (:span (:class "bu") ":name") "              " (:span (:class "st") "\"my-version\""))
     "
"
     (:span (:id "cb38-3") (:a (:href "#cb38-3" :aria-hidden "true" :tabindex "-1"))
      "     :aliases           (" (:span (:class "st") "\"local-version\"") ")")
     "
"
     (:span (:id "cb38-4") (:a (:href "#cb38-4" :aria-hidden "true" :tabindex "-1"))
      "     :argument          " (:span (:class "st") "\"[LABEL]\""))
     "
"
     (:span (:id "cb38-5") (:a (:href "#cb38-5" :aria-hidden "true" :tabindex "-1"))
      "     :description       "
      (:span (:class "st") "\"show a labeled local integration version\""))
     "
"
     (:span (:id "cb38-6") (:a (:href "#cb38-6" :aria-hidden "true" :tabindex "-1"))
      "     :tip               "
      (:span (:class "st") "\"shows the version supplied by init.lisp.\""))
     "
"
     (:span (:id "cb38-7") (:a (:href "#cb38-7" :aria-hidden "true" :tabindex "-1"))
      "     :busy-behavior     :execute")
     "
"
     (:span (:id "cb38-8") (:a (:href "#cb38-8" :aria-hidden "true" :tabindex "-1"))
      "     :terminal-behavior :shared)")
     "
"
     (:span (:id "cb38-10") (:a (:href "#cb38-10" :aria-hidden "true" :tabindex "-1"))
      "    (application " (:span (:class "op") "&optional") " (label "
      (:span (:class "st") "\"integration\"") "))")
     "
"
     (:span (:id "cb38-11") (:a (:href "#cb38-11" :aria-hidden "true" :tabindex "-1"))
      "  (application-present application (" (:span (:class "kw") "format") " "
      (:span (:class "kw") "nil") " " (:span (:class "st") "\"~A 3\"") " label))")
     "
"
     (:span (:id "cb38-12") (:a (:href "#cb38-12" :aria-hidden "true" :tabindex "-1"))
      "  :continue)"))))
  "
")
 "
")

(:p nil "After restarting, run " (:code nil "(help 'my-version)")
 " to check the help for the command.")

(:h2 (:id "executable-skills") "Load a skill")

(:p nil "If you have a skill that you want to use, ask Autolith to load it by name. Include the task you want to do with it.")

(:p nil "For a project skill, put " (:code nil "SKILL.md") " or " (:code nil "SKILL.sexp") " in " (:code nil ".autolith/skills/NAME/") ". In " (:code nil "SKILL.md") ", set " (:code nil "name") " to the directory name and give the skill a " (:code nil "description") ". Put the instructions below the YAML frontmatter.")

(:p nil "Read the " (:a (:href "https://github.com/lambda-symbolics/autolith/blob/master/docs/skills.org") "skill authoring guide") " for the two formats and the other places to install a skill.")

(:h2 (:id "procedures") "Save a reusable Lisp procedure")

(:p nil "Ask Autolith to define a procedure if you repeat the same work in a workspace. For example, try "
 (:em nil "Define a procedure named read-report that takes a file and reads it with resource.read.")
 " Autolith stores a Lisp function with keyword arguments using " (:code nil "procedure.define") ".")

(:ul nil
 (:li nil "Enter " (:code nil "(procedures)") " to list the active procedures and their arguments.")
 (:li nil "Enter " (:code nil "(run-procedure \"read-report\" :file \"reports/q3.org\")") " to run the example. Tool calls use the approvals of the current conversation.")
 (:li nil "Enter " (:code nil "(retire-procedure \"read-report\")") " to stop using it."))

(:p nil "If you used learned procedures before 0.70.0, ask Autolith to redefine them as Lisp procedures.")

(:h2 (:id "annealing") "Annealing")

(:p nil "Annealing is a background review of work in your workspace. Autolith can turn repeated tasks into Lisp procedures and " (:a (:href "/autolith/docs/manage-context#rules") "derivation rules") ". During later reviews, it can revise or retire them.")

(:p nil "Annealing is on by default. Reviews use additional model tokens. You can " (:a (:href "/autolith/docs/models-and-providers#task-models") "choose a separate model for reviews") ".")

(:ul nil
 (:li nil "Enter " (:code nil "(anneal)") " to review recent work now. Follow the blue bar in the modeline. Read the " (:code nil "◈ annealing") " entry to see what changed.")
 (:li nil "Enter " (:code nil "(procedures)") " or " (:code nil "(rules)") " to inspect the current definitions.")
 (:li nil "Enter " (:code nil "(settings :annealing-p nil)") " to stop recording experience and cancel any review in progress. To disable annealing at startup, set " (:code nil "AUTOLITH_ANNEALING=off") ".")
 (:li nil "To resume reviews, unset the environment variable and enter " (:code nil "(settings :annealing-p t)") "."))

(:h2 (:id "live-definitions") "Change a live definition")

(:ol nil
 (:li nil "Tell Autolith which definition you want to change in the running image.")
 (:li nil "Ask for a test and review the diff before saving the change.")
 (:li nil "Ask Autolith to commit the definition to your private image or discard it."))

(:p nil "If an update skips an override because the tracked definition changed, run "
 (:code nil "(fix-skipped-definitions)") " to review and rebuild the overrides you still need. See "
 (:a (:href "/autolith/docs/generations-and-recovery") "Generations and recovery")
 " for restore commands.")

(:h2 (:id "local-text-redaction") "Redact text locally")

(:p nil "Enter " (:code nil "(redact text)") " at the Lisp prompt to redact text locally. Check that the second return value is "
 (:code nil ":ok") ". Review the redacted text before sharing it.")

(:h2 (:id "active-image-management-endpoint") "Connect to the running Lisp image")

(:ol nil
 (:li nil "Put a nonempty token in "
  (:code nil "${XDG_CONFIG_HOME:-~/.config}/autolith/management-repl.token")
  ". Own the file and set the permissions to " (:code nil "0600") ".")
 (:li nil "Connect from a trusted local Lisp client with " (:code nil "eval-connect") " from "
  (:code nil "image-daemon") ". On Unix, the default socket is "
  (:code nil "${XDG_STATE_HOME:-~/.local/state}/autolith/management/repl.sock") ". On Windows, use "
  (:code nil "127.0.0.1:4141") ".")
 (:li nil "Use " (:code nil "eval-call")
  " to evaluate a form in the running image. Review the result before sharing it because it may contain secrets."))
