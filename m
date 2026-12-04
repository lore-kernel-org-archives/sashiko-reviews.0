Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419541;
	b=sYLO8cgj/ms54kCwmY5dbtOuBDvZ+bYEbaR6Akcj8+EMwn0EFRmYlqoU7UzVHyfB1ByY
	 EDl6BNG3obnzs7qTXH/qsvSVSYBa7i0beP0Am4wdKbRu7ENHtmPYNCC8Y7Cu/9XjJPO2Y
	 C7bHKrKInlUMmZ0OJBH22w9ovRP673eXCL8L9XQzZIqnMLkdtD/XWb5SKrdcCP5T/4q4M
	 HZA8GEGEMaQH6cLBU2EHOLidhsHhrcnf+AKoppew11hCyyMQ9LaZcouTA4gOY70EmQ0JW
	 3zvtZ+IN1xEVsZWvPc0oaXqqI04VyYemA6YDj1p5fB50noI61U/b+fgyshMAX3VVODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Mzas63d1YoaZej9lcKHdef3nMO1FWtCgwBk3KpEmTgU=;
	b=hM3q5ZE7syfclVpVSxEu/11PeYLK2T5Aledc/u16jboDk1epzax/0dEHYlkacAcZW1eg
	 6dxEVAJ6IiC72AtWoUHRRgBs+xDlosqVlrFXrLEyX3zhx0YRueIkPu3PrTTTbtt315eYg
	 fx15XIFtePTaNvyYMR4RxTeTCrZMjZ0Z+Ej0YCyaDytKCHu/Qm2Lt/EHXEWm1RDeSmY3C
	 mOcYiHKekoXdm71PisJigPDPJ10CWML7ViYHgabjai1e8OPHmH9TdkD1wDJiLgvPceyHr
	 plQ7PzdFcpICxnSoMgq0Phx4kuE86pt9avxD5RqKpLvzKFMZmxYEP7TJgCDoxbSR0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEa7ZiHO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37758606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37758606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEa7ZiHO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so666594eec.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 13:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419540; x=1797024340; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mzas63d1YoaZej9lcKHdef3nMO1FWtCgwBk3KpEmTgU=;
        b=zEa7ZiHOwh67XY8MuVLwPPiUS6i9G18Op4sB3BZ0pjUr2rmq4YPYRnAmm5Y3wSsl9k
         Bwd9iHqqqqC/hS7ke+HEjGekP9sJcAaRFkv7+NwU7aVZnGeb19rGG1zmidH0gY15RMK2
         j7lRPw5UtZQyOl8b9E9yoJ3yWM/xR2alvo+CPxuF++8visq77P80rmoeM4Do0YuX99Bo
         ubVDMtyFRtHiBS36KCLzb+jgV55eelA5Nf83zyPZZxqKhFAvnvtk/RImRO4gUWRp3fVr
         zGW3UcBKafdoX5HM/oHUXAtk4NFeQGFz1O8nC83JOYinBZcGLNdKxJyaXLQnpg+6WxCj
         R5bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419540; x=1797024340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mzas63d1YoaZej9lcKHdef3nMO1FWtCgwBk3KpEmTgU=;
        b=kPoUiqP1JTDYXawYlQvuD25jERY6TC/1md03mlvGLHaXYJuD9YvjHH/VdQxUn8PVNF
         kbBmC54U1J2wn70mmoqX5bB+2Owum5dKWm6WPSR7nleRmbWOZ5okONqrn80Kc8PvUYP9
         Uu9eCe7NMBUI6Mn/+V5hbFyveVDDUFQaDnBDiKSfcuXEeICj+RxKb9RwHu1323O+bcc7
         yWh4KdriphPeGfosJWrDem7DI2tguMBEEds4k+7gAE5eSxHJzfRNCNlRKlu9EXDGjDF1
         8cHBlME7eH3I+MqmTvpUCaZs28+GTR8haOVbPpVGXJ3mqGYl1iIlucV3/L/22xtFRJcr
         7M/Q==
X-Gm-Message-State: APuU4Z9MEw5OfdwgY6MKvaC/Ez3OeqG50hcOD48VY7vp9aYygZh5WJlv
	iZJQrBYsl7L3DN7IwRvzMVASjVyyoWjPya4skjch8qaoZHstN2VdkoopkNEwUsd0Htw=
X-Gm-Gg: AZFdTZerEV7tYOPZ9NKmXEBbmDvFP/7qv4i2GUhKB/5MgqOsj7tmaQ8YNzMsQvUnH7q
	P4MvMiaYrLtyn1/cfA42R9atPg28m3u8gqjxcxqJiuASrxjDbAVVEjDThSzycOcXiSzwNXkD6iv
	8iyPNBoONvLW/8fbOKyVQHANONHvqpvel0LCTmOZ6Ryzs4BZZLyIY/FlnEbU/uCpca5O4MTi2bj
	jzv8dVjAOOh41CA6WBrXFHTkTZJ0nTK10/mqpRY+zcvgrsNqd0ClHqdKHtTTijXGrOxtU9GDG7k
	Zv/h9V3YD9dbiWHxkwzU12CMLLdEYbodqyHCUFLoJc1wxJW59rD+glZ9N2MsUYPOYwF+xws/Oxb
	8Uqw988R9sFaWCS8RJ+H5qMdoJa3B6LwSJeK3kMu2a4UXqYunsZhIG7Esr3bWihkmF9due2YUjd
	DHhjxaLi57ybjRHdNcajpSZ3O5edPPX+rXtGzmoqjvqCF8JjWgyNVA+oKbmVOfg5mddvqyPjHCn
	DynJtjbtF373Ukp7AAOqbpzeQ5ZMb7pM7tgBLQPNv8rF7JZwr6YPflf1WyvwmSTGi0DWDdP0lTP
	Ari9lYR81Z5kZSnavSWtR9yZgPRhCdGeGIc5A3KpM6JAVj6mhS1zy7mQQEBTtU77sw==
X-Received: by 2002:a05:7300:7c02:b0:387:4a97:57a7 with SMTP id 5a478bee46e88-3875214224dmr4221909eec.22.1796419540069;
        Fri, 04 Dec 2026 13:25:40 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:15e7:543c:f32a:fb90? ([2620:10d:c090:500::6:cdc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm10317976eec.6.2026.12.04.13.25.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:25:39 -0800 (PST)
Message-ID: <9daeb69e-43c5-4fad-8ad3-5eb5a9d81ddd@gmail.com>
Date: Fri, 4 Dec 2026 21:25:38 +0000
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
Subject: Re: [PATCH bpf-next 3/5] bpf: tcp: Prefetch sk storage cache[] before
 TCP transmit
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
 <20261204-sk_storage_prefetch-v1-3-ea52fb48b52b@meta.com>
 <sashiko-outbox-250619@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-250619@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 8:23 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: prefetchw() on read-only cache[] in
>   bpf_sk_storage_prefetch_cache()
> - [Medium] bpf: tcp: bpf_sk_storage_prefetch_cache() loads cold
>   sk_bpf_storage on TX
> --
> 
> commit 2c340de4783284547e3b378ba37fabbc3b62bef3
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch sk storage cache[] before TCP transmit
> 
> This commit adds a static-key-gated helper to prefetch a socket's BPF
> local storage cache[] array at the start of tcp_sendmsg_locked() and
> __tcp_transmit_skb(), enabled via a delayed work item whenever any
> BPF_MAP_TYPE_SK_STORAGE map exists.
> 
> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> Link: https://github.com/llvm/llvm-project/pull/248194
> 
>> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
>> index 2926f1f00d656..c97cbc299bbb2 100644
>> --- a/include/net/bpf_sk_storage.h
>> +++ b/include/net/bpf_sk_storage.h
> 
> [ ... ]
> 
>> @@ -29,6 +31,29 @@ struct sk_buff;
>>  struct nlattr;
>>  
>>  #ifdef CONFIG_BPF_SYSCALL
>> +DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
>> +
>> +/*
>> + * Prefetch cache[] of the storage of sk before a TCP transmit, so that an
>> + * egress program does not wait for it. There is no RCU read lock: the storage
>> + * can be freed at any time, so only prefetch it and never load from it.
>> + * On x86-64, clang emits no instruction for prefetch(), so use prefetchw().
>> + */
>> +static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
>> +{
>> +	const void *storage;
>> +
>> +	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
>> +		return;
>> +	storage = rcu_access_pointer(sk->sk_bpf_storage);
>> +	if (!storage)
>> +		return;
> 
> [Severity: Medium]
> Does synchronously loading sk->sk_bpf_storage on every TCP transmit add a
> cold cache miss for sockets that do not use egress sk_storage?

In this patch, yes, while any sk storage map exists. Patch 4 adds a
gate: the hooks do the load only when a bpf_sk_storage_get()
has marked a slot.

> 
> sk_bpf_storage sits in the cold tail cache line of struct sock alongside
> sk_destruct, sk_reuseport_cb, and sk_rcu, outside sock_read_tx, so TCP TX
> otherwise never touches it.
> 
> Because bpf_sk_storage_xmit_key is enabled whenever any sk_storage map
> exists, workloads using sk_storage only outside egress (such as ingress
> filters or tracing) take an extra cache miss in tcp_sendmsg_locked() and
> __tcp_transmit_skb(), even when sk_bpf_storage is NULL.
> 
> Moving sk_bpf_storage into sock_read_tx or gating the prefetch on egress
> BPF programs would avoid this TX cache footprint regression.
> 
>> +	/* cache[] is at the start of the storage: one or two cache lines */
>> +	prefetchw(storage);
>> +	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
>> +		prefetchw(storage + SMP_CACHE_BYTES);
> 
> [Severity: Medium]
> Can prefetchw() on read-only storage->cache[] cause cross-CPU cache-line
> bouncing on full-duplex TCP connections?

Yes, theoretically, when programs on another CPU read the same storage.
The hooks use prefetchw() because, with clang, prefetch() emits no
instruction on x86-64, fixes for both kernel and llvm are submitted.
> 
> bpf_local_storage_lookup() only reads local_storage->cache[] on the fast
> path.  On x86-64 with X86_FEATURE_3DNOWPREFETCH, prefetchw() issues RFO
> and invalidates shared copies on other CPUs, causing MESI ping-pong when
> TX and RX (tcp_v4_rcv() -> tcp_filter()) run on different CPUs.
> 
> Non-x86 architectures such as arm64 already emit inline assembly read
> prefetches for prefetch() (prfm pldl1keep), so using prefetchw() forces
> unnecessary store-intent prefetches (prfm pstl1keep) there as well.
> 
> In addition, bpf_local_storage_cache_idx_get() assigns slots starting
> from index 0, so with 8 or fewer sk_storage maps cache[8..15] is never
> used and unconditionally prefetching storage + SMP_CACHE_BYTES doubles
> the unnecessary RFO and L1 traffic.
> 

