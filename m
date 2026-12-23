Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998953;
	b=CTf/KAmzhmRXZblQepFb4BnjSyQ+fNDy6AhOIqT2IgpzhipRdvz/2Z+ZWVNilBQ9Dl1S
	 FsROWeaPGWAEJ+cdMC0vcwn45QRBIM+wifQesjThkwXv1I/OqOty92lg0WMylSezj2bp6
	 2Yukb7d0faHtH5NtQncRkgFjdSLFYn6G9Ksugg6Mj1VQl0ljN1lkpBYtGBNBYEeF0CVJK
	 RuHVzhX0UfOgNCpDCfpB2D7w0S/Y7ygdYlGhWWhU50NZsfTnjm+hqsDc58py3YTp0Uhd+
	 TwNROcVJYKju2asgYE2t406OjUinJR8Oe8LGjgj9bXLjIrn9UZBOrVHkojTZZMZMPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
	b=zg97F39FKogIo0dtdeKEph1xrYmUwKnNwtxPQ0kKLiLa2LxcfgBvk6Yhy/PRghfUvPuA
	 Q9/ERSVsy+Hj+ScfCdH6Rhk09kEdLA3CDqzLZIJQdfTYMHDzH+L9h7sVf3Buzx6SZvniT
	 QeikMvgDpPjprQdkWqNTjU42trPNVJN/zvirQ0/mM2317XVNyF/9idMjwA4+4jGxqT8Wa
	 8AoQVL7nPkmMMvmfa40yQ0Fg0b89tvB5+3ymHXza5BWpubANPPzk6j3gRFEhnkQ6MXju4
	 3lzsCLrUE1yFkwaIPe5oUkZz5oPW+lW0kgbF/uIeO1jl75fJw99hD1vf+JUvdz7hUEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=oEcPb8zg;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAC7606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 04:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=oEcPb8zg
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86579a5c818so971411a34.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797998951; x=1798603751; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
        b=oEcPb8zg3QZYjvg4dedH4LilmwQ4v5nISLEo91B8SMsxptZMjYQtbNSorK+puBduRi
         Y9bb9ZoF1E4g+hVzYH9khOM/yMgLpqUPR7JS+evuvBWlOoO40Jd+GvYWNG3Z+76VNfJ9
         tESqvncnGEvbkE357viJT3aGVvsFKXzyvrfrQ6bNhT5jMCTaEiQg6VTsnqT/2hEdUF5t
         TXqZZZRIFnR+mpdmKhQeGxLkYDFkqpePsFTWxoPc+PvHNrKV4FSkDYwP7HDOvs3ldXSg
         ppMfqXokdEt3SDcyZzesLE3Nn1SD0ewfC9yJzWceINn0IyWQ5yTOvcJJVxGr52edAjD/
         65fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998951; x=1798603751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
        b=hYcuNS23LunYQqlfMCEwCJnOwQ9ntWam4BCSM9WzykSoI/WVm1Qg+mvjRCMmrNto5x
         bcSAp4bcMUrNSVBSlcFKQZEu/d3coid/pRNHWbj5X/izBnZAWKEsj+m1uI0Pu55JAsIq
         lpPCHkEtGDLQi84eKRhbfpRo+V16HNFDwIv1Vdzg83h/jt7u+i9hHpEzH35Hq8F2jzxh
         kUsBxg2yUBLDxWkHFsgsVHdrFU+1MU8mcKm1IExjbW4rzFQ+hJXSo59Tpn8Vcb2aAi77
         hw6SBOyTK5XqyV7OFhVwcu2TAJv/ARa8pWC2tn6SL1Ae02QqKgrZ2td0Uyba5i9p1A/V
         SIhQ==
X-Gm-Message-State: AB4q+uH/HxN0gQMrLInH4eVR+azxA1pYkRT09eJgc2xKvMLolJm/eg0W
	peMnK79V3PmEUZTbah4eyKar8IdX7o9DIIJRAL723fBASDHXXESL7fM+09j0BYPOTfqFJlZ+JYG
	N2rL3+fk=
X-Gm-Gg: AZFdTZeTmKiEqch2SpK6THEa+URUhwuZVG2be9IyG/TlpjVSvOe38Fl4zCVQ1dy+/n0
	mPviF0iHsysgZwhNhQK6pp19DhIsV96THurl4GM9f68uaEZAM3HGLJBmY08VhSTdBBbNhkoyknW
	WmSAn7/j1pj2xUlEVcIG2IvMZKec/JnvfPlnmiH6oUTmZ9tL3ZDBA4P/S0PNEfsSyVony2dLX4v
	rGRB2BaAuwIpzpFYKo/Lh2/6gVmjgGB1OzFZRfycskuML+Nk5wxoYUTKCJDksRTso8KWzQV/ozw
	F/FnGtsRI/dOcxA49F1B/bTIYmsWt1yBGwh6tylTdq/bpvhTMe7HDzT2VOzdlOyRnXJZMDaNI8/
	TiVwA5QXLBSBFeXHaLaCXeJgD4H8uftWBAOKaXmqpt6deUWEngLjTVdpcxhgHcX/Srnw+OtVkAy
	iHTRO+6XOBG0UDYOzC+PKhdTASRg1N610nW7F40Px44LaVOw0HXvjaZp7WYOKXjaJkEZsglrkye
	0bzEN48d7nVEyIjoYvKYW7WfcnFBYOpm8wiJ2JKqf44MDrbcns1gDFxEKGxYokb2ZRKn0TtluhT
	p+fg1UuoIYL+C244VyCpiBvUA1gI2a55IvN4pYCYxUenZbkR2RQpBQ==
X-Received: by 2002:a05:6820:5585:b0:71a:fa12:497d with SMTP id 006d021491bc7-73ac8df12b9mr2612930eaf.80.1797998951520;
        Tue, 22 Dec 2026 20:09:11 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm11372148fac.6.2026.12.22.20.09.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:09:11 -0800 (PST)
Message-ID: <b10cd4f5-f9a3-4c71-b59d-4285d0003252@riscstar.com>
Date: Tue, 22 Dec 2026 22:09:10 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <sashiko-outbox-276467@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-276467@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 6:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] net: phy: qca808x: power rails enabled after reset deassert
>    without reset pulse
> - [High] net: phy: qca808x: misuse of mdio.reset_assert_delay for
>    power-on settling
> - [Low] net: phy: qca808x: unconditional fsleep() in qca808x_power_on()
>    if !REGULATOR
> --
> 
> commit 945537feeab7add9d38ac402f715f09e816c410e
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: phy: qcom: qca808x: Add regulator management
> 
> This commit adds optional regulator enablement to qca808x_probe() so
> board-controlled power rails for QCA808x PHYs are turned on during probe.
> 
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
> 
> [ ... ]
> 
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
> 
> [Severity: Low]
> Will count always reach 4 when CONFIG_REGULATOR is disabled?
> 
> QCA808X_PHY does not depend on CONFIG_REGULATOR, and the stub for
> devm_regulator_get_enable_optional() returns 0 instead of -ENODEV.  That
> defeats the if (count) guard and runs the delay on every probe even when no
> regulators are present.

Because there is a stub, there is not strictly a need to
make QCA808X_PHY depend on REGULATOR.

I would argue that a 23 millisecond delay isn't a big
deal, but in that case there's no point in making it
be conditional at all.

So instead, I'll insert this at the top of the function:

         if (!IS_ENABLED(CONFIG_REGULATOR))
                 return 0;

> 
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> [Severity: High]
> As reported by Lorenzo Bianconi on v2 [1], is phydev->mdio.reset_assert_delay
> the right delay to use for post-power-on settling?
> 
> reset_assert_delay is an internal mdio_device field holding the optional
> reset-assert-us pulse duration (0 when omitted, as in the qca,qca808x.yaml
> binding example, or 11 ms on in-tree QCA8081 DTs compared to 70 ms for
> reset-deassert-us).

I previously responded to Ayaan, who also mentioned this:
  
https://lore.kernel.org/all/56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com/

I'll be implementing it this way:

#define QCA808X_PHY_POWER_ON_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POWER_ON_DELAY);

> Right after qca808x_probe() returns, phy_probe() issues MDIO reads in
> phy_disable_interrupts() and qca808x_get_features() -> qca808x_is_1g_only().
> If the PHY is not yet ready, an MDIO error or 0xffff read makes
> qca808x_is_1g_only() return true and silently downgrades a 2.5G PHY to 1G.

Yes, forcing a fixed delay derived from the PHY datasheet should
avoid this.

>> +
>> +	return 0;
>> +}
> 
> [Severity: High]
> Should qca808x_power_on() pulse the hardware reset after enabling the
> regulators?

Yes, I think it should.  qca808x_power_on() is called near the
top of qca808x_probe(), and phy_probe() will have *just*
deasserted resets prior to the call.  We can reassert it
with phy_device_reset(), then enable regulators, then
deassert it again with phy_device_reset() before returning
(but after the delay).

A further improvement would get the regulators first, and
only reassert reset if any regulators were found.  If so,
reset would be asserted, regulators enabled, and reset
deasserted again.  This would complicate the code though,
so I think I'll hold off on that unless a human specifically
requests it.

					-Alex


> 
> phy_device_register() and phy_probe() call phy_device_reset(phydev, 0) before
> qca808x_probe() runs, so the regulators are enabled while reset is already
> deasserted.  Because mdio_device_reset() returns early when reset_state
> already matches, later calls such as phy_init_hw() never toggle reset either.
> 
> On boards with both regulator supplies and a hardware reset line, the PHY
> powers up with reset deasserted (risking back-powering through the reset pin
> and invalid strapping) and never receives a reset pulse after the rails
> stabilize, which can cause initialization failure or a dead link.
> 
> [1] https://lore.kernel.org/r/atDz2hJ6xpA3p5y7@lore-desk
> 

