<Cabbage>

form caption("Meat") size(400, 300), colour(0, 0, 0), pluginid("meat"), company("HypeAudio")

rslider bounds(50, 125, 100, 100), channel("sfreq"), range(20, 80, 50, 1, .01), text("SubFreq"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")
rslider bounds(150, 125, 100, 100), channel("drive"), range(0, 1, 0, 1, .01), text("SubDistortion"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")
rslider bounds(250, 125, 100, 100), channel("mix"), range(0, 1, 0, 1, .001), text("Mix"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")

image bounds(10, 12, 103, 30) file("logo.png")

label bounds(142, 68, 119, 35) text("M E A T"), fontcolour(122, 139, 168, 250)



</Cabbage>

<CsoundSynthesizer>
<CsOptions>
-n -d 
</CsOptions>
<CsInstruments>
; Initialize the global variables. 
ksmps = 64
nchnls = 2
0dbfs = 1

giTanh  ftgen   2,0,257,"tanh",-10,10,0 ; tanh function
gifn	ftgen	0,0, 257, 9, .5,1,270	

instr 1

kfreq chnget "sfreq"
kdist chnget "drive"
kGain chnget "mix"

a1 inch 1
a2 inch 2

kres1 rms a1
kres2 rms a2

asub1 oscil kres1, kfreq, 1
asub2 oscil kres2, kfreq, 1

adist1 distort asub1, kdist, gifn
adist2 distort asub2, kdist, gifn

ao1 moogladder adist1, 120, 0.1
ao2 moogladder adist2, 120, 0.1


outs a1*(1.0-kGain)+ao1*kGain, a2*(1.0-kGain)+ao2*kGain
endin

</CsInstruments>
<CsScore>
;causes Csound to run for about 7000 years...
f0 z
f 1 0 4096 10 5
;starts instrument 1 and runs it for a week
i1 0 [60*60*24*7] 
</CsScore>
</CsoundSynthesizer>
