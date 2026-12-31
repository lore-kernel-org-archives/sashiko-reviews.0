Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739228;
	b=jST8ccqxgnqpPEkXygTGpX93HbCTwlus1Aw1LON+rRaKwSjSXnRz4Pm5xSfi8VTMVFSn
	 LOr8rVNqjfyDUI/qmxhxU9J2z1Zmx90DNJfnV3BMoWIF14QHQF8ncwvTUXtD/6/IEsBBX
	 iSZVri+turFqebEWj5ll7QDtE1R3skvtOBSqnc58CIywglVOaPURATIjjRwmVN7jp8V3F
	 B6vmsHQGng7fwngH8SfWWvwol5wR+RY27oUpi24NwGBj6bf7l0gkb1+vABoSCONLjnP/L
	 dqU45pUDrce9k+ZGB2Cpkhe/jafj9iNy0+xh9caUloSt+dwu0p9A7aRP5dq+xPirPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739228;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VDzIIZktRqdrDqPKur8H2R3ORvpIOT4xlDKxKo7s3aw=;
	b=w/tN5ztknAaAanfRKYWgTgI1kQbaYy7jN/ih9/mGTMkdCiuOsMmQas5v8aqqfG03X0Yn
	 fllgqMp7OThZjtlG5u66yx18Us6k99uyx3iv1IlijwpPtDjsaZQyW2N1IxD/CSxgLl/UG
	 XYCpZnUbfbGRpRTlUXMTpvoVUorK2qUyv+hzgYNX3VAgvuku/KtFXykfdjdJxQs/VXOph
	 mrDZfW7w762lf6md1s7de6Nua4mPjeQGZSHs7CCcMc6tvOOS44R9TYGvpnfoRwqsYikvf
	 lEXHADoStraj+OaIyqrc3U2VCAUv9dRk6sT3FpOTrtFmY3Ufb4rJC9rZr2ANsctIs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6UlAVRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70277606A31F;
	Thu, 31 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6UlAVRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65661F000CA;
	Thu, 31 Dec 2026 17:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739228;
	bh=VDzIIZktRqdrDqPKur8H2R3ORvpIOT4xlDKxKo7s3aw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X6UlAVRTvup6NJ7CDFYt8Oj73EMw22o+P7SBNRKS/D3BAKz3Z14IM+dkfTisgwnuY
	 diiCaX4ubS15tpuLt5+NHFkAi0F0dG5xcVYd43fZgsYKPbJrZWtEdrSoY2FtETZSLV
	 1Y4jHWTuV2ToBFefuQfryxQ4zL0Slo/cRKcJc6peR8kQ+Q7MyBOT3AlDBlwkt7vBzV
	 9KNSQLs+quqzgRbCnYzOJzC1TeP9W++wFQZkAkfzmma6Hsvqlmuh+QRNd7tbGgwqhV
	 QFy0ey5xMlWheAGYY1F3SQjwtdhhFQgVbnKMiOmQTvk/TRu9zeFtwmOsJ195FhL0lD
	 xtsABY++mp0Ng==
Date: Thu, 31 Dec 2026 11:47:01 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Bruce Tsao <bruce.tsao@analog.com>, devicetree@vger.kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH v3 2/9] dt-bindings: iio: dac: adi,ad5758: add AD5413
Message-ID: <20261231174701.GA539161-robh@kernel.org>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
 <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
 <sashiko-outbox-294025@kernel.org>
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
In-Reply-To: <sashiko-outbox-294025@kernel.org>

On Thu, Dec 31, 2026 at 02:53:55PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: iio: dac: unwieldy per-compatible conditionals for
>   adi,ad5413
> --
> 
> commit 1d9dc4a92d6b6dcdcdd532a082d98e63c460e493
> Author: Bruce Tsao <bruce.tsao@analog.com>
> 
> dt-bindings: iio: dac: adi,ad5758: add AD5413
> 
> This commit adds the AD5413 DAC to the AD5758 devicetree binding, introduces
> adi,ch-func and per-compatible schema conditionals, and documents the
> interrupts, ldac-gpios, refin-supply, and reset-gpios properties.
> 
> Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop
> 
> > diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> > index a9b040ac3dee1..dbf08e3939582 100644
> > --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> > +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> 
> [ ... ]
> 
> > @@ -119,19 +151,36 @@ allOf:
> >    - $ref: /schemas/spi/spi-peripheral-props.yaml#
> >    - if:
> >        properties:
> > -        adi,dc-dc-mode:
> > -          enum: [1, 3]
> > +        compatible:
> > +          contains:
> > +            const: adi,ad5413
> >      then:
> >        properties:
> > +        adi,dc-dc-mode: false
> > +        adi,dc-dc-ilim-microamp: false
> >          adi,range-microvolt: false
> > +        adi,range-microamp: false
> >        required:
> > -        - adi,range-microamp
> > +        - adi,ch-func
> >      else:
> >        properties:
> > -        adi,range-microamp: false
> > +        adi,ch-func: false
> >        required:
> > -        - adi,range-microvolt
> > +        - adi,dc-dc-mode
> > +  - if:
> > +      properties:
> > +        adi,ch-func:
> > +          const: 1
> > +      required:
> > +        - adi,ch-func
> > +    then:
> > +      required:
> > +        - avss-supply
> >    - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: adi,ad5758
> >        anyOf:
> >          - properties:
> >              adi,dc-dc-mode:
> 
> [Severity: Low]
> Should adi,ad5413 be documented in a separate binding file (adi,ad5413.yaml)
> instead of sharing adi,ad5758.yaml?
> 
> Five of the six vendor properties are mutually exclusive between the two
> parts, leaving only adi,slew-time-us shared.  Combining them expands allOf
> into five interlocking if/then blocks to disallow properties per compatible
> and split the avss-supply and adi,dc-dc-mode rules.
> 
> A single schema also forces reset-gpios to document opposite logical polarity
> conventions depending on compatible.  Splitting adi,ad5413 into its own
> schema avoids these conditionals while keeping both devices in
> drivers/iio/dac/ad5758.c, matching other IIO DAC bindings such as
> adi,ad3530r.yaml / adi,ad5710r.yaml and adi,ltc2664.yaml / adi,ltc2672.yaml.

Given the diff is pretty hard to read, I'm inclined to agree.

Rob
