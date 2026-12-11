Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994402;
	b=2ULCU0mwaY40u92jbA4Po6p00lQwHETxhExcGzQ8GiO6n5/SJJxWX0EU1bSZx810qugK
	 AXRxyfpfhuBCosWgLzGbpiCfeOYR2wRXhkQ5fsMliFO06EWjtBl60Ct4D4A2rNOqpmdhA
	 cRUGRYSoIkrgBCsKzxT0RE6gU15PxtBJXUNPrvP0CcGhQH753XfYsLgdPsO7eC4nRtwnF
	 dzB2sey8rPJfRrnyT5sVn4cV5zRXVy5nhSkNOFhJstp9qX/VUhV3Xg04zHev+K1EpHVIq
	 HtxQ0z54ZOp52fZWuMrywkXr9Sz8vQZuNulOJb4gXnlOdzacrOa07GRqP46TR8AhliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
	b=xR4XsZEg4uI2LtZNM9ax3oW2shOgEK5nGT5eiOOUOFk17mikwwds6+wTGeqglxfTQsp8
	 NjtAfGbdmVe1J5uw4IrPrGJKEpYwoiRjln8lV0RybqQnPtid29mxpZK0tV0MeH9VSkodd
	 iTJ0BtymAJoaCF+Pr5NyMQ2benFq9+mbrZRHQP26l3Cz128GupibXd7bKFWmagrahVI+H
	 6FicGley13gBTUXTZVj6IMogLGjYjxOBXSI/qlTpiwkZDXAJR0+NBz9+5iTYawuv9eLwZ
	 vUtyqBfwmwWj0owKEJD8lZDMF0PB+7sRzDHMPBIJHs1mtIq7FVwP1WrJwOTXe95AYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MfbC6fLf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C1A606A33E
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C1A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MfbC6fLf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so471203f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796994401; x=1797599201; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
        b=MfbC6fLfz5lJBBgz8+wshaBaM0vvkZuO7+q7DyN++pk+LaPMo0ln/T9uVEudB5M4cR
         XcDLc+rUAsXl4WBj1t8TMuDxE7+AvwKdiNccEJ7PgkywfzooP5J2D3d6derpnvn+VWmi
         9+YddeJKJF4DqAntFgSAEC6w1XVJnshI7XK4OMf6sHmAGqnNZ8rJAetsCqdb/DYSmGHu
         KUoKVkUWSKXwKd+wuICmrGGbtuhgXUie9GRsflUGsiZ5bkGbwZyK/hvLBbuMkEmm1VS1
         QQOqoyGL8jUMgyeDUCr8y2+uyJq67Tmw+hS4EseoVXXy87ykw/867drEOjrsms+yixJ7
         M1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
        b=SehZwRwjm1kZP0NUaMkmpekSZHIgMhvJkPJTAX9lIcIYJlZ5ecaBwT2hP5sPzPAZFr
         ShRVU0uQoDO+klS3j2CSLKJkzUcFX+q/yeGcKVeEiI2dwNb1k0JjhE8WX8FYn6wilnZM
         zMaP/czVaBEQ5AUERoIKee+hl3T1Jmh+91uW2dGfuJRX4v6yWI8qyWJeO5f0TKA1COk3
         hJwK7L4oi6cIK+jNNY2hSggIqUa+LvovuEuQezXBnRcWBgTfmHeO4XQzD5OM1DfUYFym
         APgxDntGyeNdjmU+ium4czjj9RQor7T6Q1SQzOSKn+kc/I0QaWq9MUiZMcgxTOWhuRo2
         mOiA==
X-Gm-Message-State: AB4q+uEO0w58A/WZIxxB0e0/I04Xmb7KN9IWTxfhQQPRG7B17okCcQfg
	oUYTmm2vpEXdy+Xe6Rtu6rrVQirxBw7rjGNTmwQl6/ef2mqHVq8Ndavz8HY8gkMYD5u6WQmjGwC
	kBnOko9w=
X-Gm-Gg: AZFdTZdIAyo7hGLGWQn2QiIp3uEbraC+Fc6sWmZpZtVQFioiFDrWIWsuDO5e2m5Fi2P
	N/fNnjgplW0BaK/p+xuLece8HbYm8Y175FqgjPSo+BLJjCQY7E73/H8Kqg3g4Vrn8wsYkYoAFbS
	AR+CxBzv9XUkFUi8PQG6I2C7QrVgJ2Oa/9QiQhoHcGyc9tRd3iQLwvllcAFNt2yjLw2qKe7m8DN
	2xDVTyJnS41Ob5R+QjUdh0PyE53PBw7zQCrbD0ZaGMqJsK0jFsaGYZZlum9kpn7i3/VHdgYnV8h
	nJOhgHkcOf/D9vnbENbAMUM5VtFko12vEqHDFr60hLaLoAB9SX26CwqSgpgMyjWHhWbRGdJg2AB
	t0AneM+cra+YNEWPLLEGyzIneWu3FqlBevOFvRZE5ciD2O3+gISnsiASN90URS0eHzBxwXq5xgx
	1227lJA+WU3BFNWVuVVvT2o3AvVmt+RMN8rt4L3PcKQS96KszY4A1/kgt8TM/vg/JpDfjt2t1gX
	hI9BCTU094Fqx2tbeFcvO43H37bBA2G+tqAt+f3NjB6cPgFxIUGPUfULB6U32igIDKlPW3UcttN
	di8y7H3nT4gV1Mz5FEhEejokT2H7xkJBx4TdJBy7VdJJP9Xqp8RJcJJzxz4=
X-Received: by 2002:adf:e199:0:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4e33a14038amr4267856f8f.7.1796994400814;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3422538c2sm5146318f8f.32.2026.12.11.05.06.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Message-ID: <d111dfe3-6351-4b9f-8608-8ffd8e5fc222@blackwall.org>
Date: Fri, 11 Dec 2026 15:06:39 +0200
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
Subject: Re: [PATCH bpf-next 05/15] bpf: generate direct-call images for mprog
 chains
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-6-razor@blackwall.org>
 <sashiko-outbox-263453@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263453@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: bpf_mprog_compile() leaves constant blinding enabled on
>    kernel images
> - [Low] bpf: bpf_mprog_image_free() removes ksym before execution RCU
>    grace period
> --
> 
> commit b658bb54302b57d435d0b803392b281cd6268235
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> bpf: generate direct-call images for mprog chains
> 
> This commit adds bpf_mprog_compile() and bpf_mprog_image_free() to build
> and tear down JITed direct-call wrapper images for mprog chains.
> 
>> diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
>> index 1394168062e85..b756931a00c8e 100644
>> --- a/kernel/bpf/mprog.c
>> +++ b/kernel/bpf/mprog.c
> 
> [ ... ]
> 
>> +struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
>> +				   const struct bpf_mprog_jit_opts *opts)
>> +{
> 
> [ ... ]
> 
>> +	len = count * per_prog + 3;
>> +	image = bpf_prog_alloc_no_stats(bpf_prog_size(len), 0);
>> +	if (!image)
>> +		return NULL;
>> +
>> +	atomic64_set(&image->aux->refcnt, 1);
>> +	image->type = progs[0]->type;
>> +	image->jit_required = true;
>> +	insn = image->insnsi;
>> +	*insn++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
>> +	for (i = 0; i < count; i++) {
>> +		*insn++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
>> +		*insn++ = BPF_EMIT_CALL(progs[i]->bpf_func);
>> +		*insn = BPF_JMP32_IMM(BPF_JNE, BPF_REG_0, opts->next,
>> +				      len - 2 - (insn - image->insnsi));
>> +		insn++;
>> +		if (opts->on_next)
>> +			*insn++ = BPF_EMIT_CALL(opts->on_next);
>> +	}
>> +	*insn++ = BPF_MOV32_IMM(BPF_REG_0, opts->end);
>> +	*insn++ = BPF_EXIT_INSN();
>> +	image->len = len;
>> +
>> +	image = bpf_prog_select_runtime(image, &err);
> 
> [Severity: Medium]
> Should image->blinding_requested be cleared before calling
> bpf_prog_select_runtime()?
> 
> bpf_prog_alloc_no_stats() sets blinding_requested via
> bpf_jit_blinding_enabled(), which returns true when
> net.core.bpf_jit_harden is 2 (or 1 without CAP_BPF).
> 
> Although the image has no user-controlled immediates, constant blinding
> expands every BPF_JMP32_IMM verdict check into a 3-instruction AX
> load/XOR/compare sequence on the hot path.  Its extra allocations can
> also fail and silently demote the chain to the indirect-call loop.
> 
> [ ... ]
> 

This is intentional: the image follows bpf_jit_harden like any jited
program. Calls are not blinded so the cost is two ALU instructions
per member and only with hardening on. If blinding fails to allocate,
the wrapper runs the C loop. Since the image has no user controlled
immediates, I can skip blinding for it if preferred.

>> +void bpf_mprog_image_free(struct bpf_prog *image)
>> +{
>> +	bpf_ksym_del(&image->aux->ksym);
>> +	perf_event_ksymbol(PERF_RECORD_KSYMBOL_TYPE_BPF,
>> +			   (unsigned long)image->bpf_func, image->jited_len,
>> +			   true, image->aux->ksym.name);
>> +	call_rcu(&image->aux->rcu, bpf_mprog_image_free_rcu);
>> +}
> 
> [Severity: Low]
> Does bpf_mprog_image_free() remove image->aux->ksym and emit the perf
> unregister event before in-flight RCU readers finish executing the
> image?
> 
> If a caller unpublishes the image and calls bpf_mprog_image_free()
> without an earlier synchronize_rcu() (as expected for future TCX and
> netkit users; XDP currently calls synchronize_net() first), CPUs can
> still execute image->bpf_func after bpf_ksym_del().
> 
> Once aux->ksym is gone from bpf_tree, x86-64 ORC unwinding fails in
> orc_bpf_find() -> bpf_has_frame_pointer(), marking unwinds unreliable
> for livepatch and perf.
> 
> Calling bpf_ksym_del() early also does not skip the grace period in
> bpf_prog_free_deferred(), since list_del_rcu() leaves
> !list_empty(&aux->ksym.lnode) true.
> 
> Deferring the perf_event_ksymbol() unregister into
> bpf_mprog_image_free_rcu() and letting bpf_prog_free_deferred() delete
> aux->ksym keeps the symbol valid until execution ends.
> 

Callers unpublish the image and wait for its readers before calling
bpf_mprog_image_free. XDP does this with synchronize_net in
xdp_mprog_publish and tcx/netkit already do with tcx_entry_sync.
I'll make the requirement explicit in the changelog in the next version.

Cheers,
  Nik


