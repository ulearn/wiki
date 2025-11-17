> So the current structure really follows the QA document /home/hub/public_html/wiki/Docs/ULearn-QA-26.11.2019.pdf which is a very long PDF you might not actually be able to read it because it's so long it's maybe it's several   100 pages I break that up for you so that you can get a hold of it and that policy document is well that framework document it works off of a Department of Education kind of frame it was called QA quality assurance document back in 20/17/18 it is now going to form the backbone of a new quality assurance scheme called trust ad and I'm
  going to ultimately feed had the trust add framework into to you here in hub it might actually be a good place for us to start when we're talking about the overall
  structure and architecture of it So what you'll see there is a basic company overview it's a company structure rather than and operational structure if that makes sense
  so the hierarchy runs from the very top level of mission vision values then it goes on to like the next thing which would be the policies that the company has and then
  it goes down into the day-to-day kind of processes that those policies that those policy is kind of define OK so the processes are sub routines of the policy so for
  example the company has a policy towards which nationalities it is going to accept and then it has a process around that called admissions which is goes drills down into
  the detail of how that is actually at managed day today so am when you look for example at policy and processes the two top level app banners of the hierarchy there
  you're gonna see departmental divisions underneath both of those and the reason for that is that the company for example the company defines a policy around which
  nationalities it is going to accept and the process underneath that then describes how that is actually implemented day-to-day by the admissions teams by the sales team
  what kind you know it goes down into very granular level and we want to go right to the end with it and that would include right down to the very detail of how the
  potential lead is filtered out and send an automatic automated e-mail from our hope spot platform and so on right down to the very end where the you know the MQL does
  not become an SQL because we don't accept that nationality so does not make sense so we're gonna leave it as the company framework that we're gonna leave as it is

I just tried to follow your instructions there and I did change the matter dot JS and I changed the folders just basic kind of operation just to see it I'm not
  obviously not ongoing I'm not going to physically do that I'll just ask you to do it so can you just check and see it as I do it correctly there and then finally on that
  particular microtask what do I need to do in order for that change to take do I need to restart do I just restart the node JS server do I have to restart am I next or
  an extra somehow if so how do I do that? Ongoing is that something you will do as we build out the Wiki from all company sources?

  Lastly and I suppose this might guide both of us and we may actually put this into a manual about how to you know we need a manual for the manual if that makes sense. That would 
  include instructions on the how the Wiki should provide detailed information on all aspects of the company from its legal foundation and due dilligence, to the departments, staff and company org charts, to policies and finally to processes and details on codes / security / access and other key company information that would be of use if it were ever sold or something
  unforeseen happned to any of its key staff or Director (me!). The Wiki structure should  mirror the company stucture. 
  Therefore the "Wiki Manual" should be first created here and included as part of the Wiki should the need arise to ever rebuild it from zero. 

Why go into such detail? Several reasons:

1) Company sale as mentioned / keyman insurance 
2) Ai 
-   For most companies a wiki or Company Manual is often an afterthought - a nice to have. It's the kind of thing you attend to every five years and never look at it again. However in our current context (and the reason that I'm spending so much time on this) is we are going to use it to inform Ai in every department. It needs to be human
  readable but more importantly it now needs to provide sufficient prompting & guardrails such that an Ai can: 
     a) Continue to iterate on existing automated/semi-automated processes
     b) Take on tasks previously carreid out by human employees (like now we are looking at Accounts - reconciliation to start with)
     c) In those areas where Ai is not going to physically carry out the task (teaching) it will be used to improve upon all data & materials used (eg: review the existing
  sylabus and rewrite one for each quarter such that teacher prep work is reduced and ultimately removed - thereby reducing our costs either directly by negotiating lower
  pay or indrirectly by attracting better teachers at the same pay but with the promise of greater support in the area of prep - they won't have to do as much or any at
  all - they can just review waht is given to them and a well organized task bank will allow them freedom of choice without randomly rooting through text books etc)
     d) Compliance - we are now entering the QQI TrustEd Quality Assurance scheme. You can see several medium to large PDFs stored here: /home/hub/public_html/wiki/Docs/QQI-TrustEd - don't try to open them yet as they may be too large and break you! While essentially a rehash of Eaquals (which we did pass and were previously a member of)
     the application framework is onerous and would benefit enormously from engaging Ai and having to structure this Wiki and their application so the two are aligned. That 
     will benefit us enormously as no item will be left off the list once it is properly documented and transliterated for use & understanding of Ai rather than just humans alone

  EXISTING ROLES
  To dive into specifics on point b) above, our next task is going to be connecting Xero financial accounting app to train claudeAI & maybe OpenAI on how best to reconcile 
  our bank / Xero / Fidelo / HubSpot together so that we produce daily incoming payments reports. This task is different to prior tasks where the automation was much more obvious 
  eg: better organization of CRM or engage leads on chat or create workflows for automated responses etc. Previously we thought Accounts as out of bounds as the information was too 
  diffuse. With more experienc I can now see that if we create the right structure for the manual and wire up the APIs properly we can probably get this task reduced to 10% manual
  human engagement rather than the tedious / laborious task is currently is. It often involves cross-checking Bank of IReland (BOI), Fidelo (Student CRM) and Hubspot and possibly 
  even asking the Sales reps to confirm if such-and-such a payment might belong to such-and-such a student... Despite our efforst the customers often send unstructured payment 
  narratives - often due to language & cultural barriers are difficult to completely overcome. And actually that is an area which we may also bring Ai into and fix the unstructured 
  payments at source by better engaging the Lead in their own language (eg: create a WhatsApp or other dedicated Chat channel just for payment support) 
  
  With all that said the Accounts task is very doable. The main differnce is that the other nodeJs folders involved tasks that leaned on established software APIs (like HubSpot or Bird)
  whereas this task will rely much more heavily on our own instructional manual text to guide the Ai. Furthermore it will provide us with the first attempt at collaborative re-writing 
  of our addmitedly weak company manual (its out of date, patchy and often lacks enough key information to really train a new employee). The other aspect we would like to bring in here
  are the transcriptions of the training videos we have created over the years to describe tasks and train staff. These are a key part of the repository. We will retain the embeds but 
  ideally they will now also have the transcription here alongside for the Ai. This can done directly by API (to Loom if possible or YouTube etc) 

In summary the tasks created so far in this Hub are more obviously suited to Ai and automation and from now we may start to move into areas of the company that are not traditionally thought of as "sofware" processes. Accounts has well defined roles with lots of documentation. That is why we must pull in the Wiki and the video tuorials here first before we start work on the task -
  there would be no point in proceeding without that as it would be pure repitiion.