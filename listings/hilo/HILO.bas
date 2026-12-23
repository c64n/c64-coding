10 rem hilo - guess the number, or let the c64 guess yours
20 rem c64 coding - timetravelplay.com/c64
30 rem
100 rem ---- setup ----
110 poke 53280,11:poke 53281,0:rem dark grey border, black screen
120 rv$=chr$(18):ro$=chr$(146):lf$=chr$(157):h$=chr$(19):bk$=rv$+" "+ro$
130 dn$="":for i=1 to 24:dn$=dn$+chr$(17):next:rem 24 cursor downs
140 sp$="":for i=1 to 38:sp$=sp$+" ":next:rem spaces to clear a line
150 sd=54272:for i=0 to 24:poke sd+i,0:next:rem silence the sid
160 poke sd+24,15:poke sd+5,9:poke sd+6,0:rem volume, short notes on voice 1
170 r=rnd(-ti):rem a new sequence of random numbers
200 rem ---- menu ----
210 gosub 600
220 print h$;left$(dn$,8);tab(6);chr$(5);"1  you guess the c64's number"
230 print:print tab(6);"2  the c64 guesses yours"
240 print:print tab(6);chr$(152);"q  quit"
250 if rd then print h$;left$(dn$,18);tab(6);chr$(153);"rounds";rd;" average";
255 if rd then print int(tt/rd*10+.5)/10;"tries"
260 get k$:if k$="1" or k$="2" then mo=val(k$):goto 300
270 if k$="q" then 900
280 goto 260
300 rem ---- how big a range? ----
310 gosub 600:print h$;left$(dn$,8);tab(6);chr$(5);"numbers from 1 to..."
320 print:print tab(6);"1  100":print:print tab(6);"2  500"
325 print:print tab(6);"3  1000"
330 get k$:if k$<"1" or k$>"3" then 330
340 mx=100:if k$="2" then mx=500
345 if k$="3" then mx=1000
350 md=len(str$(mx))-1:p=int(log(mx)/log(2))+1:rem digits; most tries needed
360 lo=1:hi=mx:t=0:g=0:if mo=2 then 500
370 n=int(rnd(1)*mx)+1:rem the secret number
400 rem ---- you guess ----
410 gosub 600:gosub 650
420 y=10:gosub 640:print left$(sp$,30):gosub 640:rem clear the line first
425 print chr$(5);"guess ";mid$(str$(t+1),2);": ";:gosub 870
430 g=v:if g<1 or g>mx then m$="from 1 to"+str$(mx)+", please":g=0:goto 480
435 t=t+1:m$="":if g<lo or g>hi then m$="(you knew that) "
440 if g<n and g>=lo then lo=g+1:rem the range shrinks from below...
445 if g>n and g<=hi then hi=g-1:rem ...or from above
450 if g<n then m$=m$+"higher!":f=40:gosub 680
455 if g>n then m$=m$+"lower!":f=12:gosub 680
460 if g=n then 700
480 y=12:gosub 640:print chr$(158);m$;left$(sp$,37-len(m$))
485 gosub 650:goto 420
500 rem ---- the c64 guesses ----
510 gosub 600:y=8:gosub 640:print chr$(5);"think of a number from 1 to";mx
515 print:print tab(2);"and press a key when you have it."
520 get k$:if k$="" then 520
525 gosub 600
530 g=int((lo+hi)/2):t=t+1:gosub 650:rem always the middle of the range
535 y=10:gosub 640:print chr$(5);"guess ";mid$(str$(t),2);": is it ";
537 print mid$(str$(g),2);"?";left$(sp$,10)
540 print:print tab(2);chr$(152);"h = higher  l = lower  y = yes"
545 get k$:if k$="y" then 580
550 if k$="h" then lo=g+1:f=40:gosub 680:goto 560
555 if k$="l" then hi=g-1:f=12:gosub 680:goto 560
557 goto 545
560 if lo<=hi then 530:rem numbers left to try
565 y=12:gosub 640:print chr$(150);"no number is left: did you"
570 print tab(2);"change your mind?";left$(sp$,15):goto 790
580 lo=g:hi=g:gosub 650:gosub 690
585 y=12:gosub 640:print chr$(158);"got it: ";mid$(str$(g),2);" in ";
586 print mid$(str$(t),2);" guesses.";left$(sp$,10)
588 print:print tab(2);chr$(5);"halving the range each time, it never"
589 print tab(2);"needs more than";p;"for 1 to";mx:goto 790
600 rem ---- clear the screen and print the title ----
610 print chr$(147);chr$(158);tab(15);"h i - l o":print
620 print tab(8);chr$(5);"the number guessing game":return
640 print h$;left$(dn$,y);tab(2);:return:rem cursor to row y, column 2
650 rem ---- the number line: what is still possible, and the guess ----
655 c1=int((lo-1)*38/mx):c2=int((hi-1)*38/mx):rem first and last lit cells
660 print h$;left$(dn$,4);tab(1);chr$(151);rv$;left$(sp$,c1);chr$(153);
662 print left$(sp$,c2-c1+1);chr$(151);left$(sp$,37-c2);ro$
665 print tab(1);left$(sp$,38):if g=0 then 670
667 print chr$(145);tab(1+int((g-1)*38/mx));chr$(158);"^":rem under the guess
670 print tab(1);chr$(152);"1";tab(39-md);mid$(str$(mx),2)
675 print:print tab(1);chr$(5);"somewhere from ";mid$(str$(lo),2);
677 print " to ";mid$(str$(hi),2);"      ":return:rem spaces wipe old digits
680 rem ---- a short note at pitch f ----
685 poke sd+4,16:poke sd+1,f:poke sd+4,17:return
690 for i=1 to 3:f=20+i*10:gosub 680:for w=1 to 120:next:next:return:rem tune
700 rem ---- found it ----
705 lo=n:hi=n:gosub 650:gosub 690:rem the line shrinks to one number
710 rd=rd+1:tt=tt+t:rem rounds and tries, for the average
720 y=12:gosub 640:print chr$(158);"yes! it was ";mid$(str$(n),2);left$(sp$,20)
725 print:print tab(2);chr$(5);"you needed";t;"tries."
730 print:print tab(2);"halving the range each time, nobody"
735 print tab(2);"needs more than";p;"for 1 to";mx
740 if t<=p then print:print tab(2);chr$(153);"well played!"
790 y=22:gosub 640:print chr$(152);"press a key for the menu";
795 get k$:if k$="" then 795
798 goto 200
870 rem ---- read a number: digits, del and return ----
872 n$="":print bk$;lf$;:rem our own cursor
874 get k$:if k$="" then 874
876 if k$=chr$(13) and n$<>"" then print " ":v=val(n$):return
878 if k$<>chr$(20) or n$="" then 882
880 n$=left$(n$,len(n$)-1):print " ";lf$;lf$;bk$;lf$;:goto 874
882 if k$<"0" or k$>"9" or len(n$)=md then 874:rem digits only
884 n$=n$+k$:print k$;bk$;lf$;:goto 874
900 rem ---- quit ----
910 poke sd+24,0:poke 53280,14:poke 53281,6:rem sound off, colours back
920 print chr$(147);chr$(154);"bye!":end
