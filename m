Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294466;
	b=ZrR1IQF24uyCOrNxvOPuYzKD851D4j7dcaE3SJkWgnue8cuJMOmxboLpZCo4m6yK3bYW
	 vcLCK8+ZnO8ASVV+1i711OOfj+pI7EM3OHg/G9Rq33tN2SeFhhtFd/IfFTil/NVPbxJJd
	 sYoIM7lDgn016YkZ9TOw9+cc+n6m4/UzP2Y0t0xlmzEe3dT3y/BQP3Xf6cYM/XF96NpbV
	 OoHDSJlZkLuSYZ+B0GvdfX3w9Rs9+h8X14XSPH/BWDXF/b7TH4Ha3+jWXsXjmh9zHdzNs
	 zWXa3xIXh3aQUccJSGaSwLXr+als/OWbwisVjJAN0pHjJ8Af9k9ib7i75+Psu8jY4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
	b=5TvYQ2Cs2tpcDhTzv3PTqSv7u4TcVrq5C85yWsbCTDhelW4nMZA/Yha87NXaQfAouw90
	 t2pF0bTMXBPq9fMYYhp5z+WzjaJEFAmw0aC1FDTtMpuC1rJ8W5eiKDYyhVX/374bfN+fn
	 3eC1brw75bjfaH3OpsjUikV9rgoGcVX9ylUvDjSIDaLI6vdU6UYdZhrvFctm8mnvHI8Iy
	 ec4srEjNO4DQuuZIAYxyAzYQPtQPYZg7+/jY3s69tVc00ftj/J7Uob9A3nwKA5mDWN1pL
	 yE64xxYdzNU5/RKEd/s5gLtrKFaWcgEpS5xDTHLmItN/n4lGyk1VBm+gSiOVy8QnPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsBz7zET;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383AC606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 00:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsBz7zET
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so224171c88.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 16:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294465; x=1797899265; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
        b=gsBz7zETQiclgR5XoXtAC5/NyIi2sF1RIOFLium5V/eTg6XXXXF9PWVrYxNjfZ91AP
         TbymOQbrBy6hv8KMQjH8Zhs5Tuxv5uEDmZ9QXQpsRjwhBzvWluryNeNeLat2593SBHFI
         0l8G/nmX0VG6RoTEg1jq6XL+r+FPyO636V8cbvvQma5vP4qYpOPfqHp1/av29zkktTbd
         tLd9tCKgIbKMN/hagXQe0SpKJ13iA/4u6XZ6lXQJLbzeSDbs9Go0YK1V66BUoHcIu5Tb
         RSOsi9Ta2EWNFxgcTx8rjE2mG9PqrypfYAcn8kzicSDmxN5SwdcUjmK5V3aC3jlrMxWP
         mzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294465; x=1797899265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
        b=YoaPdr3O/KKfNmHRirBgTXjjOcrOJHCGpd85SVp/ZoyIZbiW8fvIHmBKnUb+meFv9a
         gKmo2NNbpphXQfL7ckxh2a57mwN/B73ntjDb6X8sll1Z/D+HN2djszJWF4+Tr8OeCwb8
         Gk1oF7y5pG8uxQkkNarepgk60Ek3ZPnZ4y7h26+LCRdHm69MtuZ07nq3B9DGhXgkSHAC
         nYJloXDxSEBe8Fv9/ZfLWrBpg6RnOg9MPBLCl1gvbnhmTlcJV1lsUmDI5v5gj3ouHgRT
         4Bpp/XwtNSLDCoIqIwGx3VZ+dvpHqfyM7f5TJ5QN6pPPXH/GaAYY302rDhp1N5gz2nGi
         JyMw==
X-Gm-Message-State: APuU4Z9mFuCgRPeO8MmuBUjMezKHxbmQHoHxz6JYgahCzcZZNIIRR7MI
	0beuXWcDbrvxItmmuYRSL4VPBuuoD55ju1FvA/bZ/VmJ04yanJlas2JzbalfhQ==
X-Gm-Gg: AZFdTZcf+Kr/u/BqHdTdx3fP3Ztr/eNhBNkOzVxSrOBtt6PSkplZGaakicn262VlMVf
	wveBMi01ztU07ZuW2N8HivNQ8WXAJIfeR8g+wgf8xY0WzZsA7rv88Mp2qZPnjYog72lS1RMo7WG
	uk0de35fyOt3d0c3kAalqL8BGy9EbZ1wT9D4xRFsdCUEmA1Z/yzOrHW2xT+EOLVPqteIadG7aie
	7YhnI5wbtRWijynvpMaYe+WxDTal/MZ4UW/KpbvWwcFlJh70bg631dJgv+MiEx98dmYFd+SYrV1
	Harq2ECFOhL/I8X4lv7duQKGQ0JXEctDAKiB0SBumthFFofEdchvYBH5yFdgq8FJDsf5ggMbiz2
	WiS/6nTnGRSa2z0dpv6bLa+f0VstmzqAgMcpYG5NMpmpXk+acJs65cJTPuDuDtJl0pVKkRpvhS4
	7Yw+xsfZLaK5bEjZ7vfV0CEejnWYuDID2YiZGi4fVwfgkEk35uHibxwcYw5OEjexxCXvaBqIUFh
	xzBFgmcNQ0rIBJedrKkmRyLXGRg8cDpScYPy+fg8VMJp6zcwLdL3e78kxlvJlzYqTThe3o6a3R/
	f+a+ObGCLKTXe1HcQGErC5wwaz1K/Lf0XzpJlXvU9WZGVSfl71HJ6tJn
X-Received: by 2002:a05:7022:294:20b0:16c:3408:760b with SMTP id a92af1059eb24-1b6252db734mr6175502c88.32.1797294465190;
        Mon, 14 Dec 2026 16:27:45 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm369611c88.15.2026.12.14.16.27.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:27:44 -0800 (PST)
Message-ID: <0762bbb6-cb7a-4b25-8a87-603b6b4bc795@gmail.com>
Date: Mon, 14 Dec 2026 16:27:43 -0800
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
Subject: Re: [PATCH] tracing: Batch evaluation maps by trace system
To: sashiko-reviews@lists.linux.dev
Cc: "open list:TRACING" <linux-trace-kernel@vger.kernel.org>
References: <20261214173817.4179345-1-f.fainelli@gmail.com>
 <sashiko-outbox-269201@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <sashiko-outbox-269201@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 09:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] tracing: update_event_printk() early return aborts batched eval
>    maps
> --
> 
> commit 2c6968a5c9a38cfab07d5e8e18852380e2a5cee1
> Author: Florian Fainelli <f.fainelli@gmail.com>
> 
> tracing: Batch evaluation maps by trace system
> 
> This commit batches contiguous runs of trace_eval_map entries for the
> same trace system in trace_event_update_all() so update_event_printk()
> and update_event_fields() scan each event once per run instead of once
> per map.
> 
>> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
>> index 0d4195b43208e..8b8d1086dfccf 100644
>> --- a/kernel/trace/trace_events.c
>> +++ b/kernel/trace/trace_events.c
> 
> [ ... ]
> 
>> @@ -3629,8 +3629,16 @@ static void update_event_printk(struct trace_event_call *call,
>>   			continue;
>>   		}
>>   		if (isalpha(*ptr) || *ptr == '_') {
>> -			if (strncmp(map->eval_string, ptr, len) == 0 &&
>> -			    !isalnum(ptr[len]) && ptr[len] != '_') {
>> +			for (i = 0; i < nr; i++) {
>> +				struct trace_eval_map *map = maps[i];
>> +				int len;
>> +
>> +				if (*map->eval_string != *ptr)
>> +					continue;
>> +				len = strlen(map->eval_string);
>> +				if (strncmp(map->eval_string, ptr, len) ||
>> +				    isalnum(ptr[len]) || ptr[len] == '_')
>> +					continue;
>>   				ptr = eval_replace(ptr, map, len);
>>   				/* enum/sizeof string smaller than value */
>>   				if (WARN_ON_ONCE(!ptr))
> 
> [Severity: Low]
> Does the return after WARN_ON_ONCE(!ptr) now abort substitution for all
> other batched maps in call->print_fmt?
> 
> Previously, update_event_printk() ran once per map, so returning when
> eval_replace() failed only abandoned that map.  Now it receives a whole
> same-system run at once, so returning leaves later valid maps in the
> batch unreplaced in call->print_fmt for userspace tools like perf.
> 
> Since eval_replace() returns NULL before modifying ptr, saving its
> result in a temporary pointer and falling through to skip_more on NULL
> would skip only the failing token while continuing the scan for the
> rest of the batch.
> 

Agreed this is a valid concern, addressed in v2.
-- 
Florian
