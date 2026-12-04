Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370201;
	b=EIRpbEapceiSm59gayZCXWXNurch3krQ+93Paqf/Srvz9BZMUBgTNtJFYlOeEFiVUqGa
	 DyqNxzxuGVGupti3NRwqKq25r7qTAfhpekVo3AkZvld37fugmvoVHpskckgmSxer58r5U
	 uLhhEQZ5vb/vkM+ukj9ty5zSyean/wm628RHgRnNt0E+TFNmTLDepicWipCqot7Utohhh
	 F2yBtfMAT0fuPx6/QBC39TkLX+5eklseuGlXflFomau9pAbMK3AFB3oU3gTuwKJRBne+u
	 yuwLkhw1pJ3wIyMayqShfkj5RMIlsbdav6dz5PzgZzqwe41AvaeKWZzVbVXShZgAaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370201;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YoZHY73iinl8YKoGwwsi3VD5QDdYJ5oD2lt+V2t2xzI=;
	b=y7zv6GU02RvT/PW6auvy64jbE+DZzwGUaMMssEb2yG1IN+6n0oFkdW7yPdSV6vvqElTo
	 5OVQbAhNSZLZ+dO3WEW0+j8mzn+gRAl0ywbFl7ymwEXAFqtKxm8evgqSmXHN1KVp60QkZ
	 YhokJhh/p6qUoWBY8Zi37Rb+NBu2GI/xjwgHjbyR6RIMzYQtqmhY1N+rPfdGNewq+p5rQ
	 iShWHv8T2kyc94idx8Dw93+NyJH1p8ZIkoLEwm2fa8SmwiIISuWPdrUoYN7AeDKn1TVGm
	 UxpJbACZTvZQ0z6QiqTeHvfaE/kih7Q+JkxlSVcDNboANXaseJMLMwvXVBsLO9bbi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D789606A33B
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 07:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D789606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07631796|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0273366-0.000126147-0.972537;FP=16392875976997641874|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kGQzmNm_1796370190;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kGQzmNm_1796370190 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 15:43:11 +0800
Message-ID: <f08a7c0b-4b9f-4492-a790-1e99f65d98c4@motor-comm.com>
Date: Fri, 4 Dec 2026 15:43:09 +0800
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
Subject: Re: [PATCH net-next v18 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-7-kyle.switch@motor-comm.com>
 <sashiko-outbox-247374@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-247374@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/3/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] net: dsa: motorcomm: missing teardown op in
>    yt922x_dsa_switch_ops
> - [Medium] net: dsa: motorcomm: missing mbus_int cleanup in
>    yt922x_dsa_setup()
> --
>
> commit f80302457342f670aeeea79ebb7ed0ba554f1c97
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: Add support for Motorcomm YT922x
>
> This commit adds basic DSA switch, phylink MAC, and SerDes PCS support
> for the Motorcomm YT9224 Ethernet switch.
>
>> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
>> index 197dadb1046a4..2a684beac408e 100644
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
> [ ... ]
>> @@ -2699,6 +2718,480 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
> [ ... ]
>> +static int yt922x_dsa_setup(struct dsa_switch *ds)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +	struct device *dev = yt921x_priv_to_device(priv);
>> +	struct device_node *np = dev->of_node;
>> +	struct device_node *child;
>> +	int res;
>> +
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt921x_chip_reset(priv);
>> +	mutex_unlock(&priv->reg_lock);
>> +	if (res)
>> +		return res;
>> +
>> +	/* Register the internal mdio bus. */
>> +	child = of_get_child_by_name(np, "mdio");
>> +	if (child) {
>> +		res = yt921x_mbus_int_init(priv, child);
>> +		of_node_put(child);
>> +		if (res)
>> +			return res;
>> +	}
>> +
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt922x_chip_setup(priv);
>> +	mutex_unlock(&priv->reg_lock);
>> +	if (res)
>> +		return res;
> [Severity: Medium]
> Does this leak priv->mbus_int if yt922x_chip_setup() fails?
>
> yt921x_mbus_int_init() allocates and registers priv->mbus_int with
> non-devm mdiobus_alloc() and of_mdiobus_register().  Because
> dsa_switch_setup() does not call ds->ops->teardown when ds->ops->setup
> fails, returning directly here leaves the MDIO bus registered with
> mbus->priv pointing to priv after yt921x_mdio_probe() fails and devres
> frees priv.  Unlike yt921x_dsa_setup(), this error path does not call
> yt921x_mbus_int_cleanup.
>
the mbus_clean code will be added for 922x driver in next patch.
>> +
>> +	/* switch sds pcs setup */
>> +	yt922x_pcs_setup(ds);
>> +
>> +	return 0;
>> +}
>> +
>> +static const struct dsa_switch_ops yt922x_dsa_switch_ops = {
>> +	/* port */
>> +	.get_tag_protocol = yt922x_dsa_get_tag_protocol,
>> +	.phylink_get_caps = yt922x_dsa_phylink_get_caps,
>> +	.port_setup  = yt922x_dsa_port_setup,
>> +	/* chip */
>> +	.setup   = yt922x_dsa_setup,
>> +};
> [Severity: High]
> Should yt922x_dsa_switch_ops set .teardown to clean up priv->mbus_int?
>
> Without .teardown, dsa_switch_teardown() never unregisters or frees
> priv->mbus_int when the switch is removed in yt921x_mdio_remove() or
> when dsa_register_switch() fails after setup.  On driver unbind,
> yt921x_mdio_remove() destroys priv->reg_lock and devres frees priv while
> priv->mbus_int remains live in the MDIO subsystem, causing a
> use-after-free in yt921x_mbus_int_read() and yt921x_mbus_int_write().
>
will be added in next patch.
