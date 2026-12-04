Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398413;
	b=vBczpTrQNMBvDeQhtUVQK+lhhgzEZoeYnfNXImSs5GVcb3ihikKlJzfaE/Ay0/CkZ7K+
	 I/QFSz83VSucsnbH/lFQ/WJoAgGZbSEbNS9xArZvxyBu7qLvqbrIVoiHV7WdNIgm7pns7
	 9y14i8TYZtUJ1kG+ZQ/iY9V5UmLZ4eq2g248IbG/Xvceb+26WPbhvcaN9Cub6ezw4FQOH
	 kqld20dy7kJHjoCfI86sV3erXyOFMg9S8jeQsuZm6HCLweG2gwZRWcLOxexjXqtwdhved
	 JohuI9WST4ZwAatFKCIxEzEjqcGG6qHlGL4lncjz6yUM2kIw+AIgOABqq6GjUwOnlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398413;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
	b=b8Ci4xZHD80RpiysPax0Q/v6Yey10eJ6Gbv5dPiv8gstXWNg412AuIUul6QTcpMsr12d
	 C8XoJ3NQLeWhfXXaUj+zGq4a+gDu89+gwD1DvS3g5fJDGIWWZBMY9M/0mHNc187HVIRs4
	 TYg8c++31DQhkdoMHEQoqwWO5IXlBam5K89kKcynO7xi+3Sk7bdG1MkG8kCvAjtePpjwP
	 YHucFgLvtd/zteDfQ4ko2AV1utALkWG0MaynR45AAW8JkLZu6vpmkSxQPtTFc7khTxSaz
	 gHDmytOjyEoFIeU9+iixY3k+5571fz1DdyWTNlniQWdV3fT+gL2Q8Cdt6qBSv8j9CDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=czB69qKN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6D8606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 15:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=czB69qKN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796398412;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
	b=czB69qKNT0poehiZ4GcXBOvwtKyJp8aeF/kZRduMWhdDfdCThqFBwG3ec0vTmHy8VqIont
	dSdI7S5TtgjprEY/BKqA0jY5aMPALD6C4rYpCcKs2h/UO6wjBK/f8TnzYP7EQ5Y2wQMMhK
	FpWh8ZAGYEKVh8ejtyQYYGxdEtNBtMs=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-166-tAurHxqHO4S072yKXtRv9A-1; Fri, 4 Dec 2026 15:33:28 +0000
X-MC-Unique: tAurHxqHO4S072yKXtRv9A-1
X-Mimecast-MFC-AGG-ID: tAurHxqHO4S072yKXtRv9A_1796398407
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0af48c18so777803f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 07:33:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398407; x=1797003207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
        b=Bmu5pNexv56Iptr63GFfCOtKhY0ezQN8mX6S0nfg55ZYtoNXJr+yqfaHb3XBK+Xph4
         hia+aCDYzxHzQnGhmh/DgEvfZnlfEbEWPMaCNecTzohcQGx1IHCVT9xjtGkMaN2VPuXx
         TMgNQzOVu5M+Bmo3v9l0lUa+Gn3/B2SU/aQ/4CRE0hg0HX5mxriV/2MVxynzLzRYxaTf
         Wz7W5x5MbAH3B1B3AUsYMQrhhLszBQkibFgqOrtnbEMAPVKlO/FVRKXmULONHLvAbCyC
         cz1J9P+iILKSLizo7dtCWiM3NMHyLaHmK/QelmLH8iSsg016B3NfqH2+lBL6FxVdv++A
         9iJA==
X-Gm-Message-State: AB4q+uGXWJADgnKkq/rqPW/eeRROMyWcEOrOIdt9eIaItMLNyNoBZQ3K
	WLXAduh04XSOSMhWccTuGNGSLn67Ug7U5K5WDhYgAV6aFrcPfL/8HODuvJ1lG/9vHSZCjk2f3CX
	aslTiCqq8q+bcb51XIVeuvzmqaqSZDjUi9XYdSW2OHFkZg60DEZBwOeq30i2UL+PArUFTMAoPpO
	UEhj7P+X92zsuER8519eicIq1eTGB4bROSUp5toDRncKqFC56Scg==
X-Gm-Gg: AZFdTZdSI6b09h26gnTyy8BjErKnXmDxPDB8DELC8sXPQvLlte0I5ORFukqAKCR1chj
	TBLRICZA1Ms+WM9yYQayOEmrT0rYbi6JeyrS/OAWs/65mHZkHqIZHhq8ZdoxKYlWC/SLcVPf3hf
	6JBKwiTBWJO6BMVN1aOklCCqk8a1y5C0swDqZHkJyUaXUo3hVblFCOzwyQa36VWMEChi90DjdBw
	t9080KpFvMmIia/ziZ4kHgatZmMv9WXoHoEkuNqoA6V5IMUs4QBmB4bd/cyU6HuoYtoxa7NVhPz
	VtVCmSPftAvWRg3vN047ZaYZiHJi7cG0/AASGttHue1+qeE6LZg7ie1LaU+W9q9IKuzp7S3k4Nl
	iu3Mkhusswkh1UgJIwINNql+GDyb7bGyJBKFPFzw2R4lKu6R817UNCbt8y0E4ZMdcSRLvlnrEEi
	Xh7k5LRQ==
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4d1e974df54mr3822472f8f.25.1796398407362;
        Fri, 04 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4d1e974df54mr3822425f8f.25.1796398406885;
        Fri, 04 Dec 2026 07:33:26 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm6133838f8f.53.2026.12.04.07.33.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:33:26 -0800 (PST)
Message-ID: <05f3cb4e-de0b-45c0-a844-b1f9f78c6f01@redhat.com>
Date: Fri, 4 Dec 2026 16:33:25 +0100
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
Subject: Re: [PATCH bpf-next 2/2] x86/bugs: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796391323.git.vmalik@redhat.com>
 <7ac95882a7218a0494304189d4f500fa589a651d.1796391323.git.vmalik@redhat.com>
 <sashiko-outbox-249954@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
In-Reply-To: <sashiko-outbox-249954@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VgjTLh998U0UqUc91qojEmIpqnXjM0xgr9AA_OLWBfE_1796398407
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 15:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] bpf: link failure on CONFIG_BPF_JIT=n from bpf_prog_mark_ran()
> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs that ran
>   bpf_run_async_cb()
> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs that ran BPF trampolines

These 3 were already flagged in the review of the first patch, I'll
update my patches accordingly.

> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs for reused non-BPF
>   execmem VAs
> --
> 
> commit 781f81166f8975129aeee336798a4632f98a3a71
> Author: Viktor Malik <vmalik@redhat.com>
> 
> x86/bugs: Restrict BPF JIT IBPB flush to CPUs that ran BPF
> 
> This commit changes bpf_arch_ibpb() to use on_each_cpu_cond() with the
> per-CPU bpf_prog_ran flag so that only CPUs that have executed a BPF
> program since the last flush receive an IPI and IBPB, clearing the flag
> before issuing write_ibpb().
> 
>> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
>> index 4ced10c6ba0db..08eac5cf2c32d 100644
>> --- a/arch/x86/kernel/cpu/bugs.c
>> +++ b/arch/x86/kernel/cpu/bugs.c
>> @@ -2253,12 +2253,18 @@ static void __init spectre_v2_update_mitigation(void)
>>  #ifdef CONFIG_BPF_JIT
>>  static void __bpf_arch_ibpb(void *unused)
>>  {
>> +	WRITE_ONCE(*raw_cpu_ptr(&bpf_prog_ran), false);
>>  	write_ibpb();
>>  }
> 
> [Severity: High]
> Does commit "bpf: Track CPUs that have executed a BPF program" break
> linking when CONFIG_BPF_JIT=n?
> 
> kernel/bpf/core.c defines bpf_pred_flush_enabled and bpf_prog_ran inside
> #ifdef CONFIG_BPF_JIT, while include/linux/filter.h defines
> bpf_prog_mark_ran() outside that guard and calls it unconditionally from
> __bpf_prog_run().
> 
> Any build with CONFIG_BPF_JIT=n that compiles a caller such as
> __seccomp_filter() in kernel/seccomp.c fails to link with undefined
> references to both symbols.  Guarding bpf_prog_mark_ran() with #ifdef
> CONFIG_BPF_JIT and providing an empty stub otherwise would avoid this.
> 
>>  
>> +static bool bpf_ibpb_needed(int cpu, void *unused)
>> +{
>> +	return READ_ONCE(per_cpu(bpf_prog_ran, cpu));
>> +}
>> +
>>  void bpf_arch_ibpb(void)
>>  {
>> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
>> +	on_each_cpu_cond(bpf_ibpb_needed, __bpf_arch_ibpb, NULL, 1);
>>  }
> 
> [Severity: Medium]
> Can bpf_arch_ibpb() skip a CPU that executed a JITed async BPF callback?
> 
> Async callbacks (such as bpf_timer_cb() and bpf_wq_work()) are JITed as
> subprograms into bpf_prog_pack chunks and invoked directly through
> bpf_run_async_cb() in kernel/bpf/helpers.c, bypassing __bpf_prog_run()
> and the trampoline exit helpers.
> 
> Because bpf_run_async_cb() does not call bpf_prog_mark_ran(),
> bpf_prog_ran remains false on that CPU.  When a freed chunk is later
> reused for an unprivileged cBPF program, bpf_arch_ibpb() skips flushing
> that CPU and leaves stale branch predictions intact.
> 
> Calling bpf_prog_mark_ran() after callback_fn() returns in
> bpf_run_async_cb() would close this gap.
> 
> [Severity: Medium]
> Will bpf_arch_ibpb() also skip CPUs that executed a JITed BPF trampoline
> image?
> 
> On x86_64, arch_alloc_bpf_trampoline() allocates trampoline images from
> bpf_prog_pack, while bpf_prog_mark_ran() is only called in the
> per-program __bpf_prog_exit*() helpers and not in __bpf_tramp_exit().
> 
> During __bpf_trampoline_unlink_prog(), bpf_trampoline_skip_prog() patches
> the skip target past bpf_trampoline_exit(), so a CPU running the
> trampoline before detach executes JITed trampoline branches (including
> call *rbx under BPF_TRAMP_F_ORIG_STACK) with bpf_prog_ran left false.
> 
> A task running a BPF_TRAMP_F_CALL_ORIG trampoline without fexit can also
> migrate or take a clearing IPI during orig_call before executing the
> trampoline epilogue.  When the trampoline chunk is later reused for cBPF,
> bpf_arch_ibpb() skips flushing that CPU and leaves stale predictions.
> 
> [Severity: Medium]
> Does restricting bpf_arch_ibpb() to CPUs with bpf_prog_ran set miss stale
> predictions from non-BPF code when a new pack reuses virtual addresses?
> 
> On x86, execmem_arch_setup() places EXECMEM_BPF in the same virtual
> address range and shared EXECMEM_ROX_CACHE pool as EXECMEM_MODULE_TEXT,
> EXECMEM_KPROBES, and EXECMEM_FTRACE, and execmem_free() does not issue an
> IBPB.
> 
> When alloc_new_pack() reuses addresses freed by an unloaded module or
> module .init.text, the first cBPF allocation calls bpf_arch_ibpb() and
> clears pack->dirty_map.  CPUs that executed that unloaded code without
> running BPF have bpf_prog_ran false and are skipped without being flushed.

This one is a bit unfortunate. I'm not aware of any way to detect that a
module or .init.text code was allocated at a given VA range at the time
alloc_new_pack() runs and just conservatively flushing IBPB on all CPUs
is not a viable option for NOHZ_FULL / isolcpus.
