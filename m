Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417063;
	b=TO9TfS6jUYA6R29l7sK135QVesOAhKazzbEyHRF4qw+zlweo11n/ZJKk+n8m9WmidrKh
	 nfQJCIBjf9qizUeEk7BGAm1xoB8z0zkVkZ2/4BgLAB2X4ym5NH7IM8DKxYje7y2U88Wux
	 bIDEIPP1hhlLWfh2VuIB+VtapvmEeJ5Agtec62LncPGGnql1piMSf6SE3bZ4JUVrM+HMS
	 XLtO0zwUvYwK4Y1q2tlOYs+h8jQ4wSs9IBJ6mP53k049CPoR5oi0kKJLf3jVTE29Zx3+L
	 v57cOmRqVPTO8JcEz90RWZsrX778fcnWGvykT4Oyr+xoQvXabuPt8xmcuukcugjk67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417063;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x1mA7qJ3X6hf6taxYZZM+pe6GezYGAlPyZdC1u3KWTE=;
	b=1MAOug4GXo65ZtgwWcPj1xa1ui6nzxuhYhoq4M2tAIQEsiK6N6IeEZhMhAUuQs3ecSEQ
	 HCSVynpUgscFaGCYNOi3CeEHZSAAQwPg0R2DLQuvRRf25fd+tgDJNKW90nJ1cjqhmIb57
	 iatZM8x+U0Mt3IGbCu+fgk7lZpX8Kb7BBrNyGbG5oQrdo6h8P7fTjjxJgws+hzH64xO3Q
	 RDEacHKGQVSVfifKvA+gdoYMDq0G2celEh8gCA5J1SKrXU8USFEpTEizZC3Ga/WRCyKSx
	 7+PELbIsbf65ZJYrhV1ts1XmvJ3Tnbz1qoJ3hdIlv8w44EwD97zLGx+uHxQLz7vmZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84121606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84121606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07872491|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00213994-0.000120913-0.997739;FP=2842533832278339462|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPGSTxJ_1797417049;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPGSTxJ_1797417049 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:30:52 +0800
Message-ID: <6ef3df6f-5e7a-4109-a666-75db43b87e80@motor-comm.com>
Date: Wed, 16 Dec 2026 18:30:48 +0800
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
Subject: Re: [PATCH net-next v19 2/6] net: dsa: motorcomm: use max_ports in
 series for port bounds checking
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-3-kyle.switch@motor-comm.com>
 <sashiko-outbox-272325@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272325@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: dsa: motorcomm: yt921x_mbus_int_init() omits claimed
>    priv->ports check
> --
>
> commit 002b632f962a3c30260d96a76b2f6e4e53e272a0
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: use max_ports in series for port bounds checking
>
> This commit replaces the hardcoded YT921X_PORT_NUM constant with
> priv->series->max_ports in the internal MDIO bus read/write bounds
> checks and phy_mask setup, adding a range check on max_ports before
> passing it to GENMASK().
>
>> diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
>> index a4062e6b0f000..e4f1f0cb3853a 100644
>> --- a/drivers/net/dsa/motorcomm/mdio_bus.c
>> +++ b/drivers/net/dsa/motorcomm/mdio_bus.c
> [ ... ]
>
>> @@ -167,7 +168,13 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
>>   	mbus->read = yt921x_mbus_int_read;
>>   	mbus->write = yt921x_mbus_int_write;
>>   	mbus->parent = dev;
>> -	mbus->phy_mask = (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
>> +	max_ports = priv->series->max_ports;
>> +	if (max_ports == 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {
>> +		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
>> +		mdiobus_free(mbus);
>> +		return -EINVAL;
>> +	}
>> +	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
> [Severity: Low]
> Does this actually validate max_ports against priv->ports as the commit
> message states?
>
> This check only bounds max_ports by BITS_PER_TYPE(mbus->phy_mask) (32),
> while priv->ports[] is sized to YT921X_PORT_NUM (11).
> yt92xx_register_switch() also sets ds->num_ports without checking
> ARRAY_SIZE(priv->ports), and this init only runs with an mdio DT node.
>
> A future switch series with max_ports between 12 and 32 would pass these
> checks and index out of bounds in priv->ports[].  Should the commit
> message drop the priv->ports claim, or should an ARRAY_SIZE(priv->ports)
> check be added in yt92xx_register_switch()?
okay, The next version will be updated to use the size of priv->ports 
for the check.
