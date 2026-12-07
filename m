Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685923;
	b=JQdGMSV5PBzepqG8xk2PTlH1KreWyT/FABdz4+S9QlMVQRmyvhWtlMXepIzhOyBbW0Dn
	 U2eKELjeJF7LnqdHumd14sPhTme1bdSRfmokUlmHLtJf6hL8kk3eCTxBzOepMX1Fsmq1p
	 8PfLauw8MfOzMomfR6BbZYckOFg28N7YxoDkxOTsWKbwn8ydEdhYNei6OkxK4otWdxMZO
	 fdISkqQHACI6+74iFbBgBvC4L37eZ3ceR81wacuvhk6VtAGt3th66tFkU8Tpo5xIO8QBq
	 peKXCZrnojBJrJXiTPmCl1C7rUUFuJLQptNJSeDy2NApINvSLm256qlPOpVDcZjYn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685923;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=a57JyAO2m/D6DPDtogNo9jg0nzfm/zDtDVlcgCnjil8=;
	b=CVPZAiuj0k//ZNi+0KS6MP1JN2g/OI2fTnu9H5RocsYYjqeB7Uq+jPZP9MQdAC+lRi66
	 UliB8IQNAWkdmsoUH4nCKXHiHzh4N+k3RfsP9jM1Twdtta3lUPYzyvYktJLCqArxkGmG4
	 /DAvECXl+g7Ru2llq4iujnbOsJqQjP7MVra2b3qFNlX/ljj4zPkXJSORaDBp/0fgAiOrZ
	 Tp44ILVCd90PfZTlyVMS3BU85wyXWBGuFlOcBHoOCxNen+nGgpiRRsSQgybdhXUsdu+Sr
	 99ymrxg20laGgNRYce1ld8ktVphZQhB++nCE8zXg1XDAhYc4+eDek8zWPgoKRf7NVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3k115WL;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28482606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 23:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3k115WL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=a57JyAO2m/D6DPDtogNo9jg0nzfm/zDtDVlcgCnjil8=; b=v3k115WLRMN2a/eALA9DrSXXFx
	XAidiPAfpVOreqeGIztbgundXW7rc63TKKdmqkAaaKd3veD1rTvIFw8S7t9+j8nBBIDSzpm/s+Yu9
	YyhT3XrxOxgs2cdAJDAK13YzZS+eSHken5V/6mfp16NPLhO76BmFUg3ZffvKac5vpwMWM1aohYfix
	s4eBB/3SRpuHthwTz4OEwb1w9l+4dmo9h+AwpUAFURA3L1imhng2tg8RwpeoX/2/0LPFcjmjStR5R
	q6H4COoSj4uJqSlfSYXXqfPFXzJWIe5I9We2rZ66i72K+wJo2/mke8oV5oJgrRTELcy1yXa4S/u2I
	c6bOx4TA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai5B-00000007jTa-3MPt;
	Mon, 07 Dec 2026 23:25:21 +0000
Message-ID: <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
Date: Mon, 7 Dec 2026 15:25:21 -0800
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
Subject: Re: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
To: sashiko-reviews@lists.linux.dev, Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <cover.1796675686.git.chris@chrisdown.name>
 <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
 <sashiko-outbox-255122@kernel.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <sashiko-outbox-255122@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 1:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] docs: kernel-parameters.txt uses informal slang word cromulent
> --
> 
> commit 62bf931b9e71c1c98ec6f564be553a617564846f
> Author: Chris Down <chris@chrisdown.name>
> 
> Documentation: kdump: Mention that the crashkernel offset must be aligned
> 
> This commit updates the kdump and kernel parameter documentation to explain
> that an explicit crashkernel offset must meet architecture-specific alignment
> requirements, or reservation will fail on most architectures.
> 
>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>> index dce9b8f3ae980..8a41b45b1e474 100644
>> --- a/Documentation/admin-guide/kernel-parameters.txt
>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>> @@ -1061,7 +1061,9 @@ Kernel parameters
>>  			upon panic. This parameter reserves the physical
>>  			memory region [offset, offset + size] for that kernel
>>  			image. If '@offset' is omitted, then a suitable offset
>> -			is selected automatically.
>> +			is selected automatically. Some architectures require
>> +			offset to be aligned, and will fail to reserve anything
>> +			if the alignment is not cromulent.
> 
> [Severity: Low]
> Should "cromulent" be replaced with plain wording such as "if it is not
> properly aligned"?  As informal slang, it may be unclear to readers of
> kernel-parameters.txt, especially non-native English speakers.

Yes.

-- 
~Randy

