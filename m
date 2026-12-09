Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815332;
	b=NKgmywHsJmst/tGIBd1K94m2y+W1yXs80JsTmr9uRyrpQk1ChMtJGLuFhTbSIM04gzAX
	 7D8nzbf4C/XpmIaXFA4fuGsw1XTh3uqxbUKm9VjqiZu4dBCDIuVo3avFyAN3BO83xh0DC
	 Dgg59FujRFDyfzY1onqM+YXQeECYW7KwQXn1JwS7qLOj/lZeq25dPs3wyuXNYqybh0R+0
	 58hefiYjtBJYXNmIx/ai42AFeAaeoHSXzYRJggMpZL7+2l8RHKoKwgreqf5LCd8tMF1gT
	 HwICPh5jNazp/9toLoIpm7fzJupW9nha93dEdDjObTVN1j6GqOFGDBRjGeE2G7BWOFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
	b=HAcNz7l94satN/4KvemgaKXpBG95eUkpxHSnGQFUmmm++tUgXYburEzJsehUEAd49rtq
	 lG5KrbnQnRouIwyRPw7OEVl4h3eh9SQj5gbPv+CzAvfxu1OH3ktfwj6lN5aklVcWReHk+
	 F3CLnqzGNTpqm3nRro3COKydSo8Ir9Fg5Ud/7zG4ranFbUDh/acgA5f6qkxS/SvhVjsZZ
	 anuGXD0KNE1EqW/5ZbC2xJ3HoQitZfUDriLyafEGpdiLU5KHmp9atVtxIudvIdFK5lTpn
	 mhMJR0jgEP50lMM3CJR7GZ3hwtYtYOjZezLTxVAJypDG4LpzG8ugO5q2KQ8nuL10tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndaEHa+B;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21288606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21288606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndaEHa+B
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so496100f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815330; x=1797420130; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
        b=ndaEHa+BKn/82wHSi7atDDeLKF8xWs4Xc7aQflvxSyxwKTxlFdQA47Mp5116FrE7Xs
         DrVjKMbXYHJxo7dcdPBAhi0oxFGTcpstcxv3MC3NxLIiDaQpsI1PslOlN6DzO7Qsccpv
         X55Y26pR46Kmup+iP7fx+B+7WtUANGFvDI93HIAYeMqLkT27k2s7hkdfuq2bpVaMDktg
         iSo2CLwCbbdZ80BgP/SRsrSk/P9wnS1Lmk07L3MDhDyJkccKHBvuZttbACXudp+arDXS
         HblV1bDcNNpFXo//BWCn9C8lkyel4JGiC77fHD+K9BvfqXwT+um/qi1m9Me782w/wBaL
         ToiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815330; x=1797420130;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
        b=re+Jgd5Ar4KSfPla74otFtJhOV3Rdw/idj/eo1X40oxWdjKQ9zrdrgpu0svQg4W2uz
         2kbFpiBZpBFRnjl51g9fjQN95kHucMrny1D8scE+7dCLwB8kIj7B3m3z001dRugV1GG1
         Pl6QUZpCSenCFngNimig5hShoF+mdGAu1mfU4BcEkykUBVsF6LSfNZ2Jww9J381o0nNd
         V4XUqEdk8cf/PD2TP6dVdGt/3U4Y9R+lSAO+bRFK0n7YkROkoGsdcz6Cd++fNbHvzGMy
         Q8CDjRhkVJOX74Zjf+RZyb4HZCBXsWQ5YA3kGFJ7ueiMB82Fj6m/dtT5ClwZ+kCsbBfs
         ra3Q==
X-Gm-Message-State: AB4q+uEWumbODiEQYKBa3SYjWc7p7UEr/tNUVK4eN/FQaIEjocHAG4xr
	hhskNw7Ktvmhs+elAUQWcki2qkpX6HdyC/A9eRtFo/hX2NJaKHBocUg23hJy+9hQ
X-Gm-Gg: AZFdTZd8wrvW+UjvlEqrDnA5E2Myje5AwuO8opQBczR5kmWM+hBwlXABcMwgNge/YyZ
	HhqTkzy7TotSZfzN+TBDvk3d09XP/cSwbTLwmrYha47CO+/1J8/K5f/B46DTS77LZR0H0FfkB6i
	okOA422uZ1PS/Pr593bunWqS5u6bAQSwqc97TCQHnz/f1gCG8afI3TVAD2EaHWFT5v1hoHLJIoR
	uOnbtIb3Zo+nWLC9WItzYPeAiLwbCAyNWUCpljTsyWpQqTDf30Tu4hlfgHQnYCGwDpWQ+9r67VD
	xJvu5jwaLtX0RLBVmSaK1wyj+6dMQjoZenhOCxwX5zZ6lbKU0gTxAPHis1Z3BY3l2gjtZDE7QxE
	I0AirkSUA1YmmHeeVXWW0J4Y8EX8V7p/bduJLqT3cVJTarmnFguvoTtWEiGyjvD5yHMB+f13Wl1
	tkRKZYbpw7LhqlhnX8B0Visw9f9+hDFJZx30VaK17PaFwXIoVrxvACYCHc2KkIHrkdiQB14Eji1
	BZOqRxNBE1zLRFrRlIOz4zsrWApuQBarc7YOVKERIb1Yu1TWiGHIUWv2MB9A811dR+friSqHMyI
	zLpARPDGdeZNbr5lEnNKD+a2MGnWl7IegVCJ0YrsEEGBJvDKrB61cfZgfw==
X-Received: by 2002:a05:6000:2586:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4e048b6f76emr4235099f8f.17.1796815330301;
        Wed, 09 Dec 2026 03:22:10 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6011132f8f.54.2026.12.09.03.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:22:09 -0800 (PST)
Date: Wed, 9 Dec 2026 11:34:00 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Martynas Pumputis <martynas@pumputis.org>, bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test the BPF program iterator
Message-ID: <axk8qKqh08YQNqW-@mail.gmail.com>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-5-martynas@pumputis.org>
 <sashiko-outbox-258538@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258538@kernel.org>

On 26/12/09 10:43AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: non-atomic 64-bit store to async_result in
>   walk_in_wq()
> --
> 
> commit a32cca4729d786a89dcbf74096a2f58a253fe500
> Author: Martynas Pumputis <martynas@pumputis.org>
> 
> selftests/bpf: Test the BPF program iterator
> 
> This commit adds BPF selftests for the BPF program iterator, covering
> program traversal, calling bpf_sys_bpf() during iteration, capability
> checks, bpf_wq callbacks, and verifier failure cases.
> 
> > diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
> > new file mode 100644
> > index 0000000000000..4aba0440f4656
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
> > @@ -0,0 +1,109 @@
> 
> [ ... ]
> 
> > +/*
> > + * The callback publishes new()'s return value in the low 32 bits and the
> > + * number of programs walked in the high 32 bits with a single store, so
> > + * userspace needs no ordering between two variables. A release store is
> > + * not available with -mcpu=v2. ~0 means the callback has not run yet.
> > + */
> > +__u64 async_result = ~0ULL;
> > +
> > +static int walk_in_wq(void *map, int *key, void *value)
> > +{
> > +	struct bpf_iter_bpf_prog it;
> > +	__u32 nr = 0;
> > +	int ret;
> > +
> > +	ret = bpf_iter_bpf_prog_new(&it);
> > +	while (bpf_iter_bpf_prog_next(&it))
> > +		nr++;
> > +	bpf_iter_bpf_prog_destroy(&it);
> > +	async_result = (__u64)nr << 32 | (__u32)ret;
> > +	return 0;
> > +}
> 
> [Severity: Low]
> Can this plain 64-bit store to async_result tear against the concurrent
> __atomic_load_n() in subtest_bpf_prog_iters()?
> 
> Because async_result is neither volatile nor written atomically, the
> compiler is allowed to split the 64-bit assignment of two 32-bit values
> into two 32-bit stores.  Even with a single BPF_DW store in BPF bytecode,
> 32-bit BPF JITs such as emit_str_r() in arch/arm/net/bpf_jit_32.c lower
> BPF_DW into two 32-bit stores.
> 
> Because the ~0ULL sentinel has 0xffffffff in its low 32 bits, which
> matches (__u32)-EPERM, a torn store where the upper 32 bits become visible
> first produces a false pass if bpf_iter_bpf_prog_new() returns an
> unexpected value with nr == 0:
> 
> kworker (walk_in_wq)              userspace (subtest_bpf_prog_iters)
> async_result = (0ULL << 32) | ret
>   store high 32 bits (0)
>                                   __atomic_load_n(&async_result, ...)
>                                     reads 0x00000000ffffffffULL
>                                     != ~0ULL, exits poll loop
>                                     (int)(__u32)res == -EPERM <-- false pass
>   store low 32 bits (ret)
> 
> In the opposite order, userspace observes a torn upper half (0xffffffff).
> Writing with __atomic_store_n(&async_result, ..., __ATOMIC_RELAXED) or
> WRITE_ONCE() prevents compiler store-splitting while remaining compatible
> with -mcpu=v2, and publishing a 32-bit value or using a sentinel that does
> not collide with -EPERM avoids 64-bit tearing on 32-bit JITs as well.

I think you can either safely pack nr|ret into 32 bits.
Or just remove nr, is it really needed?

Otherwise, LGTM.

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209103133.599935-1-martynas@pumputis.org?part=4
