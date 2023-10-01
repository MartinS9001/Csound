s.boot;


p =ProxySpace.push(s);\




//exciter signal definition

~sig = {WhiteNoise.ar([0.1, 0.1])}

~sig.stop

//cool room tones, very sinister

~sig2 = {BPF.ar([~sig, ~sig], 220, 0.05) + BPF.ar([~sig, ~sig], 440, 0.05)}

~sig2 = {BPF.ar([~sig, ~sig], 220, 0.01) + BPF.ar([~sig, ~sig], 440, 0.01) + BPF.ar([~sig, ~sig], 640, 0.01)}

~sig2 = {BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 0, 10, 220), 0.01) +
	BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 10, 10, 440), 0.01) +
	BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 20, 10, 640), 0.01)}


~sig2 = {BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 0, 10, 220), 0.01) +
	BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 10, 10, 440), 0.01) +
	BPF.ar([~sig, ~sig], SinOsc.kr(0.1, 20, 10, 640), 0.01) +
	BPF.ar([~sig, ~sig], 320, 2.0, 0.01, 0)
}




~sig2.play

~sig2.stop




//fire

WhiteNoise.ar(


~sig_hiss = {HPF.ar(WhiteNoise.ar([1, 1]), 1000) * LFNoise2.kr(1).squared.squared}

~sig_hiss.stop


~sig_crackle = {WhiteNoise.ar([1.0, 1.0]) * EnvGen.ar(Env.perc(0, 0.02, curve: 0), Dust.kr(1))}

~sig_crackle.play