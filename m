Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501029;
	b=M8G7OZeEN6GNZPawU/Ow/hnvDTOxwvCIrlracaEFeXY5fidQGtfh+2ZsZlF32CmkHXJr
	 dS0AMAjSJ+H03+HOQpyu0o+HETnj+jDH6+KGgj2xGfRRwWtXZ8N74Y2qjpJnpjhV1/GMI
	 HPOnVfQEM9gikSUb91JK/3qrVKE1kw9vFkDO8vOiGTwoPWEswLQgsheWQuF+p98yuDbRZ
	 AR9HFqoEcF8t8X+b0msLK7BRIxhriCV2SJqwqpzY7FxaFb0GfkT5d3KTSw3nf8sxCz9dx
	 xLEb+zJFAlBnGWftQr1epNqtpdyXcC5l1Ga2QGKGtv/43Wm8+VmlPYEAjnjSuet7pvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
	b=aDlE1/+auwK8hgb2uuAxEalhSJXHtTAL8Ov21RJ9wCekd+S9J4bq5KXmGFx8JhOlcPnu
	 7a6XVAXvFtXDmMGgeFRIMcAt6SgHmeSM93WffPypbOcTWjxLW0L5ephooA+siiOfiDLUz
	 lM6FEPxiDfTzTzJsJPQr87Sejy71ASX+JUv10Pg78oKSISMJQZ9iEodjN5AIlmTLZear8
	 o+Djpz+JXa4IIWczeRqt2F7YmRcJ5i1J2hGwkxVpKajZZHar6baSC1Cf35/74kKu7qybI
	 LD+hmprb8oPKY4oJlHnYAfgO0QnRqtt8lmN500XIA+tS+MGbbV+QTgsXSk/szVoTrfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NLYCfVv1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4A3606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NLYCfVv1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso621526f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501026; x=1798105826; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=NLYCfVv1gIIhfl3rRHfqjgB4uGrh+RRxGsCd7SlW9Mf8A4WhmVS0gfgLj8MMMk9sMj
         xrmLJSm5JSE22SM6Jsqm5CLHxS9CfkPMegwL6eoGgVUwlV5xryT+kYbLeMONwSQc8THc
         MTIC6blTrJTqa1iv1+wzY2zuwtZ/5dxPcwS+L1p3smd14x0VD7onU0KirXB2aq8djn5m
         l/1uDKNC2UwlYTvIADsbAsfaFHZQFjdz1M6p7s5ynn/CAZRHb7xXM3Uu6v26DdL3ZxWd
         SneaDOaljINIJrlNjk+RAFbQcyAwF+98cYoRtRQcOSDRK5Ezhp8iM9Nbl2Sdm4o1VPDi
         GIsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501026; x=1798105826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=E7SE+5wn2tuz9YqT4XJUSMzEq8iU/R92/+OJueNb7lGvNQF1pRaI3vJex53lf4x3Rh
         dSgJxfX9qTMzoCX0ibxKpYg8WiZX5K6TpSZNpVbFQy8I1Pm5sc8ATwnjla3QYnhsrL7L
         k5ky5Qe4erBFE5Y8XQauP3cQx9+Havnd6/gULEDUYiakivlnh84hIq8wA8rdUKrXiKkx
         Sg9BINE+osrE1BKH7BweRO393L/+CQYpySKUdRMLF2Fz9gykcq6/4lxp5XDV/WhJrMO8
         cYwjseWu5z8qA1rNcKYZmWjgCrj1Aa6Y1WcOjkugkkgRcykKf569K8xXIBcffzQv3mS9
         L3dA==
X-Gm-Message-State: AB4q+uGftiJWxnwBHBHLPct2mLTbg6ZY1napuplKBPbPdfj7S8leI/sH
	umMm+ERUR7LCbdlKx6rAy+whYfP8OFh8mITy7IutwXhlzFXUDez9lKUIutq/2WbqixpKAcoPRvN
	3obQ9HoA=
X-Gm-Gg: AZFdTZfuZqrAXDL1ZeYmry8p8A5yBUNySUC20kJgF1UDzzGVGkcxs8PZr6kbGfnb3DM
	qfa+LGoBgLnIzaFu6QGWDxp3DFhki91v1URQuo2IPS7+RO8l+IFSScJMx3rNko+RaU81nfhiKH+
	vUHyTlzUwSfH+fQuwvyoNrFD26RA5rRau3VbFDBVKhpD0ifm51xqbVdVG4A0U5ODSM5J9cn025A
	t+sZbAV8a6XiDYir9nDblPDYKQJspvIGL1kpoBF+KXNXrFED/Ago8EyO+oII02+P7OzGAcdhzoj
	gRupbAr1lZgVIcWo7sTHtPcHraN+DuYWNeezrui65qZ/Iqjm/FNBvGUg8tAeEvny8MED86clVxm
	Ye5bjErEJatCf3CUQ/3uk/qSMIv4R2xU+PDRjWVxaJNwOCr7RyadD1i4Zhg907lHmTtSqNWap4v
	Nh6tCQu7BYaYMAl9oZOHrSxiDe2h1QyR6oWCN1hu4Ti2WNMwgHl++/Mynue+/QopKnEpI5XKRUg
	//u/zeOLx1cbhNunqvTawMJOLi4FGbaHOhlOhnopfByGogHCqUJ4svHD64xp7lwGBBu3QboWCzV
	dshIi7q9THlXfHs23jE0k3rkFA1ooSKJJTHrj4z9f3P/s1+oUK3SA3y4NEexkg==
X-Received: by 2002:a05:6000:2613:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4eb83cae129mr5659291f8f.7.1797501026525;
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm10830969f8f.43.2026.12.17.01.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Date: Thu, 17 Dec 2026 10:50:11 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
Subject: Re: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
Message-ID: <ayOvyILqoa710rGH@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
 <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
 <sashiko-outbox-274884@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274884@kernel.org>

On Thu, Dec 17, 2026 at 09:26:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: timer: generic arm,armv7-timer allows missing
>   interrupts
> - [Low] dt-bindings: timer: interrupt-less branch omits interrupt-names:
>   false
> --
> 
> commit 7c0c52f65871d380e893ca37c4e491dbed520e50
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
> 
> This commit adds a oneOf branch to the ARM architected timer binding schema
> so that nodes with the standalone arm,armv7-timer compatible are allowed to
> omit both interrupts and interrupts-extended.
> 
> Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
> 
> > diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > index c65e48a155ab6..34364b78fa184 100644
> > --- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > +++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > @@ -108,6 +108,15 @@ oneOf:
> >    - required:
> >        - interrupts-extended
> >
> > +  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
> > +  # but there is no visible interrupt in the GIC. The timer can be only used as
> > +  # a counter, so the SoC must have another working timer to function properly.
> > +  - properties:
> > +      compatible:
> > +        const: arm,armv7-timer
> > +      interrupts: false
> > +      interrupts-extended: false
> 
> [Severity: Medium]
> Should the interrupt-less exception be gated on an SoC-specific compatible
> rather than the generic arm,armv7-timer?
> 
> Allowing missing interrupts on standalone arm,armv7-timer weakens dtbs_check
> for 76 in-tree ARMv7 DTS files using that compatible, letting omitted
> interrupts pass silently.  It also conflicts with the binding's top-level
> description, which states the per-core timer delivers per-CPU interrupts.
> 
> Existing kernels and other OSes matching arm,armv7-timer fail
> arch_timer_of_init() with -EINVAL without an interrupt, while older kernels
> still enable vDSO clock symbols in cntvct_functional().
> 
> Scoping this mode to an SoC-specific compatible such as
> qcom,mdm9607-armv7-timer (without an arm,armv7-timer fallback) would keep
> strict validation and backwards compatibility intact.
> 

Yes, this is a valid question. I justified my choice in the patch notes,
but also mentioned I'm happy to change it:

> My thought to make interrupts optional for arm,armv7-timer instead of
> a custom compatible was that the timer itself works as intended, only
> the integration in the SoC omits the interrupt. This is somewhat
> comparable to a generic I2C touchscreen or sensor without the
> interrupt line connected where we need to fall back to polling.
>
> I'm happy to make this conditional to a qcom,mdm9607-armv7-timer
> compatible though if you prefer.

I don't think we guarantee compatibility of newer DTBs with older
kernels though, questioning that seems strange to me. Taking the I2C
touchscreen/sensor example again, if I modify an existing binding to
make the interrupt optional, I wouldn't expect having to add a new
"myvendor,i2c-sensor-polled" compatible. It's still the same sensor that
can be alternatively used with polling, even if that's suboptimal.

> [Severity: Low]
> Should this branch also set interrupt-names: false?
> 
> interrupt-names is declared in the top-level properties without a dependency
> on interrupts or interrupts-extended, so an interrupt-less node with an
> orphaned interrupt-names property would still pass schema validation.
> 

This is a false-positive as far as I can tell. The core interrupt schema
already covers this. When interrupt-names is present, it requires either
interrupts or interrupts-extended:

  timer (arm,armv7-timer): 'oneOf' conditional failed, one must be fixed:
      'interrupts' is a required property
      'interrupts-extended' is a required property
      from schema $id: http://devicetree.org/schemas/interrupts.yaml

Adding interrupt-names: false would duplicate the common check.

Thanks,
Stephan
