Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628347;
	b=1VZjb+VQGXGYQbYfukjh+02biDpPTgcwM6aMjdW5GbGcxiNuCH5Qwh43TmX1k5IZCc52
	 KSlaP1mk09rJSrzRxOSKC98yP6IgrMxwFu21ESiY+6VDykOVOy3C7T2Wh7evrIg5O5+X8
	 KB/rU9hLyA59xua/IxwiFhdLRwJJmJoxEH7ATKDih9QZkhyScC7OXHyP7VmIbNWGYplwV
	 o1KkR1vUJggZdMdBqflCPOi8KbWTkXxh6a7FdYfBLbpl5KaDFlAE+n8QiIcyQ7dBhE2Ao
	 5NNW6UuU71Qe7wf7jMapRxsBMMYqr4poyiMyWfT9AdE2QmlsDdvVWyo0NmF3FNqi67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628347;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kMjc+cH4dEbgDsHtknpHtTHBtjYloGammAhV4tS4YB0=;
	b=pslV2d+TZkDp5e4S3XKFZva2qYd3FXVafqHwK3ELLkxe550CxBmZNoX4e/LfPglY198U
	 dw8pyIFghiLvaJMqK3D8DzPBRvl6Js1aJZp/ngeQLG4xA2nQb2lS6JJUWNjc5jSkT7Ai9
	 enqeNO7YkzUq/jgMHvM6V7g1L7eObqMMUspOExBOVFygrSYF03N+kkmRcWYGzgKfjcmmi
	 IWGcakyvy3pyDAt3rXyfBupKff4WmHrRr1pBi6bMbXTx8NwYtHd0XHF8vqoxlGugoNgZw
	 EnXMknjn8Ny3nueksGmUUudYbADL3Ru3ljxPRu32sQdvXTkoXLVrxO1cxrPzyYNar+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kiU94dix;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA221606A326
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA221606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kiU94dix
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IrnH6idgRfgje4i2qPCssiEqe9WdKMG9HkH0XPGu0YY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628344; v=1; x=1797233144;
 b=kiU94dixdI95dqi7dPF2EwK3vXm264NJwY1eZnOBk/8oaN6AupMk1vWT5+0x4sRrwq6IFvv2
 vu7VzM21Xchc4VoHZ8ozhuRqNcNjYbVSoThWvQCvBo/XKS/S/6Cd9fBD7+U6FETzqLZhoUNXle0
 KIV6ENgXvDl/kGw1GZQxiHsw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 96604a377fa94ab3;
	Mon, 07 Dec 2026 07:25:44 +0000
X-Mizu-Trace-ID: 96604a377fa94ab3
X-Migadu-Flow: FLOW_OUT
Message-ID: <9c0df715-83a6-4d34-9815-28b4ea92ef66@linux.dev>
Date: Mon, 7 Dec 2026 15:25:26 +0800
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
Subject: Re: [PATCH] Input: atkbd - skip deactivate for HONOR XWC-P's internal
 keyboard
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261207-honor-v1-1-bec5533ede5d@linux.dev>
 <sashiko-outbox-253484@kernel.org>
Content-Language: en-US
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
In-Reply-To: <sashiko-outbox-253484@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/7 15:23, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] Input: atkbd: commit message and comment disagree on HONOR XWC-P
>   model name
> --
> 
> commit b22929336e19146d3f2a722676539240f5000161
> Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
> 
> Input: atkbd - skip deactivate for HONOR XWC-P's internal keyboard
> 
> This commit adds a DMI quirk entry to skip atkbd_deactivate() on the
> HONOR XWC-P laptop.
> 
>> diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
>> index 019cfa8553f91..9e77abcf6031b 100644
>> --- a/drivers/input/keyboard/atkbd.c
>> +++ b/drivers/input/keyboard/atkbd.c
>> @@ -1919,6 +1919,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
>>  		},
>>  		.callback = atkbd_deactivate_fixup,
>>  	},
>> +	{
>> +		/* HONOR MagicBook Pro 16 2026 */
>> +		.matches = {
>> +			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
>> +			DMI_MATCH(DMI_PRODUCT_NAME, "XWC-P"),
>> +		},
>> +		.callback = atkbd_deactivate_fixup,
>> +	},
> 
> [Severity: Low]
> The commit message refers to HONOR XWC-P as "HONOR MagicBook 16 2026",
> while this comment labels it "HONOR MagicBook Pro 16 2026".  Should the
> commit message and comment be aligned to the accurate model name?
> 

Apologies for this oversight; I will send v2.
