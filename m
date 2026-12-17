Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529850;
	b=sCMSf8pDKT9YqtOfclBevxx4To3fIE2pA5QtQL8yNlcK4ehJZcydzeUrNYQte3yFVBB7
	 FhbEMqvZGzZWUmU/GNevBymk973jP/qdDNM9JYs2iomURhmfutrpO92iupzGd4wQlIxnW
	 S4YcBiOBjW86HyNLvb3HCXGas7hohZJKQuERDjyCX32dfzFJYWcTeukOQy0wZK64JNHYz
	 uKR4sgT+NPQzAFCemmyH94N1qzas+OtaA641oJDdiDeGWH+tb+/EH0jJNIB7OUwlHLu1+
	 8vFxMxOPd+MF0xsLhug4NftRrBDwr2N2Xtb+R5f4UXaUAkBCl3cW7v8WE3VOZVDUjOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
	b=VeYndETfY/GjWnLRc/DUEdPLjwYGYC+MFXJc5haKlq/OvxjriL9vNZyyguFuS7u/uye4
	 TBunjjKCEmOoc+sn3cKlX/FZKNFhNFglp60jRglU7vgJeJtXm2FmvwNn8/N+d5LDkDnnN
	 R7t3A1OO1bbXtphHA6ZW2MIsASvpgKH13vgfc45t4m4MU126flLC0BEvNIfWKjsYPU7Ks
	 AuC64RMHVuLcuNMIjOuk5cCbG2rvk/ZxmTF6wpU07BEqiXe24erF3lXKfvn8lMjaHOd42
	 54EG2C1eLAzdVwEuf+TetEc/YrcAuJJil2mgZSMaqqBNLWyKX+Cu0917dPM7ud6bgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vk02+G6P;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B09606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 17:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vk02+G6P
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso748806f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529848; x=1798134648; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
        b=Vk02+G6PJGwTITcUY18H4D9KyTxq/i8lmXQhy1+nR1Xa8Pa3NpFyoPUMXlbDLYYIFz
         ltiAh4VzqJ3o6eJMhBy8MkCN/jEatOQ4zUDo1qB1dLCHToga8/Xb1DOfZ0vDE3nhEiBD
         YAYqhyVNPnh6FwKK4kl7+oUNt1hbwkZragd1NRgLnUt5Er8g5RrKLjSY7xDAik78LL0c
         azuoqopfgtfKUQ831czGG7IHE37fCsRWgCeWtYx9sPFUBhUyTlumpgyDcZ2OEcSb1iZr
         4KL83UHmBvO8ZrCJILjhrs6lnEGDuii9/g0YFaQxauBfxwJe9bZMaLA25ImRUDSd2hoK
         4czw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529848; x=1798134648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
        b=BeqABkclYwzXDgx6Vk2/EYPlJnhYmLPveTYaD6CCq48tOEBdu9+TjhC8gNLz+xhZsS
         yJJZCXI8TJ4xYT/6TrD4pj/c3UmXKunrmog1FOlo8mGwwtvZVDJvilnMcWJHqOEnpKFt
         4F+7PCc+l7f+4llKciUgOFhGegPRyQdgdkTT+uHJk1nIbTwRutKScgOi2SXEMuowK3Ca
         oZsOC9IKywjihOpjEZuSbSkE2Cu1Zps6cjpY1dx3SXOXjaXmzbXnZgtc1mwAT3lcNKcJ
         Lu8cJFFgR4GDlSFskTrCr5eykziK/Mt17Tg/tBKJBg6qF7y/XklkK89EjupYuu7gbrTb
         ET2w==
X-Gm-Message-State: AB4q+uFicDH14CZ56hRO2C5G5x0w/2HqQ76JOYLu54IJ0EMUmJX+fsp6
	fs75rXMLChIDbBw4mQXExrmQ5NA8KOol5jym224lmBzVHlLlPHpP45dmvGwZOrk9eic=
X-Gm-Gg: AZFdTZc6z/832bj4c9pwZQuohXtjh2dVmLZgNSiNGFnXBmXldDx7DvdZDEWN43uGNAz
	hIz3d+o443JFze/3CbESLdMW6Kj6Kxrlh7aLrR5n/yY4bCN+Gby2ity9bEuR19SSHakAlNkS7de
	RRJ0Y5Km7JS1k/Xdog+oy/jhS5IajYtOdPG/ZGiH5EXuUWFN41sm8W7fUx6QAzALYcRLVBoA6UW
	w3Hc8kMTmDKLjU8gufZpPbnOHcXjEL4EEh+2cqYHo/JnvQasiEJR8ObHwXWn3mwhVCqhSi4uOSL
	bwEDaYgGz5dqXkbha6l9TRvg5DASZJM2Ktq9814NWr9olkt85TcYzskXJbtWoJakeSLVXqGMTZ/
	H3PyfLIHVww//N+DH7wYanwSSoWhN/yUPxln2/MW/O0lI9PhlbeeX806hLqDM7r4G9TN25NChJR
	4XH/ROXGGNWXywW+BLgVORXA6v4uVdho7/hs8wetQrvXij0kdJ5E70AjRlLgY1MQP54d5EhfN9f
	tyzCG7CjoHKTpa4vdan6XgL2kLugCOKnBcO+CtAELs8d0oCFt5PPrGh43uKfC6gnQd4RzKdB1yL
	J+8hVPRDB0PF+uuk7rW0uxT6K5kHjksdaA+TA3Bg8iPdCFSQTsyk3X1yKZqEjcpwZml606wsGTH
	Qh+XFm88S5/6dlyAddnGQbavNwMlFkDi7T3g=
X-Received: by 2002:a05:6000:22c5:b0:4eb:f97c:8b17 with SMTP id ffacd0b85a97d-4ec1a883bdfmr4602559f8f.4.1797529847912;
        Thu, 17 Dec 2026 09:50:47 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm15686518f8f.4.2026.12.17.09.50.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:50:47 -0800 (PST)
Message-ID: <7754fa7d-4d58-45ef-b6dc-37f2606b729a@gmail.com>
Date: Thu, 17 Dec 2026 17:50:46 +0000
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
Subject: Re: [PATCH bpf-next v2 4/6] bpf: tcp: Prefetch sk storage cache[]
 before TCP transmit
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-4-20d342ea2f4f@meta.com>
 <sashiko-outbox-275789@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275789@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 5:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: prefetchw() on read-mostly cache[] in
>   bpf_sk_storage_prefetch_cache()
> --
> 
> commit 4d29f2e5e4ed05dff81e4c941b3adafbc9f8c485
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch sk storage cache[] before TCP transmit
> 
> This commit adds bpf_sk_storage_prefetch_cache(), gated by a static key
> updated from delayed work when sk storage maps are allocated or freed,
> and calls it from tcp_sendmsg_locked() and __tcp_transmit_skb() to
> prefetch sk_bpf_storage->cache[] before TCP transmit.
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
>> +	/* cache[] is at the start of the storage: one or two cache lines */
>> +	prefetchw(storage);
>> +	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
>> +		prefetchw(storage + SMP_CACHE_BYTES);
>> +}
> 
> [Severity: Medium]
> Can prefetchw() on sk_bpf_storage->cache[] cause unnecessary cache-line
> invalidations across CPUs?

We can switch to just prefetch now, as llvm fix got approved. Although, 
it's unlikely wider community will backport that change to whatever 
compiler version they are using.

> 
> bpf_local_storage_lookup() only reads local_storage->cache[], so those
> lines normally stay Shared across CPUs.  On x86-64 CPUs with
> X86_FEATURE_3DNOWPREFETCH, prefetchw() requests exclusive ownership and
> invalidates Shared copies held by other cores.
> 
> On multi-core TCP flows where RX softirq runs on a different CPU than
> sendmsg(), tcp_v4_rcv() -> tcp_filter() reads storage->cache[]
> concurrently with TX prefetchw() calls in tcp_sendmsg_locked() and
> __tcp_transmit_skb(), turning Shared hits into coherency misses.
> 
> Using prefetchw() in generic code also forces non-x86 architectures such
> as arm64 to emit store-intent prfm pstl1keep, even though arm64
> prefetch() already uses read-shared inline assembly (prfm pldl1keep) and
> is unaffected by the x86-64 clang -mno-sse issue.
> 
> Fixing read-intent prefetch() for x86-64 or adding a read-intent
> prefetch helper would avoid penalizing both shared readers on x86-64 and
> non-x86 architectures.
> 

