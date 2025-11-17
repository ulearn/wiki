# Web Dev

> Source: https://sites.google.com/ulearnschool.com/intranet/knowledge-bank/it-softwre/web-dev

Web
===

HOSTING

Our main hosting provider is A2Hosting and that is where the main domain ulearnschool.com is hosted. We run a no admin / no sudo VPS with them with WHM & cPanel access. New cPanels can be created via WHM. Web Applications are run there also using Phusion Passenger for enviroment setup (to run javascript etc).

SubDomains

hub.ulearnschool.com holds several small web apps for HubSpot, Bird.com chat, OpenAI and others which help connect our services

IRISH DOMAINS

Our .ie domains are hosted with LetsHost ([https://www.letshostbilling.com/clientarea.php](https://www.letshostbilling.com/clientarea.php)). Currently these:

*   u-learn.ie

*   ulearn.ie

Both are pointed at A2 Nameservers and 301 Redirect to ulearnschool.com

*   NameServer-1: [ns6948185226.a2dns.com](http://ns6948185226.a2dns.com/)

*   NameServer-2: [ns6948185227.a2dns.com](http://ns6948185227.a2dns.com/)

EU DOMAIN

u-learn.eu is purchased through FR Kelly for legacy reasons. In turn its domain control is located with Com Laude (NOTE: 22.05.2025 I am attempting to gain control over the NS to redirect it to A2 and ulearnschool.com)

OTHER DOMAINS

We own a portfolio of other domains (mainly .com) which are controlled / redirected from GoDaddy. They are both brand protection (ulearn variants) and other items like previous SEO multinlingual iterations (escuelainglesdublin.com etc).

The value of these domains is questionable in 2025. While they do not represent a huge cost to the company we should maybe evaluate the holding. Several have been let go since 2020.

A2Hosting Server Notes

Shell Access:

ssh -p 7822 username@example.com
