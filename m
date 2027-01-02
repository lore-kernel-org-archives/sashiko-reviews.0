Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857753;
	b=bha6M+R5k6BiJ/XqTXx99cUB38m59W+G9yB+ts5MBRyxQUqQAs/uhNMpWeI5bhvf974y
	 Eu0kV+fpb+6oPh+MNcXvb6YKmDnpaWEvUCx34e9FtNoPuVMzgwpn5SYpxFwT4MFIm0c3V
	 OIA0cSYM/oO23GikCYFjwe4TKNCMiIaD2C2lQBm20qB/nyJ+jUjBt793CW8kGdFrNqoMb
	 xHZW9EXL/iPReSE8ciFi1vz1Qjbjf9VcclCsiNm/pXxFmHQAWdxxR4OEDxNbJK54BrwwU
	 d1gAPxfSqvjb2zyMietKwkEAbuHfVJQCnuOdw5u8cXuiXqcU/EwwVKOsE3nz8/1+gog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
	b=tPp8tgeZnD5ihITm0kN/ri2M+/T9ZFZMq/XFQ9lifb2qeOYIPaadGne52ZG1kRP/tI8q
	 EILnwnLHXFR4spzHfOXFFFotnweekqsviasNWRD4P6HipAK7SNK8W0qm96S/z0nKm44C7
	 4T2tFwX+XCGC1iE0kdOyTji+Arp/LjpOc+cLtnMCyLm1O/az0eH/HdCg33CD27s3bMmCf
	 VFj3vdjjPoGS762iiWcI3V6J68WlCrcRxxxhbRKLVFZ7YdzHPEdMRbamodS9I/hbtqdmF
	 AIPs5PVdaeUj8ODKhcOQ0TG/18ejkvK3y6IfZJdueV9l2pri6W1LM8u9OuAfA+v+VhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dk1thLtt;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF9D606A684
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 02:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF9D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dk1thLtt
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92651848f35so60250666d6.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 18:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798857752; x=1799462552; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=Dk1thLttR+ZR5GtxSk5XA6wnrGGIfUQ+krZJTILlEDfO3q832TLdtiqE3NhnoS1A8q
         CzvggAGDI1n8X4VlxijzPbe/GVP6o7ATNXElNGVedSjtUfg3+79d8DaLzbLH70RA4KnX
         3vD96XBbhC98ibBHZrwnK4GBQ0OTb4uDiL63wBoh2HtbNTR84HFXMdpwaXI1gcemPdkh
         ZvrCvdSQgaCiIHgMkOAMchi1FvMR4PB/IcUf+dR0+T4LbGNoYDTu6tHzyGOfWT/Li+sa
         ZiKD734lyl36DDFsFnRcWXc8hfWl0IMmCmcxqpInvVfGecXteUPrfiz7w2Nyhs5BJcR8
         O0bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798857752; x=1799462552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=wBccTnjb3xirzsWYAUUqpFe/abKYvi8DQLSjAuieQCWvGe09X2c/C8Om1nzwdE0Mks
         4MqbS4arF7XYHRRmkaKGmBzUY2yP2vh8O4xI6LNqGNyc5V4ZV3df4JupIZFfr1ifTYy3
         l/tp8HwX/n4mZ2jwUw/FF/YFIc/vTBOcUIhnVGITcs8R6DFlylnB5WqEVi2MEF0ItLQt
         rtKkg8VDLR/wCPpFqDXHuJvW5pPr6rcVPTq26p3bRkeDz913UXkcii4scpnian9mbyXw
         b52jS6Uw4YRSzof/oa1W/++qWiP5dyATMmMgSaRtFyOzt5KPwPBIEKAVPtTSXKyR0tVN
         rIlA==
X-Gm-Message-State: AB4q+uEl5uwcM3A0sbGWNsTGxyNAeHFxHSefmS0U1Zd26ozSiQtimO+J
	f0Itt8DDtKRbtAH458iFqrDKk+/HLgppUmnbE/JWUddp4u2AHZ+V3nttm0jwyrg3V78=
X-Gm-Gg: AZFdTZf9ci2Dco2Miyrl5Yc2CcjY/Y6anebxxV7s0ACYmmwRuHJVGkdLEDdW5CSAGp3
	TMR8SllVO7Kfhhz936T9G/SGg7/0uknU+mJTlVoo+Ql2//5qMOBTeKP93kVrGdp4cXP4bT4cM75
	081hsjriaC9cmf91/VpXY+clVnl4cRkWtavrRmRpwuKcSFb7nX0ciEpPXw+SrtOteW9Xaxq63kV
	7R63jKLbXctauNDf2yVADhqgW4+3UMek7wZU4K0xX16uxLigwb4P0mK3INlqIYxhh2UZetDBHNn
	JY2FCEYQi1SOwbx7TF+JqxFRZiHZMmIMMmL41bqcGiM+j5U5MbSMYInE961m/0bWrdcsQnl0Un7
	07ipGAl+SP2rWkrojY3C4AwjDEOoLLoq1NqypflINzSk+cwqYNAfZnPva1MH3tBuZBBKRtkjEY4
	lGG8jq3r/iSkP7JZgDAeZMAM7lBMqocjZPMm8OY6kp4GcMKU+RdEGH+J2TH+XUaUGVN/3tn5+oe
	iWtdroisCUYzbnBvSQdEmVvwed+3auR/mMYdL8oHB7stXCXhCwf0lvIqqifYZTDEiDFO+Gy9UoK
	nSdBjQpLMmD1fRdINAL89FGo/g0XLbLeXn3xlXL6TA==
X-Received: by 2002:a05:6214:440d:b0:924:8508:be86 with SMTP id 6a1803df08f44-9249fc2d445mr564789576d6.6.1798857752271;
        Fri, 01 Jan 2027 18:42:32 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm340847196d6.42.2027.01.01.18.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:42:31 -0800 (PST)
Message-ID: <6b386417.1800fd7e.2efff7.7dff@mx.google.com>
Date: Fri, 01 Jan 2027 21:42:20 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a global timer
In-Reply-To: <sashiko-outbox-295133@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com> <sashiko-outbox-295133@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this [usecs, usecs + 1] period-time window reject previously working
> configurations on 32-bit kernels?

Yes. I ran your example on i386 kernels under KVM, 65536 frames at exactly
44100 Hz:

  timer resolution   unpatched   this series   with the 64-bit change
  1486057984 ns      works       -EINVAL       -EINVAL
  1486077097 ns      xruns       xruns         works

The cause is the rounding in snd_pcm_timer_resolution_change() that you
found in patch 1. The last column has the patch for it that I announced
there, which calculates the period time in 64 bits. The exact value then
works, and v2 will have that patch in front of this one.

I have to correct my answer on patch 1, though. I wrote that the case of a
program passing the low 32-bit value is gone with 64-bit arithmetic. It is
not: such a program works today and stops working, as the first row shows.
That also goes for common periods, such as 512 frames at 44100 Hz, where
it gets xruns. I don't know of a program that does this, and the value it
would have to pass is a rounding error, so I would still fix the
arithmetic.

Takashi, Jaroslav, if you would rather not change that value on 32-bit,
snd-aloop could accept a small difference instead. I will wait for your
comments before I send v2.

Chase
