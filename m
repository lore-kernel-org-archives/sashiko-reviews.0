Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797791310;
	b=WiK7iQ9OKZp+7aapUoL+QwqevOPuichAtoiMESIagl5/67FdguKx2cOw50nxNnHVYZIA
	 xomSF9ekSjqSpvbh8sEXpMjOOWu27SjB7ELk78e3oYTsu+oc8QSAijGiKAliWXxprDzTj
	 fciCZlpRwFaYpxDkYt3s6aTsXCgWDRzMd2PkRlGcFXIsGTmJhzTICxKFbV+7vRWdv1mDc
	 8FBqdM6XOUFxH4U0sTsbPRYpk8uwdW3W5cPjjzo0DYha7XcmTE5A4h7wKKuF6g7b0m+Au
	 kI6LohUa6IIab/L2m6qBx+Oy9LhhmnwUvksWj5bfzbPd5nevK8OIFxB9B4XJ3kzr3Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E72aFq6ameROcFTL/Zm0Gg8ectnG4jxsJePCtwCCS9M=;
	b=J5gnvN2syOijpMsEA6kgfQSdq77PbZqBt9FGm4Y3HfLyYRpTisflSrf4JkYKRGu0uE8P
	 2QnP9Ads1wkfw3oop940xUvWPGcUQJGUuGxtuXUwfolqNJ3FW/byc9MCClKqTq0whhbV/
	 19wvokQJmCNnjG8Wlgsq/7W7AfvOxe/vH86g6wmWU95fkv7ammFdLOUAS06Rb/ozHpKR9
	 OPTPV9J/kl6VSCnAi2As+QrPCD+FDG2/WyahTKksr5lqp2gtNK65VcmChHcoV4h6vrrQM
	 hD6tF3E9jrVcgkJ3M6MmLpcM2bvze2Z2oh1+XNOPvGKl7KNwZjTQ92LXkLPaEXDjmtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIOy9LBm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22380606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 18:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22380606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIOy9LBm
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5606ff21b94so13119121cf.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 10:28:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797791309; cv=none;
        d=google.com; s=arc-20260327;
        b=S8xmh4w9a+Yxe8KhdcW2T9uA38AygXtNonLlDtFNUbAdyCmxjFjjdXLjz3+Jn+IpMK
         drTXB2RaFIQxbj/8MXE5OPoIX89VW5QJCh3QjPI0PvO99JMQa1/+fNkMBlJK5UYEu5J+
         XHOJeTJhCUKd7eo9+Q1nk9aPtvPPvWYpJvJCMMDi7UuSmKNPnFbV5kyyFgXHcjgDUQGE
         9Fu4wU1vGeeMtjSLex7VT5Y9rrs+Z85nOVTSoj/5ol/3a07xnYwVf/gxwr1Q9Ra9XRH1
         VupbNLwFiWmN6Y1A9YLg3W6Q6SGG3ScgmTHAOCNPaduFRDclraSME0IrWFVfZmMhgzxB
         +xfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E72aFq6ameROcFTL/Zm0Gg8ectnG4jxsJePCtwCCS9M=;
        fh=UuEIBvKRIq7mzKoTdrHfg8oBqEUwLmUXvEdzs9U2/e8=;
        b=IdMYMck//aINdOSs2JQuVkn+0naUiEZsza3JrIFk5dIU02ud6uKrRn3VOltiqm/MGo
         B8WaiED0ijauSStvCCYBvKfTIjV/yE9MYOOoIHUMN5CX2YnZbnIU3i53hnboiBh4MuvN
         ylfNgcKipILMnGnq6e0o/SnBTWN/fFfzF7cPzlTX0tJBiQJ7IxgMxbOsYFKcs26p1SKJ
         zvostCJAhob+dXxi2srlPTNwZDwbq6yczAd9DrvDbd0imArKj2bYR27/s4Gz0+6ykseg
         FG6ASXikZpR5JfdHtvoNllJa/GWrDxdJMuzytKIkPNH8TR51Y0tlPAoEeJX4ZAav/qLw
         FZ1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791309; x=1798396109; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E72aFq6ameROcFTL/Zm0Gg8ectnG4jxsJePCtwCCS9M=;
        b=pIOy9LBmgVRHabobATLVEewVe8kN439lYH3I87GZeq2lhOAKOWw9dZSaM7gV5E+PfQ
         yLXnbKlWvB6ZF7jZsDAM8ZWasKmIlpFHXVqQFN2JQ87vIaSQy3xPMAWCkoins+MxnzR/
         K5eZT7tNZ+BejUjpWDivK6pTwoa2lEhPNsIpK9kwv0m17q0n4AUrEjUrKJBEuH9XkEVR
         NSR+KNzRsgsdt9RhSdyCXf+JY/CYzUSGgiaVFsD8/JmKxUoJi8eZPIZBdyUWTXYbPtmb
         UyCm+Zw5ptD81Sib7K8duheGIWjlwRNI1lm+dc4zBfrMRu9pOiZBiocPLVx7wr7ocPZ2
         v9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791309; x=1798396109;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E72aFq6ameROcFTL/Zm0Gg8ectnG4jxsJePCtwCCS9M=;
        b=pwFPLbPP8fLP3mXLuUsCtKdketuB+6nNkLf/NL6yhYzWBbwhx5B6DOM7ybfp+n4JUd
         vd7zOU6Iq4PxA1wMnOT8hPO37qVYwyW5I18YhZ4BEb2q3onGuQATdD7LE0BLgMhcUnPv
         LFXxXNT3o/u82QFJ3Y/oniNlbSqqzWOdIT0iTkXXCRtAt0M5jRSYe179E8J9Nvglp9Hs
         HIqf4e/ynUPwBHHWbuM6MM7CrEe43hLVw9qKdiu8ihT6AMf2JUnuWfBITcD68ZQYS4D9
         qRsarStS54tfbjy/Z1VZPllc7EpiL8MmCI4kmwk6NfJB5R6+F1rHWKVIwW4rFLx3KAFF
         uE6Q==
X-Gm-Message-State: AB4q+uHcA7YsDnKeyQc6vSlcFg+rrPanEBIG3QhV5dr/0NDTsEPOpzX1
	CmAp++q4lWG2ivxV9s5brKWZu+RLSmBlzRcBW0xioG75yzz91vJwf6n5giCNzIyDKOD8rdmPEf9
	LJEhAv800eprmL5E9kTY/UmOdRPdR7trRAuA8hlBd1Q==
X-Gm-Gg: AZFdTZfSz6UDRBdBGPRxk5rOzkx40omaAYkRCqovwwcBDClvZbsJs3Tik8621JWMX0O
	zbOlHc5GWVOsuDxhkyFMO6JIhAPsX1/4GMin4vIijlkpHvqSTDYEheAl99KDGsI48R1Dayl2pz2
	w+EdrhDWRfIOAlShdqLQVU3WYrlXolHlfmon9v7sROu5Qhk5cjPY4CfGjU3sy+BnuQqkXUaKa0N
	Qgqr1Yt8u6u77rV9y92oULhB3GXHIijnfJE9pBTsakEeJtEowmbqFFi7KUm1KdgWyZk+LhHQPXQ
	N8pReb4oknAvbeIXyVHaFFBRlEbL3ygGt3qp1MRzmYQtMW5gaqtPs20VF/OtDYxPXmM5slYP9TZ
	d2TS3RTqG0P6QM/MNRqqxAS+OHRHcyvECQPht5MvM200RIfQpzffifcb9mAnbfYmBWzOkzo4L+i
	UC2oYmcx1/gSq5sTI=
X-Received: by 2002:a05:622a:5c19:b0:560:7d39:b0d6 with SMTP id
 d75a77b69052e-5607d39b183mr26980551cf.48.1797791309062; Sun, 20 Dec 2026
 10:28:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
 <20261220-t2n_bringup-v3-7-0c49efc7d5f2@bp.renesas.com> <sashiko-outbox-280615@kernel.org>
In-Reply-To: <sashiko-outbox-280615@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:28:18 +0000
X-Gm-Features: Aa3M54pxGCilslSlp9ShidA039Zw03r4eTu953-wiGz52ZpcwxXKS2ZuqwJ6sl4
Message-ID: <CADT+UeA3HOaCQpkgr5jGsu5nL136ySXtHk1O-4pA8e8AFvH4EQ@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:20=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> --
>
> commit e667ecc8375b352b8fc43b36934d5dd93ac6d081
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds clock and module reset support for the Renesas RZ/T2N
> (R9A07G076) SoC, reusing the RZ/T2H register layout and extending the
> shared module stop and reset register tables.
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..ec2d8a11404b0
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
> > +     DEF_INPUT("tck", CLK_TCK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?
>
> DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
> pub->clks[CLK_SCIEXTCLK], which is never used.  Instead, sel_sciasync[]
> passes the literal string "sciextclk" via legacy parent_names in
> rzt2h_mux_clk_register(), which only does a global clock name lookup.
>
> If a board DT supplies sciextclk from a provider whose global clock name
> is not literally "sciextclk" (for example an external clock synthesizer),
> parent 3 fails to bind to it, leaving .sci1async and pclksci1 orphaned
> at 0 Hz when selected.

This never happens as SoC dtsi has sciextclk device node. So it does not
depend on board DT as board DT only overrides it.

Cheers,
Biju
