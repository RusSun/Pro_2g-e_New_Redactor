November 27, 2026, Friday. Free swimming.

#Preface

Allow me to introduce myself, my name is Ruslan.
My nickname is RusSun.

The editor is old (new), plus a tester for testing this editor.
The author of the “source code” is another person:
Flenov Mikhail Evgenievich, “The Delphi Bible”
BHV‑Petersburg, 2007 
Page 834. Test Editor. Chapter 25, as well as a tester to use these tests.
In turn, I asked for permission to publish the editor and tester with my changes.
-------------------------------------------------------------------------------
#Description of the book, if anyone is interested, below is one paragraph.

The purpose of his book is to teach the reader how to build program logic and algorithms for various calculations. Knowing how to program is not enough; you also need to know how to apply the knowledge you’ve gained in practice. To achieve this, the logic behind the execution of each section of the code is described in detail, so that the reader can use this knowledge when solving their own problems. The book contains a large number of practical programming examples; some of them are included as additional information on the accompanying CD.
-------------------------------------------------------------------------------
# If anyone is not interested in reading the book description. 
# Continued, 

Author’s response from the email.
#------------------------------------------------------------------------------
Mikhail Flenov, September 21, 2021, 21:32
"Hello

Thank you for your feedback. I haven’t imposed any licenses on the code, so you can use it without any problems, even without crediting me as the author. 

Good luck
Mikhail Flenov
#------------------------------------------------------------------------------

September 21, 2026, 16:37. I wrote to the author again to ask him to post the modified code on GitHub.
There was no response.

But still, there is an author, and he is a real person. I just expanded the functionality and added some convenience features.

 That is, various font settings, saving statistics — I’ll be working on the full list.

Another advantage is that the image files for the test are displayed together with the editor.

Also, this summer, I created two standalone tests (for orienteering) based on a paper tester... to supplement the information.

So, the “Nov-red” editor.
It’s just a new shell and a modified user interaction interface.
That is, the main idea remains with the author, even though he wrote this letter.
I still believe that in the case of a donation — and that’s exactly what this is, and the publication should be available to any users — it served as the idea for creating a repository on GitHub.
I thought about it for a long time, wrote the letter back in the distant 2021, and the decision to create the export and the repository matured this summer, in 2026.
#^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Let’s get started.
New editor
//created by Gallamov Ruslan created 15.08.2019
based on the editor Michael Flenov (Михаил Фленов) <michael@flenov.info> Michael Flenov

Changes I have made:
: Storing information about the number of the current question and the answer to it in the body of the test.
: The “New” button allows you to set and edit the test name.
: The button to reset all settings (Start) +
: Assigning points and interpretation (the button is still under development as there has been no practical use yet) -
: The language change button in the program is also frozen (there were some ideas on this matter) -

The “Control Options” window:
- Changing the font of the “question text” +
- Changing the font of the “answer text” +
- The ability to save default settings +
:Select from a selection (You can damage the ones that have already been saved (so it’s better to save the settings file for later restoration))

#*-“Under the hood”
The ability to add an image via a link (The images themselves are located in a folder next to the tester, so as not to overload the tests themselves)
They contain only texts with information about the question numbers. +

#help
You can get help via email at famrus@mail.ru. 
My help - depends on what we’re talking about — it’s up to me to decide.
I’ll do my best to help you. (within the scope of this topic)

#Who supports the project? 
I do it on my own from time to time. But not constantly.

#Installation: Just copy the folder to the hard drive. Launch the application, and you can create new tests.

That’s all I can remember at the moment.

#No AI used.
This project is a manual effort.

What is the project useful for?
"Everyone decides for themselves." - Everyone finds meaning on their own.

Briefly# New editor: You can freely create and edit tests.

https://github.com/RusSun/Ruslan/blob/main/README.md
