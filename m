Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420160;
	b=AumWwOcn49CGzdJJSmUZ1SzUlbX8My06hl7JefWAAbA2W7OEFMy5jtAU/lzPU0vIw/Qo
	 5xUow+1DCDKZ56xlKcRF2YK9UPwsGDzj/5pU1CWMDbYmoSAO/BQpM87Gr33ypWhkbglH7
	 aKhXP0d4z4N3rH+o92881/ZwQxupgzi766Fttw5DPRHjhjbkcsnk3m5skL+qdcPjF6Oy8
	 03453mOVR+aN12Y6Dx5PijyH8OKhOIvZCLnAsRYv2P9fEuzi4P256fcmF/p59pCnOVapA
	 dGPdADCDsn/HFVvG/uQ06qxo1/C8jZvfKzFOsq5H6DNY0k3gg2fqgosmOgXVui13jvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B+zHSdlBqfeIOy0EcD3mnopZnc3BZknGdUFX4kjkTyg=;
	b=r+UjK3LgOtjSpVwgHgtf1KVPASDpcp2d839OxahGPgGiIaw2G0lhYmgqR0f4Bdu7EAr9
	 0Ooe0eAd/YKHOtbrKTJoUCQYn3fvkqiA4dLBNqqvlCKiz01+1ShrxQ8tCnr47mo7mYchV
	 aRyrvjRL2KDwjr0ZsadEvNCBqe2atATxgVx+ERiqmGeVG7LmyQj9zD2aT/outgnM9pQ5Q
	 s8Ca59VyUs+jmS0okzZZ2cWGPFzyaITEr53ksyzXTGVm92Mpcr19yVrgh0KTJzjBj6NEr
	 L5VEazlXETEExJkOLFlFWJxwaddXvIO7oPJsleCTus/nTuGeWvS0US92BgMyJCf6pYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkcJWXL0;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508FD606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkcJWXL0
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so2187235c88.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 13:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420159; x=1797024959; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+zHSdlBqfeIOy0EcD3mnopZnc3BZknGdUFX4kjkTyg=;
        b=SkcJWXL0UlqmBhTuLVwzPxxQ/InL7Rd3rbyhv0Q/f25/+tg85hUHkU4+WRApr9+QUm
         GwH5Z9IUDnGyPzUGYhoLrW+UzEl1BKp3nHEf2RSzSQgLFPpNu7nWoq6HA749qUtj0W6c
         OYv5AsFj4unt0HguUJpVPPiD2CPZGisAKMfTHkxdtj2YzdqPaO2D7XXIC0j0QdZHc6B0
         ++iv7uglz/GPYenjbr4r0utOjc/Co1CmrdBRDBzudxNwrHNmkkFLhxp9ULVqVBvRIIOi
         mwtfYmZHewr8jxhvT4Md0BbT4ZV4tmP5GdmzIc4J1vOC3S956RRQe4bh/iGC9PudvU54
         23Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420159; x=1797024959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+zHSdlBqfeIOy0EcD3mnopZnc3BZknGdUFX4kjkTyg=;
        b=cQG/O/rlxpxZ8g8UVgLmvvhhZ9p2McKk+F+mhPLDjyC0XPrRUnWabG+iOhFwYRiHsD
         sE2lqp1CTeofPQGZg3N5WlPNVhho8Cst9Tns/p9T0C2K8/hBeI4r1usSTbxuieYdppom
         qsbPxooZ7DEr9rh7Dft0mMX8TbR+sJ7lxtDa8Pg2F8JxOWMC+iF0wLy1Hs8pSIbCNzwb
         gwhRv/D+588zVDOSGigauzZSoIulMOWH2lOAw2rIE7ojOj59xcJU9Wyv8xos7PomHPKT
         dYjBD7WqzQiOVjwataCuTMlUNSCBAZyw1VdV74s1TE7TgAvHUfA3E1tP2kw6+1H4B87b
         0fCg==
X-Gm-Message-State: APuU4Z+9vlORU9mTzvTKoPYOd6WwmPwZupQ+4Z8rqhYvgzBRdAa4tJ54
	KHl2l3sEDsxwfba78zEHw/ZH0OokPk7JDIfbUeb70h+OMRMm2dfhH7uotydUha5/pck=
X-Gm-Gg: AZFdTZc7nXPQecdt3Wnuv+ZtXZg9HJlqgR3e4gMaRT3E8xHNebVTPQ+EfLPW4vShAXN
	RZtKkt2LZhRswonVmQQajyVDr6PrfDsFuseocAPL2SVcy6sq5jbhQRQLzXIRRfRUrj3uwGHl/XQ
	+ggnINayaeMfSESWj0lpclgn9m5+mmRH/jxVKqx/7KsQtoWnEpFIqpAmL011rz8j57FzpMAA28H
	r+j0qYjjXXOCCXO81N66XLfuk/HzV0cthW1m5HYtl1LFHRUqUa3vIlLhOtmX0zNjYz5/5JyBFAU
	VPc1g1glkLz5HYWb8DnrpvUq3cFuJBHT0IqgatPV4DWJjsz37GZFtUAluhOkjQ4kktLnlXeX2R4
	PbsuMusvBKyDOmEi/FVLlLqhLCIPAh+xGnRPLkT7Qme1F6abjv5mvMp9So00x5dm8Q3aIstEBQG
	pxIq6bwwxRkUMq8hwLTLV7m29y8q52zL/Rn1+mK6LbEP10K5tBiFdkAokgO931FZATD59ESDNvl
	myUFU7JKD7voxz+MvXhtvKHoQvbU2R39MVZbmYDeuDgwI4lxcgx4xiMkie2P1HLtAsTeTZ2SA0U
	WxcTeamE2T9hZVRPaJ05R/TGB0qexksbZwlExlv2RC6SpPjl2KLtm16ddhIgyQuT
X-Received: by 2002:a05:693c:60d4:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38752174126mr3447490eec.16.1796420159166;
        Fri, 04 Dec 2026 13:35:59 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:15e7:543c:f32a:fb90? ([2620:10d:c090:500::6:cdc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm11042922eec.26.2026.12.04.13.35.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:35:58 -0800 (PST)
Message-ID: <2f700c05-707f-4abc-9fc9-68c44a6ef013@gmail.com>
Date: Fri, 4 Dec 2026 21:35:57 +0000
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
Subject: Re: [PATCH bpf-next 4/5] bpf: tcp: Prefetch values of hot sk storage
 maps before transmit
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
 <20261204-sk_storage_prefetch-v1-4-ea52fb48b52b@meta.com>
 <sashiko-outbox-250614@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-250614@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 8:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] bpf: unconditional per-CPU RMW in
>   bpf_sk_storage_prefetch_values()
> - [Medium] bpf: unconditional this_cpu_or() in
>   bpf_sk_storage_xmit_mark()
> - [Medium] bpf: RFO prefetchw() in bpf_sk_storage_prefetch_hot() bounces
>   shared lines
> --
> 
> commit f0130b9d642d8428468cd298e6da4b722527388b
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch values of hot sk storage maps before transmit
> 
> This commit records which bpf_local_storage cache[] slots are looked up
> per CPU in bpf_sk_storage_get() and prefetches the elements in those
> slots from __tcp_transmit_skb() before calling ->queue_xmit(), clearing
> the per-CPU mask every 256 transmits.
> 
> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> 
>> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
>> index c97cbc299bbb2..ec12c3aaa9775 100644
>> --- a/include/net/bpf_sk_storage.h
>> +++ b/include/net/bpf_sk_storage.h
> 
> [ ... ]
> 
>> @@ -54,6 +66,20 @@ static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
>>  		prefetchw(storage + SMP_CACHE_BYTES);
>>  }
>>  
>> +/* Prefetch the values of sk in the slots seen in this round of 256 transmits */
>> +static inline void bpf_sk_storage_prefetch_values(const struct sock *sk)
>> +{
>> +	u16 seen;
>> +
>> +	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
>> +		return;
>> +	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
>> +		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
>> +	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
>> +	if (seen && rcu_access_pointer(sk->sk_bpf_storage))
>> +		bpf_sk_storage_prefetch_hot(sk, seen);
>> +}
> 
> [Severity: Medium]
> Should bpf_sk_storage_prefetch_values() check bpf_sk_storage_xmit.seen
> before incrementing bpf_sk_storage_xmit.round?
> 
> Whenever any BPF_MAP_TYPE_SK_STORAGE map exists, __tcp_transmit_skb()
> runs this_cpu_inc_return(bpf_sk_storage_xmit.round) on every TCP segment,
> even on CPUs where seen is zero.
> 
> Outside x86, arm64, and s390, this_cpu_add_return_1 falls back to
> raw_local_irq_save()/raw_local_irq_restore() per packet.  On arm64 and
> x86-64 it still executes an atomic RMW (ldaddb or xaddb) with a memory
> clobber, dirtying the per-CPU cacheline on every transmit.
> 
> Reading seen first and returning when it is zero would skip the RMW when
> no slots are marked, matching bpf_sk_storage_prefetch_cache().

Agree.

> 
> [ ... ]
> 
>> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
>> index 875fff681869e..5feea65d25ea3 100644
>> --- a/net/core/bpf_sk_storage.c
>> +++ b/net/core/bpf_sk_storage.c
>> @@ -39,6 +39,43 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
> 
> [ ... ]
> 
>> +/* As in a lookup, the RCU read lock keeps the storage and the elements */
>> +void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot)
>> +{
>> +	struct bpf_local_storage_data *sdata;
>> +	struct bpf_local_storage *storage;
>> +	int i;
>> +
>> +	guard(rcu)();
>> +	storage = rcu_dereference(sk->sk_bpf_storage);
>> +	if (!storage)
>> +		return;
>> +	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
>> +		sdata = rcu_dereference(storage->cache[i]);
>> +		if (sdata)
>> +			prefetchw(sdata);
>> +	}
>> +}
> 
> [Severity: Medium]
> Can prefetchw(sdata) here cause cross-CPU cacheline bouncing in
> full-duplex TCP workloads?
> 
> On x86-64 (with X86_FEATURE_3DNOWPREFETCH) and arm64 (prfm pstl1keep),
> prefetchw() issues a store-intent read-for-ownership prefetch that
> invalidates shared copies on other CPUs.  The same applies to the
> prefetchw() calls on storage->cache[] in bpf_sk_storage_prefetch_cache().
> 
> Because bpf_sk_storage_xmit_mark() runs for all bpf_sk_storage_get()
> callers, a map read only on the RX CPU is still pulled into exclusive
> state by the TX CPU on every transmit.  On arm64, prefetch() already
> emits prfm pldl1keep and does not need the x86-64 clang workaround.
> 

Same as previous patch.
>> +
>> +static void bpf_sk_storage_xmit_mark(struct bpf_map *map)
>> +{
>> +	u16 idx = ((struct bpf_local_storage_map *)map)->cache_idx;
>> +
>> +	this_cpu_or(bpf_sk_storage_xmit.seen, BIT(idx));
>> +}
> 
> [Severity: Medium]
> Can bpf_sk_storage_xmit_mark() skip this_cpu_or() when BIT(idx) is
> already set in bpf_sk_storage_xmit.seen?
> 
> Because seen is only cleared every 256 TCP transmits (and never on CPUs
> not transmitting TCP), BIT(idx) is already set on almost every
> bpf_sk_storage_get() and bpf_sk_storage_get_tracing() lookup.
> 
> Outside x86, arm64, and s390, this_cpu_or_2 falls back to
> this_cpu_generic_to_op(), adding raw_local_irq_save() and
> raw_local_irq_restore() to every lookup; on arm64 it executes an LSE
> ldseth (or LL/SC loop) instead of a plain load.
> 
> Guarding the update with an unlikely check on
> this_cpu_read(bpf_sk_storage_xmit.seen) & BIT(idx) avoids the atomic RMW
> and IRQ disable on the steady-state lookup path.
> 

