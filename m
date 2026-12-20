Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783355;
	b=G1jWE68+YY2Dq5LC6oHES3XxLT2HVkad5toxi1BiJiBmBQTvtA/jeoe+KZR4SIVutdUC
	 83DYAqDzDR/Gev9p9BTtrxNDUMfLp7mWtpzksVtzDgkanLDd98jEyTGKbpcuHlDDShqqt
	 /WB273Bs0uxhP+yioQhB8AWcvUnhcTMCz3BW4zkUx0eHg4W3tdCxoXpvTbfuw6S8iiWkK
	 pl4QNInQML0NmQmpafYpB6PZru7MEfSLmBMV1bNJYgZ5z1ayWbKFouAvA6GxdohKq/cWg
	 aOVRyMnXi6MT3ka4Cz68wHHs8So9mJ7oSrNkTwXymur6kxHcm2TTw2U/BpRIPdEPjjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
	b=wY1vEM0ID4QV4q74hdMiNQCXwJPC1GcQqBv5INi0E1sJHbQPPAjdGqb4SikDt/2khWZY
	 HYHd8JmqfmT0BlGq8049ALzi5E4rtqGVMoC0NTQCD+pxnOH7j25T9NL+AFKSWoEL+k6WZ
	 ZExdVsymcaW9RhHG3d7iI7cELBMl+9b5bZ1D3y9x2xFQuf4gqLlDtqytyZeeC1TeQTRjp
	 LIgnJG9b8pVjUiR7z+CUrvqh16Y06oqpX2sFIqG/y3yohPUEDmO532XKqPm3qcyIqokW2
	 2/fGuY9H4NDrMzBm5hwkVQgddtYM4de16P42rUbHVaaqFrBoS/VNrzrqbdIbHWmUlrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Goc33mrc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEE1606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEE1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Goc33mrc
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56031b4d70eso29272991cf.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 08:15:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783354; cv=none;
        d=google.com; s=arc-20260327;
        b=VX8v0J4QVf3PKnwFajBrsp682M05ux5jtW4yKJU/8XHdinXoR1d5p2WE0MijVdHfA6
         Flsf1stp/VZJ8kW1/YwqiABccgJyD8ekEgzNsPah8WmclcKfctWNpbee5DJDLCoTSyR/
         udW1LwopM9ySp7gtn54uPQg3Bi4YVz6mWKvHZXupgXYodexp/JwCTrW75Vy42d8ArZbA
         ZqxNS4zrmJdzyRsRuC90sjHsNiWXckO0M2pwg5sCIG2ONRptcMMkk5keOjVOg0/WrMJS
         2Gtfqefek6/i5ZvVKHwdXNgXbRAAlhHee0q7Zh0Ratc9nUkPynGLX57NZTjCty8plZHE
         pItA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=UDamA4u/E6YvDDeRD/MZBeT9PsROz5XMj5lCCN47DDT4OTmN2jyX2DgehGrDrwZ0XR
         +DvVYaJeuqP87c924ChdwnwfpWGU/YYkA1ch+gQc6W+mTFa/ZR7GqMZc1V6ih+HsnLyo
         rth3wqUAuM9oJk3ocDzp0zZh4qsBEFJ3TsA06Z66p4u0F42BWfp33UH53/tHtUxeULPG
         Ffp7tiGgNLHsjD3azIN6Zgk8etXssB8d7DXSxicEInjIiO17jEM05xIe8lstQleweeQB
         bc7iVqpWe1fviB5hNaXifp8eGFP0XS39OkLvgCN6FHLoqnHXVufBGWiE3jJbpCM9UCcv
         M3hQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783354; x=1798388154; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=Goc33mrce62b38LWmt/gFrcQg1bPzyAti2CLy5NiDFqiVUQsw+NMbN4xH1KTQNnjAA
         VHb0WoYgl6yutI6PMn87lH+gmvx8x7I2JBRYWV+XJluB8gAGxXuaq5bQBfLwX5AKtnf5
         OEAxE/DCsRpVB0cMHMFOTkxpVaZLuJNgV0ou9DZE+7qLnPQxpdstD1OXfzdhmaapbWmq
         iwP7nIe6Vq1n3qPshUEKZmAMaljj3SptzOCTEDQm3IfegPpguP3IE6MGShheGUZQGVA0
         06efIBBT08nOLcM6K57mnZibufJMfZ8EK26I9dZrfuUfGh99X4cQdt/wguKgfAZ+c1Qx
         zMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783354; x=1798388154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=dtuaZp3S+fu9ccbWRfAYKx6DNbDFejXljTiD4qHy43CTnwGbAXVspqCEbN9FJqiB87
         JdXoYnZNic4sSIa7rUAUch0tAT/eubsMHo8bRvkgdurYjFfBxaNAJ9LT7Q2wnmZ/hmZO
         ObeW/ZwVf05lPdH4/osBibtxE2YUorl5hFXxcu/U3Sw6js7JwhdVzzAfdGpE88YaoAef
         Rx/IEpGGNb5IJT9r37Bf+CJZzcmuXsDexGHU4lLWM/U1bTRcxJ/xTz5+MkVpQFQHIoFd
         BlArDCFfTljMWzsamQ8wNqtXWuT+nZ37uGsmd7LUVcSAe6x7SMAHXLH2VV2/+Y6+ihtW
         NQUw==
X-Gm-Message-State: AB4q+uEDX4JwVA2D3zmBOkVDPSP+HK4KOSYMi4Xyh+dJWfsPcsf4MyaT
	986pQ/gdvjmbULqZ+Rxj4emVGAO8GGej6gOw6t27JZ8CQtHGh0funaKOF58jK7zsQeYv4RnCiPz
	Goc7MAIT/WL15V08CjVSotj8b4X1swS2mA2CPke1RfA==
X-Gm-Gg: AZFdTZfVL72zLXH13Sl0WGgT+HlO/mcyVfj33PBimf6kpLBsr47o2rreynlUEAbSjdj
	RQtMuE1Tz/APPbWedCYyHkGgpycy0w/Di4zOu6fFWM5UGSlTu1KDvQPLdEQhTvguL0eDVi3ZjF9
	ExOidRT8Eqm7Vt65aAqmG5c0DdJkUWnqwuO+UMTX4vFlEtZtz+3+BJTK2fa2RNV8jSFp6VosRdf
	9AlLSxIry3BjEipchW62By+0IAa3d4+hzo6khP54nAM7s4PQB9hmdcFaRFYqxyuTi+9A5GGtA/Q
	+v9rnboXyfWLrU99h0V/vSUWFakozrTCjQtxtN5IIg1KGCpqw94oHTOIhoNzbVcsy+owD7kfoIA
	gyhhjyahMfZq0LH6GleDBnIrqkwYUHiHScTLut2n14LpnkUNc8KNUsfmPbJmNanZnH5LL9rLzrM
	DnOdb+lNQkFr/jkMs=
X-Received: by 2002:ac8:5987:0:b0:560:8014:5167 with SMTP id
 d75a77b69052e-56080145361mr9323701cf.59.1797783353837; Sun, 20 Dec 2026
 08:15:53 -0800 (PST)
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
 <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278629@kernel.org>
In-Reply-To: <sashiko-outbox-278629@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:15:41 +0000
X-Gm-Features: Aa3M54pWLyk52HRV54593fVCUuiLDwV_e0iXiGGLx6EpQvtSTgRc2-uTby7fUwk
Message-ID: <CADT+UeCf-50UjG+QyEOgSp+sYRNN2uWfxonynEQvC18BBjvJPA@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: renesas: zero mrcr_for_rzt2h entries alias SCKCR in MRCR
>   reset ops
> --
>
> commit 5738b54c66bd7f28e16a180940a7aeb997d97b98
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
>
> This commit adds cpg_rzt2h_reg_addr() to select the register bank from th=
e
> RZT2H_MSTPCR() encoding, updates mrcr_for_rzt2h[] to encode the bank for
> each MRCR register, and adds cpg_mrcr_status() so MRCR reset operations
> access the right bank.
>
> > diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renes=
as/renesas-cpg-mssr.c
> > index 42236917a830e..ea593507ad3a7 100644
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> > @@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] =3D {
> >  };
> >
> >  static const u16 mrcr_for_rzt2h[] =3D {
> > -     0x240,  /* MRCTLA */
> > -     0x244,  /* Reserved */
> > -     0x248,  /* Reserved */
> > -     0x24C,  /* Reserved */
> > -     0x250,  /* MRCTLE */
> > -     0x254,  /* Reserved */
> > -     0x258,  /* Reserved */
> > -     0x25C,  /* Reserved */
> > -     0x260,  /* MRCTLI */
> > -     0x264,  /* Reserved */
> > -     0x268,  /* Reserved */
> > -     0x26C,  /* Reserved */
> > -     0x270,  /* MRCTLM */
> > +     RZT2H_MSTPCR(0, 0x240), /* MRCTLA */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x250), /* MRCTLE */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(1, 0x260), /* MRCTLI */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x270), /* MRCTLM */
> >  };
>
> [Severity: Medium]
> Can the zero entries in mrcr_for_rzt2h[] cause reserved reset indices to
> corrupt SCKCR?
>
> cpg_mssr_reset_xlate() checks the bit range and rcdev->nr_resets, but doe=
s
> not reject zero entries in priv->reset_regs[].  For a reserved reset grou=
p
> such as 100..331, cpg_rzt2h_reg_addr() decodes 0 as priv->pub.base0 + 0x0=
0,
> which is SCKCR on RZ/T2H.
>
> Asserting or deasserting such a reset then performs a read-modify-write o=
n
> SCKCR and corrupts system clock configuration, while cpg_mrcr_status() re=
ads
> SCKCR instead of returning an error.  Rejecting !priv->reset_regs[idx / 3=
2]
> in cpg_mssr_reset_xlate() would prevent reserved indices from aliasing it=
.

ok, will add below check.

@@ -886,6 +886,12 @@ static int cpg_mssr_reset_xlate(struct
reset_controller_dev *rcdev,
  return -EINVAL;
  }

+ /* Zero entries are reserved groups, which would alias SCKCR at offset 0 =
*/
+ if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H &&
!priv->reset_regs[idx / 32]) {
+ dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+ return -EINVAL;
+ }

Cheers,
Biju
