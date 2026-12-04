Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397756;
	b=aGEvNsFgvx5tVIXW+rFrR/4o2tc2PyseXzydT+eOluC9BuFqEJTngnxPQwkGqf/aRXJv
	 yl4JkX3p5WLhHSvY19BbKFp8zHqhTZhdNZFmthbMwuWo8gRZI5Ug2C1Q/9M2nZjXcRpkG
	 /Xamg/1W5w24AGgG6gSkJGmXYRKFLQW/3AE9tA42r9OE8vXY6EB1sEXspChkrLx8CYFln
	 nBseWOCLGfD0cRnD9Lc1tEAJnp6N1t+CYHS2lGlxhT7FA8O5jKlpVdd82S7uw77Kxqrz7
	 l1vhxSFLiSe+khEXxi2U5N02mW8Yr79P+NKs0oe8K0h8YJhIIok9yLMnyDzGnKXoQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397756;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
	b=xcI/795UjPuYSWdZRKlVt+Ga9Fi+rnQ3xz39+OWsihDpOG+lTORMygsNa4S4GCGOliEQ
	 80yO4694yKKFj+wmqFvGDSig6hvipWB1pktZSyv9vAeImN8a9Pq4XTYPOCoolBmB+W0mm
	 ItjooPmt5puvXtt8s6hREIrA5XRwEOrCnqn6L2HxqBikn7qIhuaqxr7YwvqIn0MpRdc+h
	 vPr2UQ0xmat+00AF6pbN5gBhaaDrOuJCx4YedoUOn2BGFOo8hPBDd5eaRQON76davFe93
	 FSa7GHE2Lpa2jCry4E3H9egjesctuumQUpiHG1HM86f8vOivPGot5hfWuE+i9GqMc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gUq9RaX9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF791606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 15:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF791606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gUq9RaX9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796397754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
	b=gUq9RaX9uuuWII3ROVdzAqCwXmoHDTWbqxVBEA0UZJMUorb1q8iZDEnJmtKanGfDHkFmD6
	9/b3qPkbwiFCOSPsk5dgJYPTDq5cdj8aFizRh6PD4CBI2mWn79I+xciC8IPmYfD4FEl51y
	79mbrH7C4xj3JA71Brj9fgzr75vrgTQ=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-MDLCzzbiPNWdSWY-_Ce4EA-1; Fri, 4 Dec 2026 15:22:32 +0000
X-MC-Unique: MDLCzzbiPNWdSWY-_Ce4EA-1
X-Mimecast-MFC-AGG-ID: MDLCzzbiPNWdSWY-_Ce4EA_1796397751
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so6949985e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 07:22:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397751; x=1797002551;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
        b=a98mGLpPJiFmEfC3IHEkthU8MmFAPunlWixpKFtK5JxaLnw07a3/WMZQOluytdG4f2
         KJQUxxYC4GYotH8/0KpRX2PukEBupdOH+IU8Jxq8S0J+6xvPKBbUinM2eeqrHXj5M0ZT
         y+i1fJvoP7PmTZWdouZ5K02d6hkKJ3X3c6WhNK9HOYjdlwvTqFus/n5ttpjMRnQF0g3U
         iJm3bcQLZV5JaOaAuE+AJ1ECI3jB3hsRPWlSbPlfXNETOEW1OFtzRJM7zn6Xx9yLaxfJ
         dQCFVf9tcvzlbSeOBhj0sjXnRZ4uoPklPCpzf0cwvJpwbvMwVjMvjMvspU8SlFSarLDf
         gDoA==
X-Gm-Message-State: APuU4Z9qx2rpTRJ5EYNaOGugejX8osGtpQ16aCjd9lsaeEaDGyxBlzMq
	NgOk7cboNQEQa/7+kRYb8RI9QhtfmHOT3Aydn4uGq2R8eaZ9J9xMihyJQH8aQueGjJi3iBoLdZw
	mc6oxBvpugtz1oN5e54IbEOlSGo6MIKsU5pvsePMErkTLOaR/+cnFJe7yxVEVkp0bDeWFL2M62F
	fZH2Yz2HDAERqNyRGwBBjA2t996GtRvOrZAcNaYniFd3OWJ2pcXQ==
X-Gm-Gg: AZFdTZeQuCndSLUN3xNkNEujTpqjaKIYjBqUskUB/M1rR71W9zb3GA20TZvevyBWoDK
	gB0XDjZ+FYbot13QO9+mhBoyoMZQkAiaMqRNk1OgC0YgE5PZjAKCIwSsqhR355hxsaLHxKOWFfd
	33l9o/zI/U56LEp6fJM0O1VlYlFAnR83YrYyzvCNrfE04hfHe5UQZ8j7cysxlupVzUL52Jj3WO7
	YZRQkQWpk6TiPXXHve5w3UoxhukUvvAPyug5h/2sXA7M6WetaWlPf0NffclrUBeVyEtzwqdNsTL
	NkBk+9rB+RJKEoWH/f+DW8BucMBUSRdybWDvnimWUgFKHdnBdhTvB8x0y6s6KaYmP/f/krXXwDH
	DTdUSH9zXMeZWvs0F2CspicEJ29SThdRMV2AWHYML6iT2ke1wSJA/QO35Eu+Q7IKXop/XJpDjIL
	3YTdRFrA==
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr90019275e9.14.1796397751409;
        Fri, 04 Dec 2026 07:22:31 -0800 (PST)
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr90018875e9.14.1796397750885;
        Fri, 04 Dec 2026 07:22:30 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm6506596f8f.57.2026.12.04.07.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:22:30 -0800 (PST)
Message-ID: <1566750f-ccb4-48b2-b934-a7b5c3b581d4@redhat.com>
Date: Fri, 4 Dec 2026 16:22:29 +0100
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
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796391323.git.vmalik@redhat.com>
 <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
 <sashiko-outbox-249924@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
In-Reply-To: <sashiko-outbox-249924@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PuDVHmKMGMaTHbhE__ejZ1M_SJ2gFy-l7Xw63SernPE_1796397751
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 15:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] bpf: link failure under CONFIG_BPF_JIT=n in bpf_prog_mark_ran()
> - [Medium] bpf: missing bpf_prog_mark_ran() in bpf_run_async_cb()
> - [Low] bpf: untracked bpf_prog_pack trampoline execution bypassing
>   __bpf_prog_exit*()
> --
> 
> commit a794f32a47f5dda2a5c528bf869f1bd4c8182a6e
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf: Track CPUs that have executed a BPF program
> 
> This commit introduces a per-CPU bpf_prog_ran flag, gated behind the
> bpf_pred_flush_enabled static key, and sets it in __bpf_prog_run() and
> the trampoline exit helpers so arch code can restrict indirect branch
> predictor flushes to CPUs that have executed BPF code.
> 
>> diff --git a/include/linux/filter.h b/include/linux/filter.h
>> index 275c89ed7574a..cb408ddbca2f0 100644
>> --- a/include/linux/filter.h
>> +++ b/include/linux/filter.h
>> @@ -873,6 +873,31 @@ typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
>>  					  unsigned int (*bpf_func)(const void *,
>>  								   const struct bpf_insn *));
>>  
>> +DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
>> +DECLARE_PER_CPU(bool, bpf_prog_ran);
>> +
>> +/*
>> + * When BPF JIT-spraying mitigation is in place, record, on the current CPU,
>> + * that a JITed BPF program has just executed.
>> + *
>> + * The mitigation flushes the indirect branch predictors (IBPB on x86) when cBPF
>> + * JIT memory is reused, to drop stale predictions from the code that previously
>> + * occupied that memory. That flush is only ever needed on CPUs that have
>> + * actually executed BPF since the last flush, so arch code consults this flag
>> + * to target those CPUs.
>> + */
>> +static __always_inline void bpf_prog_mark_ran(void)
>> +{
>> +	bool *ran;
>> +
>> +	if (!static_branch_unlikely(&bpf_pred_flush_enabled))
>> +		return;
>> +
>> +	ran = raw_cpu_ptr(&bpf_prog_ran);
>> +	if (!READ_ONCE(*ran))
>> +		WRITE_ONCE(*ran, true);
>> +}
> 
> [Severity: High]
> Does this break linking when CONFIG_BPF=y and CONFIG_BPF_JIT=n?
> 
> bpf_pred_flush_enabled and bpf_prog_ran are declared and referenced
> unconditionally here, but both definitions and exports in kernel/bpf/core.c
> sit inside #ifdef CONFIG_BPF_JIT.  Any interpreter-only build with callers
> of __bpf_prog_run(), such as seccomp_run_filters(), will fail vmlinux link
> and module modpost with undefined references to both symbols.
> 
> Guarding the declarations and bpf_prog_mark_ran() with #ifdef CONFIG_BPF_JIT
> and providing an empty stub otherwise fixes the build and avoids emitting a
> dead static branch when JIT is disabled.

Good catch, will add guards and an empty stub for the !CONFIG_BPF_JIT case.

> 
> [ ... ]
> 
>> @@ -898,6 +923,7 @@ static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
>>  	} else {
>>  		ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
>>  	}
>> +	bpf_prog_mark_ran();
>>  	return ret;
>>  }
> 
> [Severity: Medium]
> Should bpf_run_async_cb() in kernel/bpf/helpers.c also call
> bpf_prog_mark_ran()?
> 
> Async BPF callbacks (such as bpf_timer_cb() and bpf_wq_work()) invoke JITed
> subprograms allocated from bpf_prog_pack directly via callback_fn(),
> bypassing __bpf_prog_run() and the trampoline exit helpers.
> 
> A CPU that runs one while bpf_prog_ran is false is skipped by a later
> targeted flush when those bpf_prog_pack chunks are reused by cBPF, leaving
> stale indirect branch predictions live.
> 
> All callers of bpf_run_async_cb() already run with migration disabled, so
> calling bpf_prog_mark_ran() after callback_fn() there closes this gap.

Good suggestion, will apply.

> 
> [ ... ]
> 
>> diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
>> index 619297eae8c15..43c1b2fb88399 100644
>> --- a/kernel/bpf/trampoline.c
>> +++ b/kernel/bpf/trampoline.c
>> @@ -1382,6 +1382,7 @@ static void notrace __bpf_prog_exit_recur(struct bpf_prog *prog, u64 start,
>>  					  struct bpf_tramp_run_ctx *run_ctx)
>>  	__releases(RCU)
>>  {
>> +	bpf_prog_mark_ran();
>>  	/* Before the exit, which can enable preemption: time off the CPU is not run time */
>>  	update_prog_stats(prog, start);
>>  	bpf_prog_exit_run_ctx(prog, &run_ctx->run_ctx);
> 
> [Severity: Low]
> Can a CPU execute JITed trampoline code from bpf_prog_pack without setting
> bpf_prog_ran?
> 
> On x86-64, arch_alloc_bpf_trampoline() allocates trampolines from
> bpf_prog_pack, and under BPF_TRAMP_F_ORIG_STACK the trampoline runs an
> indirect call *rbx there with migration enabled.
> 
> In an fexit-only trampoline, a task can run call *rbx on CPU0, sleep in the
> original function, and migrate to CPU1 where __bpf_prog_exit*() runs,
> leaving bpf_prog_ran false on CPU0.  The same happens through
> __bpf_tramp_exit() or during skip patching in __bpf_trampoline_unlink_prog().
> 
> If the trampoline image is later freed and reused by a cBPF allocation, a
> targeted predictor flush would skip that CPU.


IIUC, this should be resolvable by adding bpf_prog_mark_ran() to both
__bpf_tramp_enter() (to cover CPU0) and __bpf_tramp_exit() (to cover CPU1).
