Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344932;
	b=RoRIWC18oeTWvFfAcgZRpPQ0BQNtpDwpD7ZiD4ks0AMF+kqpJuYILXObtNGpZdv0h66y
	 J3fcKRGamOvY4uqTvqm8vB7dkKsJ4Z+JE3ozQFxptHlXf3xSzoklFLq+7QVUd0bxiuApI
	 +UAQvNqXaRaMkoYkpEDRvXKXmR6ZnoYXHSErtfMCA6GMMeej+m1WWokhPeQuiu4nXBHJW
	 JT7k/DwLiWztMd4+qwGEX//j1e7er9RWASV3oHi2RZ7bcWyR5kGFv6chPJEM0mOvH4IbN
	 QBDjKGbzbxxgBgkwLL0ncLMKq+w3C1Jw/tTXsbA241Z2Rx1AreyINY4l/ZXrFt5R17A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
	b=FOyFV570U1/aM1SNvn/b7e9p6EXpAkyhOvgS2212x+dru1au2liin1PijwsyRE2DeNPT
	 HKw82V7YzohjhQKx8ClXL3I+leG80zfVbnryUtURWJ1ShJ8W8F2kIADmVsFJ3CxsbtRQm
	 3dgUzBNt8r7gIUxdcMsQp+OO35oniG3u1KwAuIby0rzWGOdSn6MsEyC7YmE631306VGrD
	 9UdOUSmNEkkI2xxHlPZLy/atSwmqasdr5iMhHhSfqb3mbqcWj8ZMJZa5QhwPs2PUwLbkE
	 +MEmh9kA7BRNGYyEVgOlSmwiKCmKs3S2LNaZSd345sXyRinGR/JtTvof87/w09USiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpIIDvBB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6094606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6094606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpIIDvBB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so14321f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344930; x=1797949730; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
        b=WpIIDvBBD1XTfwxflrnDQie7fT+VNsYrxZiqWhMs0WVZ0XWiHaP9GoW9GcBTDs/RGb
         IVnCyxk0Kr1ktgcLFDCEbeqJA4MbugcVouR6jseLIc4izV/P9TlpfEb2pP/rpNfg6sjs
         GCKHvCeh1Mw2qw40Ag39a0r7rvDE1NieZ1GWsDmQsQ1P7OSRVJ4eR/RM9zz4BgIVHOQI
         EGKR/F272vLo0bSr+2NVB9XUgSr5ck1+sfp3ep43E1KkjbARTN6Dksi+CmMN5goKzRP6
         ILg+xXUvP/Lk487JdyQ1oNVHXHu1MDbMWwDL1fB4WvpyxEM4mmsQbURuTQl1xusV/nnw
         eAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344930; x=1797949730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
        b=opMbX7jRAtXnW99WjFm6d+wSy8l//chGvs0SYfLsCn/SsXm8aiDFA1Z5EJ7TWy1TH8
         YJxtMstYuCIeyWyiQKpKqc+wcEP6e+dgRljnz3jeGRm5eRyeWNRdeOi1TXgpEK2zY5pq
         VkSgyoExpWr1WYTpS4YEbHOFnoPnOpQCQH0CoIan8JZX6LTfT4QAT3VosGa37semfLvn
         +xRJQJalpuyolr8JPo3N1pbo//NTvRU72hjLfYFRYPgpoTJXtwpp3toeJbmTfZ3BJkJz
         d0e3L5pUbw8x1wTuyW0UB614EpPv6lFjLAz4O9yHcc8No868se11LWE2oQU4PmubdZLt
         4i3A==
X-Gm-Message-State: AB4q+uGISJO+6Y6oBcsXcJDOas0t5jF7zocysWvPvla08JL5JKbuNwoO
	g830N5bxWKGVu3XNn0QLeI3kxiXwbuVhSIB/KYZTimqhJJw/VyXXPSVtfNqgXT5nDG+4ro+Vk8b
	/DyqtJceSaw==
X-Gm-Gg: AZFdTZfT40M/PXnS3/ePhagH+nwXRZypM0KM2xml4HnT5BZQgWKTN5ZtGTKtpNWcIzw
	eijwyja9ilV0WVxtk70q8uxMMmiS+mfjTC4PGLEq38qeSyC6patmEMBBoBs5Ua0wEdFj/UtD2OX
	K6kH3nIRVaLPTn1hBVeL2tVWIHlkSMl/2CWX+DPML38Q6D/vzKLjQDjU0ASgoyvFqnXRaVoPXQx
	kCAwV3ZnUc1UIjQ+XcOxJiwRvSlZv4L+Zt9n4gU4PUdsfUgDQT/9m3kmmWgEHAv0b7LTrl0LdBS
	wA1f4tVeCAWgpFhe4VOvNapaGZnQ3DxuegpU6PX4k0fsRMiweHXTmuruKE0mnJTiP9g90Q+e2yx
	rD5NmsWtl/72dIiLZ7dAlozMqPWi9qHKvkzxkFEOj1WnOXvmmpUT21IihjMDsz1uYYL+failXR1
	PQHT0vTH4wfKuJ7ih32FaBaLq3zyiI8IoBvtc1bOqtyDnS5MERD4EGx1OYI+R/gM49hDNmvL4bf
	k38RwJSUlNEYLnwbAnGHJMuM9qoXvAS5Hs6wmI9rm+OD/GhxH+TwPgZhR2NgM+1rCEUjfQe6j5Y
	qQZVeKlKpdwZCdFzqA7UXYwFB0Q9ZBYLNA==
X-Received: by 2002:a05:6000:2003:b0:4d3:292:215e with SMTP id ffacd0b85a97d-4e557c7fbcamr17087203f8f.13.1797344930100;
        Tue, 15 Dec 2026 06:28:50 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm3912842f8f.6.2026.12.15.06.28.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:28:49 -0800 (PST)
Message-ID: <49fe9cd3-9b02-486d-bf7e-937cc0019b0f@linaro.org>
Date: Tue, 15 Dec 2026 14:28:48 +0000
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
Subject: Re: [PATCH v3 30/36] perf cs-etm: Invalidate OpenCSD's cache on MMAPs
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-30-ded477841da5@linaro.org>
 <sashiko-outbox-268894@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268894@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] perf cs-etm: missing cache invalidation for kernel
>    code-modifying events
> - [Medium] perf cs-etm: redundant cache invalidations in
>    cs_etm__process_event()
> - [Low] perf cs-etm: cs_etm__process_event() gates MMAP cache flush on
>    has_virtual_ts
> - [Low] perf cs-etm: cs_etm__process_event() flushes cache on MMAP_DATA
>    events
> --
> 
> commit d864f02c4f22dca364dff0faea458f245a50aee2
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Invalidate OpenCSD's cache on MMAPs
> 
> This commit adds cs_etm_decoder__invalidate_cache() and calls it across all
> active queues in cs_etm__process_event() on PERF_RECORD_MMAP and
> PERF_RECORD_MMAP2 events when virtual timestamps are enabled.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index a77a48c22396d..3d5d8b1aacc24 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -2682,6 +2682,25 @@ static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
>>   	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
>>   }
>>   
>> +static int cs_etm__invalidate_cache(struct cs_etm_auxtrace *etm)
>> +{
>> +	unsigned int i;
>> +	int ret;
>> +
>> +	for (i = 0; i < etm->queues.nr_queues; i++) {
>> +		struct cs_etm_queue *etmq = etm->queues.queue_array[i].priv;
>> +
>> +		if (!etmq || !etmq->decoder)
>> +			continue;
>> +
>> +		ret = cs_etm_decoder__invalidate_cache(etmq->decoder);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   static int cs_etm__process_event(struct perf_session *session,
>>   				 union perf_event *event,
>>   				 struct perf_sample *sample,
>> @@ -2723,8 +2742,21 @@ static int cs_etm__process_event(struct perf_session *session,
>>   		break;
>>   	}
>>   
>> -	if (sample->time && sample->time != (u64)-1)
>> -		return cs_etm__pop_heap(etm, sample->time);
>> +	if (sample->time && sample->time != (u64)-1) {
>> +		ret = cs_etm__pop_heap(etm, sample->time);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	/*
>> +	 * Invalidate _after_ popping and decoding. Perf only updates the map
>> +	 * after returning from this function, so that way decoding doesn't pull
>> +	 * the old map back into the cache again.
>> +	 */
>> +	if (etm->has_virtual_ts &&
>> +	    (event->header.type == PERF_RECORD_MMAP ||
>> +	     event->header.type == PERF_RECORD_MMAP2))
>> +		return cs_etm__invalidate_cache(etm);
> 
> [Severity: Medium]
> Should this also invalidate OpenCSD's cache on PERF_RECORD_TEXT_POKE,
> PERF_RECORD_KSYMBOL, and PERF_RECORD_BPF_EVENT?
> 
> machine__process_text_poke() overwrites kernel instructions in place via
> dso__data_write_cache_addr(), and PERF_RECORD_KSYMBOL /
> PERF_RECORD_BPF_EVENT add or replace executable BPF JIT and trampoline maps
> without emitting MMAP/MMAP2 records or a context switch.  Without
> invalidating on those events, OpenCSD can continue decoding stale cached
> kernel instructions.
> 

Will fix.

> [Severity: Low]
> Is gating cache invalidation on etm->has_virtual_ts safe when AUX buffers
> are ordered by etmq->buffer->time?
> 
> When etm->has_virtual_ts is false, cs_etm__pop_heap() still orders buffers
> against MMAP timestamps via etmq->buffer->time.  If an address-reusing MMAP
> lands between two buffers without a context switch, cs_etm_decoder__reset()
> only sends OCSD_OP_RESET, so OpenCSD can serve stale cached instructions for
> the next buffer if OCSD_OP_RESET does not flush its memory-access cache.

OpenCSD clears its caches on context switches automatically, which is 
the best that can be done without proper timestamps.

> 
> [Severity: Medium]
> Does this trigger redundant O(MMAPs * CPUs) cache invalidations during
> startup synthesis and MMAP bursts?
> 
> Synthesized startup MMAP/MMAP2 records arrive after
> cs_etm__process_auxtrace_info() allocates all CPU decoders, with
> sample->time == 0.  Because cs_etm__invalidate_cache() sits outside the
> sample->time guard, every synthesized MMAP loops over all nr_queues decoders
> to invalidate empty caches.
> 
> In addition, cs_etm__invalidate_cache() does not track whether a queue has
> decoded since the last flush, and cs_etm__end_queue() leaves etmq->decoder
> non-NULL, so back-to-back MMAPs and post-EOF MMAPs keep invalidating clean
> or finished decoders.  Moving invalidation inside the sample->time block and
> tracking a per-queue dirty flag cleared on flush and in cs_etm__end_queue()
> would avoid this regression.
> 
> [Severity: Low]
> Can this skip non-executable mappings marked with
> PERF_RECORD_MISC_MMAP_DATA?
> 
> When tracing with attr.mmap_data enabled (for example --call-graph dwarf),
> frequent data mappings carry PERF_RECORD_MISC_MMAP_DATA while executable and
> jitdump mappings do not.  Filtering out PERF_RECORD_MISC_MMAP_DATA avoids
> flushing every queue's instruction cache and forcing unnecessary
> __cs_etm__mem_access() refills on data maps.
> 

The rest are premature optimisations.

