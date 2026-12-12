(:h1 (:id "non-interactive-jobs") "Non-interactive jobs")

(:p nil "Use " (:code nil "autolith run-job") " to run an assignment from a script or CI. Pass either "
 (:code nil "--input FILE") " or " (:code nil "--prompt TEXT") ". Set the path for the result with "
 (:code nil "--output") ".")

(:p nil "On a fresh CI runner, set " (:code nil "AUTOLITH_MODEL") " to a " (:code nil "PROVIDER/MODEL") " ID or pass " (:code nil "--model PROVIDER/MODEL") " before " (:code nil "run-job") ". Supply the credentials for that " (:a (:href "/autolith/docs/models-and-providers#model-catalogs-and-sign-in") "provider") " through your CI secret store.")

(:div (:class "window code-window")
  "
"
  (:div (:class "window-titlebar")
    "
Shell
")
  "
"
  (:div (:class "window-body")
    "
"
    (:div (:class "sourceCode" :id "cb58" :data-org-language "sh")
      (:pre (:class "sourceCode bash") (:code (:class "sourceCode bash") (:span (:id "cb58-1") (:a (:href "#cb58-1" :aria-hidden "true" :tabindex "-1")) (:span (:class "ex") "autolith") " " (:span (:class "at") "--permissions") " auto run-job " (:span (:class "dt") "\\")) "
" (:span (:id "cb58-2") (:a (:href "#cb58-2" :aria-hidden "true" :tabindex "-1")) "  " (:span (:class "at") "--input") " /path/to/job.sexp " (:span (:class "dt") "\\")) "
" (:span (:id "cb58-3") (:a (:href "#cb58-3" :aria-hidden "true" :tabindex "-1")) "  " (:span (:class "at") "--output") " /path/to/result.sexp"))))
    "
")
  "
")

(:p nil "The input file contains one data-only form:")

(:div (:class "window code-window")
  "
"
  (:div (:class "window-titlebar")
    "
Common Lisp
")
  "
"
  (:div (:class "window-body")
    "
"
    (:div (:class "sourceCode" :id "cb59" :data-org-language "lisp")
      (:pre (:class "sourceCode commonlisp") (:code (:class "sourceCode commonlisp") (:span (:id "cb59-1") (:a (:href "#cb59-1" :aria-hidden "true" :tabindex "-1")) "(:autolith-job") "
" (:span (:id "cb59-2") (:a (:href "#cb59-2" :aria-hidden "true" :tabindex "-1")) " " (:span (:class "bu") ":version") " " (:span (:class "dv") "1")) "
" (:span (:id "cb59-3") (:a (:href "#cb59-3" :aria-hidden "true" :tabindex "-1")) " :id " (:span (:class "st") "\"job-identifier\"")) "
" (:span (:id "cb59-4") (:a (:href "#cb59-4" :aria-hidden "true" :tabindex "-1")) " :prompt " (:span (:class "st") "\"Perform the assigned work.\"")) "
" (:span (:id "cb59-5") (:a (:href "#cb59-5" :aria-hidden "true" :tabindex "-1")) " " (:span (:class "bu") ":input") " (:caller-owned " (:span (:class "st") "\"opaque data\"") "))"))))
    "
")
  "
")

(:p nil "Pass " (:code nil "--prompt TEXT") " for a prompt on the command line or " (:code nil "--prompt -")
 " to read it from standard input. If you omit " (:code nil "--id") ", Autolith generates a job ID.")

(:div (:class "window code-window")
  "
"
  (:div (:class "window-titlebar")
    "
Shell
")
  "
"
  (:div (:class "window-body")
    "
"
    (:div (:class "sourceCode" :id "cb60" :data-org-language "sh")
      (:pre (:class "sourceCode bash") (:code (:class "sourceCode bash") (:span (:id "cb60-1") (:a (:href "#cb60-1" :aria-hidden "true" :tabindex "-1")) (:span (:class "ex") "autolith") " " (:span (:class "at") "--permissions") " auto run-job " (:span (:class "dt") "\\")) "
" (:span (:id "cb60-2") (:a (:href "#cb60-2" :aria-hidden "true" :tabindex "-1")) "  " (:span (:class "at") "--prompt") " " (:span (:class "st") "\"Review the current change and report the result.\"") " " (:span (:class "dt") "\\")) "
" (:span (:id "cb60-3") (:a (:href "#cb60-3" :aria-hidden "true" :tabindex "-1")) "  " (:span (:class "at") "--id") " review-change " (:span (:class "dt") "\\")) "
" (:span (:id "cb60-4") (:a (:href "#cb60-4" :aria-hidden "true" :tabindex "-1")) "  " (:span (:class "at") "--output") " /path/to/result.sexp"))))
    "
")
  "
")

(:p nil "Check the status in the output file. If the status is " (:code nil ":succeeded") ", read "
 (:code nil ":result") ". If the job failed, read the error in the same file.")

(:p nil
 "Choose the permission mode before you run the job. Headless jobs cannot prompt for approval.")

(:ul nil (:li nil (:code nil "auto") " denies operations that require approval.")
 (:li nil (:code nil "sandbox") " only permits sandboxed shell commands.")
 (:li nil (:code nil "full") " permits commands and external tools that would otherwise require approval."))

(:h2 (:id "live-s-expression-events") "Check progress and results")

(:p nil "Startup progress goes to standard error. Use the exit status and the file you passed to " (:code nil "--output") " to check the result. The " (:code nil "--events sexp") " option was removed in 0.72.0.")
