Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775520;
	b=xFw1XFGd0oB25gsq6RpOZwAMbuqNhO0uaY/mXV5ON9hasR/ziT0zTXvjPWp5zvJFNedb
	 1Ob+pXpUmwmXXiI1TtYw+lXldHLvqBt3+xm+EKJlT6ys3pe1nWYZKMlz87ZoBea9KhGNm
	 +LgX+d5+mXJvdEnSgjCZ35fUwj7x0yUzZdrB4h5i04S44V/ZApxkRDbCBhSbkRJwLIGmD
	 2mBwABNAOd55jHBlBBsGLA7AYohJnO2rHcValoV1S1GSGKG/burhkHRZ5uqoCFhZwryci
	 AxhWHn8IPFnMidRZCTmNK8FEFY/jSHeZHhcNuwjaU4Gp8WkqrLMEiLUNgKFmdcH6ccw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
	b=SeFjmEinKUjE0YC5m/i/JGxv/lCtZIvp8+S9eGZi9simtmzMh9THaZwoCvKwTTWQisvn
	 kbql7Im2V+7KWME1VUtGLuvoIpCiEE7AJA+bRqqVuZmZfhIvvmg0/CJr0MI2shYWu9NYA
	 ShZBXMltls6q2bTkwIDvUQJIORyKU52JfCsX+VhkP2UwH8NRjleSudSXgAwvi0AvFDJew
	 GDAoh8So47ng5QsVO3DnpNAqsnRNTuwQPyeEKaq1iNnrE787UKUlaIBxQJGUUgWZXW6OB
	 VGvpVstVEmV1ZRugZ8ULWpbxFsJYdwaO+uPEfJWZFll1CSoB/FedfH7kBfUe+fVKXaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1mstWTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D352606A332
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D352606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1mstWTO
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55ece5e9717so27413041cf.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 06:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775519; cv=none;
        d=google.com; s=arc-20260327;
        b=l9w/h/zaAIK9U3Ty0QNUTI2wiPwkJBYVHDCnrwjq0/5SUvIxX53wjYN+KCuE5/cYh6
         ZN1voTyEVgc99diNemgU7mdhDxyCGIgVNcVrvip4lL6wQW+EpaWE2BiDfNskdcvxzSPL
         LtkoCsHBU4h/e1GPzMDsUmrOnivsQK15r8xYOWDQuooEiqXxIdgxf8R/E8r1MmaEAZ1n
         6xsnXUiTtw15rhoCzLulin+k17avuCkI3cdAOyYrWttqdfR2ODypiywRxl02g0gSci3S
         7/34XVKcbzfj0UbGn5QfebpmJR78yi/5WgjHfUZPv5EHmUH4qk2tS0wcsxXi31DdBMxB
         dEsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=VBemRaMGo0g8YCu86E97aU0kOSXC0poPYzQM+0FlNBf6q7mnXMKhVyAQyJTyOMNMRf
         czzFt9qmnro7ZFCXDJZd3Rz5fHxJ0lKo4wZebD3vtKtp3AJr+yj1V/JfRcFgfkL9E0qG
         Ta5sYmMBgjBgNiBuXcW/Y3yZxRA06qG0u/bDblC6HPpk2aDvlghoMynOv+rUngMvbg4g
         tkc9PyAIZbz6wSXmYnJ4Kip9Ei2es3NcCJxGTXkJl0RD3IeRrr6/GFiF7WeSnaHASrVV
         eDbuCJFDED0hA0wqfFNQOs7CasASSv4ZGEdf7ODrmS4/gzmFY5TIbwPOWO6c5r7n7ASX
         GcXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775519; x=1798380319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=m1mstWTOj56rlflgjos/8UgLkVLWFLu/rFzXmieGNfsRcEScTm2/VeHLjQpUrvxmbY
         57y0mSS+xRlShLBZR4k1aDSfBFi1M+RNU+GlGTxAXw/oTbkr9lsztjU0iCommOIvJ+QC
         rg13NhjBZ1GDQ0l0+LaWA/jdUtoeT4LJSwG/Ba8xlzy/ojbaYNQzSF7GOD5NcdYPcZaR
         AfSKjTiBwoV0n8WAKGMoHuSMdKzWlSr/w1X5ZeZgMVtcjcD61BiSC4Fkl28niAjLbXRn
         cHWj6y8OCdBe4y8+Ina0+in7rOxSSNSFx54bT/snXBMkwA2MSK+whVcN71dqXBxwM+ih
         uXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775519; x=1798380319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=cacb+h1NYgXFjL1WOvBOUY1TMjQLvoWCJodMlpnw9gGyQLEfi/ZQKGCAkDb75Is2TT
         1snalT8lZE0wFeai7+NIrLLNHLRsYshPVLUoPF/hbXF0z9sevV1LJ9QGpqECS6pKA+oz
         aHqCcXm9LBrwZIWe1BKqkOCJ8WtZj0kw2Ae6AQGJIbR6XZvP9NifHW5DlUWo3BZ38i54
         cx+gavN1Z2wQb3N7ouZyX1B3rI5ddO/6VA7uqnefMNqDJqHSsT789Bosk4urUMXggEmN
         ck23qfMiU6navrRSb+4NtoP7eEPUEqBkYmZV1Wck046fQB38NR8u/5+uE3sUMnkCBiAI
         XT+g==
X-Gm-Message-State: AB4q+uG05lsfLUh+3r9NMR//2+H94x35uqjazEgNOXt4Uxb0tRpNmht5
	AS9lY2q/F4E8DsQGnq9scG0fOC2pBYxzZdQdGWsXNWcCcYVGywxJiiOtzGOSYlyI6v8yhvd98el
	WK6XamHDRkNFDfGzXgVK9Hl3feS7KfKJHK9SejO7epQ==
X-Gm-Gg: AZFdTZcNEGlG4jEX448hxsFyH+9nmMHAwbYhOtlBJCBO0B1b2bOWlga8/XOSDDhH8Fe
	sYiGC75XwPROEYz77EnwVQBIGPJahY5aHvCaatN7Gw0WB9CW3VHJ+YJCx++jCOAIcPL9nnohGdo
	3nlR+MNcJ5VxIoLhL3WRmw6lC0sJNU64bWxTSMriCtgpFzOAPaL+/WvOAsLwTA548c28kK9ZRHv
	eLO6P2chuoOM+nCIogyBqK+JZCe/9+kdFmhf/AyawNONFVMSU+xLsyMle03oXjpE1XpXroWgEUZ
	6locFn+1cLdiYnpW11eJfbhqfiSmqVMlBR0cdcATA252JgZGHjlA4Qj/OipdT6tgIUn3KzJxmHq
	9Mq4KBTUCQBb4w/B7OXwDIIkMCIB1YMYp3WNPBWv43GjLArmmnORfnV/uT3SB7fSepnBEVrsif1
	vYIm/KEKqvmoJB7nI=
X-Received: by 2002:a05:622a:4105:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56066a01addmr87287091cf.38.1797775519466; Sun, 20 Dec 2026
 06:05:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278631@kernel.org>
In-Reply-To: <sashiko-outbox-278631@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:05:08 +0000
X-Gm-Features: Aa3M54phBK4I13tuXFeoRPUxiKEzeLRYON8y4euEOC9PXQjdmCrRpv2cCDIuLmA
Message-ID: <CADT+UeCv4Han0AqkSqBbzQ-N+4PmvzDWZK5zOkjv5N=kuvzQAQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Medium] clk: renesas: cpg-mssr: unvalidated mrcr_for_rzt2h[] slots
>   alias SCKCR
> --
>
> commit 60b214c7b15de4b99d59fb55c0f869736ed0028c
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds clock and module reset support for the Renesas RZ/T2N
> (R9A07G076) SoC, reusing the RZ/T2H register layout and adding the extra
> MSTPCR and MRCTL registers to renesas-cpg-mssr.c.
>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..ec2d8a11404b0
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
> > @@ -0,0 +1,153 @@
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
> > +     DEF_INPUT("tck", CLK_TCK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does the .sci1async mux bypass DT clock-names resolution for sciextclk?
>
> DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
> pub->clks[CLK_SCIEXTCLK], but CLK_SCIEXTCLK is never used.  Instead,
> sel_sciasync[] hardcodes the literal string "sciextclk" and
> rzt2h_mux_clk_register() registers the mux with legacy parent_names via
> devm_clk_hw_register_mux(), which leaves parent_data and parent_hws NULL
> and falls back to global clk_core_lookup("sciextclk").
>
> If a board DT supplies sciextclk from a clock provider whose global CCF
> name is not literally "sciextclk", parent 3 fails to resolve and leaves
> .sci1async and pclksci1 orphaned at 0 Hz (or silently binds to a 0 Hz
> placeholder node).  Resolving the parent from pub->clks[CLK_SCIEXTCLK] or
> registering the mux with clk_parent_data (.fw_name =3D "sciextclk") would
> honor DT clock-names.
>
> [ ... ]
>
sciext_clk: sciextclk  is a fixed-clock  node in  r9a07g076*.dtsi .
Boards only override  clock-frequency .
So this is not an issue in practice.

Cheers,
Biju
