Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206049;
	b=zS7Bxh2p5Lue8yzddtpapbJHjJTF9T9LB3QjIK9b1VLkex01ZlVWuyUeWp7KVlHvb4N7
	 C8LWv1pDhaReA5Dan7+uGw6x5Dz7CccJ0L4lySZy3WLe9YSxybE+EyILAiO+I9eqH2ULH
	 MraX/BFhcvKqQU4L00YGiR9yyT14OMntXjMuTiEGanwBMjO/EzOFLywCPOngGSvLjgetv
	 lbnTYQHuaGKsdpnuU/Ly7fWmgrA+quR6MsM9xavo85/YTAM36KmhT+oceEz33bLMgQuqK
	 uDnAuHn7PTX7DuQDdJ0xXDRv2CL+/qeAwEJdAZ6WcDROCLhHhIhnD0lmgEJ12PXiYaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
	b=2HYVv7FH0tlpAuZ1iP/f5pQB/UXT513R/7GyHrrOWKk4VPUsA8UV4ln3dCswGcy/oduD
	 W3BBewIBvRPSQxLo1lTsyTdxAZTXt0t0JAZ9HXv0kUJnsBVtGD9zqaSMzSQXkfZRnAsWg
	 qYyqXbP5sLz/HpQMQK3XFKs04Z3+QFbmtUVop8gtkTZVdNPQeUfJqA8U8cb3V/7SvfeWz
	 kPU1iWLNc8LfkzNpRko+2O6PBbAJ9hreZFdfUrHsGPhht133ogulwYh31chpGwMxCkILF
	 VlCvcc3K4T+1RwjPXJIwrSUdCNz6iBI7CJYfVu4s7QmVvk4zp6jAVQwJFJYNcqWA/Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNX93oM6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F16606A32D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 23:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNX93oM6
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db763cec7so2165251d50.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206048; cv=none;
        d=google.com; s=arc-20260327;
        b=YQwKhM9ybLCqtcF+Uh/8iPPUbHADLHVLp00au4DM5MVhqr7iKW+hqJG5/g9D9j//LN
         RlBrLlGukcILHJmLrKoPgxTj4Omncp51HBnUvPwdNHLlMwJ/c342PrYwm+LW45ctOw8v
         XGZmOjyQ6Pob9nDrbGHoPNPb+57kuKnDwj58s24nJEkp8MtsCmfDWBw4IgjHedxX1oQE
         dvGsXEQqi1TMBeCBbtt3VqDQdNHmKPtFLpFezIVXvanohmUoVT//BgF6YGtO0nWlHEEn
         pgTD7ZSmdmSYy8dtKzpY4VgGH8A+iRyCZhNSLCDGVMfBXUuuwofbQNPmSVqj6FKSe27s
         4h5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=ZUAV4wAEp3iUZ6gZV/kmh6gKc/LZujsj/zTKL5jhlD+M9kcIHBJ/NJWL2bsph4PlHb
         NnibRwuqMalmNjxDmh4/o/j3glu0NuapCqT2Gh/dbYumJv1Xc3UIqgwKG4s9EBtSOhCd
         xUve9wRAl26lK20yFIQ5+VA/JX9M6umMVRQfdHNHTgAlyszdIcQ9MbF6qOJFXQqzp/ao
         PL25IQt/r4RzjlTtTjFnWV3n3fWKgup5kHQ19L2AIHIju9HTrOMhgIBwHMsCV+9+vLng
         dVLgQZzJ0k5xeFva91wQ0Kx76PZpEPqP5ltCaDpD05UDiXThQuZwAdl76Nc0aCkCi7pf
         puQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206048; x=1797810848; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=UNX93oM68lBy23BgE0mzWw0sUPbzqLjfXNDtzvETzXJT8uMHj3qH8lKUSnQzYd7/d7
         owxD1NJWDqsCvhQWZEUhaPM6uoAdgfR9G3GlAeNrcKhTsACH5y/gQoJEJo3hl296GvFk
         vPJrrnUYg8Fnl+3B7bIKUtzz3YiM0eT4EM4IOO6rpdvAKh6QctGHvzixFki28wWUwDQv
         oVZMO8r8dz4hMQyhNT3+FRy9RddbgeJJrQExqnTEpq2neM4dwwObhSG0a77o81ZTMXgo
         RT80fzq8aMluFgHWJfjbDR+Q8q6Ah4+UaUUGaV+pbrnGBxNFcAwyqYTTUJwp/ZKGitIY
         aBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206048; x=1797810848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=1uWn2/zbS6HZPnaNCniq7yilacBw/S4oPsyqdLhNvkvMejG7+bbFIu7OPTDE0tAYqR
         4B5W4uNXGu/cHLgLMAn2P4lQgGJFxXUvVSwC1bX1xfLhf6qE/yaSPjzFoi1pZE3gasJ3
         1j6FrN/rp8EZxbw6r4C5jLgrK1QwThQZbKw2jR9xkycNuF8qXc9dDW/DRJpUgvGD2HNz
         yBQcTvFScrTqKUOhe0bFlzYuXyPbZSrQdYqe0/qJQnKHGqyrSvXTcY/brOcNkpQ74TTe
         k1K5mMEJsf1eqz+IDd63azz3jO1Ye8YOD+7B66WbckJVmAG7JWgQkXRhGDamuyBpXsV/
         OTgg==
X-Gm-Message-State: AB4q+uE2Ojys7nExjY26pHQply2gS6goWh/Fr5BbidO3TGy/Q3ukxsBD
	PWNzR9p76vj+b4wyivkPCMSjeJIhYxnihQl1q1TAX9r6scdNsx8qD8MkJSwf1tVXUE0E+03BHhf
	LNVL6v58vV5mKVymAUZZszsnUdvFKCr79rlDy
X-Gm-Gg: AZFdTZdIqZyQvSS6c9Wxv5n2Cf4/5nVK1TIHAycpJfEaC/QrDz8JAiSAtzP1gYxGOcx
	CrNQklqbzkW6GUdsINeYT37Azv7TwFIVVR04L/rjrPUM2Bghg59DWA1g2e8lR1dd7QLJXfVu2m7
	gmfE/GFxV5GU8qo/aOZfvraFB9+tXMPuu0OpkAJGZt7k90i8uN8/s47qjYUKMO2RxD5wVmBZfGS
	5S1/Q3UKw0h5OJloe1995Moj3IgEyB/f5RhhDoxDVWlpNORWgRgp6hbCM7KQoV7Q1aVKideR7SQ
	q7O3JnJBrNKVElm6bRXNVnyLsoA0+PjSRMGR5GnNmdMSKNlaGWj66Lex+CeqRMXzE28vffJ8nid
	mfrKwdJ1kZPo9Ro1bG82AtntreyvrKOy0MIxyt7HktGmHEiHQniCD330cCsK3rgMfEfj1ULVDQd
	CHXWIzC/6oZthx9gcCaE7IFrc1CSWhbnDtp6AHHhUFEnzq9OhDzmo5xP6TKLGc2iBbEygz05WeL
	YvXwnjBGYy/HK0msUPEtZJd0DHKcuy/nkz3rs3yLg==
X-Received: by 2002:a05:690e:c43:b0:67d:eb6d:7429 with SMTP id
 956f58d0204a3-680644c84cdmr1447032d50.100.1797206048482; Sun, 13 Dec 2026
 15:54:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:08 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267298@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com> <sashiko-outbox-267298@kernel.org>
Date: Sun, 13 Dec 2026 18:54:08 -0500
X-Gm-Features: Aa3M54pvK4vBURPfveA8l3699ZwjA3V00sKBgCIhQREZ6j4McaTLkiidqtIYODQ
Message-ID: <CAKb52URVSPn1K3h6XWeDhU0_HpHi8V8TJQO15xmFkgVUsf2PBA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Should resets in the mediatek,mt7620-switch branch use an items list
> with per-entry descriptions for the esw and ephy reset lines instead
> of only minItems: 2?

Yes. In v5 the items list describes the switch reset first and the
embedded PHY reset second. I also corrected the reset description,
reordered the required properties and disallowed reset-gpios,
#gpio-cells and #interrupt-cells for this compatible.

dt_binding_check and validation of the WE826-T2 DTB passed. The
validator rejected all nine malformed variants, including a single
reset, reversed reset names and each of the three properties above.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-4-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: net: dsa: non-canonical property ordering for
>   MT7620 switch
> - [Low] dt-bindings: net: dsa: missing per-entry descriptions and stale
>   ethsys resets
> - [Low] dt-bindings: net: dsa: MT7620 schema leaves cells and
>   reset-gpios allowed
> --
>
> commit 630e2eeb28424066e2865005e99c6f716b2983a0
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> dt-bindings: net: dsa: mediatek,mt7530: add the MT7620 switch
>
> This commit adds the mediatek,mt7620-switch compatible to the MT7530 DT
> binding schema, along with its mediatek,sysc property, dual esw/ephy
> resets, and an allOf conditional constraining MT7620 nodes.
>
> > diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.=
yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > index 80cda7ec5cb63..41cfa3fa87a8c 100644
> > --- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > +++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
>
> [ ... ]
>
> > @@ -164,14 +168,25 @@ properties:
> >        reset line is used.
> >      maxItems: 1
> >
> > +  mediatek,sysc:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description:
> > +      MT7620 system controller containing the integrated PHY and Ether=
net
> > +      pin configuration registers.
> > +
> >    reset-names:
> > -    const: mcm
> > +    oneOf:
> > +      - const: mcm
> > +      - items:
> > +          - const: esw
> > +          - const: ephy
> >
> >    resets:
> >      description:
> >        Phandle pointing to the system reset controller with line index =
for the
> >        ethsys.
> > -    maxItems: 1
> > +    minItems: 1
> > +    maxItems: 2
>
> [ ... ]
>
> > @@ -273,6 +288,35 @@ $defs:
> >
> >  allOf:
> >    - $ref: dsa.yaml#/$defs/ethernet-ports
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-switch
> > +    then:
> > +      $ref: "#/$defs/builtin-dsa-port"
> > +      properties:
> > +        resets:
> > +          minItems: 2
> > +        reset-names:
> > +          items:
> > +            - const: esw
> > +            - const: ephy
>
> [Severity: Low]
> Should resets in the mediatek,mt7620-switch branch use an items list with
> per-entry descriptions for the esw and ephy reset lines instead of only
> minItems: 2?  Under DT binding conventions, a fixed set of entries is
> documented with per-entry descriptions rather than a bare count.
>
> Also, the top-level resets description still refers to a single ethsys
> reset line, which does not match MT7620 where the two resets come from
> ralink,mt7620-sysc and there is no ethsys block.
>
> > +        interrupt-controller: false
> > +        gpio-controller: false
> > +        mediatek,mcm: false
>
> [Severity: Low]
> Can #interrupt-cells, #gpio-cells, and reset-gpios also be set to false
> here?  All three are defined in top-level properties, so
> unevaluatedProperties: false still accepts them on mediatek,mt7620-switch=
.
>
> This node cannot act as an interrupt or GPIO controller, and because it
> forbids mediatek,mcm it bypasses the separate mediatek,mcm rule that
> otherwise disallows reset-gpios.
>
> > +      required:
> > +        - mdio
> > +        - mediatek,sysc
> > +        - resets
> > +        - reset-names
> > +        - interrupts
>
> [Severity: Low]
> Could this required list follow canonical DT property order, placing
> interrupts first before resets, reset-names, mediatek,sysc, and mdio?
>
> In the top-level properties block above, mediatek,sysc is also inserted
> between reset-gpios and reset-names, splitting the reset properties inste=
ad
> of sitting next to mediatek,mcm in alphabetical order.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D4
