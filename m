Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263871;
	b=4m7Ct5lOWZhtjDAB8W8cnd8UhQNDmKn/8fE0o7BX9CqkVyo80O2xN7osYIX6EdUjswgm
	 smSbkOH+IVjq50jU5WPt2tg/eqeIXyMN5GCa3VEux0pFZ8lC3T9+fbRmeH9dhtZyPugNI
	 Sr5dQygk5NRTwcosLJUA7mSaGT7Tcw8k0Gz46R8r2E3UFtV/pIN4S+7ygjeK+0XhEi3T9
	 5GLLPEjwPP8aTAzB43SIinLPPTpk3WcVg6bXm91gScm7AZoMIv7xu9fab1sLLpEfCwGDz
	 fHqNd0MqQk5R6A7g/1Y4xbWTnt1bfCx6iCQZInm1F9hGKqS1Lzb23hANPv85W858ENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263871;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=b1srsjJ90BNF+WQxq+iwKDTXaz8yETUeH/kkYJAZLDY=;
	b=Cy3ESSxJRSok2l7zlEGnTrrl90h2wGE/wozhCc8QyRABr60mDgrhQDgtt0gZqtx0tYth
	 vK1WkqrSoX4q4bHebVAn6JydqMCKvW6XiPtPP6vmD255ULPl07/SnrzmgbcAqjGVDaJ5n
	 yfx9CQ8uTLfU0jWr1VBJsUECjAZ0h6FmWqSU+NMuyxWWGm2vt8XOdrQ2ZHBvLzzgshs3j
	 Fxw8WngRKroa6Ms8wIjesnP3l01rshKCYzVnXpX7sHhw0o8v+In26mOwuDUE7/lEig9OC
	 fmx5KfWSoXDOnHkQisC9OdWQsU83QDYmH9cW9q8fJeL83cdlFZWRPZqyVh8c9k0m1fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=uxYSso2i;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9AF606A334
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9AF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=uxYSso2i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797263871; x=1828799871;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=IvWiK7mWggrbKTj/ayjcqva3ZrvXzeYXHzKJjlpDvBM=;
  b=uxYSso2iANkdbUA+AxWZa2hAsc0FqEozQAR7CSOlZ32LLFiSLEk9War5
   sQA/VFjgqCaTHSuvaBFGAfjrDbk6v1UxA0qa0MrnFlu8ROvdRaKiE+mFw
   iZ5WChLNSHYH8CCSD7djpvHON8eNyAyu8E3Z5ppDfUDfEd4AozDJnoZFf
   3RpbsLQwIMz2q57VXmGHkMOAJ/VJp4H+bAxsoaoqZwP6T9NXoEWdfvu6I
   ZR4d8iEvp8dcGI4dz9pl/tLhFVZf1OB7Kjm5gtRT/7XwQLQgWS5UKcVyh
   HRjzyNl++6lUc1ddRHuP7xZdN8e2zpva7eLGcgytePk19Fr656+Oz/l1g
   g==;
X-CSE-ConnectionGUID: 8JQTadU1TYiaLmscfIxkuQ==
X-CSE-MsgGUID: Tf2LqqdKQUmGoHtS+AWarQ==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="66880238"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 08:57:50 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 08:57:49 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 08:57:48 -0700
Date: Mon, 14 Dec 2026 10:57:46 -0500
From: Charles Perry <charles.perry@microchip.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Charles Perry <charles.perry@microchip.com>, <devicetree@vger.kernel.org>,
	<robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: document
 Microchip PIC64-HPSC/HX NVM intc
Message-ID: <ayAR-j606mkPOnai@MON-LT-C78453.mchp-main.com>
References: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
 <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-1-a2621f8147bd@microchip.com>
 <sashiko-outbox-248412@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-248412@kernel.org>

On Thu, Dec 03, 2026 at 06:43:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: interrupt-controller: missing clocks in required
>   and example
> - [Low] dt-bindings: interrupt-controller: unused nvm_intc label in YAML
>   example
> --
> 
> commit 9e5f8ce0d4261ff7f3496819912818d0d71a85de
> Author: Charles Perry <charles.perry@microchip.com>
> 
> dt-bindings: interrupt-controller: document Microchip PIC64-HPSC/HX NVM intc
> 
> This commit adds a devicetree binding schema for the Microchip PIC64-HPSC
> and PIC64-HX NVM interrupt controller.
> 
> > diff --git a/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
> > new file mode 100644
> > index 0000000000000..ca3e2a6a2491f
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
> > @@ -0,0 +1,62 @@
> 
> [ ... ]
> 
> > +  clocks:
> > +    maxItems: 1
> > +
> > +  interrupts:
> > +    maxItems: 1
> > +
> > +  interrupt-controller: true
> > +
> > +  "#interrupt-cells":
> > +    const: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - interrupts
> > +  - interrupt-controller
> > +  - "#interrupt-cells"
> 
> [Severity: Medium]
> As reported by Conor Dooley on v1 [1], should clocks also be listed under
> required and included in the example node?

Yes it should probably be in required.

The NVM interrupt controllers can be clock gated with bit in the system
controller (RCSR.AF_NVM_CFG.NVM_LOWPWR). However I don't know yet if that
will be exposed by the firmware.

> 
> This is a new binding for clocked SoC blocks with no legacy devicetrees,
> so leaving clocks optional lets DTS nodes omit their input clock without
> failing dtbs_check and leaves the property untested by dt_binding_check.
> Adding clocks between reg and interrupts in both places fixes both.
> 
> [ ... ]
> 
> > +        nvm_intc: interrupt-controller@4001c020000 {
> > +            compatible = "microchip,pic64hpsc-nvm-intc";
> > +            reg = <0x400 0x1c020000 0x0 0x518>;
> > +            interrupts = <80 IRQ_TYPE_LEVEL_HIGH>;
> > +            interrupt-controller;
> > +            #interrupt-cells = <1>;
> > +        };
> 
> [Severity: Low]
> Can the nvm_intc label be dropped here?  It is not referenced anywhere in
> the example, which writing-schema.rst advises against and strict
> scripts/dtc/dt-check-style flags as an unused label.

Sure, I can drop the label.

> 
> [1] https://lore.kernel.org/r/20261201-civil-scrap-ac3460e2623c@spud
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com?part=1

-- 
Thanks,
Charles
