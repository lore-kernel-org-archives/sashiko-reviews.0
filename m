Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587966;
	b=2Id0sJV+nccVjQKHSKwCYVAytXA9tpgyRL4JnEyLCk4vBrxS3v5/nnyTsDaQDAseabtP
	 XMfLIA7lHS9vjp6wCjcoIdbBfoPWZfA/Sogo7HvtXxmSJjfElOaJLd5GSZt9t3U3e+3hO
	 NmMGi1NwSvwJmg/De2jFH9O8ig+AhuPsL79ijeOCPqu7hA7u+1TpY+uCCs+drzLoecwvd
	 R5sb9lB3hqGNc39DWzyeaJQtWwfss4tzUrwMpyrxPYtL48DHnBCeDL2yQLBL83ablNd85
	 /1xbJzNnrQtJer8hKrsvn0agufeW8xsX4bOe9Q7Nioh/tNv9F+DrCZFkTweOSP4AefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587966;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
	b=euYQCLhNTO80MZ/vr1WKpIsIDnmEY6Q/B/FcVEp0evXxFZy2p9Kub/38uhHgnI9B4cyv
	 iM8T/N2VA9Tq0r3Vzra0bKPHG5tsn/Tx19uKV0uxl2sAlpVEsYMWpHAzTvNjdIpobrOiq
	 CCX6LwRv0BhiIYgxiaEfo/cSD80gUHcALyjdEFINaSTcYiyPaw2EgzVcRNHQj2/AGC7W+
	 LlQnQOnSF8zblvKfMGf135eSe0Qki0FgSEWsDp/B8diDkv1RYVfZ532eEqVnSfTHHDpJK
	 iNaV+xtDxJLZH4JQpXQZGeXqqnhX+Bh4CWUuaHhBUHVJ7vfmC+vGCDgeBhTdphm5a8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZwY4xStD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E157F606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E157F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZwY4xStD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
	b=ZwY4xStDumxISu/OiTwokQ3/fZv2pVfCuxQyd+PSQmYNldcnq4HbXPNODVK32fEU0U2oP7
	cuwgKMRUySXQQgCyVbOQCiUVUu0Lmrp3hBu6FVByUl3XUcDNza9TIzgW559CpacVtSWl93
	a6CaL52Xpfds3SbowS8xHREdgwEWc/k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-63-N86lGkqmNUi8veygciATSg-1; Fri, 18 Dec 2026 09:59:23 +0000
X-MC-Unique: N86lGkqmNUi8veygciATSg-1
X-Mimecast-MFC-AGG-ID: N86lGkqmNUi8veygciATSg_1797587962
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eb00d2ee40so1346294f8f.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:59:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587962; x=1798192762;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
        b=A/B2MeYamdbEobONegVeo5d9s2M2haUFXNp+7lrUL+FqXsWPZbTob+bxFMlIkjAJGh
         EXPyRjKMK6HEWqWcEmvOCpq8hoi9XZpD+lMTLHRnaPA4nU8m3XxUF1+auOj/R5A2+zSM
         393xqgGcGbR3L5Aar/sn1yvJz3Sb7UlGyR0CXtz7mM6svIRxGrApptq8FXBp5u+Vw+1e
         MJ1uRoMpoZ5hORQhIdSS1VeLp6tnoMSLM8AtSsaBnLmHCgG/V+WAf6aOTDqI5Pe7ia0X
         JEL8fBj4CwFVYCIV2jte7TNEHvWyu3nfZLTRNlw1mIxUp15L3XgCJ18SQIUbYEvImIuY
         t3Pw==
X-Gm-Message-State: AB4q+uFgGNF8cwOqzthae05GqGRb/nUk0gGzD8l1CKvdPJFKTcSJUpij
	pwJMlWr+PX1kA4H7mMYzguQknlwysVAcXIEUUFvpmbhXpp1kFJgDhPkqHP8W0Opr8pMlEoFGMRe
	3udrOnM4s89LpxBkzRW7eQgrJSjFOsMBaB/TcQajh4RUl3HGsHVsRJ2KymjkPEKOIxA4RZLPNRD
	jjVDfWpjzt8lpKflxblMkyfXZQSCmBMajrl0B+Mqzs5qF68nRBnQ==
X-Gm-Gg: AZFdTZcHgOrv2vX/FeEx6FaYnIj3OuKpcAOCNOPwupywkU8+i5P1m7s1YTaAfjc6Qoe
	u0BL5j3RPZt9YOs3eTizGUTw/wigTAvwSDyqJ9g+4VZifTiwlUx/LOeKpBlnYkHxKZL9j6yRFzj
	nm3/ZaQf467WOxkgbF8A/85NB2XQTaAMKwXjeguLfIev6EYGNOJZ96NQHA7TtVYMdZUgWxznWfz
	UmqNX++x8+Y7xwS78T/ZuRTHdy0qDP/PrVXkTe5Efy3tZD/rKE/6J9DnbjxDUE+IImKKKrY4BBo
	ssyUlFSHYuPpNxBNp2q+EEiMX4r9UOLN8PsZ2rgTLnpgJDarol7jSzxGkofyOKlIQ29BjTvP4fk
	DIi8HIgqHEw3lTWSuuN9FpK3CFL2aYlNQ1HpNxvd299UnAtDlJl4x3iYDWV4ffbxpRNnI3vkBWT
	6rKiFGZ5ZTS90cS/pR1Q==
X-Received: by 2002:a05:6000:2b84:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4ec1a978542mr6059391f8f.8.1797587961753;
        Fri, 18 Dec 2026 01:59:21 -0800 (PST)
X-Received: by 2002:a05:6000:2b84:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4ec1a978542mr6059360f8f.8.1797587961318;
        Fri, 18 Dec 2026 01:59:21 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18797939f8f.33.2026.12.18.01.59.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:59:20 -0800 (PST)
Message-ID: <61c0ab52-a766-4140-8e9d-c90d17fd90a2@redhat.com>
Date: Fri, 18 Dec 2026 10:59:19 +0100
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
Subject: Re: [PATCH bpf-next v3 2/3] bpf, x86: Skip IBPB flush on CPUs without
 unprivileged cBPF
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1797585110.git.vmalik@redhat.com>
 <fe59c9dcffc75536b95f4c94a2cd1c4217ce2671.1797585110.git.vmalik@redhat.com>
 <sashiko-outbox-277228@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
In-Reply-To: <sashiko-outbox-277228@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Uyo75EzQhK3_nih2piVyo7w14vUZepORqxaT2JYsaQg_1797587962
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 10:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: pack churn and broadcast IBPB IPIs on transient
>   unprivileged cBPF loads
> --
> 
> commit 40d6c83cb01298278e9bcfd322db50e8d68b0335
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
> 
> This commit adds a per-CPU bpf_pred_dirty flag set in the JIT epilogue of
> unprivileged cBPF programs and uses on_each_cpu_cond() to restrict x86
> IBPB flushes to CPUs that have the flag set.  It also marks all possible
> CPUs dirty when a new unprivileged cBPF pack is allocated and pins xt_bpf
> bpf_mt() execution with bpf_prog_run_pin_on_cpu().
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index 2a35b34d0adcb..c9069337bb466 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> 
> [ ... ]
> 
>> @@ -1369,8 +1373,12 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  		goto out;
>>  
>>  	pos = 0;
>> -	if (unpriv_cbpf)
>> +	if (unpriv_cbpf) {
>>  		pack->unpriv_cbpf = true;
>> +		/* Any CPU could have run eBPF or a module at these addresses */
>> +		for_each_possible_cpu(cpu)
>> +			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
>> +	}
>>  
>>  found_free_area:
>>  	if (unpriv_cbpf) {
> 
> [Severity: Medium]
> Can marking every possible CPU dirty here cause pack churn and broadcast
> IBPB IPIs on non-nohz_full systems with intermittent unprivileged cBPF
> loads?
> 
> Now that commit "bpf: Put unprivileged cBPF in separate packs for
> JIT-spraying mitigation" segregates unprivileged cBPF packs, when the last
> active program exits (such as a short-lived seccomp-filtered process),
> bpf_prog_pack_free() frees the empty pack under pack_mutex.
> 
> That runs __execmem_cache_free() with ROX permission transitions and
> trapping-insn fills, and the next load allocates a new pack, marks every
> CPU dirty here, and triggers a broadcast IBPB IPI via bpf_arch_ibpb().
> Previously a resident privileged BPF program kept a shared pack pinned.
> 
> The follow-up commit "bpf: Keep one cBPF pack allocated for systems with
> nohz_full CPUs" only pins first_cbpf_pack when
> housekeeping_enabled(HK_TYPE_KERNEL_NOISE) is true, so non-nohz_full
> systems still hit this churn and broadcast IBPB on every 0->1->0 cycle.

This is a similar problem as with patch #1. I'll squash patch #3 into #1
and will make it always keep one unpriv cBPF pack allocated.

> 
> Also, the commit message claim that a new pack already runs
> flush_tlb_all() via set_memory_rox() is inaccurate on x86-64
> EXECMEM_ROX_CACHE hits, where bpf_jit_mem_is_rox() is true and
> alloc_new_pack() skips set_memory_rox().

Right, will rephrase.


