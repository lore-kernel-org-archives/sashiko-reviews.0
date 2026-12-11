Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016646;
	b=APDEKs31OWz4/EXNugFHH/44ZBtVTzJn+b7yjgZ8AO7haCa60Kg1MKYy5TE+5Y1m8ivl
	 bVdlNf/TsHkESixpoNZ/Cm5LqJmTv90az3OvAnI9TE0/lIP2+gu44pnWe4IL6fq3SvzKN
	 P6yjSMpiCnRCDg4UpdkutYAsh5AzdSjILMi33V8cBINaZj8Mnecqvu5efr9BvN2PKOUFZ
	 TjESRsgIWFpSso6eMQa3/i6+17AIKd7bgAXXkawjnRJi44ZBhiJ39RHItiaGVfUfLlqtN
	 I3HVED0pZEW1H0BSbBP6449vCcaljNtgHZAkRDoNwmOdDTGCdnNcEqWij5wrdlkKZSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
	b=cHWxalMpcPBLr5MzI9ON91w9abzM/ZbiZdyefdpvYve1DHqbUD84yNyt6sWGeDgyGZeg
	 6/XluvVm3pNXY1yRvmZpraEpKkZVcixFR3lx2821dpAuPKBXySqC2imjrjeK3kK3FDbGT
	 MqEvBUL70LerSSNVZklvUUFs0I65AaBPtNa5oHR3ahv1Xz9+9q4Rer1iRtx7hVrk+E0Ku
	 vXLOOElcrmvd3q8gbdhM28GJHf00xtBZBe7KekdNKrtkuCuY3prEwfrRuSW+TwzW2XXfo
	 eAPOdlUtpDeV/mIlCIlsRLJS/fV0HT90GhbEmjNWb+iKBBozXLhVQ6LYOebtDdbhNPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c7h+KK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF835606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 19:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF835606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c7h+KK2
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7cf5badbso151716585a.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797016645; cv=none;
        d=google.com; s=arc-20260327;
        b=fKlYVJ+V4JdylfIGq5fRYExQ3FU9D4rw26DLX0s6kZp7RSC1WXv+vwOhxzOTeT7KLq
         KtMxCM8l1weDHCRic0QLrdVDFpPd+W4LTvoC+SBdCa0Ggsaadx/S5KR0w3wjCqVEtFkD
         LA4vIGMVx5uFe7DZXGe46ShGvj8buY8zM2KQo6A0qKi5qWQ0AxKRzt1xX3ssTTK3bAd8
         9+IFIDtY9D+T9u258wELN4fE3KdxdHOyQtMl4MAhVfRk4Gtu0WwhVRwm80qj85dSpjn+
         POjvhTeSAjch4xy1yx5C50dTyFx5TvSj/342Q1ZRVLsR3PvL40UK3MN6BsM1fauODLB7
         lcWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=jLkeHzYyaQy+jxV5YzQvIENZQBfbPRt6lkSVVVBSHmpl5mfBg7dmmSD6RPBx95GJu5
         NqyeqWP3I0Lshaf7In9zJdCSeGJdHspjqED8xDlac3baOV0oWF/cyU7DgXIebYhBVATe
         hqa7PGajH+785D+WWg5S1CGgii+3CUpI/Hxyu5eJxRQrvxTzv76euOfi1ZY37/JicCTu
         uoCGLulXY4YP6UlNLcDv70QXqf6tQ6zZoGL5wdbGzU7U4PfSF4RrYpNB29di5WohbbVK
         Cf5NcqSkNLPQmwOfejVLRD+/d3a+3VsPIn+N19f5ldxrToMYaegVHtH5KB/8EaNASfdW
         jwrg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016645; x=1797621445; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        b=0c7h+KK2PIjxtTF/L8a/ec4CxNnAGjl5R8iE+7hiwwSAfyyqtQEAXageAucClaS3Wg
         sYubtdEDU+xigya6WyoAHhx3seuxt/6AJNoWL3GR2pZjJdF69dVSj66JEe+NBTrLs+Fq
         uz/6hV/68vv1okSywfihV4Sqn+YyrPv0isSx+1iMLXaGRTEO41aeXNSa9LTpwcG+bKzP
         7pDAcTLsirP0tb0hGzonm/Zsg+YVr36nXFpP37urCRshoGR/pfyqMMm/lKvWi/mkT/mn
         TkR527aq0KOa0kmAeO2xkKicLEvwvcV/bg2qvG0KI03mcQaZ8r1Cc7rjIqLa7DTILSoH
         2khg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016645; x=1797621445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        b=R3PuFb0JQ1WImKjgd5egAiXMFBp5gyFhfHpcw+QKg0/rwhyv4Vj2ggvL4bUMY52oSR
         rVCFe1KBcNyD4QxNCpF8gVdUEs0YpNqWPxY+POEb1o8F7ERTLBTloUxwcam/BKxB1uNW
         v3xhu9U/qQXBk299JVxLnCN7tX6oUDqrlxMYXcy1wHtB0Ttp3nlL/aE3rVFTP8MUaJHd
         2c1LBMMo6bfh9mD71OOfPM4lx2RX2D3qZdKlnOlmuI8DLzHQMVFy6WzJ7nM2jFHHM69O
         u3JWg9lzNoCXHQrq/z9vY9KSI01nYts2zdG7IQ5kH2NHF83CbsDkQVVb8TMGPZB4Zb2K
         A9nA==
X-Gm-Message-State: APuU4Z+7oZ3J6z4AoMkIJK9F+D09rWm926WC28wIJxOh6UabomgN0ciu
	+k+z8pCI6Z0zpAQnocvVcO+DPzL9Y/rKPJOQJE3G1XeoSd9GyRvZdDnEu+K+RISyqmJJI6VzaLO
	QSFIVyTcbrYzNwHyl/Tp8fYDGj/zplYZcKQbuVPE=
X-Gm-Gg: AZFdTZcwj+h0s9piVyYTF+IeyGpiArx8RHzOyITCv5ZAhOU67Hy262sd9EDL1mTjmjI
	CuZ7nU9X3ktRvqYtKtZGTl8Hig02W05zg8FPwwugA+iE6L1rWFMbI7Xp4IQGg/gpaIgpUk/KP88
	/wTSJn1dGGgiNt2oxDF2nb9BFWAsiccKUyGrakTAT7SzmVFfywrf20DQdy5x6EOayVqq5feBA9J
	E16AxBY27I3hjB5bQwx6j311ErRJXEmynwkyBtQzZlPkHBjjQHiJLbrX+H78n3HMFoBm9W+/oIs
	UfmmjN8AvG6n8QghVsSs8uDfXURVpPJ9jyvfRd+Uwsuuft7yVPJgQRs0Styj/NXwJEbhMFICpaq
	tAPgvKXtfeuMIW33TQaI+avuJp0sd1R4nQa8iS3eFTDC6OVfl3dXQMWbyR6TWY3BBj1CcPp3u9p
	+K9AcYpr5tfA7CtFnpIsqCiQV5mIOhjJFCzH7p+56rjO6buz5HJZdLtqGActYIguANVTwhcWDs1
	WL8fmlsMpmPLl6lmlifmU7I2MehDNWAogO0Z1u5hVQ5voEIc1qiwpRCYv/hPBVWOLBvrRx9B5ik
	Pj8TXlilvOamjOCO01j0JxNuuwbxFIF6KethM24=
X-Received: by 2002:a05:620a:31a8:b0:93f:4a02:ed99 with SMTP id
 af79cd13be357-94af85e0ed7mr32628785a.20.1797016644567; Fri, 11 Dec 2026
 11:17:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
 <20261211-rpi5-wifi-bt-address-v1-2-63c92e781bb8@gmail.com> <sashiko-outbox-264285@kernel.org>
In-Reply-To: <sashiko-outbox-264285@kernel.org>
From: Will Martindale <wmartindale@gmail.com>
Date: Fri, 11 Dec 2026 11:17:12 -0800
X-Gm-Features: Aa3M54rs_L1aFJOysuiIZy0mQYQ-AOq16eSEGfX9y0hXf0MrSboisbVI-Fs04ZI
Message-ID: <CAEgUAZxb_=ApVcDM_ouUJ=3gPA-4BjV4DaX4RBFrm_o1mH9K0Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth
 alias and local-bd-address
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I had not tested bluetooth0, so I did that now. The bootloader does not
use it.

Same board and setup as in the cover letter, but with bootloader
2026-12-02. Two boots, each with a variant of the v7.3.6 DTB with both
patches (the one tested in the cover letter):

A. The alias renamed from bluetooth to bluetooth0, nothing else
   changed: local-bd-address is left all-zero.

B. Three all-zero local-bd-address properties instead of one, each
   reachable in one way only:

     1. the bluetooth node itself, with no alias pointing at it
     2. a dummy node that a bluetooth0 alias points at
     3. a dummy node that a bluetooth alias points at

   Only 3 is filled in (the Ethernet address + 2, least significant
   byte first).

In both boots local-mac-address behind wifi0 was filled in as before.

So this bootloader does not find the node by itself (A, B1), ignores
bluetooth0 (A, B2), and follows the unnumbered bluetooth alias (B3).

Nothing in the kernel looks this alias up, and of_alias_scan() skips an
alias without a trailing number.

For what it is worth, bcm2711-rpi.dtsi already has unnumbered aliases
(emmc2bus, blconfig), and the comment on the blconfig node says the
Pi 4's co-processor updates that node.

dtbs_check is clean with both patches on next-20261210, as in the cover
letter.

Thanks,


On Fri, Dec 11, 2026 at 10:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: broadcom: custom unnumbered bluetooth alias violates
>   DTS policy
> --
>
> commit a1e9a9ef159bb4dea68fe607fa39204e916e743d
> Author: Will Martindale <wmartindale@gmail.com>
>
> arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth alias and local-bd-ad=
dress
>
> This commit adds a bluetooth alias and an all-zero local-bd-address
> property to the Raspberry Pi 5 device tree so the bootloader can populate
> the board's Bluetooth address.
>
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de=
/ [1]
>
> > diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/a=
rch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > index 14cbdaa89fcd7..462dc0b124659 100644
> > --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > @@ -11,6 +11,7 @@ / {
> >       model =3D "Raspberry Pi 5";
> >
> >       aliases {
> > +             bluetooth =3D &bluetooth;
> >               serial10 =3D &uart10;
> >               wifi0 =3D &wifi;
> >       };
>
> [Severity: Low]
> Does adding an unnumbered bluetooth alias conflict with Devicetree alias
> policy?
>
> Documentation/devicetree/bindings/writing-bindings.rst disallows custom
> aliases outside subsystem-generic ones used by subsystem-level code, and
> nothing under drivers/ or net/ looks up a bluetooth alias via
> of_alias_get_id().
>
> The other boards under arch/ that expose a Bluetooth alias for bootloader
> fixups use the numbered form bluetooth0, making this the only unnumbered
> bluetooth alias in arch/.
>
> Since the Raspberry Pi bootloader requires the unnumbered name, this need=
s
> Devicetree maintainer acknowledgment as a bootloader ABI exception and
> confirmation that dtbs_check passes cleanly.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rpi5-wif=
i-bt-address-v1-0-63c92e781bb8@gmail.com?part=3D2



--=20
-Will
