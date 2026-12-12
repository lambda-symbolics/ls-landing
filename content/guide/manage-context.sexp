(:h1 (:id "manage-context") "Manage context")

(:h2 (:id "compaction") "Compact a long conversation")

(:p nil
 "Autolith compacts long conversations into a checkpoint and keeps recent turns. The context meter shows the token count. The "
 (:code nil "|") " marks the automatic compaction point.")

(:ul nil
 (:li nil "Run " (:code nil "(compact)")
  " to make a checkpoint now. If a turn is active, Autolith waits until the turn ends.")
 (:li nil "Use " (:code nil "(settings :compaction-threshold-percent)")
  " to inspect the threshold. The default is 80% of the context window.")
 (:li nil "Read the transcript if you need the exact text of earlier messages or tool results."))

(:h2 (:id "context") "Save an instruction for future conversations")

(:p nil "Put recurring project instructions in " (:code nil "AGENTS.md")
 ". For example, add ‘Give the result first’ if you want concise reports for this project. See "
 (:a (:href "/autolith/docs/configure-autolith#project-instructions") "Project instructions and adaptation notes") ".")

(:h2 (:id "facts") "Save and check facts")

(:p nil "Use facts to keep track of information that can change. For example, ask Autolith to record the minimum compiler version for your project and cite the file where you set it.")

(:ol nil
 (:li nil "Enter " (:code nil "(facts)") ". Press Tab to change scope or " (:code nil "/") " to search. You can also search directly with " (:code nil "(facts \"compiler\")") ".")
 (:li nil "Press " (:code nil "n") " to add a fact. Use Tab to move between fields and Space to choose a scope. Choose the workspace for a project requirement. Press Enter to save.")
 (:li nil "Select a fact and press " (:code nil "e") " to edit it or " (:code nil "d") " to retract it."))

(:p nil "To check the evidence, replace " (:code nil "ID") " in " (:code nil "(fact \"ID\")") " with the fact ID or a unique prefix. If the cited file changes, the fact may appear as " (:em nil "stale") ". Ask Autolith to check the file again and update the fact and its evidence.")

(:p nil "In " (:code nil "(settings)") ", choose " (:code nil "knowledge-mode") " to control how facts are used:")

(:ul nil
 (:li nil (:code nil "active") " records facts and supplies relevant ones to the model. This is the default.")
 (:li nil (:code nil "passive") " records facts without supplying them to the model.")
 (:li nil (:code nil "off") " stops recording facts."))

(:h2 (:id "rules") "Derive facts from rules")

(:p nil "Ask Autolith to record the start of a meeting as a typed fact and define a workspace rule for your departure time. Allow 30 minutes for the trip and 10 minutes to spare.")

(:ol nil
 (:li nil "Set the meeting time to 13:00. Enter " (:code nil "(rules)") " to inspect the rule and " (:code nil "(facts)") " to check the departure time of 12:20.")
 (:li nil "Move the meeting to 13:15. Check the facts again. The new departure time should be 12:35.")
 (:li nil "Enter " (:code nil "(why \"ID\")") " with the ID of the departure time to see the rule and the facts used in the calculation."))

(:p nil "Rules run locally without a model call. To correct a derived fact, change the rule or its inputs. If two facts are marked " (:em nil "conflicted") ", compare their sources before you retract either one.")

(:h2 (:id "contracts") "Require evidence before a tool call")

(:p nil "For example, ask Autolith to propose a contract that requires a verified destination before it publishes a report. Review the tool and the required facts before you approve " (:code nil "contract.admit") ". Once you approve the contract, the call is blocked until the facts are available.")

(:p nil "For a recurring failure, ask Autolith to save a diagnosis. For example, it can compare the configured destination with the verified one and check whether the service is reachable. Each test needs a contract that specifies what the result proves. Enter " (:code nil "(diagnoses)") " to review the tests and their results.")

(:h2 (:id "output-limits-and-admission") "Set token limits")

(:p nil "Inspect the effective limits with " (:code nil "(status)") ". Use " (:code nil "(settings)")
 " to find settings for the active model.")

(:ul nil
 (:li nil (:strong nil "Context window.") " Set " (:code nil "AUTOLITH_CONTEXT_WINDOW")
  " for one launch if you need to override the window.")
 (:li nil (:strong nil "Reply length.") " Set " (:code nil "(settings :max-output-tokens N)")
  " to cap the tokens requested for one reply. Use " (:code nil "nil") " to clear the override."))
