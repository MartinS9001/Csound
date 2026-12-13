<Cabbage>     

form caption("Haze") size(520, 450), colour(0, 30, 56), pluginid("Haze02"), guirefresh(2), bundle("logo.png", "haze.snaps")


;rslider bounds(31, 22, 100, 100), channel("lfo1Vis"), identchannel("lfo1Vis_"), range(-500, 500, 0, 1, 1), colour(122, 139, 168, 200), trackercolour(122, 139, 168, 200), outlinecolour(122, 139, 168, 200), trackerinsideradius(0.9), activate(0), visible(0)  ;pitch LFO1 vis

rslider bounds(60, 122, 100, 100), channel("pitch"), range(-500, 500, 0, 1, 1), text("PITCH"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")

rslider bounds(160, 122, 100, 100), channel("reverb"), range(0.3, 0.95, 0.7, 1, 0.01), text("REVERB"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;reverb

rslider bounds(260, 122, 100, 100), channel("lfo1"), range(0.1, 25, 1, 1, 0.01), text("LFO1 FREQ"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;pitch lfo freq
rslider bounds(360, 122, 100, 100), channel("lfo1int"), range(5, 500, 50, 1, 5), text("LFO1 INT"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;pitch lfo inten


;rslider bounds(30, 122.5, 100, 100), channel("lfo2Vis"), identchannel("lfo2Vis_"), range(5, 16000, 16000, 1, 1), colour(122, 139, 168, 200), trackercolour(122, 139, 168, 200), outlinecolour(122, 139, 168, 200), trackerinsideradius(0.9), activate(0), visible(0)  ;pitch LFO1 vis ;lpf LFO2 vis

rslider bounds(60, 222, 100, 100), channel("lowpass"), range(200, 16000, 16000, 1, 1), text("LPF FREQ"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;lowpass
rslider bounds(160, 222, 100, 100), channel("res"), range(0.1, 0.8, 0.1, 1, 0.01), text("RES"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")
rslider bounds(260, 222, 100, 100), channel("lfo2"), range(0.1, 25, 1, 1, 0.01), text("LFO2 FREQ"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;lpf lfo
rslider bounds(360, 222, 100, 100), channel("lfo2int"), range(120, 1000, 120, 1, 1), text("LFO2 INT"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern") ;lpf lfo inte


;distortion controls
rslider bounds(162, 322, 100, 100), channel("drive"), range(2, 4, 3, 1, 0.01), text("DRIVE"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")

rslider bounds(262, 322, 100, 100), channel("mix"), range(0, 1, 0, 1, 0.01), text("MIX"), trackercolour(122, 139, 168, 250), outlinecolour(122, 139, 168, 250), textcolour(122, 139, 168, 250), trackerinsideradius(0.15), style("modern")

checkbox bounds(460, 205, 15, 15), channel("lfo1b"), colour:0(255, 255, 255, 255), colour:1(122, 139, 168, 250), style("modern")
checkbox bounds(460, 305, 15, 15), channel("lfo2b"), colour:0(255, 255, 255, 255), colour:1(122, 139, 168, 250), style("modern")

label bounds(472, 122, 70, 10), rotate(1.57, 0, 0), text("LFO1 ON/OFF"), fontcolour(122, 139, 168, 250) 
label bounds(472, 222, 70, 10), rotate(1.57, 0, 0), text("LFO2 ON/OFF"), fontcolour(122, 139, 168, 250) 


  
combobox bounds(420, 12, 90, 30), colour:0(0, 30, 56), colour:1(0, 30, 56), fontcolour:0(122, 139, 168, 250), fontcolour:1(122, 139, 168, 250), channel("preset"), populate("*.snaps") channeltype("string") value("1") 
filebutton bounds(324, 12, 90, 30), colour:0(0, 30, 56), colour:1(0, 30, 56), fontcolour:0(122, 139, 168, 250), fontcolour:1(122, 139, 168, 250), channel("but1"), text("Save", "Save"), mode("snapshot")
 
image bounds(10, 12, 103, 30) file("logo.png")



label bounds(198, 66, 119, 35) text("H A Z E"), fontcolour(122, 139, 168, 250)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d 
;-n -d -+rtmidi=NULL -M0 -m0d 
</CsOptions>
<CsInstruments>
; Initialize the global variables. 
ksmps = 256
nchnls = 2
0dbfs = 1

;seed 0 

instr 1
kGain chnget "mix"
kfblvl chnget "reverb"


;lfo setup
klfo1 chnget "lfo1"
klfo1B chnget "lfo1b"
klfo1Int chnget "lfo1int"

klfo2 chnget "lfo2"
klfo2B chnget "lfo2b"
klfo2Int chnget "lfo2int"

klfop lfo klfo1Int, klfo1, 0 ;pitch lfo
klfof lfo klfo2Int, klfo2, 0 ;filter lfo

kSmooth tonek klfo2B, 10 ;smoothing for filter lfo


kcf chnget "lowpass"
kres chnget "res"

;distortion parameters
kpreg chnget "drive"

kshift chnget "pitch"



a1 inch 1
a2 inch 2



fftin1		pvsanal	a1, 1024, 1024/4, 1024, 1; fft-analysis of file
fftin2		pvsanal	a2, 1024, 1024/4, 1024, 1; fft-analysis of file

if(klfo1B == 1) then

fshift1		pvshift  	fftin1, kshift+klfop, 50, 0; shift frequencies
fshift2		pvshift  	fftin2, kshift+klfop, 50, 0; shift frequencies

else

fshift1		pvshift  	fftin1, kshift, 50, 0; shift frequencies
fshift2		pvshift  	fftin2, kshift, 50, 0; shift frequencies
endif

ainr1	pvsynth	fshift1; resynthesize
ainr2	pvsynth	fshift2; resynthesize


ar1, ar2 reverbsc ainr1*(1-0.8*kfblvl), ainr2*(1-0.8*kfblvl), kfblvl, 12000, sr, 0.5, 1

af1     moogladder ar1, abs(kcf+klfof), kres
af2     moogladder ar2, abs(kcf+klfof), kres
af3     moogladder ar1, kcf, kres
af4     moogladder ar2, kcf, kres

aFleft ntrpol af3, af1, kSmooth
aFright ntrpol af4, af2, kSmooth




ao1     distort1 aFleft, kpreg, 1.0, 1.0, 1.0, 1
ao2     distort1 aFright, kpreg, 1.0, 1.0, 1.0, 1

aSignalL ntrpol a1, ao1, kGain
aSignalR ntrpol a2, ao2, kGain

//outs a1*(1.0-kGain)+ao1*kGain, a2*(1.0-kGain)+ao2*kGain
outs aSignalL, aSignalR

endin

</CsInstruments>
<CsScore>
;causes Csound to run for about 7000 years...
f0 z

;starts instrument 1 and runs it for a week
i1 0 [60*60*24*7] 
</CsScore>
</CsoundSynthesizer>
