Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562435;
	b=bAEctd4RTDYTFSGGko5Nd+Iaq9xTVRMPIPJeJzauyVFrrJ9dlLlOiE5LMCScAiT/+9T+
	 1KyA3kb8+N+05g6G5vMRDrGWEygVE/Rd5ZwIZXOgc44E1AEmL6VnWYmy/uuSGF/QhvdXG
	 kpBk4sIyL3OC4bb7Ftr5OnsPKw7BrPMkGzWmDw5+pkpus/M77oZvPTUXvSVyek9EfDeDN
	 zEt23vsJsQ46NxjjpbgPDtMUOL8MgAzKpz2KJaMhsx3DK6dQCFvzsXYt9ulJ9yBu7Pgyi
	 ekZED7GO0S98LucjMPZt3Z9bVXzEncN9Se+X5NtsFnHo/TCHUQ9T/FjsGN3i1o57oBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
	b=0sVgRkRhZvMTTXsm3mHjBVCJd+TiuNyf8FvqVmZYY8b8mS6zYLWbI08QLFKN7LF39Y4o
	 NvpDMIJrc2YvvXQzqNmTQQkhkUDpIqwhUSRldhI4iU+VcUjIAURjww6iifXZQ+ztFwEGq
	 FLAVVOFpd5wEKGTLwSEGF0rOsiOJBFSh45gAbxXebPcxVbMO79n2vn+Z8xcOL/5vhkEA2
	 Jnk5QKsW7b4EXjEZ7WexfJQFqhiM7A+LY9gd0vwBzXwS8rttgY/Uq4kYRUTOpGuClFZKG
	 KA7i7suvE6Yfhul4HO53atDVB4G7/rAYAGoiWm61nkIbqa5bIM0lkcaSvcACTQ16F0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=baKCPgNl;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D426606A331
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D426606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=baKCPgNl
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866259bd6eeso950945a34.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797562434; x=1798167234; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
        b=baKCPgNl9a/ekd88dMk5b7AB4InlCFaRUg+/Nz/is09n20mzMQiHFhwq+P5xAGbNCn
         C5m6CWZ6WMXESf9gq6ACYmoUbA+yAzRMtW/3ddWacrgL91azi31ruIPou5+WBgmyDOlx
         l5vsSSwBjWlyR+Mbn1D2n7Vz+afLc54EEZw8vEYt2VrFwr3jq00vqXhop9tBk8D4Mnwe
         UMMRlBtRlrrQrgazCZRC4rJBwRB9EcDomuslnrZWvI65pY4H8rZLyguECoaWRXws72Qz
         FaCrn8F99AOEbbJhJsuDadOzdsQiF39NpSjTsgr7aOK4U7Ct/RbU50ZyWbgilbGMd3w0
         VaPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562434; x=1798167234;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
        b=PxFpwnxgALg60SFsxPTemlj1WNu2A4S80wYaMWVLjgYLAD3dD/oFnmZa2I+lukPs7w
         Oblo+sBziZ9lQ0jDdUMJHpZaLetvjK1h7JjDTePbC2uA4A5rVLzNSrcOa4kDTpFhr+Zs
         ewD1GZrgk2xaXX95T/P5U33C1H4PhUe+SXd+GvCGy4XhGjPVdHvAv6BdMcLc296gAMMB
         q6rGDalkiGMEasjkk9MC4UsKIGpgv+j93T8Y+1vinInHqoRfgcsyTr8gZybp/NqnALj9
         KvKPlGrMhDB95jd3+Lfn/zwNNw0F0+dVPPzR9geLBCEs4vHxD2j3iYrNpFHrVCgWNLPu
         uamQ==
X-Gm-Message-State: AB4q+uENgyUsMSWyeHPSgNvhrR4pmI7Xr2I6nlHs2lPd2fi7kOUH5Gwk
	BmFGgzA1Jh9ROtvLskouv1o7Dif+JDPrhuvExbwXlpXrHJ2ZICNnSCjLWb3PutbqwzVQyYdyV5r
	makF4i9k=
X-Gm-Gg: AZFdTZeV8KyOktqSF9zDXI1fHV9F/aAkueFapUZXLir9zbPdc/esRIgTf05xGHoeWK4
	fy2dJlfTUelSqt9FY3CGQvZQdVghDxy5iLkdRhMvvh99z3gFMoEi982uTwdIaNvrVdmK5CFGpjZ
	Z8fyjUtRBnBxTUGAh5LgBsYYbcGDlWIs2VpUr1W0okMydwtsTLoP7zIDjs/opz1B7JbHlx6Fu2M
	fbr7AQQsA93i8mRWHsfuoU90uI3Tx81HKUmHqS+ubyrBFTKEyTc/1qM/ASACnIxpo/O5XwMr1yM
	eN4JMAwZQ+7smb6ikFQpnYSc16VO5DS2jxVMqBI4Ie/SSj+u+H/bJ4KyHWlW5v20GMAWEWo+ikP
	FlzQyZHwetFBiJvCOoEOfiprKsoYRzlQPvHN+xoO743EloIf5Bnt+H876P2f1wwT28icU1q63Tq
	NWI3V9UKjpXYUHcV2mZu6/ll5leBSRBwHy53xPLWNiPWe2MSnW4yIaOLQu7nAdS2WiG62cjWKnL
	rz2E7K2PKyevdV1KcyEOQCCojlHJ7P8QAzv3iv7ooqZ2bRyzy5SM2nckKOmu6OuArfXV1XrQdie
	Ck5nv/o2wFi56HWmCXpRQ9lvUBfJSeqQYWXWsyiqwTY+pZmDypBqMA8=
X-Received: by 2002:a05:6830:719b:b0:862:a901:21fe with SMTP id 46e09a7af769-86630507e3emr3072521a34.29.1797562434161;
        Thu, 17 Dec 2026 18:53:54 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm10772354a34.22.2026.12.17.18.53.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:53:53 -0800 (PST)
Message-ID: <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Date: Thu, 17 Dec 2026 20:53:52 -0600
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
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <sashiko-outbox-178430@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178430@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [High] net: stmmac: tc9564_reset_names mismatch with DT binding reset-names
> - [High] net: stmmac: stmmac_get_platform_resources() zeroes DT MAC address
> - [Medium] net: stmmac: tc9564: unconditional reset and clock disable in suspend breaks WoL
> --
> 
> commit d94523eb7296bd3578512ea2f1d63c42d3751631
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: stmmac: support the TC9564 SoC
> 
> This commit adds stmmac glue layer support for the Ethernet XGMAC
> functionality on the Toshiba TC9564 SoC via a platform driver bound to a PCI
> endpoint bus node.
> 
>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> new file mode 100644
>> index 0000000000000..21098f91e3bbf
>> --- /dev/null
>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> @@ -0,0 +1,590 @@
> 
> [ ... ]
> 
>> +enum {
>> +	RESET_ID_MAC,
>> +	RESET_ID_XPCS,
>> +	RESET_ID_PMA,
>> +};
>> +
>> +static const char * const tc9564_reset_names[] = {
>> +	[RESET_ID_MAC] = "mac",
>> +	[RESET_ID_XPCS] = "xpcs",
>> +	[RESET_ID_PMA] = "pma",
>> +};
> 
> [Severity: High]
> Should the entries in tc9564_reset_names include the "-reset" suffix?

Actually, no, I think it might be better to update the devicetree
binding to *drop* the "-reset" (and "-clock") suffix.

But regardless, the binding and the code (and DTS) need to be
consistent.


My recollection is that there was a preference to *not* include
such redundant information in symbol names (i.e., don't call a
reset "reset-foo", just call it "foo").

Rob, Conor, am I wrong about this?

> In Documentation/devicetree/bindings/net/toshiba,tc9564-xgmac.yaml, the
> required reset-names property items are defined as:
> 
>    reset-names:
>      items:
>        - const: mac-reset
>        - const: pma-reset
>        - const: xpcs-reset
> 
> When tc9564_dwmac_probe() calls tc9564_reset_init() ->
> devm_reset_control_bulk_get_exclusive(), the reset lookup matches each
> td->resets[i].id against the device tree node's reset-names property. With
> "mac", "xpcs", and "pma", won't reset lookup fail during probe on a
> binding-compliant device tree?
> 
> [ ... ]
> 
>> +static void tc9564_mac_disable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(reset_control_bulk_assert(ARRAY_SIZE(td->resets), td->resets));
>> +
>> +	clk_bulk_disable_unprepare(td->clock_count, td->clocks);
>> +}
> 
> [ ... ]
> 
>> +static int tc9564_dwmac_suspend(struct device *dev, void *bsp_priv)
>> +{
>> +	struct tc9564_data *td = bsp_priv;
>> +
>> +	tc9564_mac_disable(td);
>> +
>> +	return 0;
>> +}
>> +
>> +static int tc9564_dwmac_resume(struct device *dev, void *bsp_priv)
>> +{
>> +	struct tc9564_data *td = bsp_priv;
>> +
>> +	tc9564_mac_enable(td);
>> +
>> +	return 0;
>> +}
>> +
>> +static int tc9564_probe_config_dt(struct tc9564_data *td)
>> +{
>> +	struct platform_device *pdev = to_platform_device(td->dev);
>> +	struct device_node *np = td->dev->of_node;
>> +	struct plat_stmmacenet_data *plat;
>> +	phy_interface_t phy_interface;
>> +	struct device *dev = td->dev;
>> +	int ret;
>> +
>> +	ret = device_get_phy_mode(dev);
>> +	if (ret < 0)
>> +		return -ENODEV;
>> +	phy_interface = ret;
>> +
>> +	/* The platform structure is allocated with devm_kzalloc() */
>> +	plat = devm_stmmac_probe_config_dt(pdev, td->res.mac);
>> +	if (IS_ERR(plat))
>> +		return PTR_ERR(plat);
>> +
>> +	/*
>> +	 * Core driver cannot deduce or validate fifo size because the bits
>> +	 * that provide FIFO size only worth in powers of two.
>> +	 */
>> +	if (plat->rx_fifo_size == 0 || plat->tx_fifo_size == 0)
>> +		return dev_err_probe(dev, -EINVAL, "fifo size is not set\n");
>> +	if (plat->rx_fifo_size > TC9564_RX_FIFO_SIZE ||
>> +	    plat->tx_fifo_size > TC9564_TX_FIFO_SIZE)
>> +		return dev_err_probe(dev, -EINVAL, "fifo size too big (%u/%u)\n",
>> +				     plat->rx_fifo_size, plat->tx_fifo_size);
>> +
>> +	/*
>> +	 * toshiba,tc9564-xgmac is *not* compatible with snps,dwxgmac because
>> +	 * generic drivers cannot possibly work on TC9564 (without clocks
>> +	 * reading registers wedges the bus). However, without snps,dwxgmac,
>> +	 * devm_stmmac_probe_config_dt(), can't figure of the core type and
>> +	 * won't parse a couple of extra properties. Let's handle that here!
>> +	 */
>> +	plat->core_type = DWMAC_CORE_XGMAC;
>> +	plat->pmt = true;
> 
> [Severity: Medium]
> Does calling tc9564_mac_disable() unconditionally in tc9564_dwmac_suspend()
> break Wake-on-LAN?

This is a good point.  I haven't personally tested WoL, so I don't
know the answer, but I also don't know what specifically must be
kept enabled for it to work.

> In tc9564_probe_config_dt(), plat->pmt is set to true. When Wake-on-LAN is
> enabled via ethtool and the system suspends, stmmac_suspend() programs the
> XGMAC receiver and PMT wakeup registers via stmmac_pmt() and keeps the link
> active via phylink_suspend(priv->phylink, true), before calling
> priv->plat->suspend().
> 
> Because tc9564_dwmac_suspend() unconditionally calls tc9564_mac_disable(),
> all three resets (RESET_ID_MAC, RESET_ID_XPCS, RESET_ID_PMA) are asserted
> and all clocks are disabled without checking device_may_wakeup(dev), which
> clears the programmed PMT state and shuts down the receive path.

I will investigate this further, and will find out what is required
for Wake on LAN to work.  For version 2 of this series, I will either
*not* set the "pmt" flag (for now), or will ensure that Wake-on-LAN
is working correctly (which might imply adjusting what happens to
clocks and resets on suspend).

> 
> [ ... ]
> 
>> +static int tc9564_dwmac_probe(struct platform_device *pdev)
>> +{
> 
> [ ... ]
> 
>> +	ret = tc9564_probe_config_dt(td);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = stmmac_get_platform_resources(pdev, &td->res);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to initialize stmmac resources\n");
> 
> [Severity: High]
> Does calling stmmac_get_platform_resources() after tc9564_probe_config_dt()
> wipe out the MAC address read from the device tree?
> 
> In tc9564_probe_config_dt(), devm_stmmac_probe_config_dt(pdev, td->res.mac)
> populates td->res.mac from the device tree. However,
> stmmac_get_platform_resources(pdev, &td->res) is called immediately
> afterward, and it begins with:
> 
> drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_get_platform_resources() {
> 	int ret;
> 
> 	memset(stmmac_res, 0, sizeof(*stmmac_res));
> 
> This zeroes the entire td->res structure, including td->res.mac, before it
> is passed to stmmac_dvr_probe(). Should stmmac_get_platform_resources() be
> called before tc9564_probe_config_dt()?

This is a good observation.  Yes, it would be best to have that
structure be zeroed *before* we fill in any of its sub-fields
(like the MAC address).

I'm going to have to review this more closely to make sure the
order of things gets done correctly.  It might be as simple
as reordering those calls, but I want to look in detail at
what these calls do to resolve this.

One way or another, I'll address this issue (and any similar
ones due to this ordering of things) for version 2 of the series.

					-Alex


> 
> [ ... ]
> 

