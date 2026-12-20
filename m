Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784808;
	b=xuHiVOKBXcKDr1Fny+3t70MYcKwHPLbIXvTNhGgRDw8mpvWzYyihnESWFi8g9mxjFviq
	 OFxanZejtLtYQmdbVidrC345rxEIlDSlkTc5gU7GggoOZdVP+MpzpOS16VgeFozmGcKED
	 k1T0523d5pScEmAJoyE6jRiwLqxa9l7sOu4E8Qic/2dcYI758aC5uSilQgmc2eKv5CsOD
	 5Mir2AlcKbrbE0GIRyMT1n0CwP9UYVdI9MY958OiFsMEelyhR0qOBjRhgnmzhazStKPfB
	 xKf5Kh+ePkmpSaRfGWwak05XwhrhONcMr1DNQVAB1F6SsabpfM0XfF+XKS/9WpXwCIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
	b=ezPLQi1Yojb/TUSK+GVBUpUoB9kbaE+qZvNPLUWpJvmaZlJW0kNCG9xwCH3cX+6TTfhg
	 +l0OKHRSBAKHNXdfF8DmwJTk2mwYtA7hDBY4c37dlczW0XcEw1JOsbFb4+AhyYJFC2XOy
	 WNpWEtMrlsseJP/OiE/IMSmmqcoD2PTmh/ODcCuzftpj8vqonJUXqVtR3Y43/AgHE24lH
	 QccOX3LblQG9rVkdQDLKSsk0h2QD9oyHWTVwnDoDUGX8mc6GIasDBxRcu0uuiBrXYBTsm
	 l1St+7G/SXxa3GuNxgKlHc/gyxpvMw6qxWyyeslAI+ZVk12YofAaSZt5JSq0UHaMyUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XT6MkzU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0BC606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XT6MkzU0
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560211b9935so35797501cf.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 08:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784807; cv=none;
        d=google.com; s=arc-20260327;
        b=iKw2FIz5FTJowXEBG9hMQHA25aXIHS7PowtmJSJOhIKVgDFXK4gtq8xaq43R0/wxcI
         SpOIgyrQMfcKlaIrQ6f2dYUtP1rPSTPH4YwJlAjQxoG6RTDb/JVLUCK3pBypzGeNTtHs
         vY4H8NEx/R+SPmkqS1eMsaEtEGUpPx+9D5ORPw87BdQVwa1mmOn1dgLpcO6YTzYXc7Iy
         AIXEPVhE6L0nDHzwkvUT/Zr3imJybd+J/CoqfVjyZu6tPJ4P77nwJ6BvfDPJHwLYrIxD
         PBvF29GR4f7cf6rXb4k7nc2mgTpC7v8P0+YmaxV6bNUoPtpWaIXTRRntpqQWHWpIXWxB
         Ozzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=ayfrskooxWRtYuqcsRYuLMJaTdQnCpCD9oxzzDRtyi+j1xBIbkaCRVEkOn8DChjmnE
         PU1p0CUo8Oq/cyMxnhRLwWcWdi4xbuTNZBz7bSCU8o3p/+57aXK/Z9l0rHZGLdYfGjFy
         GgYQmd7zeoJliQ5JBZ9rOpJ2qdLgPxRz3WfLu0G2t645bBtVOyKOd7tSTQQd4p2kOfwu
         x9QzFZjDcgk3dIV4rDh+k9iQBnMGdklUSitVxdfHf0JQiDlDIv0EQ+mj3bJp8ZcKzH1t
         ggH40yIcGDTpeCpjlJs/EvS4dW5IB9uDfHayygiwg8Y9dCt2jw0paoQUurDylJOgNcLO
         J/+Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784807; x=1798389607; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=XT6MkzU0s4L+Ch9mEDeLwWziGcs5zeGCy2L6P9CA55JasAABTspp4M2rpxGHDOFVaw
         2oCHUCW4rdIisKjI8YPgTLmxYUOpelqr7i6naGHDZg07bp58Shb/OOHOTR4Pnc4D0lCN
         +WM1lByjoheOpjXl50+E9xohp7CDupClhhp6z/dHkAKXRFI3C8OApfe0lvyEkpUMt/5/
         /jqIn9cDqKsUy+5ucqD2jJ3RSws44OJOwRp1w+IoNj4jh0v//HKpGIY+XxgZPWqWfoTC
         f3pJC5HuNXMS0YIRFCMliDyuMYfIWf4I9CHSgCG+7V+kE0krGPu5Bq02el9XTPyv/NlV
         bJyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784807; x=1798389607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=tdg2IUSNtggXrteYnl5VDYcUYuloMnJmwJrNI628pUOg/2gawhaWdoNKum+jVqKAI+
         QsKUXwxnHZ9a4Cz+YVOqZS4tEnm9Wr2Q0uQ8achTk2vDvjT6FJ7ymeeq2TgKh9jb5RRF
         X/mOn8kCPEFmmFTeM5yPJSCq4nl0/2oExpKedt/U0+vCESfOX76xcoAGen3RHBPRtoZR
         DHWz/Yxv8lJXcha++d+HNu1FO1oDKjaO29aZ8Ag9GZi0G/pJHdLtGKepdKpzT6IxNtGQ
         g47OiuiaFYMHSbG3GqXdqySjZL1674SKuEn3JkevzjLxz71I8sP/23rVpXIjA5RDLzdl
         tFJw==
X-Gm-Message-State: AB4q+uEmb7c/xfH9lgMPtY+kI+N1qLPLvKT+8QaxDEHt9rcI4XLLUXLu
	Q7IQHEEXQkXwWHTpl3ASUbpIY8Wui0h68vnJfzEzf+lY4MLl6PUjPDyQhi8X/MxA6/F+GLvovTX
	MS9CmssEhUW8JsX+tWuuq/xyq4nAo/t4RQ1IJ2GRpEg==
X-Gm-Gg: AZFdTZct+41Y06rN9KNhDo+xDKiv3alxOeuzB6rlvcHFA8NvMqel5o2C3/W8WEQsZti
	3RaB3fWRXeVVv2lt0OyR1d6hKqPlGHXt10odQ6gutr+hYvUThQN1on1H+1wZIi66WfmIdJXVnfH
	N9yTryzmO65kvQlLChmRemC6krCv+7vjZDfXdxhQ/LChn+vc6x9VysCBfXdrcee33gu6gucvv9Y
	+fy6Xl+v3A5LOcD4fVizKiw2CiwdgTaFasK6bhxbppwXIkSFXHr+sAK8gpS7Yqj9dTSkeP3IL8F
	YQ5YU4l7NHkoBIxxoH+QezOCO7vxa/Oy5QzZHQk4CAZOsEoTxnK9WU7fC1U2xG29cSZkUyR7smD
	xjDy8kMvp6cQoGy+RNgQfDNFv6GdJgAXfElPNhAGFs8zLqXr8DUEyndVAONZc6YhEpF1ImmU5UI
	Xglkkae1nZxQR6MKgvn7jq73RfwhTpPGA1Nkzv
X-Received: by 2002:a05:622a:1b92:b0:560:1f8e:14f9 with SMTP id
 d75a77b69052e-5606a62aae1mr83722761cf.44.1797784807559; Sun, 20 Dec 2026
 08:40:07 -0800 (PST)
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
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278628@kernel.org>
In-Reply-To: <sashiko-outbox-278628@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:39:56 +0000
X-Gm-Features: Aa3M54oCUpZOoTrsG_1u1xRQDJ7eB6twL58un_jkvrFbsR3RdY7OT-z5hjWzoWA
Message-ID: <CADT+UeBHUF0yV05B_6v3meU27vWZD0TDbFoadb06Ag61BirP8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
>   constraints
> - [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
>   underscore
> --
>
> commit b09588b16065fa63aca8530a773f024d745824ea
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
>
> This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
> the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
> clock ID header for r9a07g076.
>
> > diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.y=
aml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f1..7693bceadf3d0 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
>
> [ ... ]
>
> > @@ -65,16 +66,18 @@ properties:
> >
> >    clocks:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    clock-names:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >      items:
> >        enum:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> > +        - tck       # RZ/T2N
>
> [ ... ]
>
> > @@ -119,10 +138,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
> >          clock-names:
> >            items:
> >              - const: extal
> > -    else:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          not:
> > +            contains:
> > +              enum:
> > +                - renesas,r9a07g076-cpg-mssr
> > +                - renesas,r9a09g077-cpg-mssr
> > +                - renesas,r9a09g087-cpg-mssr
> > +    then:
> >        properties:
> >          reg:
> >            maxItems: 1
>
> [Severity: Low]
> Should this fallback branch also re-constrain clocks and clock-names for
> the remaining SoCs?
>
> Raising the top-level maxItems to 3 and adding sciextclk and tck means
> all other compatibles now allow three clocks and RZ/T2N-only names during
> dtbs_check, contradicting the commit message.  Setting clocks and
> clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
> and usb_extal would preserve their previous constraints.

OK will add constraints for non T2H clks.

+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -156,6 +156,15 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal

>
> > diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/i=
nclude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > new file mode 100644
> > index 0000000000000..047a40641a764
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
>
> [ ... ]
>
> > +#define R9A07G076_CLK_CR52C0         3
> > +#define R9A07G076_CLK_CR52C1         4
>
> [Severity: Low]
> As reported by Geert Uytterhoeven on v1 [1], should these macros be named
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
> match Table 7.2 of the hardware manual?  Fixing the names before merge
> avoids locking in the mismatch as part of the DT binding ABI.
>
> [1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fa=
stmail.com

Actually it is Cortex-R52 CPU0 clock (CR52C0CLK) and Cortex-R52 CPU1 clock
(CR52C1CLK).

Cheers,
Biju
