(:h1 (:id "manage-tasks") "Manage delegated tasks and jobs")

(:h2 (:id "delegate-a-task") "Delegate a task")

(:p nil "Ask Autolith to delegate work if you want a second pass on a change while you work on something else. For example, try "
 (:em nil "Have another agent review this diff and report any regressions. Do not edit files.") ".")

(:p nil "Include the files to review and what you want back. If you want to follow the work directly, open the child channel from the sidebar.")

(:h2 (:id "update-a-child") "Change an existing child")

(:p nil "Wait until the child is idle, then ask Autolith to change the model, reasoning effort or permission mode for future turns. For example, try "
 (:em nil "Set the review child to low reasoning effort and ask before running commands.")
 " You can do this without recreating the child or losing the conversation.")

(:p nil "Give each child an assignment directly. There are no role presets or separate tool grants. You can only set permissions that the parent is allowed to grant.")

(:p nil "In source builds after 0.71.1, a subscription wakes your agent each time the other agent finishes its work and becomes idle. You subscribe automatically to children you create. Ask Autolith to unsubscribe if you no longer want those wakeups.")

(:h2 (:id "task-inspection-and-continuity") "Recover an interrupted job")

(:p nil "Ask Autolith to check which parts of the job finished. Review any files or other changes the job produced before you ask Autolith to resume or retry it.")

(:h2 (:id "isolated-modifying-tasks") "Keep delegated edits in a separate checkout")

(:p nil "If you and another agent need to edit the same project, ask Autolith to delegate the changes in a separate Git worktree. Ask for the patch when the job finishes. Review it before you apply it to your checkout.")
