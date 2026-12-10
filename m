Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891725;
	b=VJhNEW6h69+RKWEsH9k2WnsMijL+g7ZOXwOiRiiXLI1xREv/AbyE1tb7nrZUF29Eyeh6
	 EjsJETfZpP/E/nF6fKZ4UsxPPc/gHo7ubuL9vYLBIjl+Ue25emIFeQNji1xW0ppELkOJy
	 I7fY2vDb/ykp/XsqdiVZc+zKgNPiWm02jpnGcHbKHCda9TnI2XCwUNOFzoq1yG9CzbO2A
	 C0uCVAyQ9KhpXBQBSjE6o8wOfyQ20a9ihU3/58/CN8Zu01brF0ahQqzUAbU1GIsQdPfKE
	 w8sQr6Mhv2F7zD+Ie9RCMofkuGVCkrbMpKUHhzj9pXV9QKAkNxXHhGIExg/4xxiTFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891725;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7Cep9E2q3Ofpm88LK1Cib1JsG9nbW2tyRw48qn48erg=;
	b=QAXp2QevLcIl5x8X1FsJ8i9ftecXXcpYQvX5R1sgx0opC/fQGPZt+xgLVZBsE/9mvYZN
	 UFz4GFPolNYF+7p9304+q5Ne4mMu12SwQOfloGrPUgKqqrx8JKe3Gj3ODqpi/z95gFhKu
	 DDQGZXeRNFu2xQQliJSE7DBoOkf0v+eXkb2cvRl6MKHiF31KzUbRVb8AG6YhUAXNqo900
	 ehn1uH7OknqlmNt2zar5dTqb+timYJG/+ekk8jv8IVwZQzDqR4S5qgm+LQ9HbDys5PCBc
	 A488qw4RtPGDS8jJIBAeM5VfXS3LstYW7CLBF9ZB4ON8XlQ+Q/CbuMzXXaplSUv/55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ysbBcSz+;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BCA606A33E
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BCA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ysbBcSz+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 38F79C08CB7;
	Thu, 10 Dec 2026 08:35:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C4D4B604ED;
	Thu, 10 Dec 2026 08:35:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B6E011ED1BE6;
	Thu, 10 Dec 2026 09:35:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891722; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=7Cep9E2q3Ofpm88LK1Cib1JsG9nbW2tyRw48qn48erg=;
	b=ysbBcSz+9oXcPVi6FNiUfqnTXC8q2Kihls/ro3cDPHZueXfwYpljlfwWQvP9YcepcKYVgx
	5fmA6vLsnMJ9mrnRzhxAPfsVw/KROpfW9/f4bs/Z/7UVuv2gj5qCnPdN45Mx3F7BTnRcuS
	Mepw98vjKHz1a73xfwNgz/lXX/XomTz2pUL9JCPJwpyBsJ4w9Lw3Jh/h7PDnL3yZ3134OS
	1b9GMaxwJAg7eM8TFhQFMcMMN2wRDrcIpUtove2dbKgckbqduddE2V4Fp9JRF0rMKWkEHz
	yzLIlWcHltAX/BVo2t2bFiPnR+CW2im4CJXOYVaWLVWy9mKOGhyhXiVDRaq1UA==
Message-ID: <a7afba88-2c2b-4a83-b8cd-47c1a7ef06de@bootlin.com>
Date: Thu, 10 Dec 2026 09:35:20 +0100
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
Subject: Re: [PATCH iwl-next v2] igb: report the EEE LPI counters in the
 ethtool statistics
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-260497@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-260497@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 09:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>   igb_clear_hw_cntrs_82575()
> --
> 
> commit 505a54dd1e0772009c8583f8d8cdb7a05a636ce8
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the EEE LPI counters in the ethtool statistics
> 
> This commit adds the clear-on-read EEE Tx and Rx LPI counter registers
> (E1000_TLPIC and E1000_RLPIC) for i350, i210, and i211 devices,
> accumulates them in igb_update_stats(), and exposes them via ethtool
> statistics as tx_lpi_count and rx_lpi_count.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index 140013b96a833..32a5a532d5c2f 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -7076,6 +7076,17 @@ void igb_update_stats(struct igb_adapter *adapter)
>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>  	}
>> +
>> +	switch (hw->mac.type) {
>> +	case e1000_i350:
>> +	case e1000_i210:
>> +	case e1000_i211:
>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>> +		break;
>> +	default:
>> +		break;
>> +	}
>>  }
> 
> [Severity: Medium]
> Should E1000_TLPIC and E1000_RLPIC also be cleared in
> igb_clear_hw_cntrs_82575() for e1000_i350, e1000_i210, and e1000_i211?
> 
> Because MAC software reset does not zero statistics registers,
> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() on probe, resume,
> and reset to flush all clear-on-read counters, including the
> device-specific registers through E1000_LENERRS and E1000_SCVPC.
> 
> Without clearing E1000_TLPIC and E1000_RLPIC there, stale LPI counts
> latched before probe (for example across a module reload or kexec) are
> folded into adapter->stats.tlpic and adapter->stats.rlpic on the first
> igb_update_stats() call, giving inaccurate ethtool LPI statistics.
> 
> Since igb_down() calls igb_update_stats() before igb_reset(), flushing
> both registers in igb_clear_hw_cntrs_82575() under the same MAC type
> check avoids losing active-link counts and matches
> igc_clear_hw_cntrs_base().

Yes this is on purpose. Other i350-specific counters aren't cleared,
if more needs clearing we should likely address that separately no ?

for these LPI counters, that would mean adding MAC type checks to know
which counters to clear or not...

I'll let the maintainers be the judge on that :)

Maxime
