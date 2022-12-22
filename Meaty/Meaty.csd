<Cabbage> 
form caption("Meaty") size(250, 300), guiMode("queue") pluginId("mea1"), colour(0, 0, 0)


rslider bounds(50, 68, 60, 60) channel("meatSat") range(1, 10, 0, 1, 0.5) text("Intensity") trackerColour(62, 135, 156, 255) outlineColour(255, 255, 255, 119)
rslider bounds(150, 68, 60, 60) channel("meatFreq") range(40, 600, 60, 1, 1) text("Frequency") trackerColour(62, 135, 156, 255) outlineColour(255, 255, 255, 119)
hslider bounds(50, 148, 150, 50) channel("meatBalance") range(0, 1, 0, 1, 0.01)  trackerColour(62, 135, 156, 255) text("Balance") outlineColour(255, 255, 255, 119)


label bounds(88, 28, 80, 16) channel("label10003") text("M E A T Y")

label bounds(42, 284, 186, 14) channel("label10004") text("created by Glitch Hackers")
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0 -m0d 
</CsOptions>
<CsInstruments>
; Initialize the global variables. 
ksmps = 32
nchnls = 2
0dbfs = 1


instr 1
kSat cabbageGetValue "meatSat"
kFreq cabbageGetValue "meatFreq"
kWet cabbageGetValue "meatBalance"

a1 inch 1
a2 inch 2

aF1 moogladder a1, kFreq, 0.7
aF2 moogladder a2, kFreq, 0.7

aS1 = tanh(aF1*kSat)
aS2 = tanh(aF2*kSat)

aHp1 buthp aS1, kFreq
aHp2 buthp aS2, kFreq



outs aHp1*kWet + a1*(1.0 - kWet), aHp2*kWet + a2*(1.0 - kWet)
endin

</CsInstruments>
<CsScore>
;causes Csound to run for about 7000 years...
f0 z
;starts instrument 1 and runs it for a week
i1 0 [60*60*24*7] 
</CsScore>
</CsoundSynthesizer>
