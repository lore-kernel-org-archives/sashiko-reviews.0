Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715116;
	b=5pAxUenr4N22T/rJxtHt/0D0MtIVXTotChGnzeMNn/wTn455BGvKxF1XOk8tQuhQcOhI
	 NEejZnMSk7qXsEaccGGzSLCDJrEaBZVLj1yAiAyP7TTD+CNAFtOtExGMUmCCOdq4cVALm
	 L6/9fdOkNASPtLCKl5eoKh8BVZF0LBayxYqmWeVsrT0fj3DlEgjunKpwjxreE2VtsxIRy
	 G2sW4T6UIB1iB7pz8FCD8TpCzrW0/UgknFPjHPfb+25cwFRx8xm57/4dKTy9RMp12PfOf
	 Vdl41Mlc2/C0mXSXNHV15IaJ5BG/zjlb7HdklQ7ZoxxWcSbo++6bhn4wFsS5DZMTs0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
	b=JdaIXs0FVT940uBwL0pmP/wHegb/Aw8QAHn5xgJEGg6UmN6iAEvqZ90RHeG79bJQWXzc
	 IKTOUxzIfJVBUwy9jN4+WxhQBvV0Z2OSMHBsTr/fhb8Y29/zLNmHDxLh6+ZMe2o1txYee
	 +AxhXk67Wzs7pxp0Mnmm8mEyZmUjwCJm1KcawS5xhTGRfh+gaXRCek/tNjNtx6r0yOP85
	 2uVN8R7GRBVA3/Dy7I5v1SIIqHTbjZtxGKB+hDarQmG10RgWNB3EVAG5Kwhm83Jny8+2B
	 muLIuKFwFV6LILVariHMklTKY5E5iL+GcKlBMmmUBzDPX/Pn0X4NVia1pY8SyYBwiyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOuCDhzR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC02606A333
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC02606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOuCDhzR
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e4d1d96fdso13495261cf.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 23:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715115; cv=none;
        d=google.com; s=arc-20260327;
        b=iQUVNjrnL8wer9izb7D/nnLkNpFG4mgY0jh/vqv2dmnrW3FjESfOixg05qDTf6m23p
         AurO5NfT2z83SPOy2Se/TiN67UgMwb0hyvejJnoAkHUF0fyqH/HaITc7PjiJV7PG4y+h
         9AnwWKKF8BqAviZmKxFu7vQ2w9YV4j7gCjiOJaAF9QdUSju/foyP5jpkK+u2sXD7kDBV
         +41H9GuIIFxO5WlJWBig8uR44+AkR1xyiyjOku9S1tUU8rTacZVjLE5X/osJNdTstnIV
         +wTiO7sJdiyVxwO5pi1xDZdOQ98CAEX/oboMnO9OwLx0RdMIU0f0iDnUn0+ZyN494TLH
         Ncyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=ldJy6BdFH6lSXd4EgalO5Agk9ZN/jJPbqeXGGpZfxse90Zdsj2FC1+SqEU3Mzm7S67
         fBedO+KgMwUcemklizP2q9posNF33YVzJz8MgN4ae6Z1CpTClgm7CvxwkQv+TDF/hTpX
         RpXt8+v/JxyJ7sbMYubvW2WfPINVzzKc7BSAiq6rPzM55ByDPSoD2uPbFAYwC8J+1daZ
         XPCy24J0fv29AS3mtUxBJwvF1/6/ieP3Vd+DWGSz3v7NUR6LXK0qXo/GJ/7qipdCl3Bm
         c4TfmF0/rVi34qr+cDFSlnNPvTyu3Q3k699pIZ3BNlDN8vC3aIct9Fza1vzy1BH5B/+Q
         EL7w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715115; x=1797319915; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=lOuCDhzRtKo9dbc/lJh4aEjFGTp0SXJdr4OJkNn7u/f0FWJ93F9LwUiAt+VIj24Rda
         jOAUlkquELFJnIBHL97YIUB+p655Q/i6nfZZnSZH1B+tsuYpLv9IZj5vJBA0HlnT/q0i
         z6CPvi7w3XEHeNr9BphA3/M/8pm9aQ9hLJ6kz8Gx9kqKWYRsdCjMvHaA5+FC+zpBDdht
         WV7/s4SysNsmPw9gqWL4lERn/UGRZt+Zzg4gq61nfu0M3Jl7duu7pHi+J/tpzw+Yoe5B
         oFaPKVIccWWI/pbMDDNuVA1MPFqG0fcqJKikPrAuGNuCIF/K04klkiZoc317espCwtAj
         Ac+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715115; x=1797319915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=eeepaeglWgNSEpPZ+i0vblumzVJy4vMPB9A3+xUq2Tc/5UkjilfwMjI3+PeYjrxLNQ
         LHaWIV5kSuc+xu9OIT3hqMmkpX5s3esXfrHvfgu2oMsEnKaN2hw8LIJTZjWpZq7sCtMq
         X7qF3TH3JLrmVVGPuFvc5NDsVVhm7p18hBocjZgsniFPVAmF1NCC36y2rX/eP/yoRU/M
         40M/jx1tXF1n9CrcZjP+AjKClbgPJwzvo75m/uG+Wmchyy+t58grzCKbxkY7/wr3fo1g
         AOiFBCGoy7cQGkZkE/kt+AC/v3PPZwZ+gNYsxwpKzqZR069eyOuqqFLXZkp8yHSblems
         jakQ==
X-Gm-Message-State: APuU4Z+JM8VhW1dkaidB1C+9kUeGTJGxPMJlGrOqwW2uS6quKUbxIwUd
	GpNuE1Il9f4xeLhTR1qn6c6OU33UmdhSZhaxQb9bT/CR9r+kB5xe8+TIFWHMYpU8sJvC0PYWE3K
	Ra+UE6f58KwpZF8AwXx9VGB5pKBrNU5bxUfsc
X-Gm-Gg: AZFdTZdmTThXK/FYG4LvBjVbUV+gWHxaSQSW5QYNzHKW3T7p/ShMJInG+zTVeXPzuND
	2/MUim/JkmyLECWeAzdeMA+QYAnOPI//HC/YYwKgmKYb83hhX0mERJOlHcp+WnXwGlz61zViJaw
	qepypn6AKZ4sS2gOKmSrgv2cO5s9673KuBstLpm/p9auBCo+Ts1suyYjpJeJstPW2y4P3GOY6+X
	HYhBTNsni8jHmCimMTYgXXaLwv6FmcUsf6Eo0/NgoUPhWw4dXNmczOYTT/p78wMIzkkQvUoX979
	d7AeZgloRtXfFGw4vbH+xfpWL/SXlsvw1B8T7qInM6V20ctVxxUaW5q2TQp2Zo6iAB3vZo7hQAi
	NZyBwgwmtQ+OXmS5dO6vS+TYM6mHk5cAohzGkIIUYw+FAJKH4jfCVpsuxsZBm0DpWwC8g7qo=
X-Received: by 2002:a05:622a:248b:b0:55c:37c1:aef7 with SMTP id
 d75a77b69052e-55e38f9e864mr168737171cf.77.1796715115472; Mon, 07 Dec 2026
 23:31:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com> <sashiko-outbox-254969@kernel.org>
In-Reply-To: <sashiko-outbox-254969@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:31:43 +0000
X-Gm-Features: Aa3M54rqFUKm_B34PB4Y3prvWrkQOZK360Q6YrRFZacWTwvJ587GQIlWAY1w8nY
Message-ID: <CADT+UeDne0oqAd-bii-wzMXfHM5nomx5iZJ3LsnhDAqvq_YMog@mail.gmail.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
>   fallback


> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
>   annotation
> --
>
> commit 8dd3473645aa760659e5b9da2a1041879739a699
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds the r9a07g076-cgc-clma clock driver and wires up the
> RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> > clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> > the board doesn't provide it, a 0 Hz fixed clock is registered so the
> > mux still has all its parents.
>
> [Severity: Medium]
> Does the driver actually register a 0 Hz fallback clock when sciextclk is
> omitted?


SoC dtsi by default adds 0HZ fallback. see patch#7.

>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..5ca732b199037
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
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
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?

Clock binding defines this clock and is ABI, moreover 0HZ fallback
clock defined in
SoC dtsi.

> [ ... ]
>
> > +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {
>
> [Severity: Low]
> Should r9a07g076_cpg_mssr_info be marked __initconst?

Will add  __initconst

Cheers,
Biju
