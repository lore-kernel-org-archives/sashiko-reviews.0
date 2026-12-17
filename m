Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545440;
	b=b6hOOKYq63v3xt75ttgQLUkhbT1JD7ehgZ9kWVgupyMcaWy7HlIYhKoLowHFoCeiCWYl
	 Z2B9kCZWi6wAjIM2m886nqw6Pm9sVd81nEt9pkIU6MMXjaAh6QW23WFuOoppRygdSkgqL
	 0eq+i3rLzS3V2Jdqw5AkERsGGWLpYBwEfpyKaIlsQ+4wotFFAZLZ0LHlfmcUQwX/IpN6l
	 sRZo6SWNFwySnfSH3nsIDgD2hPz4NtIqVLqYI5McT44fGRWIhVQhfxGB2rGOQfFMd84ic
	 4Dvy/lZcGuW7LlApm2MomI0NeCDB5fDiLXR7NhRp7O8+wlDDB7YCNwLiuSiOfFaKLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
	b=XRh1wwl1oAaLZxGqedlwM4jofnffpfiyfU98SuxSR0tvq5fKapR8eC7NCuE90AAQE1Uy
	 0ebqERfLFPR7NhGjaRz1gcZ0EL1NsKnIvpHFpf4z+5REMGvISBvqpJV24eTza2lYyf2P4
	 WXJB4GTAD0SvUTt4Zh1EXQnY+u64/xY70IrnH8zmDll0ZI0DU2szJSJQrr+/tQs1WcjdI
	 5hiH9nBB8unSOzG86I9s0ExLxNNaBgFvwUiXnWjCj0ouNgK4KcaQupg/zRYQ1t0zo7I7C
	 6vHMvVtLDvsgwonJOmXpvY9c5BHVXqdmb857Ld98T5CkjCWjPaz42biMZi3wIAwXaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0xbgFg4A;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89690606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 22:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89690606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0xbgFg4A
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-717080a2d50so1302724eaf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545439; x=1798150239; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
        b=0xbgFg4A6RY6vYsQCibQKpholoGcmKU8EmtgzfmG2gf4s0oX12h17qJA2uOheAAaX2
         kB7BmenSz1qERL3v9NqK7bXFs8NdyGgsdAy5h2hUMiMgNpWHZSiDAin7P528y9+YO5SR
         q5mq5WoixqMIdeNctxkPnHaXGVyzriA7p2qVnVhL1Dq2IcZLfl0l0uhBlNe6kUewmERM
         dXqhE2tP9vsr7yFa5yQsgr9PFRqubX9h3wi1VldEsNnlqo5RQFkhi7KG4voxZ/5w4dMu
         xjv/+XDRG1cAYhy3vk3UvwT2d2wQwZr8C6otTR82kEYVCyKJvdJnpYyuchRdduue6MnZ
         IQwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545439; x=1798150239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
        b=Cc5lLh1YzQ8mx65TIan4QcSbH8JzKu2OjocFLzfZmk50BLkmQAsG7BwMZS9FZibY9s
         juoAGhsVmPAgzXwD9XDsQ83Q6ENJz17dE7nSyz+vEkOLkYMEjTIzQoThCuzDUYna92Ym
         W4TWz4RiP6R8GCj6zL/wOZ9rx8XSClIWIl/vAEBWnKDKG7erXt0ZBz1T6/fwRUUjiGsx
         vG2Yr5mOTDON7IvnvVruh3SC0UzSNRcGgSA8T/FOVZ2DtrjXI9YtF9u90q+Qz0xrxeVV
         YZQ6RQrSZ9nw6XffNVO4LvtLBoYZp/mlPc+iUt6+MkbC7qD/3kajPNAYCdWTMPfgNFsu
         vuCQ==
X-Gm-Message-State: AB4q+uFuHWVRpSZ82XRcYdlC/HIYe7871C6pqzTjEqTlZLY/GUnUGCDQ
	oN2mm6+oz2pR6+4aNaN+Yp6zlLX8GZX6OPjdM7NQhwoJYsL77AOnQhr9bLn61fNf+VXRBDhx3SD
	E1yXAaIQ=
X-Gm-Gg: AZFdTZcPMOdCaKH6xT1gQT1nM9w7XAhABP+sCy42Ua5FyqSwj90ErFmoSXgbmWEihGX
	amwkPkv2y59sx5UenmH0+ZSIaN7imxjxsLSaG9+zlQeDmmh5rzE9WcJqatjDEEgzOmpmBuSvBTh
	LeJBBFODbAnTigPyd8TD/1DoUYIBqU+9nwjeXeZ08TF97e26LKSH2FQcOgVLNdrmZo3zMiDp3Kj
	kwzVTYFS/WhwPrbg2kHEVP0OHqFHTQzPS7USV0TyxtJtZMiyAA2PyaQdoLuCcqOc/n2HRZupxLw
	tplrho5N17fzMEXy94cFjvMPFAp6gjvZ6mF52mIb0wpWLQOGlT17559KyIWbWLQ6vmavAYm6Sp8
	gUc5NgzjAz6C+0H/MuY8ONeaJM+EAYlHAMcIHYMh9kJx9MnyqdzHjc6nz3aV5UcAYTwhbtdfRVD
	D7Ni27WZtEdRZ2UJQLFwtrADD63QWgUAryhQuop+dbaDmHtNwDc2LFBP8kwh5DVxbGsAmySqxmA
	Rq/bV1foir1NDP9W3ppxSeGF+Ua7m+5Lims0EO18vS5Zj1xnKGRPO6SyUmZ+30TXmSNR7CjRShP
	xr1ZfYvIaW0vo3Sp0jgTmdVrDDXQOeLcy0SN0FQJrEIa0PbDwUarsr0=
X-Received: by 2002:a05:6820:c83:b0:71b:187f:1d05 with SMTP id 006d021491bc7-725da69b9bamr2430190eaf.68.1797545439450;
        Thu, 17 Dec 2026 14:10:39 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:39 -0800 (PST)
Message-ID: <ff8d1f99-17fe-46e3-b725-fa7cc92529ac@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:38 -0600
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
Subject: Re: [PATCH net-next 2/5] net: pcs: pcs-xpcs-regmap: support XPCS
 memory-mapped MDIO bus via regmap
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-3-elder@riscstar.com>
 <sashiko-outbox-178427@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178427@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [Medium] net: pcs: MDIO bus ID collision in devm_xpcs_regmap_register()
> --
> 
> commit f4103deca1c1d0d48e4d0e095369247a1ba3779b
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: pcs: pcs-xpcs-regmap: support XPCS memory-mapped MDIO bus via regmap
> 
> This commit introduces devm_xpcs_regmap_register() and indirect MDIO CSR
> access helpers so drivers can register a DesignWare XPCS instance backed by a
> regmap.
> 
>> diff --git a/drivers/net/pcs/pcs-xpcs-regmap.c b/drivers/net/pcs/pcs-xpcs-regmap.c
>> new file mode 100644
>> index 0000000000000..f3f3aaaf0b75a
>> --- /dev/null
>> +++ b/drivers/net/pcs/pcs-xpcs-regmap.c
>> @@ -0,0 +1,169 @@
> 
> [ ... ]
> 
>> +struct dw_xpcs *devm_xpcs_regmap_register(struct device *dev,
>> +					  struct regmap *regmap)
>> +{
>> +	static atomic_t id = ATOMIC_INIT(-1);
>> +	struct dw_xpcs *xpcs;
>> +	struct mii_bus *bus;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, 0);
>> +	if (!bus)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	bus->name = "DW XPCS MCI/APB3";
>> +	bus->read = xpcs_regmap_read_c22;
>> +	bus->write = xpcs_regmap_write_c22;
>> +	bus->read_c45 = xpcs_regmap_read_c45;
>> +	bus->write_c45 = xpcs_regmap_write_c45;
>> +	bus->phy_mask = ~0;
>> +	bus->parent = dev;
>> +	bus->priv = regmap;
>> +
>> +	snprintf(bus->id, sizeof(bus->id), "dwxpcs-%x", atomic_inc_return(&id));
> 
> [Severity: Medium]
> Can bus->id collide with an existing platform DW XPCS bus here?
> 
> In drivers/net/pcs/pcs-xpcs-plat.c, xpcs_plat_init_bus() defines its own
> separate static atomic counter and uses the identical "dwxpcs-%x" format
> string:
> 
> drivers/net/pcs/pcs-xpcs-plat.c:xpcs_plat_init_bus() {
> 	static atomic_t id = ATOMIC_INIT(-1);
> 	...
> 	snprintf(pxpcs->bus->id, MII_BUS_ID_SIZE,
> 		 "dwxpcs-%x", atomic_inc_return(&id));
> }
> 
> If a system probes both a platform DW XPCS via xpcs_plat_probe() ->
> xpcs_plat_init_bus() and a regmap DW XPCS via devm_xpcs_regmap_register()
> (for example, an SoC with a platform XPCS and a PCIe Toshiba TC9564 card),
> both counters start at -1 and format their first bus->id as "dwxpcs-0".
> 
> When devm_mdiobus_register() calls __mdiobus_register() -> device_register(),
> device_add_class_symlinks() tries to create the class symlink under
> /sys/class/mdio_bus/dwxpcs-0, which fails with -EEXIST and causes
> __mdiobus_register() to fail with -EINVAL.
> 
> Should devm_xpcs_regmap_register() use a distinct prefix (such as
> "dwxpcs-regmap-%x") or share a common counter or IDA with
> xpcs_plat_init_bus()?

Yes, it probably should.

The easiest fix is to define the regmap bus name with a distinct
prefix, and "dwxpcs-regmap-%x" as suggested seems reasonable.

I will make this change for version 2 of this series.  I will also
add "REGMAP" to the name of the bus:
         bus->name = "DW XPCS REGMAP MCI/APB3";

					-Alex

> 
>> +
>> +	/* MDIO-bus here serves as just a back-end engine abstracting out
>> +	 * the MDIO and MCI/APB3 IO interfaces utilized for the DW XPCS CSRs
>> +	 * access.
>> +	 */
>> +	ret = devm_mdiobus_register(dev, bus);
> 
> [ ... ]
> 
>> +}
>> +EXPORT_SYMBOL_GPL(devm_xpcs_regmap_register);
> 
> [ ... ]
> 

