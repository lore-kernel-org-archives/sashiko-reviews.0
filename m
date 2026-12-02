Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200280;
	b=A6eP9mVWNL2XC/QN9iJXA/l6QTNHaQtCdz/ZS+zmptW9k0+QyfVsWFcgGAV1Jv8XagOX
	 s6FDVxPBA93cycTIDpGRR4/e4ojEZ5BaXXmEDPYvFYUsDbK6ZhuGiNYvXAweaFrrh4V9K
	 wkdeeAwX4M4r3ER0YsZfyaonDRVSimIN4fl4aPpX/t91+J1QaEYoGimt1/+xaugFlfSNo
	 UnuWgsHl6X2EmUYm0OCA7622uH1fNzrAisZWYf6jscuPTuHIrYL5nXg7SIWdx8LVddav+
	 9UkLpcMGRbewYGlpU+bKSyjLOjOsUqxL+GvOXGp/jpH6nq1UD7J+dUADIWsmmkaEdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200280;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aqQ1sCv3Kh1f8rf/smBKrN/KcDpJfIZFaqCi9rlS/AE=;
	b=Gp23Sl0kxIa5HuJRFme5zmHIzJlZ/m3SHeuFSfwnBaWBhiP+gAQ3HeXSxI1Piw+HObka
	 XKWcb3kWdnNZKrqjq+BWHLYD2NewjOvMEeYAWKusMR2IuifHxt/8ck4ePX69hxnBp97nf
	 q8UzMZjATv0lyPX0ajFv/w1wWjivhkVhArC5MNShw/IMIYHs6C25HY68dAnJ9L6LXHkQM
	 rS1v2ChDGa9K44MS8c88agzpCPcs3GIbWeFI/VjyG1288a0+spFm9ff/9gNtVSUl5+F94
	 vQMNWNqdG3rVDA+xoghrJY0yormRU0vISXDlpe9VeoGO2gjfjC92zqbVTpjLS2WZ5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VDyA+yyv;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0030606A325
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0030606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VDyA+yyv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796200271; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aqQ1sCv3Kh1f8rf/smBKrN/KcDpJfIZFaqCi9rlS/AE=;
	b=VDyA+yyv770kIjDMBsoeacpdcl6Vbdt5RQSFiymNN5Y5rr/OQa1/Y/APf/V4gFD0SMg95DzkHV1lpG/DgVVZnDwFDljYrS/ZRnIvoyG0wKmeI+Rhy94dfNOARLUtKDrmxkq3h5KXiv3H5G88f+SqGAy+7YEFEr2XMp7COTHqIvQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=33;SR=0;TI=SMTPD_---0XG8NoWa_1796200268;
Received: from 30.246.164.13(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XG8NoWa_1796200268 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:31:09 +0800
Message-ID: <15263562-1e0a-493b-a0b9-e29323b45be5@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:31:08 +0800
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
Subject: Re: [PATCH v7 04/10] riscv: stacktrace: Add frame record metadata
To: sashiko-reviews@lists.linux.dev, palmer@dabbelt.com, pjw@kernel.org,
 aou@eecs.berkeley.edu
Cc: alex@ghiti.fr, oleg@redhat.com, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, mingo@redhat.com,
 acme@kernel.org, namhyung@kernel.org, alexander.shishkin@linux.intel.com,
 jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com,
 james.clark@linaro.org, jpoimboe@kernel.org, jikos@kernel.org,
 mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, shuah@kernel.org,
 mpdesouza@suse.com, martin@kaiser.cx, kmehltretter@gmail.com,
 oliver.yang@linux.alibaba.com, zhuo.song@linux.alibaba.com,
 jkchen@linux.alibaba.com, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, live-patching@vger.kernel.org
References: <20260914092648.51254-1-xueshuai@linux.alibaba.com>
 <20261110013750.36800-1-xueshuai@linux.alibaba.com>
 <20261110013750.36800-5-xueshuai@linux.alibaba.com>
 <sashiko-outbox-206003@kernel.org>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-206003@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/10/26 9:54 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: entry: use call instead of tail for handle_bad_stack()
> --
> 
> commit ed05329452fecde9e16a00910af1efec91f2922b
> Author: Wang Han <wanghan@linux.alibaba.com>
> 
> riscv: stacktrace: Add frame record metadata
> 
> This commit adds a metadata frame record to struct pt_regs and initializes
> it across exception, overflow, boot, and task-creation entry boundaries
> for frame-pointer stack unwinding.
> 
>> diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
>> index 61b7a77166971..4c69132d59785 100644
>> --- a/arch/riscv/kernel/entry.S
>> +++ b/arch/riscv/kernel/entry.S
> 
> [ ... ]
> 
>> @@ -354,6 +376,19 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
>>   	REG_S s3, PT_BADADDR(sp)
>>   	REG_S s4, PT_CAUSE(sp)
>>   	REG_S s5, PT_TP(sp)
>> +
>> +	/*
>> +	 * Create a metadata frame record for the overflow pt_regs. The
>> +	 * overflow path is entered from kernel context, so this is a nested
>> +	 * pt_regs boundary and the unwinder can resume from the pre-overflow
>> +	 * frame pointer saved in PT_S0.
>> +	 */
>> +	REG_S zero, (S_STACKFRAME + FRAME_RECORD_FP)(sp)
>> +	REG_S zero, (S_STACKFRAME + FRAME_RECORD_RA)(sp)
>> +	li t0, FRAME_META_TYPE_PT_REGS
>> +	REG_S t0, S_STACKFRAME_TYPE(sp)
>> +	addi s0, sp, S_STACKFRAME + STACKFRAME_RECORD_SIZE
>> +
>>   	move a0, sp
>>   	tail handle_bad_stack
>>   SYM_CODE_END(handle_kernel_stack_overflow)
> 
> [Severity: Medium]
> Should this use "call handle_bad_stack" instead of "tail handle_bad_stack"?
> 
> Because tail does not update ra, handle_bad_stack()'s prologue saves a
> frame record on the overflow stack that pairs the new s0 (pointing at the
> overflow pt_regs metadata record) with the interrupted pre-overflow ra.
> When panic() unwinds from handle_bad_stack(), the unwinder consumes
> regs->ra before reaching the pt_regs metadata record, and if that return
> address was hooked by function_graph or kretprobes, recovering it with the
> overflow-stack fp fails and aborts the stack trace before reaching the
> overflowed task stack.
> 

Yes, will use "call handle_bad_stack".

Thanks.
Shuai
