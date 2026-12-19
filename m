Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713623;
	b=gje+a3vPh2QpiWZdKC+13+WTxk2+G7tPtdGAI0jm2/GV+bNkm9iT0CgCXbJd+s53zJQH
	 bqdn4AdXXwSkySQZ08A58f1jJaeKFDSJnA57QWP8bn76A9pkSzy5pYTOa4N8fJm5rZPw/
	 sf+88+dYvDU5aEomzMF5yPxpR6u/6AWKacjQfoWROKtaXp9yo3JHq56Pp/u2m49BExqDp
	 HDvOr7trmr5SRgXKw8VZDSyHZuRX9ftzUMl3vOxMDayp2xIFLbaC4lAoWwd3ZK/E17Awe
	 PiB1L2OPmcbSZ02BMPlb+Ru26m5LwaQcU3m6VdUozBMJVjK3osfswCGjT1/eWOUFG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
	b=b4K8YOxtcp+51l0mHYwYGg59vyPvKZhp/ecrk/ITSAAGqsN3/Y2DnroD4YyDeUwBqthn
	 f6UF5MX3iB9/yAagFZWLohtkmoFjq5kgoWlZd65/LOrP2LufUHzsS4jXxOxXpRShtpYFg
	 Cnfv4G2voemPBSY2jFGCC6qJ/Gk+D/gQI24EIAQXqhny9z2CtPuQW2aDqVVWNYdjjICcw
	 M0Kqj8ZLyID+fd+jndPN75t/GKtNWzPE+pLr+vPnFMlMHo7vSrM6oQkr9LktSFjLkLq51
	 jEpyFDO8VnHRyX62Cu7gFqbRfrDkm9zGTayOiT/RTtKiC4MdNeOu9dYAdx53CxYKCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uM/R6F37";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55655606A333
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55655606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM/R6F37
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so103387f8f.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713622; x=1798318422; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=uM/R6F37lKfvke3LeNAevw87fX2yD7lXafL4eVRvHz26Fnyh7fRhYugK+P4B06AI6w
         4jiNE/jjnSh/pbIYfp8T8C6QEK/DYcuuqMlzu6EjdYSevkK1EQvITnHXvoqFXD4LQm7/
         c9hHq9a1ti3VPgIFjHNwzwKEDFv6S4xAJ/8lDpvJ8YIUgLzMIugCgiAff0sXGAMyAuOX
         jbUqCoHuviIEE93dhgdgL+6Mef/xyMu4i4HH7Z8bOmeAb3CkTL8IUwD0+H0C56uOlRuR
         9j9g5X+BT26GWdtS3C+xD4QC7ofnzTEG8z6ZtVLcL0oQOyuvwfpU/+fB3CkWm1VgKn4w
         JgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713622; x=1798318422;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=sqIgVlqggAauTFzp8NnKkIcEtjkP7MxjQIxk95d6A26Xtwkbd2Tz7voUwHc9EwlupK
         Ugvz6SHR6APBzOnA/oq1SDLJ9lV9+huxDsNUVfQA+RHuVDRlcFFRUA0UELishxV6jTp0
         LQREYtYo7LJAteG1O50JIqzdXH8or04vVij6yHc0OUjpTjJ+UCpbEW+0W1b7js+YH650
         5cdGNUzU3l2CyQonswDemVQxKQtRqBhsnWdidrTb8gDltn7QUTOQuQfGcAm+IoJRtech
         UVz281EBlbN5+KrdGJqYa0mvlPgnoPV8EYzajwUeYsF7QBE0oB8XcNO9q0hnBEUr4rX/
         Is5Q==
X-Gm-Message-State: AB4q+uFBQRvMMisSmYQ0T+Mjv7++D6V+XcEtWcTK9uWq7rcwpn06Iz7h
	oonAFRSE/SHgp7Afdj054GWCVxbN7tQ3yVLBVDgjSptJAvz5Bvi+CLbIcJMKEQ==
X-Gm-Gg: AZFdTZeILUR+1TnEQsmqqIirPWSc+g4RhYItV8zvmaCw2qYL19EsELmE7EbxL2QDTn1
	C4B6+ejgdkwFIMs+cKHn3s7rSSrOo6gL8b3e6XmHY0hdpkqbR50UMd65muw7jwtCO2GcaXRAJBq
	KeuMalaac125NHF5aWU6C+jlO0nleZZpNO6zkAyodupA8DTQsCrn+YztbkV7QeOmErF2kcppmzj
	mckttBKm660bHmJ8pOgjgSUxyBJ0LBQnchjp/vWXGjZy8mWmUT84ut6iwhH/a3epcPTYDJ0nULR
	Oeqa5EkTC4CR5cnsbigjdYX94XEusU3TdyxCwj7h5idkMepksE9rV5LdzKjH3V2FT31CWEYXre0
	Ewa9yRwrgraN5oTn2Gk6PMltlhKtyY63JlL5tjmesSmXj4TkZao/yxnFNCxpxNoLAuFOGniH9ya
	Yl6Wr4bOf6/uhlb0x2CKXAINC2ZCNyJyQt753B8cFqNUlK8OQAoG9O/RmvS1xZCTw7FuKae8sdB
	PivJdPH7rgUxBgTWm2kj7rOr05oTBoIeweOQtpdtP7Kk2tMVSIOf4DP/Z88eBagaJio/DyFdcqR
	4Kdb8Om7QVAVCRVTqLorBP3m8z9LCPVseS766nNTL8hgN6DU+UMe3UJg03FMVbWfkGCfTnBLFrW
	hlorAVI6S5/GyNLzj3ZWoo3vMUkEJOr4=
X-Received: by 2002:a05:6000:2484:b0:4ef:21d8:f250 with SMTP id ffacd0b85a97d-4ef21d8f456mr3550904f8f.2.1797713621609;
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm2890769f8f.44.2026.12.19.12.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Message-ID: <cbd48874d0c5d006fc29925174053f63fbfefbab.camel@gmail.com>
Subject: Re: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable
 audio
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:39 +0100
In-Reply-To: <sashiko-outbox-279823@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-6-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279823@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: allwinner: missing pin-switches in helperboard
> =C2=A0 sound node
> --
>=20
> commit 349ecac82c0cbeb7d945b40ae4bdb8c38b475409
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a133: helperboard: Enable audio
>=20
> This commit enables the A100 audio codec and sound card on the Baijie
> HelperBoard A133, wiring up the codec supplies, external speaker amplifie=
r,
> and audio routing.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts =
b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > index 694c0cacf9064..d93dcb408f4ca 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
>=20
> [ ... ]
>=20
> > @@ -127,6 +138,26 @@ &rgmii0_pins {
> > =C2=A0=09drive-strength =3D <30>;
> > =C2=A0};
> > =C2=A0
> > +&sound {
> > +=09simple-audio-card,name =3D "HelperBoard A133";
> > +=09simple-audio-card,aux-devs =3D <&speaker_amp>;
> > +=09simple-audio-card,widgets =3D "Headphone", "Headphone Jack",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Headset Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker", "Internal Speaker";
> > +=09simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headphone Jack", "HPOUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INL", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INR", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Microphone", "MBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC1", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headset Microphone", "HBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC2", "Headset Microphone";
> > +=09status =3D "okay";
> > +};
>=20
> [Severity: Medium]
> Should this node declare simple-audio-card,pin-switches so userspace can
> independently disable or power down the headphone and speaker paths?
>=20
> In sun50i-a100-codec.c, Headphone Amp and Line Out Amp are unconditional
> DAPM output drivers with no codec-level DAPM switches, and
> simple-audio-amplifier controls the PB7 enable GPIO solely through DAPM
> power state.
>=20
> Without simple-audio-card,pin-switches, every playback stream powers on
> both outputs at once and plays simultaneously through headphones and the
> internal speaker, with no ALSA control to mute or power down either path
> independently.
>=20
> Capture likewise enables both MBIAS and HBIAS with no switch to gate an
> unused microphone.=C2=A0 Listing "Headphone Jack" and "Internal Speaker" =
(and
> the microphone widgets) in simple-audio-card,pin-switches would let
> userspace select and power-gate each path.

That's interesting! I'll look into implementing them!

--=20
Alexander Sverdlin.
