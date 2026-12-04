---
title: "Desktop Raspberry Pi Assistant"
github: "Desktop-Raspbeberry-Pi-Assistant"
description: "I am making a mini desktop assistant able to stream music, check the weather, and set alarms."
created_at: "2026-22-11"
total_time: "75h 12m"
---

# PCB Planning

### Planning the Connections ###

I started working on planning out all the requirements for each of the sensors and the amplifier and compiled them all into one large table (Below is a small part of the whole thing). This took the majority of the time spent on this project today as there was a lot of research ensuring there wasn't a connection skipped or an accidental connection to another pin causing a short. 

![](https://fabricate.hackclub-assets.com/244d6d778b9d1b7622cfacc9cacf55cf2e3c51bfac84219b89d80b0021447116/image-png/image.png)

### Prepping the Schematic ###

After that was completed, I worked on prepping everything to start wiring. I laid out the Net Flag connections, GND, 3V3, and 5V connections and organised everything into 6 sectors for each of the sensors, GPIO header, and speaker amplifier. This didn't take long as everything was planned out already from the previous step.

![](https://fabricate.hackclub-assets.com/e6e0257045c0c6f11ea70545b4c7fbc29b549ea59b4b439806e77f153c8464cb/image-png/image.png)


### Commencing Wiring ###

Finished off the day with a bit of wiring. Connected the general power distribution to the GPIO header and the three sensors I am using. There isn't much to talk about as it was pretty straightforward as it was just using the table but I also colour-coded everything for it to look nicer and spot potential issues. 

Organisation is Key!!

![](https://fabricate.hackclub-assets.com/e0906f005309662242131640f450b097e879d5fc3381c9be930d7ef3a2042f90/image-png/image.png)

**Total time spent: 4h 18m**

# November 24, 2026: Initial Design and Ideation
<!-- fabricate:entry 3831 -->

## November 22, 2026: Initial Design and Ideation

Started working on this project with defining the functions I wanted on the assistant. These included spotify connectivity, alarms, touchscreen display, and wifi connectivity, all built with a Raspberry Pi on Raspberry OS.

I also started doing some research into some designs like this including commercial assistants like Amazon's Alexa or Google's Nest Hub. I planned out the schedule as well ensuring the project can be completed by the New Year. 

This GitHub repository was also set up being made private for now.

![](https://fabricate.hackclub-assets.com/52dc44b996f54b122883bd3b7b3da9b939de81fe6cd685d92abe128106134d84/image-png/image.png)

**Total time spent: 1h**

# November 24, 2026 (entry 2): Planned the objectives and started the BOM
<!-- fabricate:entry 3832 -->

## November 23, 2026: Planning Objectives and Starting BOM

Continued planning out the objectives for this project. These included budget and also availability to others. Given that this project is meant to be shipped, I want to make it as easy to make as possible by laying out project requirements like making it 3D printed rather than made of aluminium or wood. Limiting tools and equipment to a 3D printer, soldering iron, a screw driver set, and a laptop to push code for the Pi. 

I then moved to planning out the basics for the Bill of Materials. I listed general items like the Raspberry Pi 3B+ which can be changed to newer models, a 7 inch touchscreen which then became a 5" touchscreen, and a 3W speaker module. 

I also added links and started calculating costs as well to make sure I don't blow my budget of $275 AUD.


![](https://fabricate.hackclub-assets.com/0453621364fe8bc0adfe49fc11a72525738833b357719dc4d0abf471e66cfc08/image-png/image.png)

**Total time spent: 1h**

# November 24, 2026 (entry 3): Finished the BOM and Started the PCB Schematic
<!-- fabricate:entry 3833 -->

## November 24, 2026: Finishing the BOM and starting PCB design

I finished up the BOM going back and forth on small things like whether I use M3 or M2.5 screws and whether I should upgrade to a Raspberry Pi 4 for additional computing power. 

I still chose to go with the Pi 3B+ however as it is not only cheap, but also available to almost anyone. I want to ensure that everyone could make it by using older, more outdated products but also by using these older products, I can ensure that they can in fact be used for my project.

After producing a rough draft of my BOM I worked on bringing the price down from $295 AUD to $275 minimum. I did this by checking other retailers and replacing or removing unnecessary parts from the BOM. In the end I was able to save $60 going to $235.34 without shipping which is about $155.85 USD.

After finalising my sensors that I wished to be added, I found their respectable LCSC Electronics part numbers and jumped onto Easy EDA to lay out my schematic. 

A lot of time today was me doing way too much trying to cut a few dollars off every part. Most of the savings made today was from removing things that just weren't required. WHY IS IT ALL SO EXPENSIVE!! 

To ensure everyone would pay a similar price for all materials, I specifically chose to avoid jumping onto a resale market or buy things secondhand or used to ensure everyone receives an equal pricing on their versions of my design.

I also made this repository public.


![](https://fabricate.hackclub-assets.com/f8829053fd94dc803d65d7ecc7bd03242d5f929b8f3e0aa441488be87594a75a/image-png/image.png)
![](https://fabricate.hackclub-assets.com/053abdf2280e827231a44a0d24ec75c878ae3ed5688ca21f596c5d185ae4934f/image-png/image.png)

**Total time spent: 7h 12m**

# November 25, 2026: Designing and Starting the PCB Schematic
<!-- fabricate:entry 3880 -->

## PCB Planning #

## Planning the Connections ##

I started working on planning out all the requirements for each of the sensors and the amplifier and compiled them all into one large table (Below is a small part of the whole thing). This took the majority of the time spent on this project today as there was a lot of research ensuring there wasn't a connection skipped or an accidental connection to another pin causing a short. 

![](https://fabricate.hackclub-assets.com/244d6d778b9d1b7622cfacc9cacf55cf2e3c51bfac84219b89d80b0021447116/image-png/image.png)

## Prepping the Schematic ##

After that was completed, I worked on prepping everything to start wiring. I laid out the Net Flag connections, GND, 3V3, and 5V connections and organised everything into 6 sectors for each of the sensors, GPIO header, and speaker amplifier. This didn't take long as everything was planned out already from the previous step.

![](https://fabricate.hackclub-assets.com/e6e0257045c0c6f11ea70545b4c7fbc29b549ea59b4b439806e77f153c8464cb/image-png/image.png)


## Commencing Wiring ##

Finished off the day with a bit of wiring. Connected the general power distribution to the GPIO header and the three sensors I am using. There isn't much to talk about as it was pretty straightforward as it was just using the table but I also colour-coded everything for it to look nicer and spot potential issues. 

Organisation is Key!!

![](https://fabricate.hackclub-assets.com/e0906f005309662242131640f450b097e879d5fc3381c9be930d7ef3a2042f90/image-png/image.png)

**Total time spent: 4h 18m**

# November 26, 2026: Routed the PCB
<!-- fabricate:entry 3948 -->

## Finalising the PCB Schematic ##

Today I finished the schematic layout for the PCB. It was just a matter of referring to the table and wiring the whole schematic correctly. I then went through a rundown of it to make sure it is all correct ready for PCB Layout.

![](https://fabricate.hackclub-assets.com/7846e188c94e4737378748bbc18619e3c0c8131de5337ff59961d8decc84ca8e/image-png/image.png)

## Starting PCB Layout ##

From there I moved to laying out all the components on a standard sized Pi-Hat layout. Because there were only a few capacitors, resistors, and sensors, I knew this board was going to be spacious. I started with all the mounting holes for the Pi and the speakers before starting to place the components down. Once again, I chose to organise the sensors and components together as well having longer, straighter, lines connecting them all together. 

## Routing the PCB ##

I then started to route the PCB. Most of it was pretty easy until there were some issues with the GPIO header and the amplifier just because of how tiny the pads are. That area took a long time as I generally had to un-route everything just to try again only to fail. I ended up having to minimise the clearance which isn't great but was the only way to get around the contacts. My final solution involved adding vias straight to the second layer to avoid everything else on the top layer. I used this specifically for the audio routes as that carried a decent current. 

![](https://fabricate.hackclub-assets.com/b42c04c56238d25db9bf9f4cb2adb802c306bfbc3622facc80bcf1282897baea/image-png/image.png)

## Problems ##

Once I finished routing, I looked at the 3D model of my PCB and recognised that the pin 1 location on the GPIO header was in the wrong position. Going ahead with this would mean that there could be a possible short if we send 3V3 into GND on our PCB. Tomorrow I will try to find a solution. I'm not sure if it works like this but I might have to re-route the schematic to account for the flip of the pins when transferring the header from the top to the bottom of the board.

![](https://fabricate.hackclub-assets.com/25b030780b7fe48a4e746ce28f3d02a23e6334364a9510ec732bb32989d4e872/image-png/image.png)

![](https://fabricate.hackclub-assets.com/4ac955e58f4d1d5da4d1f390041e4bde6018de987dc45d8e9f0bb9bc39f34337/image-png/image.png)

**Total time spent: 6h 48m**

# November 28, 2026: PCB Finalisation & Case Design
<!-- fabricate:entry 4009 -->

Note: This was written for the 27th of November. It is quite late and I am writing this 32 minutes past midnight.

## PCB Troubleshooting ##

I started today by working on finalising the PCB. To do this I had to get the wires to match up on the GPIO pinout. The issue was because the flipping of the headers made the pinout completely flipped and couldn't be rotated to match the pinout of the Raspberry Pi. 

I ended up rewiring the whole PCB so the design specifically matched up with the pinout. This didn't take long as I just referred to an image and flipped the whole pinout. 

![](https://fabricate.hackclub-assets.com/5ffe8c0834b412df06ac2edbef0662c7acb93b1ca3b3ed7bcdedda534a550785/image-png/Screenshot%202026-11-27%20081532.png)

## Finishing the Routing ##

After rewiring the schematic, I updated the PCB and then re-routed the whole thing to match up. I tried keeping as much of the first layout but added a few vias in and around the GPIO header. Otherwise, it was pretty simple as long as I followed the DRC system.

![](https://fabricate.hackclub-assets.com/b42c04c56238d25db9bf9f4cb2adb802c306bfbc3622facc80bcf1282897baea/image-png/image.png)

## Starting CAD Design ##

After the PCB was crosschecked with the GPIO layout of the Pi, I moved to looking into a case design. The original design was a simple box with an angled face which was easy to CAD but didn't look as good as I wanted it to look like (See below). I also looked into a general viewing angle for the design settling on 50 - 30 degrees. This was consistent over different desktop designs that I have found. These included the Stream Deck, and Google Nest Hub Pro. 

![](https://fabricate.hackclub-assets.com/521f7bef9976148a96816878712cfce01f1b87171a6611b2c4d0d578738df5f5/image-png/image.png)


I then chose to go back to designing the full case and soon settled on this sleek design with "ribs" similar to the ribs on the Oculus in New York City. The idea of these braces sparked my imagination and brought me to this L shaped design seen below.

![](https://fabricate.hackclub-assets.com/f350912a8cb1169921fae071ebeb1556549bde0406d8d9161e15aba4e8b2f8e9/image-png/image.png)

After it was designed on Excalidraw, I then moved to designing the case on OnShape. Using that design, I also set out the requirements to hold all the components as well. This was an enjoyable part of the design process as I generally prefer CAD design rather than PCB design. I made the CAD design and then sent it to print on my printer overnight.

![](https://fabricate.hackclub-assets.com/9eb7f1d7fd3ce567e3b6b122a02ee7d2d388bb995d4d24050b06665393d9cc38/image-png/image.png)

![](https://fabricate.hackclub-assets.com/38b570ca7d64cb1183e000705bb6c72335cb0b9e1529d91a6650fb13cdd8029a/image-png/image.png)

**Total time spent: 10h**

# November 28, 2026 (entry 2): Finalising the Display Case
<!-- fabricate:entry 4102 -->

## Checking the Print ##

I started the morning by having a look at the first draft of the case. From there I made a few markings for what I wanted to change and/or fix. These included, making the face smaller, adding space for the components and cable routing, speaker grille and sensor placement, and minor print optimisations. 

## Redesigning the Enclosure ##

I finished the day off by adding all of these features to the CAD design and checking the design constraints ensuring all components fit within their enclosure. I also added a route for the cables from the display to meet up with the Pi in the base.

![](https://fabricate.hackclub-assets.com/3605504d94555126f3fed12a38a2b9754ca460d91edffcb2f321ffef5f8a9dc2/image-png/image.png)

![](https://fabricate.hackclub-assets.com/b08cde73e48e4d8ee5cfc7eb38eb0b2d5d87ffaa96f6dcde2a0c905547185d47/image-png/image.png)

**Total time spent: 6h 30m**

# November 29, 2026: Continued CAD Files
<!-- fabricate:entry 4184 -->

## CAD Parts Integration ##

Today I basically just checked the CAD model with parts to ensure there is enough clearance. I also started working on the full CAD build for the submission. There is still a lot to complete though so hopefully I can put a bit more work in tomorrow.

![](https://fabricate.hackclub-assets.com/7bcbb1cfc7b00e982627b20cbf4eb89e0d2b4163252f72d19bd67d1fc837ef94/image-png/image.png)

**Total time spent: 1h**

# November 30, 2026: Finished CAD & Started UI Design
<!-- fabricate:entry 4250 -->

## Finishing the CAD ##

Today I finished working on the CAD build adding the PCB, Raspberry Pi 3B+, 5" display, and speaker. I got all the models from the datasheet of the product or made a simplified version myself. I finalised the whole CAD design and made sure everything had more than enough space to fit everything. 

![](https://fabricate.hackclub-assets.com/6f53f59d05f8479879effec1d0a4237c77fd4d4d67338c5cff0e999d3286bc8a/image-png/image.png)
![](https://fabricate.hackclub-assets.com/485543622c70907b3aa86f37c3d8b2d49d8ce9b71a20e458823e7983c51116dc/image-png/image.png)
![](https://fabricate.hackclub-assets.com/a14dbd2b640d9e6977d1e3b3ae7d0082565a2c688ba926e516bd6148c3e88b2e/image-png/image.png)

## JLCPCB Pricing ##

I also laid out the quote and cost for manufacturing the PCB design. I chose JLCPCB as it was directly linked to EasyEDA so it made it easier to receive a quote. I laid out my preferences and the final cost for manufacturing and top-side assembly was $9.40 online and $6.39 AUD on the JLCONE app. I will check shipping and the full calculated price tomorrow.

![](https://fabricate.hackclub-assets.com/4ce77c6842edb4ea43be9f69d176dfa08abec51773a4b4ac1bb8a682be84af5d/image-png/image.png)


## UI Design ##

To end the day I also started working on UI design for the system. The intent was 6 tabs at the bottom (Home, Music, Timer, Alarms, Sensors, and Settings) with colour customisability and all. I didn't get much fully done on UI design but it was a good start.

**Total time spent: 7h 30m**

# December 1, 2026: PCB Quote & Initial Programming
<!-- fabricate:entry 4293 -->

## PCB Quote ## 

I started the day with getting a quote from JLCPCB to get an estimate for the cost. Because the parts are quite small, I chose to also get the top part assembled by JLCPCB. I also had to change a few of the components to work and/or reduce pricing of the quote. The cost was about $97 dollars AUD minus shipping so I want to work on bringing that down or making it cheaper. 

## Initial programming ## 

I also started setting up the program files and made a basic emulator that works for our design. I was able to get lyrics synced and all with every intended system working. I intend to design the UI tomorrow. I also worked on the README.md file to update it to what the project intends to do.

![](https://fabricate.hackclub-assets.com/93902719c93737d906d6c31b598119dd9c64fa0b2a1e2dbe5e45f8cded4c6f41/image-png/image.png)

**Total time spent: 9h 48m**

# December 2, 2026: PCBWAY Quote & UI Redesign
<!-- fabricate:entry 4388 -->

## PCBWay Quote ##

I decided to checkout other PCB manufacturers like PCBWay and found out that it might be cheaper with them rather than JLCPCB. Ended up getting a quote for it. Will wait for the quote to come back. 

![](https://fabricate.hackclub-assets.com/a2c3f8e7c684cb7756ae6ef6a2b928cdbd868cc380cf28c9b68d5487678d9e22/image-png/image.png)

## UI Redesign ##

Continued working on the program going back and forward with the UI looks. I chose a design similar to Apple's frosted glass look making a frosted glass UI design. I also made it a little easier for the hands as it will be touchscreen adding larger buttons and all.

**Total time spent: 7h**

# December 3, 2026: Design Review Preparation - CAD Models
<!-- fabricate:entry 4518 -->

## Programming ##

I Continued to work on the program adding features inspired by Tesla's LightSync where the ambient lighting lights up syncing with the beats. I got it refined down to about +-0.2s off the beat. It uses the speaker output and amplifier to help sync it up.

It is really difficult to show it on this laptop as it is school restricted so I will log in to Fabricate on my second laptop to show you. 

## CAD Models ##

I added the full assembly and case design to the repo today as well checking off that part. I now need to render it on Blender which is what I am currently doing.

## PCB Updates ##

Currently the actual PCB Gerber files have been approved and the assembly files are now being reviewed. PCBWay suggests it will be completed by 12:30 04/12/2026 (GMT+8) which is about 3:30 AM in Australia (GMT+11). I will update the BOM when that comes through.

![](https://fabricate.hackclub-assets.com/817eb6456fe0aaf0c5233c89b119be983b7bf8dc311111684ce0036c5be91223/image-png/image.png)

**Total time spent: 2h**

# December 4, 2026: Design Review Finalisation
<!-- fabricate:entry 4653 -->

Today I basically finalised everything and put it all into the repo. All BOM, CAD, and PCB files are now in the repo. I also updated the code with more features including my own design of Tesla's Lightsync now improved by using the speaker output to identify sharper beats. I also got my friends to review the schematic designs as well as the CAD designs. 

## PCB Wiring Error ##

With those sanity checks I also realised that my wiring had parts of the ground loop not connected to the ground symbol. I fixed this and then updated all the files as well.

## PCBWay Update ##

I also recieved an update on my quote. The PCBA needs to be approved but the PCB itself is awaiting for payment.

![](https://fabricate.hackclub-assets.com/c99cdd9452d6a23bf18880daa80f1500ff3b89ffdad99cd684eac4d88c055577/image-png/image.png)

**Total time spent: 11h 6m**

