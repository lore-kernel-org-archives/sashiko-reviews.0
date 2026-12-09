Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802375;
	b=vJ2VALXGgJlZhuu/7JX7JWY9+IG7/60+1yMqDmDXPcznK33kNCQHgfQo0AczhmenpmQb
	 j4ZLYU1OxO+DEyYLim+T4aZQ7T+U7324VgPJbA8PLs2y3rKivdrYSuhuR7u0S3G/lkuJe
	 qMmRmyN+Pmr4Sjo41DDHss87JzukwLUhHPQBjCBwEXo72w5+e1vP1K7qsY2c1YmfBHyeJ
	 e0CJsZCP/RJAqNOTo4ZLnJwffLhT3tkRHsowzA1RNV/0bJCq8ZnCJKvXNtmIhF3QjOmmA
	 +QV4g1Mi9CLdgANC0aT4ORe3lSCqDdl4SLJM8BmREuuXIuX3gvMEj9SZSd+pCD0KoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802375;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=jJeL1pyn+sK1V6Mfa4JtGtrRAZc7ecbnKRgL/D2QWbI=;
	b=K9X5pJ+KbLhZn10roGEfWlFI02jLKsD0rdcfk8xmivL30XkrOyfbwSj+w4DhIILunXep
	 CXOd3ZeFq3HcdFWRAmgYfeDuR6xzbVARQnpJEDJDt8lDny2rNClCvGjdCcedtRyzlwgKS
	 rJeBl7bCShTG2uAfovfhrbaODJh3m8LUVnMdAJFONt6TH1j4CwZVNkiDCKnwvV3csAFVM
	 3R0xfIUmKvLqWubnZkRtPka09MZxTMznD4KmVusfyyvSzg77QAsOm69aDdtbVkSnwUVmF
	 KJrRawyipiBbShwzod6entjrGVE7fkAm/7ni4VkrNXvZGYnfyezwXCRdLOtqgYnsluw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SafZBQY3;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF21A606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 07:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF21A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SafZBQY3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EC6EA4E41918;
	Wed,  9 Dec 2026 07:46:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1F0E601DE;
	Wed,  9 Dec 2026 07:46:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8880C11ED0052;
	Wed, 09 Dec 2026 08:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796802370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=jJeL1pyn+sK1V6Mfa4JtGtrRAZc7ecbnKRgL/D2QWbI=;
	b=SafZBQY3zcO36AWc61FhFy2mmOxeB5BECz3/IGKvFECM2SKOwOJT9ELJMcYKL7Wujsbz+O
	7+itwxeRhM+AdzSjWOHw5CWM8TiyEbuoawE6Rgx/WwdzXs+ml41taKCpa5DO0cfALaBaVi
	4mSnh8+OnWV9LwQsCwkwmYQv7uPZT6VucSEEJLEgu5lA2hh//galLTjTOnz+6XZ+EGDjd2
	0Ej734veFrAvt7LlqDuW6xF2ur2uQvZ/By1wZT5GvHyTd33Xx40VrL9hMeuBNDb8w0b+Ih
	jaKjaO64QuGtjU7G1n5UqFtzA/QEsGUAnACS2/BShislOTu9zDO8hZ/FE+o8DA==
Message-ID: <de6982c4-bcbf-4389-869a-7082284c70ca@bootlin.com>
Date: Wed, 9 Dec 2026 08:46:07 +0100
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
Subject: Re: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool
 statistics
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-253959@kernel.org>
 <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
Content-Language: en-US
In-Reply-To: <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/8/26 14:49, Maxime Chevallier wrote:
> 
> 
> On 12/7/26 12:58, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] igb: igb_update_stats() reads MAC EEE LPI counters on
>>   unsupported e1000_i354
>> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>>   igb_clear_hw_cntrs_82575()
>> --
>>
>> commit 13890fc938cd854d7091481d8845c86ea588e985
>> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
>>
>> igb: report the EEE LPI counters in the ethtool statistics
>>
>> This commit adds register definitions for the EEE Tx and Rx LPI counters
>> (E1000_TLPIC and E1000_RLPIC), reads them in igb_update_stats() on i350
>> and newer MACs, and exposes them via ethtool statistics.
>>
>>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>>> index 554652ea33bd7..e153b65e94c64 100644
>>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>>> @@ -6943,6 +6943,11 @@ void igb_update_stats(struct igb_adapter *adapter)
>>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>>  	}
>>> +
>>> +	if (hw->mac.type >= e1000_i350) {
>>
>> [Severity: Medium]
>> Should this condition exclude e1000_i354?
>>
>> In enum e1000_mac_type, e1000_i354 comes right after e1000_i350, so
>> hw->mac.type >= e1000_i350 matches it as well.  Unlike i350, i210, and
>> i211, i354 does not implement the MAC EEE register block and instead
>> handles EEE in the external PHY (as in igb_get_eee() and igb_reset()).
> 
> I'm curious to know how sashiko knows these registers aren't implemented
> on i354. I couldn't find a datasheet for it, so either it's been trained
> on private material, or it's a hallucination.
> 
> Maybe Intel folks can shed some light here, are these registers there
> on i354 ?
> 
>>
>> Reading E1000_TLPIC and E1000_RLPIC on e1000_i354 accesses unimplemented
>> MMIO offsets on every stats update and can report invalid counts.
>> Matching only e1000_i350, e1000_i210, and e1000_i211 on copper media
>> would align this with the rest of the driver's MAC EEE paths.
>>
>>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>>> +	}
>>
>> [Severity: Medium]
>> Do E1000_TLPIC and E1000_RLPIC also need to be cleared in
>> igb_clear_hw_cntrs_82575()?
>>
>> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() after link setup to
>> flush clear-on-read statistics registers.  Without clearing them there,
>> stale LPI counts from before probe or across a reset remain latched in
>> hardware and pollute adapter->stats on the first igb_update_stats() call.
> 
> Good point, I'll add the clearing

Looking again, only the base counters are actually cleared, not sure it makes
sense to add that to the clear list.

Anyway I'll respin with some version check added for i354,

Maxime

> 
> pw-bot: cr
> 
> Maxime

