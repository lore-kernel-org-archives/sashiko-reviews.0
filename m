Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606460;
	b=5jJKo4x5RFRQNWN0Qvyj+lprtSDD/Ik7qfsIKN1FYAIWrQXZppuGQrAxt/Lxont28Kod
	 YOkupZr7SgIW1a8fWLK34+PgzlydFRo1+h//VMYIS2ssMEDCw0xE6/BZdVvzP6R1ek19A
	 5+HOO2yVyi7bbAJefYUsZPaolxAJFJ5cHXLdADy6UbY7dVB5ph0M0u4wgfYAHDnMZhhlt
	 NvcOK2hcn+jH4257jkzDu9tmq0WJ8juc+gurSfdAC0F2sULGhBEVFNclINkhr41eqyVR4
	 GJLxTBcnYGHLxauwbl+yHJ5i8KpeZyeG9zNyLm/VqzRBIwnZqW6YE9Z/dWm9tQSTaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
	b=QWQymkcRaO0aCN7FFKOxXI2GnxRZ6sXU2oMOEjsvv9Ab/xipFXebUm45h6KTK4nM/zZK
	 4N9gnHBGo+1LIRXF42sKtFeXkBdKj/dPrlDnovV9iwl9W1Bmr3pqlg6tbICrZ8Fk4m8E2
	 aKeND6tvFeASuKDvncObZEVke+LvpI97A1aK33NmJvPnnmCucziFWb5IeVWWJZLfu1dvj
	 7Mt/1KNN7i4sVdmnbk7plqMaqwf8DH7o9AVDQLqQ09No3+pVIO/T47UmcRIOrKSI5Zk6I
	 RvgFSL8zLvxWiU2qrMvEqieIaOJqbNrtGzKGyzYZT0rmWGpbzD8J7HlqzwVpq5fDzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UNPXUI;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A64606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 15:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A64606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UNPXUI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6483675e9.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606458; x=1798211258; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
        b=F3UNPXUIz5hNAJR9niJz18EG8Fwr68ej4iU3oKOzt776BWxof5ycfF5u5NEvCp+RDE
         to9qd8MpNf6j3qkcej2TjnH9IH2yKH/yZRpM6oEbwzSNQew+GJ56NnPQHt4+0NFqQ21U
         rhDm1nxcZYbYrPxximL6Wd1jNZHez0wsPcjjLn/uLf1v7J38qqU7X/wgTGKimadozoj8
         6P7j7mcgoAYp9kz5dCc/BftCXoH0hn0V/m4Cg3TRWgNdP9UEMZPNBdtrS+9jejv77tuR
         cZu/P44nLB1NKej6Hbw8U3eacovOoWiIMklMNDPttfSC9h5iyu+Y/DdDnBe7My7C9/P4
         ELhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606458; x=1798211258;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
        b=aLyailcRjMyElAMBRoHdciMoDrrMa0HrtEnIIqefE3MUyr3682j/2tv55F5p2i+7A1
         6vxGBlfNSYVZOJWWnwJyWpCXc323Gr/qITLrzgqADTLjz1Kgu+YOX+grD8ULBwd5uDXJ
         50NLVrHn1Lb7irCPjpE1SLZRCponUNHaOku/EYNN5c+pcPCc1xr6hYT55ygallpKSarP
         oPh4s3fz/SkhwnsNWLKHNK0mDRNawJKCu76MMe19xvLEa5m10V8OKJZJATNLYQF2/nhV
         3l1pkxpmpaSsi18ysjMg9BB3LZ8+Xtr2l4Z8DvfMdJNm6qkCtmd0WUfY2wBDIvsREqsO
         D3ww==
X-Gm-Message-State: AB4q+uHdpq8g52ID7Cza0OjDoEpDytKQjUUVkDsvCLbFgvNFuVtIjZg1
	v/8QQ667FH5pBprb9NJOjwCErhalkxsfM/bSCSrNk+wKqX+EVRt+FN6mSwwsZACpAvg=
X-Gm-Gg: AZFdTZd7aXdAhtzxHW9RsIRljFD2vTklBMstzNfaopmDlW3uKkJJs5M0dz9/OjOTBlh
	H6C/+GqADtoAmsHJNuciyHenIyUDAspTEXE56pfa1ZZMs6bp98+46TD7tCcRkaiBbIP3q9QOoC+
	NtQxhg9cT6r4P8fnm/ti2n0/ywG07WLVz0U3fqii7RNJIqp23qsuy79ZDChzzScy9xvaWr7stGV
	Ay1k2sWAhWknfqxuLtaJX9x7bZE9Dg5Yf3bb3qRSFLb28yg007JVqvaFxoA0sDF1hAfHmjCAH7P
	EyrJS8I2oiojzOVWUo8o5hwJH4Mit6GSDsQFya9ixROb6m51cNYBupImUifXydCM1Wdx6uZ9LKP
	G2M9jaaGuvaNit4JHnDSPxd4X7Ng6x05GJIm4zNokq/X2Vfrn2R5znEN8soxEWWZ83bLCn9FF7q
	fS6dfdAbJIdbT0Di3/uCvF6T4PfQbdzEt/LAab0mzRvlZlWCG1481Zr6WjQ9VcpNw208b6FY8ZO
	Qy9TMVpncbhoOl9IwooBv3ppTYCN0dX13L0m6OynOfd/FQ1zTB1V+M1DE3TiTW5VJUwOp9l3jPR
	ODtV29SFPEFtmfBudJBGyD+YXQshKCd9Q55WMHvh52ab+CAaPkn0w62EtVcWT2hr2pn/1zdcSMO
	nIlSJ7pKiaIZAaM0PkEtE7BX7NTisf3KO/A==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr3194035e9.17.1797606458093;
        Fri, 18 Dec 2026 07:07:38 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:a859:8482:6dd6:ec44? ([2a02:8109:a307:d900:a859:8482:6dd6:ec44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm27056065e9.3.2026.12.18.07.07.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:07:37 -0800 (PST)
Message-ID: <84e23e43-59c1-4d3c-a0c2-6c7a35fd6db3@gmail.com>
Date: Fri, 18 Dec 2026 15:07:36 +0000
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
Subject: Re: [PATCH bpf-next v2 5/6] bpf: tcp: Prefetch values of hot sk
 storage maps before transmit
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
 <sashiko-outbox-275796@kernel.org>
 <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Content-Language: en-US
In-Reply-To: <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 7:41 PM, Mykyta Yatsenko wrote:
> 
> 
> On 12/17/26 5:40 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] bpf: RFO prefetchw() in TCP sk_storage prefetch hooks bounces
>>   shared lines
>> - [Medium] bpf: unfiltered sk_storage marking adds per-TX overhead for
>>   non-egress progs
>> --
>>
>> commit 703e34748a6b72167d861da9d8f09b0969bedf3d
>> Author: Mykyta Yatsenko <yatsenko@meta.com>
>>
>> bpf: tcp: Prefetch values of hot sk storage maps before transmit
>>
>> This commit tracks per-CPU sk_storage cache[] slots accessed by
>> bpf_sk_storage_get() and prefetches the corresponding storage elements in
>> __tcp_transmit_skb() before ->queue_xmit(), clearing the per-CPU marks
>> every 256 transmits.
>>
>> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
>>
>>> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
>>> index 875fff681869e..a98445e191e7f 100644
>>> --- a/net/core/bpf_sk_storage.c
>>> +++ b/net/core/bpf_sk_storage.c
>>> @@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
>>
>> [ ... ]
>>
>>> +/* As in a lookup, the RCU read lock keeps the storage and the elements */
>>> +void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot)
>>> +{
>>> +	struct bpf_local_storage_data *sdata;
>>> +	struct bpf_local_storage *storage;
>>> +	int i;
>>> +
>>> +	guard(rcu)();
>>> +	storage = rcu_dereference(sk->sk_bpf_storage);
>>> +	if (!storage)
>>> +		return;
>>> +	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
>>> +		sdata = rcu_dereference(storage->cache[i]);
>>> +		if (sdata)
>>> +			prefetchw(sdata);
>>> +	}
>>> +}
>>
>> [Severity: Medium]
>> Can prefetchw() here cause cross-CPU cacheline bouncing on read-only or
>> RX-only sk_storage elements?
>>
>> On x86-64 with X86_FEATURE_3DNOWPREFETCH and on arm64 (prfm pstl1keep),
>> prefetchw() issues a write-intent RFO that invalidates shared copies on
>> other CPUs.  The same applies to prefetchw() on storage->cache[] in
>> bpf_sk_storage_prefetch_cache(), which is read-only in steady state.
>>
>> In full-duplex multi-core TCP workloads where RX and TX run on different
>> CPUs, every TCP transmit steals exclusive ownership of these cachelines
>> from the RX CPU, defeating the prefetch and adding coherency traffic even
>> for maps that egress programs never modify or never read.
>>
>> [ ... ]
>>
>>> @@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map, struct sock *, sk,
>>>  	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
>>>  		return (unsigned long)NULL;
>>>  
>>> +	bpf_sk_storage_xmit_mark(map);
>>>  	sdata = bpf_sk_storage_lookup(sk, map, true);
>>>  	if (sdata)
>>>  		return (unsigned long)sdata->data;
>>
>> [Severity: Medium]
>> Does unconditionally calling bpf_sk_storage_xmit_mark() from
>> bpf_sk_storage_get() add per-packet overhead to __tcp_transmit_skb() when
>> no egress BPF program uses sk_storage?
>>
>> For example, a sock_ops program called from bpf_skops_write_hdr_opt()
>> just before bpf_sk_storage_prefetch_values() in __tcp_transmit_skb() keeps
>> bpf_sk_storage_xmit.seen permanently non-zero on that CPU even when no
>> egress program runs downstream of ->queue_xmit().
> 
> This is the limitation of the design at the moment. Potentially we can
> set a different helper for the programs running on the transmit path.
> 

Or we can set some flag in the egress programs window, so that all bpf_sk_storage_get()
would mark map access.
>>
>> While seen is non-zero, every TCP transmit executes
>> this_cpu_inc_return(bpf_sk_storage_xmit.round) even on sockets without
>> sk_bpf_storage.  That disables and re-enables hard IRQs on architectures
>> using the generic per-CPU fallback (all except x86, arm64, and s390).
> 
> this problem can be fixed:
>  	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
> -	if (!seen)
> +	if (!seen || !rcu_access_pointer(sk->sk_bpf_storage))
>  		return;
>  	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
>  		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
> -	if (rcu_access_pointer(sk->sk_bpf_storage))
> -		bpf_sk_storage_prefetch_hot(sk, seen);
> +	bpf_sk_storage_prefetch_hot(sk, seen);
> 
>>
>> When sk_bpf_storage is present, every transmit also makes an out-of-line
>> call to bpf_sk_storage_prefetch_hot(), enters an RCU read-side critical
>> section, and synchronously loads storage->cache[i], which stalls transmit
>> when storage is cold rather than costing just one prefetch.
> 
> storage->cache[i] should be prefetched by that time, so not cold.
>>
> 

