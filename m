Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124222;
	b=lRnp+9JuHyz0mkYj5DXQGluYN2J8j8zzoiknDSXLnE1MIwULjm8HVk5CCXQidICgy5Xh
	 p8aR/5068liOr4q+fYF6ij5mjYqUhxOjiUCJpv7YDxPBxrZLc/tC+yVGUf9YG8FUsdOFe
	 l0975saJee89IrfOtO2TeM73oYUjBcYerG6qqDf02FB96FLenUPtj4CjD+Ufq9joWH0Nh
	 Xiqa+JrDGgpLOY2zxVI90vTjzBHNhnMpQjAbkyhpYgsJfjx+nsI2cM5Bbhi3vxLa4l6k3
	 jmMW+/fu+BbGeVOZV90McG0XSlOUPr1/keedcqR8zejEgtDQa3I8Z23nYmpi6KB5vCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
	b=DcVI8KGQgiEA7pdu/plAOxn7MmUTMiPmBPtzfk/SkKPRUmmZqXb0qDnDdjvr3rYzwwWh
	 UWeBy60FL4RYhS4MPriAUtaNdUEEOT+JPBm65DVqHctSdBKW42zbx3hTttLBMUoVogBGb
	 0XKkDKRUYv/jEvjC4q5a0D/rOYSMJwkg6gcRe2nMdvf7PvYWQfJXC1iJKK6VVMxNwfynF
	 rH/7yKn+9Ou5sDEgDLvJjZFNjT71Tb7uN0DFeFaxRGhvEasDQ+V9dTWa0Kfhyl1bVBAzJ
	 6OAfE8KDmGePu9ax2bekQvpNivalIO2suxOxKG+FvEjTDtNAxLmhsMo44gpn23C7IGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0rgsStv;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E71606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 14:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0rgsStv
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b271e573adso1364599b3a.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 06:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124221; x=1798729021; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
        b=h0rgsStv7PACAnf0WNhGkpzzk65vguhRmsbeFy/1OzlkmP8LjlmS7casgQsbjh5NH4
         H3OfYw1HILSQpF6NccVOYwmRpIY4RnvJ96uSF7FI7PdmlEoybvjKiIEkHjWe+mJxHnFm
         vV//p9gnOg9nzFWpMxDN/k2gFXZgoCbCTT+fqHOBw17qmYADRt/tCcME7lMqwIb3ysMF
         HME8n9apxeiVo02H2mrEYe2cIsBQAzRxS6T/I+6u3KOiX8JnsnWo0TchbteDFrRQ75hJ
         +9FNtFWV7FXfzPSw/MRHcKfzuRwCkHprjeK5x2UBqERsZT4P0nZJnSGCSpkqVwPkFIRF
         UEhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124221; x=1798729021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
        b=2BI9iELNs1/AJedtsXz1+ZIwHHeQ0Wz8lALDjn7A/0zcnE9Q5XuDf+5BN6sO19G3Rw
         Xpizh2WX4Na+xzA0M9FeHN0YxLcZwMhiO+HsIc/KOa1Gdm/fBFAc3bOkGh84FOchzTAt
         yiR0ZAA49x0MmcCv2FrULsLgqlVo36wHUASXsq2Mi+rgEAPC61W1G8Kcz4kOTYDxUnl/
         nvoyWAtYwpsObfpMv2gmY59mBdnS0D2P8VodgkDK5dvEzbt6bJ91nAQu/mgk6sVguYbO
         vyBppDL77XoxtUyzlREg/DsCsunCXkUMEX200IYu+1DAL6Wx+qSA+WH0Tqx+YmqNKRnC
         TfoQ==
X-Forwarded-Encrypted: i=1; AL+hErHvjIW/ysla1YWaXss81fZJ0daV1/jX/tl7MZYgysdjcVzO0tTfbGcFdeH6HgIw9EH9ztHHzYzn59iJ0rDMAx0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIojftnbXZOcFwhnkJiDgp2QBRrGxcHvSqnokR9mOGd6QXL78P
	Gs+MbxZD0yqRiKnsPfWkVXfyuCh/ltmVbAQIK6kZV28m8QYXPCq8xM2p
X-Gm-Gg: AZFdTZeMne13l8/GyZt+WtKuFhkbB+xcfdg/Bck+12VOUhojfUhe2gkmMVGgtzmcaHQ
	C511xHyS4XmH9VwpESes9PSZDWisUYjBzkRlX2fidFmxSV16MCOShByz4yw4/qiE1Uz/x7Rzuvp
	sCZSnnWwc+7yLkVp9AtEAv/9JbO/BTrto5yBuIKy0O8oqUCpyJ2RK1A5GqOWhYUQDzJT9Sn0qwH
	RLl4NgyWfarr2Llyisk/iQskqmxjFv6v78B4Xvvv7VdV1TkTOcBzdQi8dK00Mz8wRCPxdLvxKfZ
	/RFIZp0KE73i3oC/r+sCwJ/2Gq/Si9VxwINEpOCWTLNJqAihImIV1j4xt40sBIuwwixZpQdlyuf
	gaVP1xE5tXm4yC7mCxJ0bQBIi1qqNzWXX5uRVhRoxhgQ9PtsIo2S3cCLzypblu+Ggo5CAxijd20
	90qnW+eN3QSIhyrwCiydv6w1inlMwmQ297Ht0JW4nJTZRvq7AQphkiRKMoMEJfCT1UoEl0sBTfu
	6xkyl2y59xY7BnWqW+PjVheN6BlNcJtIU+FnBuZM4o6Mqev+tc/Z22B+E6qJ+gA83vPechWR7OC
	/eVLt+0LYXO4slUNuaAFyYV0W/4glcZjGehhglvUso3UzC9m98GzSSEW9x1YY09j3HDE5A==
X-Received: by 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3bbbb4c6810mr8035415a91.24.1798124220648;
        Thu, 24 Dec 2026 06:57:00 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm7012190a91.6.2026.12.24.06.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 06:57:00 -0800 (PST)
Message-ID: <9e4f23f8-9f45-4277-a05a-fc15ff608bcd@gmail.com>
Date: Thu, 24 Dec 2026 22:56:52 +0800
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
Subject: Re: [PATCH v3 03/14] ext4: introduce CONVERT_PENDING extent status
 type
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280189@kernel.org>
 <ayjcrAgbuY9OQqZO@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <ayjcrAgbuY9OQqZO@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/21/2026 4:00 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 08:58:47AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] ext4: ext4_es_cache_extent() evicts unwritten extents on
>>    CONVERT_PENDING
>> --
>>
>> commit 05c41f5fba64f793567e835052afb91965f7ddb7
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: introduce CONVERT_PENDING extent status type
>>
>> This commit adds the EXTENT_STATUS_CONVERT_PENDING extent status type to
>> track unwritten extents with in-flight I/O awaiting endio conversion,
>> keeping them in the extent status tree under memory pressure and allowing
>> them to conflict with on-disk unwritten extents during caching.
>>
>>> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
>>> index b7fb8502f9d46..ac9ba117c64ca 100644
>>> --- a/fs/ext4/extents_status.c
>>> +++ b/fs/ext4/extents_status.c
>>
>> [ ... ]
>>
>>> @@ -1076,6 +1080,15 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
>>>   	    ext4_es_type(&chkes) == EXTENT_STATUS_DELAYED)
>>>   		return;
>>>   
>>> +	/*
>>> +	 * An ondisk unwritten extent is allowed to conflict with
>>> +	 * convert_pending since the latter signifies an ondisk unwritten extent
>>> +	 * about to be converted to written due to endio.
>>> +	 */
>>> +	if (status == EXTENT_STATUS_UNWRITTEN &&
>>> +	    ext4_es_type(&chkes) == EXTENT_STATUS_CONVERT_PENDING)
>>> +		return;
>>> +
>>>   	ext4_warning_inode(inode,
>>>   			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with existing [%d,%d,%llu,0x%x]\n",
>>>   			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,
>>
>> [Severity: Medium]
>> Can this silent return leave preceding unwritten extents evicted from the
>> extent status tree?
>>
>> Suppose an on-disk unwritten extent [0, 1000) is split in the extent status
>> tree into [0, 500) unwritten, [500, 10) EXTENT_STATUS_CONVERT_PENDING, and
>> [510, 490) unwritten.  When ext4_cache_extents() caches [0, 1000),
>> ext4_es_cache_extent() calls __es_remove_extent().
>>
>> Because __es_remove_extent() removes entries incrementally, it erases the
>> matching [0, 500) unwritten entry before returning -EINVAL on the
>> EXTENT_STATUS_CONVERT_PENDING entry.  ext4_es_cache_extent() then skips
>> __es_insert_extent() and returns silently here.
>>
>> The [0, 500) range stays uncached until endio clears the pending conversion,
>> causing repeated extent status misses and EXT4_FC_SNAP_ERR_ES_MISS fallbacks
>> in ext4_fc_snapshot_data_ranges().  Stopping at the first pending entry also
>> masks any genuine status conflict after it.
> 
> Hmm so I've been thinking a bit about this and yes it's unfortunate to
> have the entry dropped when caching but there are a few things that make
> it not that big of a problem:
> 
> 1. The fact that we have this state implies the write/falloc paths would
> already have read the leaf extents from disk and cached them in the es
> cache. Which means chances of ext4_es_cache_extent() running are pretty
> low for this leaf/range and will mostly show up when the es cache is
> reclaimed or when the leaf ex bh is reclaimed or becomes unverified.
> This means we are probably in memory pressure scenario which is not a very
> fast path anyways.
> 
> 2. CONVERT_PENDING entries are short lived, they shouldn't exist for too
> long and we should eventually be able to cache the extent back.
> 
> Although we can do some smart caching around here, I think its okay to
> let it be for now because of the above 2 reasons. In case we do see this
> affecting performance in real world scenarios, we can revisit. Thoughts?
> 

Yes, I feel the same way. This report is not directly related to this
series.

Thanks,
Yi.

> Regards,
> ojaswin
> 
>>
>> -- 
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3
> 

