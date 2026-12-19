Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713557;
	b=4rL2VnwuZbJcxoeOsUMygs5d4MZe5/mW38YNjwcjicHmYXzciCiy7ngtlOo4W4F3XAsu
	 /RLqB2mE1F59j1BOokr9xSOUQrXVzeZtzwc5yeNkeaHFAkx3/JkVYbUS6X1I34Fikhbvs
	 HG27CUJYq/BJBA4lGZ32X3TUiSMH9uUE2PpQszrl41DDaIcwbXmxUzfss3Q76gRHhc2HS
	 O9D4dxLnLOVao2RM2aSdbAboEY8d4dMZRkygPimDoYJD4pBLJRB3z5yvB6XzAQ/COX/e6
	 eJwbz0TDlpLqBc8xoQcJzkknf2H4cjZ2QkIrF4O/AcSmQA/gx2A8pL52XUfc1gj4DsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
	b=epkmDrX4QEf1PxnKGIciCW0XVRZJ1qCKN1UwE4+zax/yVTty+XU/yNKHA1ntNRvdGbJ4
	 imyHIvftbwSnmXtzoFkAB4e9js5Gqzz8DOSZDn3LQCIBcp6Jd/QGxbV9abv0Qq45BNA4j
	 Z2co4RhZuv9Y0dD3kOEwyucPUzdn0aBgdGy412ERqnCsF8nj0S4xBAhnw/V26Eqqbmdm2
	 s/CwHM05spz2zic6OJj2jIACiYVPQn7sLeBHTe0rpwCP2Zspvz+OYKiHM4s9yCEC4dVjO
	 nQ2PDd2r8rFuHrvitTdHgzS8dh9/dSJTLYc2O3oSHzmqhA+SufAbiJbXhwl07vSqq4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Exusiz6I;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A951A606A334
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A951A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Exusiz6I
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd999df950so21871075e9.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713555; x=1798318355; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=Exusiz6I3O0PwJI9KS3zhPX5QLi4Duc03NvQUAF7rf4glqApQ52j92iliy+Lz6FeTQ
         yaNsvwIwtmbfKOcHDqpSlp633QnxSjhwkdysVhRWrs9C3cpLIOMMFe/2zQ+Rb+nLHOlE
         hCsvi0kS8Fr+oOAYNzcJ9Xz7J7oTfj66DQ6pKIp33Nd5yjGS0Ix3BWFTlJ74yed0qwZp
         zyipQkI13kSm4iKgisQtdmCiZJS1vBLCLAjXHY97iSMBeT3RjwIb8uycUYvcXcvtg/pr
         MVBKyu1ETeFlz3oAUjQwF8xaOUzp9Btj/qIUjJNZxlPAj8BjZ3e4+YV972C08TfvuDs7
         +wmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713555; x=1798318355;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=pAk5/rlpiuWm/dck8C77BRUuhbTZHLQRDZEniw3/WNEfmKrzPNWaeTXZioHJ3cg+3P
         8LYHRS8a1Ax4preEWVZEaIrQRJ1h+ZDbsnA0zyNT2JSKfcFwYXs3UExUKx2pSmtPcoxB
         Ou7K8slrH43JSeo0VUCUQp1Y5NOPIpoAO5dPZ4hnnGwrAFaA88o53/peShvu3lwhaRrj
         7Xlh0miUThTxbriXeSHbfWElEfhChkcqJPZI8qOpW7WVag7gPB6KhGOjfJIEIdcT6AZa
         npz6ni/SgfF19IJnzIfjl3jwzocxZS8ViW/0EhD65F15P2fjXTyFe29gh3aghfX9rP75
         jr2A==
X-Gm-Message-State: AB4q+uFnQfckqJurzj1gnEaLoCdUJsSQqnUsOqPvCW4z84seJwCxb1/k
	uI4MAyMcoCYxdJzL6a9FRMLyCHFaIEA75wnEAOEXp/6QjYe78pbrBsF+6D92ug==
X-Gm-Gg: AZFdTZcikt+ulWG3yPSO0QBIfd7jfsOVjwrEQKcAwUoEjoJpyksgp5tDCCXvowFRHSu
	cnsD1IvM+ZQF9R2RtGfijTwn0IwtnRJB0G6FAjv1CRHynA7UPcpyWOS0JtMpfwjZf2IuXC7rFlP
	5pyE8KZFpzcKhaJKNQQXuN3Ahe9OAbWkTLQl9QKdk2O9E2PV8jdGBPTfJbmiNEXkTMycmDgQQB1
	kCMSFIdk9WoQnEo2k8DlKUt+f5EzZyMDMQCppCwZwJRo98bBo9zaIUxFNG7piOetEagO/BsXpFS
	nL8YyKPdy/CdrIJiMZ7bDIMGfSJ90KSiuGJmGCgyw9MmBPyMpFecDA3QOsIXkUcR39KTg7niTtk
	GXVyhkR7PPwa0Q+72LRN98N772r9Al04xx2y+0uRHZgmO77CjCsvnZaZz7O479SSs+OroVonLWD
	s0ImwWpP2+hyy9IA4sonvAhRfs5LIok0pvGZ6JYMAmIIP1z0KfPwwBsRmSEm+8JFxEyucr7RyY9
	vRvXpSAU8/wAYvVSPgaS+IyJpSr7S1+Zhg0bkur2e/Swp5ifQz9RO8Q/uZvFvFWHBLjpNzDvpfW
	J8J9TeTbLB4cY6gcn4eVQFIjvKF+FrhavxIwYxBPgYrPbAL9rsNiPiSRmnKHrXBa3Gt5qODYR9U
	kMssamnRgJVvop2NmBM80t/JKU4esTA==
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr52066425e9.14.1797713554935;
        Sat, 19 Dec 2026 12:52:34 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm37708705e9.15.2026.12.19.12.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:52:33 -0800 (PST)
Message-ID: <ddb09d6851304c73e5d5a0ffd7b85c3d60e47e85.camel@gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:52:32 +0100
In-Reply-To: <sashiko-outbox-279819@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279819@kernel.org>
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

On Sat, 2026-12-19 at 20:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: sound: interrupts ordered before clocks in
> =C2=A0 sun50i-a100-codec
> --
>=20
> commit e0328944dbca2bb26a9539bb72dc3f3df21f4dff
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: dt-bindings: Add Allwinner A100 audio codec
>=20
> This patch adds the devicetree binding schema for the audio codec embedde=
d
> in the Allwinner A100 and A133 SoCs.
>=20
> > diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml
> > new file mode 100644
> > index 0000000000000..a4e0aa56a3eb5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-cod=
ec.yaml
> > @@ -0,0 +1,125 @@
>=20
> [ ... ]
>=20
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun50i-a100-codec
> > +
> > +=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 interrupts:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 clocks:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Bus clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: DAC module clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: ADC module clock
> > +
> > +=C2=A0 clock-names:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: bus
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: dac
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: adc
>=20
> [Severity: Low]
> Should clocks and clock-names be listed before interrupts here, as well a=
s
> in the required list and the codec@5096000 example node?=C2=A0 The canoni=
cal
> property order across devicetree bindings places clocks and clock-names
> ahead of interrupts (compatible, reg, clocks, clock-names, interrupts).

will fix in v2

--=20
Alexander Sverdlin.
