# Bird

> Source: https://sites.google.com/ulearnschool.com/intranet/knowledge-bank/it-softwre/bird

Bird.com act as our chat interface it is a chat CRM which allows us multi channel user engagement via Live Chat, WhatsApp, Instagram, Facebook Messenger, Google business manager etc. This is the updated iteration of MessageBird. Bird is a wide ranging platform with live chat, CRM, Flows, Ai Integration, Product catalog and more. We use the Flows to invoke user path logic based on validation Q&A and additionally this is where we will invoke AI Assistants. The platform is integrated with Anthropic but (more importantly and functionally) OpenAI (ie: ChatGPT). The Ai Agent step in Flows invokes AI Assistants. The Prompts, guardrails & Action functions are stored within the AI Employee Profiles. They are invoked from the Flow to provide 24/7 multilingual chat support

AI Chat integration - 3 Layers:

*   Layer 1 is the code on our server hub.uterineschool.com which stores JavaScript files in a NodeJS environment. This provides a lot of the base business logic which is used to provide choice architecture, structured calculation etc where the LLM accuracy might prove patchy

*   Layer 2 of our AI stack is the Knowledge Base. This is structured data housing for pricing, times, FAQ etc. The Knowledge Bases do not change often and the prices may be updated year to year but they are quite structured the third layer is the prompting

*   Layer 3 s the Prompts Layer. This is highly specific English language Prompts stored in the AI assistant in bird.com. They run / execute from top to bottom (as they are read) to guide the Flow and interaction with live users. They are easily manipulated / updated and so form a flexible outer layer which we can use to alter tone, user validation, special offers - all manner of interactions.

    *   The Prompt layer does not do well with complex logic, calculations etc - that is best stored in Layer 1 or Layer 2. Just to note that LLM's can often impersonate a calculator but they will at times hallucinate an answer even if they are given exact timetables & pricing information. So asking them to calculate that with 100% accuracy is not effective.

    *   With this in mind the Prompt layer is also used to invoke functions (they are called "Actions" in Bird.com). You simply tell the Ai Assistant which Action to invoke when and which Arguments need to be set in order for that Action to run. The Action can perform complex and exacting logic trails as well as Webhooks out to integrations (like HubSpot) or to Layer 1 code on our server at hub.ulearnschoo.com

POST CHAT - FOLLOW UP

Wed 06/07/25 - 1st working beta of Email Follow Up (currently Ulysses only)

Update to Prompt "Wrap Up"

18) Wrap Up / Sign Off

After going through all the above the wrap has 2 parts: Follow Up Email & Friendly Sign Off

A) Follow Up Email

If the User did not provide or you don't see their email then say:

"I would like to follow up this chat with a quick email - may I have your email address? :)"

Once you have their email (from this / previous questions or perhaps the User profile had an email in Initial Data) then you can proceed to invoke the Action "Summary".

It requires 2 Arguments be set:

"q_summary" = a brief bullet point summary of the Users questions during this chat.

"a_summary" = a brief bullet point summary of your answers to those questions during this chat. Please follow this format:

B) Friendly Sign Off

"By joining the ULearn Family you will join thousands of global students who have grown at ULearn! Its not just about learning - its about the friends you make along the way. Connect with our Socials:

Instagram [https://instagram.com/ulearnschool](https://instagram.com/ulearnschool)

Facebook [https://www.facebook.com/ULearnDublinEnglishSchool](https://www.facebook.com/ULearnDublinEnglishSchool)"

TECHNICAL NOTES (Documentation)

*   Ai Action "Summary" = Creates/Updates HubSpot Contact:

    *   Send "q_summary" => HubSpot field "message_summary"

    *   Send "a_summary" => HubSpot field "response_1"

    *   Update HubSpot Field "chat_follow" (current date&Time)

        *   NOTE: "chat_follow" update Triggers Workflow "Bird | Follow Up Email"

    *   03.08.2025

    *   Bird.com Ai Action: All 3 Assistants now have an internal Action function which updates Hub Contact (email requested as required) with a summary of Q&A

    *   It also updates {{chat_follow}} with current DateTime

        *   That triggers Workflow "Bird Ai | Follow Up": routes user to 1st W ebhook (standard - Enrol in Sequence)

    *   /home/hub/public_html/hubapp/scripts/ai-email/AiTranslateService.js => base logic file for Ai translation (common service used in a couple other files)

    *   /home/hub/public_html/hubapp/scripts/ai-email/chatFollowSeq.js => Initial logic file - adds a rich text summary of User Chat questions & the Ai answers to "message_sum_rich" and "response", respectively

    *   Workflow "Bird Ai | Follow Up": IF Users if they are currently / have been enrolled in Sequence to Webhook 2 => send individual email

    *   As we don't have Marketing Pro we are sending email using a mixture of the HubSpot Marketing Email Template and Gmail API to send

    *   /home/hub/public_html/hubapp/scripts/gmailer/HubTemplateHandler.js => Handles base logic for pulling & using Hub Email Templates

    *   /home/hub/public_html/hubapp/scripts/gmailer/hub_templates/BirdAiFollow_261400737007.js => Handles content / dynamic peronalization tokens etc specific to the Template ID (in this case 261400737007

    *   /home/hub/public_html/hubapp/scripts/gmailer/hub_templates/BirdAiFollow_fallback.html => A fallback HTML Template (in case the above Hub Template fails

Yes it is somewhat convaluted but most of it is designed to provide the structural framework for future emails / Templates to combine Ai input with HubSpot Templates (created/edited as required) and personalized Contact data
