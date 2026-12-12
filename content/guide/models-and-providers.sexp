(:h1 (:id "models-and-providers") "Models and providers")

(:h2 (:id "model-catalogs-and-sign-in") "Sign in and choose a model")

(:ol nil
 (:li nil "Run " (:code nil "autolith auth PROVIDER") ". Replace " (:code nil "PROVIDER")
  " with the provider name. In a session, use " (:code nil "(auth \"PROVIDER\")") ".")
 (:li nil "Follow the sign-in prompt. For an API provider, paste your key at the hidden prompt.")
 (:li nil "Run " (:code nil "(models)") " to refresh the list, then " (:code nil "(model)")
  " to choose a model."))

(:ul nil
 (:li nil (:strong nil (:code nil "chatgpt")) " uses your ChatGPT subscription. Use "
  (:code nil "autolith auth chatgpt device") " if you need a device code.")
 (:li nil (:strong nil (:code nil "openai-api")) " uses an OpenAI API key.")
 (:li nil (:strong nil (:code nil "copilot")) " uses your GitHub Copilot subscription. Pick "
  (:code nil "copilot/auto")
  " on Student or Free plans. For GitHub Enterprise Cloud with data residency, set "
  (:code nil "AUTOLITH_COPILOT_DOMAIN") " to your " (:code nil "TENANT.ghe.com")
  " hostname before sign-in and subsequent launches.")
 (:li nil "For OpenCode, use " (:strong nil (:code nil "opencode-go")) " or "
  (:strong nil (:code nil "opencode-zen")) " according to your plan.")
 (:li nil "For Google Vertex AI, sign in with "
  (:code nil "gcloud auth application-default login") ", set "
  (:code nil "GOOGLE_CLOUD_PROJECT") " and " (:code nil "GOOGLE_CLOUD_LOCATION")
  ", then choose a model from " (:strong nil (:code nil "vertex-gemini")) " or "
  (:strong nil (:code nil "vertex-anthropic")) "."))

(:p nil "Use " (:code nil "autolith models") " to list locally known models. Use "
 (:code nil "(model \"PROVIDER/MODEL\")") " to save a choice or "
 (:code nil "autolith --model PROVIDER/MODEL")
 " to choose a model for one launch. To pass an exact catalog ID, use "
 (:code nil "--provider PROVIDER --model MODEL") ".")

(:p nil "If you use ChatGPT and want faster replies, try "
 (:code nil "(settings :codex-fast-mode-p t)")
 ". Fast mode is available for supported models and counts more heavily against plan usage.")

(:h2 (:id "task-models") "Use a different model for background work")

(:p nil "By default, the main model is used for automatic command classification and " (:a (:href "/autolith/docs/customise-autolith#annealing") "annealing reviews") ". To choose another model for either task, replace " (:code nil "PROVIDER/MODEL") " with an ID from " (:code nil "(models)") ".")

(:ul nil
 (:li nil "For command classification, enter " (:code nil "(settings :classifier-model \"PROVIDER/MODEL\")") " or set " (:code nil "AUTOLITH_CLASSIFIER_MODEL") " before startup.")
 (:li nil "For background reviews, enter " (:code nil "(settings :annealing-model \"PROVIDER/MODEL\")") " or set " (:code nil "AUTOLITH_ANNEALING_MODEL") " before startup."))

(:p nil "To use the main model again, unset the corresponding environment variable and save an empty string. For example, enter " (:code nil "(settings :annealing-model \"\")") ".")

(:h2 (:id "model-catalogs") "Update the model catalog")

(:p nil "For several built-in providers, Autolith fetches public model information from " (:code nil "models.autolith.org") " or, if that fails, from " (:code nil "models.dev") ". To refresh a single provider, enter " (:code nil "(models :provider \"PROVIDER\")") ". You can also " (:a (:href "/autolith/docs/configure-autolith#telemetry") "turn off automatic updates") ".")

(:h2 (:id "add-another-openai-compatible-provider") "Add another OpenAI-compatible provider")

(:p nil "Use " (:code nil "register-openai-compatible-provider") " in " (:code nil "init.lisp")
 " for services that support streaming Chat Completions. Adapt "
 (:a (:href "/autolith/docs/run-a-local-model") "the Ollama example") ":")

(:ol nil
 (:li nil "Choose a unique " (:code nil ":name") " and set " (:code nil ":endpoint")
  " to the full Chat Completions URL.")
 (:li nil "List model IDs in " (:code nil ":models") ", set " (:code nil ":models-endpoint")
  " to the full model list URL, or set both. List an ID explicitly if you want to select it on the first launch.")
 (:li nil "Restart Autolith. Set the environment variable you named in "
  (:code nil ":api-key-environment-variable") " or save a key with "
  (:code nil "autolith auth PROVIDER") ". If both are set, Autolith uses the environment variable.")
 (:li nil "Run " (:code nil "(models :provider \"PROVIDER\")")
  " to refresh the catalog. Select a model with " (:code nil "(model \"PROVIDER/MODEL\")") "."))

(:p nil "Use " (:code nil ":headers") " for fixed, non-secret HTTP headers. If your backend routes requests by session, pass " (:code nil ":request-headers") " a function that takes the conversation and returns an association list of header names and values. Use " (:code nil "(conversation-identifier conversation)") " for a session ID that is stable across resume and compaction. Per-request headers replace matching fixed headers. Model discovery uses the fixed headers.")
