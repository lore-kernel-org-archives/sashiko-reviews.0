Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369943;
	b=EOtJwTLR5EU6wU8ruUHEL43upvcuGVR4R9ZJ+vLiEA3K/wyP/9XIVT2No0xvakRI18wJ
	 m2ToULq/nwUnNlj6dRcYf3Yro5LqXthyzsFi6Fz9C2x/tOxm6LaBJbmoV75S3WoCqOUg7
	 A40paJaahXLFfUtlZcbvz4bHuSFAlv3L50tfAijjyx8I5ujDPL+zOqSLu3GNRs0P7OB22
	 z4zOi8EkaagNtkpGnHhWnc7rB3Hs2PjcdmMIgp1LEhLTt2rm9hIMCYFLl2ZLSnQpeCc1M
	 olTLBHWBEhiHEg1eghmhCy/1XE8NPBIHJb1cOmKDj+GnCMS239lwE6rd4Ndmz1Q5M/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369943;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4j26wPIvplY5NZFAibfGUdl83zvA1X8YJofTGPj2Ic0=;
	b=yPdL+KjMoDywWRAQ0K6Z16S6qFLxeZ0uZTGA/Yfj5quOwUYCwycKOIhBcZZZNaT0mhqd
	 o6Z7k5RrGZcgCpVGedDaFLXskor/e78jdRltDDMiyy/2NlUYWaRlyLszTnLAcwESq9s2r
	 707q1TINnDGwW3wjZZ1b2cp3KKO6kqwu9RpEcP8E6l2HYgQZcIZmtO5dasjb0nPXlxa5q
	 j83TiIBfgzO7L6mQJLhNQD6r2nARfbydiq4hQ0FDO21Y4k6ANkTu0+nx3+pW5+oU2SurH
	 Jmz1Fx1mTAxJN4t/LajWVvlYCvYEOhvTXT1/joLCSDmhpQKZi8bt9idiiGNHz4x1gZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF035606A335
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 07:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF035606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07941131|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00564348-0.000892558-0.993464;FP=3707899935362518710|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kGV.iPP_1796369929;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kGV.iPP_1796369929 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 15:38:51 +0800
Message-ID: <248157bf-ccb9-401e-a1a8-fdc8da511966@motor-comm.com>
Date: Fri, 4 Dec 2026 15:38:49 +0800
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
Subject: Re: [PATCH net-next v18 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-2-kyle.switch@motor-comm.com>
 <sashiko-outbox-247369@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-247369@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/3/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: dsa: motorcomm: chip ID read before SMI reset in
>    yt92xx_register_switch()
> --
>
> commit 4dd56147d8289334bbc07f03f99e9d097c16b21b
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: initialize dsa_switch based on chipid
>
> This commit replaces the hardcoded dsa_switch initialization in
> yt921x_mdio_probe() with a lookup table indexed by the chip's major ID
> read from YT921X_CHIP_ID.
>
>> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
>> index 82f364986aebd..197dadb1046a4 100644
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
>> @@ -2699,6 +2699,68 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
> [ ... ]
>
>> +static int yt92xx_register_switch(struct dsa_switch *ds)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +	struct device *dev = yt921x_priv_to_device(priv);
>> +	const struct yt92xx_series *series;
>> +	u32 chipid;
>> +	u32 major;
>> +	int res;
>> +
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid);
>> +	mutex_unlock(&priv->reg_lock);
>> +	if (res) {
>> +		dev_err(dev, "Failed to read Chip ID with errcode: %d\n", res);
>> +		return res;
>> +	}
>> +
>> +	major = FIELD_GET(YT921X_CHIP_ID_MAJOR, chipid);
>> +	series = yt92xx_series_lookup(major);
>> +	if (!series) {
>> +		dev_err(dev, "Unknown Chip ID: 0x%x, or unknown Major: 0x%x\n",
>> +			chipid, major);
>> +		return -ENODEV;
>> +	}
> [Severity: Medium]
> Does reading YT921X_CHIP_ID here before yt921x_reg_mdio_reset() break
> recovery when the 4-frame SMI slave state machine is out of phase at probe
> time?
>
> Previously, the first register access happened in yt921x_dsa_setup() ->
> yt921x_chip_reset(), right after yt921x_reg_mdio_reset() realigned the SMI
> state machine (added in bc686737f555 ("net: dsa: motorcomm: Resync SMI
> slave before register access")).  With yt92xx_register_switch() running in
> yt921x_mdio_probe() before dsa_register_switch(), a misaligned SMI bus
> causes yt921x_reg_read() to return the 0xdeaddead sentinel (or a stale
> address), so yt92xx_series_lookup() fails with -ENODEV before
> yt921x_chip_reset() is ever reached.

will be fixed, the next version will move the MDIO reset to before

obtaining the chip ID.



