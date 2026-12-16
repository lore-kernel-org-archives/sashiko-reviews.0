Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417331;
	b=c0oprwQmYkuPuB6Z705qJPmqDbfPNsIriePpJ/AZxeB36JoHM26rxdgUDcnRXp18RCzd
	 J1aHpY+aSLH40y4O+3fJJ1yH3Rb2Z6XMvOjF6Xa1d+/nJgHQjPKP0/eR+uw6yCaB9ZFue
	 tqZu8+dWuKztuhNQhrwa2b64HSkdT0+c4Xo/vRw8y33egcSfwyhdXePOMRdGLusfOm+Zu
	 q7M9i78PTWLM9yFPnEoSxrT8P8n0wNOj7cuOmP4cejp47YUlGoH6AruwYbiS9kBNjMRU3
	 SKQmmQxQEqduwueI64PebulbzZXwZfq6VA65F5g9cq2DJVA9kNS9v1cZiZrVrEZEI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417331;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=16kBBg4G+nSImP0BnT73pyG2O/cMyEn9FMdU+dBnQQw=;
	b=AjYi+5CUQlQ6SrgJW/R30dLmC17nmSKheuIengiegwimLdA5pQq3A+ZL/lS3GBiiO7J3
	 0YlGzsfJZpLVAsGZ4Qrh22NL86/yacVQbieedK2KbvBrXm7CfrvaWM/OREYRKqs22IxCu
	 uaa40mxglNBEQUKzICQjUNPSc+x7Ci40ui4oL/DcFhqsniQI5RZQ3alck2ep+OWRpIdXj
	 yREzaX/pORloTxMMj0gJTyUPQl8kMDTv/GolfDhTx4zDYBIpifFywbzSiZE5fshDdhFc4
	 X6oqh+z4YVgF+S+CQx8EAPUO64o7hubKBUmxmmwoQLE18sdEuwXdVlISgQ31WHQIEiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.101
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com [115.124.28.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7771B606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7771B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2651438|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.012889-0.000133709-0.986977;FP=13256098442417315344|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPHDWVZ_1797417317;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPHDWVZ_1797417317 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:35:20 +0800
Message-ID: <53629829-d1ef-4957-8cbb-11c3e9f357e2@motor-comm.com>
Date: Wed, 16 Dec 2026 18:35:17 +0800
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
Subject: Re: [PATCH net-next v19 5/6] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-6-kyle.switch@motor-comm.com>
 <sashiko-outbox-272328@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272328@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >= 8
>    modulo 8
> --
>
> commit 9c5d4949613aae974c206280919d91cd749d40f8
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: tag_yt922x: add support for Motorcomm YT922x tags
>
> This commit adds a DSA tag driver for Motorcomm YT922x switches using
> the 8-byte ETH_P_YT921X tag format, and adds Kyle Switch as co-maintainer
> for the Motorcomm DSA driver.
>
>> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
>> new file mode 100644
>> index 0000000000000..f4dd736cb7f54
>> --- /dev/null
>> +++ b/net/dsa/tag_yt922x.c
>> @@ -0,0 +1,128 @@
> [ ... ]
>
>> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
>> +#define YT922X_TAG_PRIO_EN	BIT(13)
>> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X_TAG_PRIO_EN)
> [ ... ]
>
>> +static struct sk_buff *
>> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
>> +{
>> +	unsigned long ports;
>> +	__be16 *tag;
>> +	u16 ctrl;
>> +
>> +	skb_push(skb, YT922X_TAG_LEN);
>> +	dsa_alloc_etype_header(skb, YT922X_TAG_LEN);
>> +	tag = dsa_etype_header_pos_tx(skb);
>> +
>> +	tag[0] = htons(ETH_P_YT921X);
>> +	ports = dsa_xmit_port_mask(skb, netdev);
>> +	/*To fill in the case where the port index is not 0 */
>> +	ctrl = YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
>> +	       YT922X_TAG_PORTS(ports >> 1);
> [Severity: Low]
> Can YT922X_TAG_PRIO(skb->priority) silently wrap skb->priority values >= 8
> modulo 8?
>
> YT922X_TAG_PRIO_M is 3 bits wide, so FIELD_PREP() masks skb->priority to
> its low 3 bits while unconditionally setting YT922X_TAG_PRIO_EN.  A
> privileged caller setting SO_PRIORITY to 8 encodes priority 0, demoting
> high-priority traffic to the lowest hardware queue.
>
> Mapping through netdev_get_prio_tc_map() when traffic classes are
> configured and clamping to 7 with min_t(), as lan9645x_xmit() does, would
> avoid the wrap.

Can  this version be left unmodified?

