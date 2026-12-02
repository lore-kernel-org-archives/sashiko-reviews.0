Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252124;
	b=AG/7xiByIK6Gh3karvFja/wsuoehQ2JTv7t3a1B8FLjuJ2WcFOZXdgqYF13dgGP+Q3pU
	 jg+LElodEjFJ7PSDF6fM80ea2tWATvBwW9D0HOeGtqxY4103UCkwS98B/5t07e1nyNywZ
	 ywWCNPWy1ajmuh2t5GUcBE9lEyXwcqMvybOGz3kLVEKfsdh8h3LsHNMzSS4WCvi+9xyBa
	 TB3Pv66dDOoGpw9C5QwiLSn3M8LEA+8QBjxP0VjAVEW3b4aKmlXdo/IhB6qSmQa0s7jXO
	 38YVcya/iWs700Ns+FdiDC6EEBxl+Cn39E0jiDOHBbi48V646qNEA5WVUiji2mZgVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hauIqN2QLVGiBrKe03BY6z2ptwOuv8VNAF4LEDkfFIw=;
	b=YGD90MxyX2bydWak37bxcuz89sY+0rTQg3LtMAN2G39nlhhn57AaKHqtuWC0/IIoOven
	 IWBRFnp4Bkj/heD7Nswtda1tP2iNTV4gU63bhJvqAUDOoIKiSRwrdE24yIQ5r97MNzgY2
	 oFMISQbKldt5LXz01Rlmb+QMTHLGwN9QR4WNOSq7GAZ3DZ+yJ1F5BDY6OdjWgmoSnANz6
	 frJlhZghQrv8xuaXX9rBBR412mhoKTbfYRSI+hSHNFF1AcoRfbcUjaapfumGqmL2/S2ym
	 XRSDaoeRrB68GZSV8V2dL4BADmmB4T9YfkziyC/tQ47eqgZ5ms+COFXzuTCvBccniZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN+Is2If;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4CE606A322;
	Wed,  2 Dec 2026 22:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN+Is2If
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D873A1F000C1;
	Wed,  2 Dec 2026 22:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796252124;
	bh=hauIqN2QLVGiBrKe03BY6z2ptwOuv8VNAF4LEDkfFIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dN+Is2IfPOI/tMI4DlVwbRnvx5Bq6dZ8TS9ZXx6J1PlqhhzmokFV1PPtzjtmdGOx7
	 71ZLKeyrslQV44zuphmvf7ghDpTtq31ptAHidKGsJZJuy2RllT7hQRbn219eFja11/
	 gT4+8YXZJt9HKWG1n3J3yoHp7se4PpXctacG/D0CZB6DEC8AWyFnh05iitV/FHDgy4
	 /ooZwPinslKMFmqPvUb4pxPWQrviUiv6WcYiUWz36aobcFyaFeQgWyAapBYn5yE7qX
	 W6cGQr97XAAxY9j5wb+F1W1salHjExlqc7WjLmVE12NaYi3nxMcU3Rg8eNUMuoxrC/
	 SVb15TwXUD3ig==
Date: Wed, 2 Dec 2026 16:55:21 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Kyrie Wu <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org,
	conor+dt@kernel.org, media-ci@linuxtv.org
Subject: Re: [PATCH v20 11/15] dt-bindings: media: mediatek,jpeg: Add MT8196
 decoder SMMU configuration
Message-ID: <20261202225521.GA2031773-robh@kernel.org>
References: <20261125061618.2544386-1-kyrie.wu@mediatek.com>
 <20261125061618.2544386-12-kyrie.wu@mediatek.com>
 <sashiko-outbox-232686@kernel.org>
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
In-Reply-To: <sashiko-outbox-232686@kernel.org>

On Wed, Nov 25, 2026 at 06:25:03AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: media: split MT8196 decoder binding adds required
>   property late
> --
> 
> commit 8fc700b55092f5f90e77cee812b3c4702a9eab2b
> Author: Kyrie Wu <kyrie.wu@mediatek.com>
> 
> dt-bindings: media: mediatek,jpeg: Add MT8196 decoder SMMU configuration
> 
> This commit documents the mediatek,smmu-config phandle property and
> requires it for mediatek,mt8196-jpgdec-hw decoder child nodes.
> 
> > diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml
> > index 28a9a9bfdbf88..b1dccc3c899c5 100644
> > --- a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml
> > +++ b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml
> > @@ -73,6 +73,22 @@ patternProperties:
> >        power-domains:
> >          maxItems: 1
> >  
> > +      mediatek,smmu-config:
> > +        $ref: /schemas/types.yaml#/definitions/phandle
> > +        description:
> > +          Phandle to the MT8196 JPEG SMMU configuration syscon used to
> > +          program this decoder's GUSER_ID fields.
> > +
> > +    allOf:
> > +      - if:
> > +          properties:
> > +            compatible:
> > +              contains:
> > +                const: mediatek,mt8196-jpgdec-hw
> > +        then:
> > +          required:
> > +            - mediatek,smmu-config
> 
> [Severity: Low]
> As reported by Krzysztof Kozlowski on v18 [1], should mediatek,smmu-config
> and its required constraint be folded into the earlier commit "media:
> dt-bindings: mediatek,jpeg: Add mediatek, mt8196-jpgdec compatible" rather
> than introducing an incomplete mediatek,mt8196-jpgdec-hw binding and
> immediately adding a required property to it in a follow-up patch?

Please address this comment. It is correct.

Rob
