Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536491;
	b=3VIqVv+CEiKkGasIHQSPJTPTRwW16M/kx6yh4VFZh7u/L66BRwDiiSIrW+DnK43tNffq
	 fnOHATYvhAA4K+fSqjJVEHo9uK8PBjTXq0QomHvjA0wO64ubhOkYAEgAlXaUZTFYArQd/
	 c5gcMMF2mRoEg24rIM6z58JqUuF96zZa5XcYwLJ7c9hEoLQo9Q3bCD7j++sLWCnPy02W9
	 ldoT4jczD4a7fVkVl3LDjxzWtCEqIsNXUlBFnqoz/81aWd39hrXzf0pGwoYMYpgmPw16w
	 VgaKhnYnmU6G4JoYI2km8kZsSGaDEGtZ+72BXbyaeHg0YDAx1ztmkLyROUjowXAOpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
	b=QLPhO9KU62eOZLL2TR7Dddqag+AYVeNPqB3EL5HFVSwBev53uiVmlwy8IexYcXyzhBGv
	 UKgRYzszChIUYXZW2UEAM3u0NBDbadBFUgjLHskvimjcUhU8falFMUu2ghv3wccclT3j3
	 qOvZbottJm8JD1gA+KSCM7BnOZ9tyWpBfYeEgvhEVO8icFB8c6qm5cjOoSq6KSzPo+Iim
	 plzMU+xRVDuQemnqaGpOv84c0AhVRkvC7jHBWGps7443kOSlTSsLQM8sJ7I9Rdxf8vsNU
	 l+SBrD49jap9q1fE3q2gZjhNfUE2i5SdHYf2eIbCIRXovckuaHSIdDQffvt4KFExdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0Von96S;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CFD606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0Von96S
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so725078f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536490; x=1798141290; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
        b=h0Von96SyMdgzZ75M4tnIYheCFA6j6Z+qAMnuxs2dEcH2OA+/ek6VZY5AobQKY8jgW
         wJsVGs4472X/IUAIje6WjTrkoVX9B/FXsiOxrhZfpPiz4IN+LI4KVk34cISxoCbl4T7U
         kcCadbUj3FaJdfWk9V4EZpghrU0Uhf10m0kxjiUPq6wiSHT1R2sWoLXt6j0YmZkuGflv
         yJ1ABhR3j3D2ZVuqYx/8w6uGpJkA64jWGJPXJcjfv5Yerf5AlZ05lHPrT+hKI9feCpSX
         3osbnA3VTrTXdYWqUZ096RrRrcOviuQrMoI4JzgaHX0eIp1FK4yuQ9O7GdpoYzo5Y9qk
         rMqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536490; x=1798141290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
        b=DdkOcomqHMmGfDNARZfeip/WQnWQVDvLcQmuEQ619XJ/Tk6uya91D9xGgxRpMTxGgB
         XLKZntdPWHQgU+E/EOx+bhl5/RZW1WwPSXZA21vC6muKgLoXns1nzKjyP8QaItH+28WT
         7QKWDf4l3U2KfHGJZXf4lmkllPwCyTYdF84DgaQ8apgUDsemVh2c3fmxb+a/xmBkhcNE
         jU6mIAL5+9WCxaskwDnG7bOyibzzs6tEygVte0ZjtCBNKwbkm7PE9l5m1M+ifxxcahaw
         anRE0Pu/wjJn4WAJezpDVjUQA0bCrQXSFWOR5F3wLnglKnZX9+P4aEVPCVrb+jjch/OK
         5HhA==
X-Gm-Message-State: AB4q+uHl8akqfwksdhq1r4NOiGEjTPF3fEK2cwWhryGuz+ywOGc5VBBa
	VtSq3alhiVV7yVO+QQMtTWfOXfDpUoi97WYmOPoxMEOWybFFo65cpgagi8vcVuLyYU8=
X-Gm-Gg: AZFdTZfxVWFUXXvlkARJFkqwiE4HkUxdunpHk4JrPY/v5VI6NkKI/Ypmyp2SRavUNJF
	IE36GM1oO7EPndsodUxTYsZUSgGSxSMfXtr5thLOPCOEMVlgq+9RsklnL1l2CAyvVEW0S+o5DBQ
	n7pm2AMmn2x7FeqYJgprbjoSCkgQEn0GJmwg04GWy44J6JfpGGfDmU9BLp8vwXFXEQk31OO15xC
	CEmtIleuwd05PaccJAYAzM1Q70/w6abRJl5g7omF1gePxmIeGLrnSs/qM1YXANX8SS/WG2BRa1i
	xrSXuB1ck2g3QnJyHey9im3NPE+tkiKRgfTjlBG+6+XHxM1sV0OtxlOYP9/pgDuIP5R1FBWuLPr
	LlUM6Msj+A7QqI5KOGHWGu2om5RaAsvHOAtBJ8YK3C4PqRy003AHdTOBayrnHfw2i3ErL//Vw5z
	qjW15/oru6RMWKuoi+om3A1VLxeT0M8nmwW4H7RXvfjt8no85o34D+159UynrG99UNUnLfwwuhC
	bPpZodcWz7IHFe/aC77DP4zQMmrCbfOR1Ebnq8QoEK+ZTFFVGDGuc/tbFhWl9Da8uC0j5LftfDb
	cDI7MjkR2UUy4lRFq/wQDfyjJVxN9AOfeOFX8C6a4dXQmfueJY5Q+GRfJkDFQT1+FoZBjbi6H5+
	NUMfPZ1QQBOTr917QXom+xd+/KBzXJmFVgA==
X-Received: by 2002:a5d:5f48:0:b0:4ec:afe8:b04 with SMTP id ffacd0b85a97d-4ecafe80bcfmr3308796f8f.45.1797536489786;
        Thu, 17 Dec 2026 11:41:29 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm17651726f8f.44.2026.12.17.11.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:41:29 -0800 (PST)
Message-ID: <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Date: Thu, 17 Dec 2026 19:41:27 +0000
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
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
 <sashiko-outbox-275796@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275796@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 5:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: RFO prefetchw() in TCP sk_storage prefetch hooks bounces
>   shared lines
> - [Medium] bpf: unfiltered sk_storage marking adds per-TX overhead for
>   non-egress progs
> --
> 
> commit 703e34748a6b72167d861da9d8f09b0969bedf3d
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch values of hot sk storage maps before transmit
> 
> This commit tracks per-CPU sk_storage cache[] slots accessed by
> bpf_sk_storage_get() and prefetches the corresponding storage elements in
> __tcp_transmit_skb() before ->queue_xmit(), clearing the per-CPU marks
> every 256 transmits.
> 
> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> 
>> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
>> index 875fff681869e..a98445e191e7f 100644
>> --- a/net/core/bpf_sk_storage.c
>> +++ b/net/core/bpf_sk_storage.c
>> @@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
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
> Can prefetchw() here cause cross-CPU cacheline bouncing on read-only or
> RX-only sk_storage elements?
> 
> On x86-64 with X86_FEATURE_3DNOWPREFETCH and on arm64 (prfm pstl1keep),
> prefetchw() issues a write-intent RFO that invalidates shared copies on
> other CPUs.  The same applies to prefetchw() on storage->cache[] in
> bpf_sk_storage_prefetch_cache(), which is read-only in steady state.
> 
> In full-duplex multi-core TCP workloads where RX and TX run on different
> CPUs, every TCP transmit steals exclusive ownership of these cachelines
> from the RX CPU, defeating the prefetch and adding coherency traffic even
> for maps that egress programs never modify or never read.
> 
> [ ... ]
> 
>> @@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map, struct sock *, sk,
>>  	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
>>  		return (unsigned long)NULL;
>>  
>> +	bpf_sk_storage_xmit_mark(map);
>>  	sdata = bpf_sk_storage_lookup(sk, map, true);
>>  	if (sdata)
>>  		return (unsigned long)sdata->data;
> 
> [Severity: Medium]
> Does unconditionally calling bpf_sk_storage_xmit_mark() from
> bpf_sk_storage_get() add per-packet overhead to __tcp_transmit_skb() when
> no egress BPF program uses sk_storage?
> 
> For example, a sock_ops program called from bpf_skops_write_hdr_opt()
> just before bpf_sk_storage_prefetch_values() in __tcp_transmit_skb() keeps
> bpf_sk_storage_xmit.seen permanently non-zero on that CPU even when no
> egress program runs downstream of ->queue_xmit().

This is the limitation of the design at the moment. Potentially we can
set a different helper for the programs running on the transmit path.

> 
> While seen is non-zero, every TCP transmit executes
> this_cpu_inc_return(bpf_sk_storage_xmit.round) even on sockets without
> sk_bpf_storage.  That disables and re-enables hard IRQs on architectures
> using the generic per-CPU fallback (all except x86, arm64, and s390).

this problem can be fixed:
 	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
-	if (!seen)
+	if (!seen || !rcu_access_pointer(sk->sk_bpf_storage))
 		return;
 	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
 		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
-	if (rcu_access_pointer(sk->sk_bpf_storage))
-		bpf_sk_storage_prefetch_hot(sk, seen);
+	bpf_sk_storage_prefetch_hot(sk, seen);

> 
> When sk_bpf_storage is present, every transmit also makes an out-of-line
> call to bpf_sk_storage_prefetch_hot(), enters an RCU read-side critical
> section, and synchronously loads storage->cache[i], which stalls transmit
> when storage is cold rather than costing just one prefetch.

storage->cache[i] should be prefetched by that time, so not cold.
> 

