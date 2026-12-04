Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352179;
	b=oFCGKeNsiBAMVJuQDeJ/7tFBb5f/cAN+QaOJiEAbP4p+peVWtuUhYsD3NSVFNpb2kZal
	 x6ckzv6m01rYMydgX2lkhy6DZQsEJfsXDjzWc5qL8Kc2h+Ry3GjrbDVV+7TsigeSmVThB
	 90VNn/H7DidCLrZM3fZL2uK72jPGfdQuefkqwjjiW2zR9pG1gatcSRwVNTS3eagaUmak9
	 UFPD8D/PvQOWI8N9r0E7vvgp0m+T0cI4L6/In3a2r/PuhBLx8wBljgKPnD5Gs0KE5j9Yv
	 p3grCs98c1ZSryxUIQon4RL4/W9zr+a1/Imxhw50IWDmFZkkn0U4d5q5ev2RprIB/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nqU2iyzMDFBKchc8fsvqUE95yH8gVo7WsqEXNzCEru4=;
	b=YUpNRLFyWdnTPdBtqVJPwTWFWBvay5wWB7kpmLb5asH6rG7thDvdQxL83FBa6D6I7obe
	 FJ8fVi0AdRLRF5NbgazJulMLVsTWkp3bb3DwSLZV84V2tDfjFVRdzGQshyFrjPYech/ir
	 BlyjxeqkQtoTB1yGN27e2TAS6kn5TQGm2ERi09gRtacXOufLQNHmc5B0D8XXWFLDnpcwA
	 QOArK1SlOz6g0R0UF1mVi92JgStMonc0nkylr348kbwSru7rNFsBQjSn9BSVk+lm6UjJ+
	 jeeTfkRIQo+UWq54y7CKWktPNEwksCJHgmkF1y72cXH8Nfz0qTWxX3ZhwCbEPTIg+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qKKnQ2eD;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FC6606A337
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 02:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FC6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qKKnQ2eD
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so210350b6e.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 18:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352178; x=1796956978; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqU2iyzMDFBKchc8fsvqUE95yH8gVo7WsqEXNzCEru4=;
        b=qKKnQ2eDWPZ25BNCjIsgPX2y+qwpUg8m9ucWgCVgYmQWllumb9u16lRdsgwG2IFYHE
         JRJJb5XUkI9JvoILTjTL5AaVg31eEbM/yMUPqjRoYYnSjYMe6D5Ftid5pgnnhYrv0pvK
         I+twjmzDGOi/t14PZxLw94EOLklJdgm8w1bBURtAp0AiTIT1KDdUGV1yRsKOGe+quP+p
         t4B/6TDWMG4FVHH8FszwCijvbBH11Rj+mevjaO8cJ6RrrgedZtxm21IoIThJlpnSEO6s
         zKjaSCb5qE2962q930r6N5gl1NLnxBkxWTqd68f4mzU0qHuNMxZh0zR2MLHap+eX6rlr
         13CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352178; x=1796956978;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqU2iyzMDFBKchc8fsvqUE95yH8gVo7WsqEXNzCEru4=;
        b=IMuyt30lCCIuJK4SzHRZJv/BNomxRlqs7OKIOR3Ef6IFo/HwgOwDE4HLBDlbpmKNsV
         9LCZBtcrO/lwMyabreE5Pdj+ajZiwxD21b8El7weHQd/ApYak90OmeZG5e2V3hzvpoJL
         WlrfPhbfLGGxoVVU8poxaz74uejgiA0Y7Z05ZuH0VP8pbg60TUGh0aRDIhxeoRz86iUS
         fsJNSo/dxRMV5tnZZDEahIc7JoRxF5vXbbEFFSGjrFv5k8nB05F2b7jECYRMB62guVMq
         fitmRT7hEst5srSJF6pKx+B2bJ/JGd4ZxK3oD5qKUaI1yUKAOJ/Bfl2QtaA+f5/VK/bn
         /SXg==
X-Gm-Message-State: APuU4Z+c5GeJiU+apCM9LoPhOr44VR2sZn6nx52nNPXyKdWiyIpCf4rW
	rQKC7iHnvC1CnhPqAnD9sd+2Bt+ENKDvBbg2eBSHXI+Qj+a+Oxwu/p68gI90FqEFZeTN8MckSmH
	RTNNEjiOVPNDK
X-Gm-Gg: AZFdTZeKjvrlYnQgLKDoQEJ6QyA4OATRQSS9qtWkkp0LxzpS1XP+4+3TsAY9Eo/jevb
	Chhc69H1CjwnE7OC1w/1zu60g7P6kJByfha6UKBZXFsRHwBq1W7QrLL5673DynRoFKq/ixy+4tJ
	ID66/9mlE4iDFF3dbg+Bvjn+zv+9n3RO2guFJ1qr0zeDrvmTDqZ6LCc/G+kfsz1B7+SiTI8rsIC
	+M88Fdu1Vy/9W3rxWHiLIQLH0z+zbIS0AU8Le9GUDmgwoljyfHM5U/VF5g+/sAaHzBH/9Vg1GgJ
	M5kCgkLaeKCfZQ2ra1+xmSA06muHGQJw9OBgFCJwd0JKAnpk/yyzNghKsob2YCTWH1+QKrueOs8
	oZlBx5ZeB1FcsaPMf6q53YRCRJ3PgOZMYBYhuaAMWzwFQcUEG6RJwpwPPorrc/kXGmwdJfpXSeS
	c1V+Q7lIiH1ENf2Mpa5Wgrqt+RlJwn9yrmKd2IXH84+dPD+tBcdan5ZmR886E9ZZLz1K+vthEvr
	DirN86EgRELerLLcrpYtoImqchQMD8v/3hZFlHiyq/yXja05nrVIEBvXHWljCnajx75++YeIArd
	wNZWZibI1TKX8MO4YGUloZwSrEiCyQs=
X-Received: by 2002:a05:6808:5198:b0:571:58db:418f with SMTP id 5614622812f47-57f209242d5mr619962b6e.67.1796352178229;
        Thu, 03 Dec 2026 18:42:58 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.42.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:42:57 -0800 (PST)
Message-ID: <89b3dc0b-42a5-46dc-9176-5a5cff685455@riscstar.com>
Date: Thu, 3 Dec 2026 20:42:57 -0600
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
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com>
 <sashiko-outbox-248627@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248627@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:24 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] reset: tc9564: missing readback to flush posted PCIe write in
>    reset_update()
> - [Low] reset: tc9564: .name = KBUILD_MODNAME duplicates auxiliary
>    driver name
> --
> 
> commit 6f848968fe16a18419ce4578c31fdc5a7780f95e
> Author: Alex Elder <elder@kernel.org>
> 
> reset: toshiba: introduce a TC9564 reset driver
> 
> This commit adds an auxiliary reset controller driver for the Toshiba TC9564
> SoC, using MMIO registers mapped and passed as platform data by the TC9564
> clock driver.
> 
>> diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
>> new file mode 100644
>> index 0000000000000..218be6dbbb2a3
>> --- /dev/null
>> +++ b/drivers/reset/reset-tc9564.c
> 
> [ ... ]
> 
>> +static int reset_update(struct reset_controller_dev *rcdev,
>> +			unsigned long id, bool assert)
>> +{
>> +	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
>> +	const struct reset_init *init = &reset_init[id];
>> +	void __iomem *reg = reset->regs + init->offset;
>> +	u32 mask = BIT(init->bit);
>> +	u32 val;
>> +
>> +	guard(spinlock_irqsave)(&reset->lock);
>> +
>> +	val = readl(reg);
>> +	if (assert)
>> +		val |= mask;
>> +	else
>> +		val &= ~mask;
>> +	writel(val, reg);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should reset_update() read back reg with readl() after writel() to flush the
> posted PCIe write?
> 
> The reset registers are on PCIe Function 0 BAR 4, where writel() is posted.
> Returning before the write reaches the hardware can shorten consumer reset
> delays or let subsequent accesses to XGMAC 1 on Function 1 BAR 4 race with
> the reset update.

I think this is a correct observation.  The spinlock does
nothing to guarantee that the written value has reached its
target by the time we're done.

I'll add a readl() call following the writel() above.

> 
> [ ... ]
> 
>> +static struct auxiliary_driver tc9564_reset_driver = {
>> +	.name = KBUILD_MODNAME,
>> +	.probe = tc9564_reset_probe,
>> +	.id_table = tc9564_reset_ids,
>> +};
>> +module_auxiliary_driver(tc9564_reset_driver);
> 
> [Severity: Low]
> Does setting .name = KBUILD_MODNAME duplicate the auxiliary driver name?
> 
> module_auxiliary_driver() already passes KBUILD_MODNAME as the module name to
> __auxiliary_driver_register(), which formats driver.name as "%s.%s" when
> auxdrv->name is set.  This registers the driver as reset_tc9564.reset_tc9564
> in sysfs and logs; omitting .name registers it as reset_tc9564.
This is a good observation as well.  If we don't set .name
here, we don't get the duplication indicated.

I'll remove the assignment of .name.

					-Alex

