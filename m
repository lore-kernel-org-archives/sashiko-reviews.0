Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238128;
	b=yrarxY+zBE84duz9nUrXBtgtOifm/urpr17x6VuLurKFq2PiIcr0hsKz2S5Q82DTQNBK
	 S/H/o7AqI7hjlm7eOyPCEpQaOGRdozWixd+WLeC9XwtJfFXxumVLLzmLLCo+3cEo+LlbP
	 PziTBk3OomNVhuKyKIl5QDmdgIeMUkROsNpg3oN63tD0+L8CqXRantE3aA2KW+pzES1bv
	 X1MqXpHLuOq7freJl+jnQ5DNlQLJRyGmT0tSQv1EU3hlFFZodslciVlL2bU5mJosBOynL
	 /R6kd71xRvf53x6MwEqLjSGGTwxB1Ugkhe9FSuPjn7fY0pzx8wG9WfQE0vGJ94cW73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238128;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=75P++6mvmsHx4WN6s3ZrCsjlR7Af7Ac0Ina8ItuoxCA=;
	b=WZ3KYbg6ezJLWiul+gOBwJSZFvMdz7L+DoMoAV93Z+UdwHZe40ypoffITl3crdLzSc0K
	 oZ2Wk4y6XIdZfgK9QIsv3qtgsXwxClQY93f6ky2/8A3hzm/FgEt5QofD5OTAPw0Q8LsSs
	 vpORGJLUl3jFiAxMdhD9eXZlwnc75s7KxWdo+9Wl+cDLzWfuGQFv5W7bXSlGMuStvaehA
	 ivC0IDz9KERsUUtze4jr+yd2Yvjx6/MBMJg26G3ehK5WxNtq8fLXdvBd35DSUxTG3infw
	 S+8uAKUgdeW5Qlys93fvW/19w4mYPf7PfyXmvSQqEiAv3vDjrzp0cl4zZ7PBSx1BGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1hhmvSV;
	arc=none smtp.remote-ip=95.215.58.108
Received: from mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4511B606A329
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 08:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4511B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1hhmvSV
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=M5d/LFDxsnmVgGrHc70a4iIfrCRnz1+GyOkLmAalpjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238125; v=1; x=1797842925;
 b=F1hhmvSVmSqQGUqmsk+nhVYhS/d7dGFmzeSNtWaw87L8P339gOz0cK6Y5mWsiqGeKpjuBrJ3
 7a0KeqandwUOS1odkQ1oZp4FVy6KloPrL8SkXO6b8pt5pNtez5f0oMZ9fFlsHc07HFhpmBm8a7U
 KeX0mcqlN5PKOK9002J7J3Zw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0f3b96115ce99080;
	Mon, 14 Dec 2026 08:48:45 +0000
X-Mizu-Trace-ID: 0f3b96115ce99080
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:48:34 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Message-ID: <20261214164712.a1e8@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171445.85910-2-cheng-yang.chou@linux.dev>
 <sashiko-outbox-267080@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-267080@kernel.org>

Hi sashiko-bot,

On Sun, Dec 13, 2026 at 05:25:50PM +0000, sashiko-bot@kernel.org wrote:
[...]

> > +examples:
> > +  - |
> > +    #include <dt-bindings/interrupt-controller/irq.h>
> > +
> > +    adc@400c8000 {
> > +      compatible = "raspberrypi,rp1-adc";
> > +      reg = <0x400c8000 0x4000>;
> > +      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
> > +      clocks = <&rp1_clocks 30>;
> > +      vref-supply = <&rp1_vdd_3v3>;
> > +      #io-channel-cells = <1>;
> > +    };
> 
> [Severity: Low]
> Should clocks be listed before interrupts in properties, required, and the
> adc@400c8000 example node?  DT binding conventions use the canonical
> property order (compatible, reg, clocks, interrupts) across both the
> schema and examples.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261213171445.85910-1-cheng-yang.chou@linux.dev?part=1

Every node in rp1-common.dtsi that has both properties lists interrupts
first, so I'll keep as-is.

Thanks.

-- 
Cheers,
Cheng-Yang
