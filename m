Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199960;
	b=sxCDGt5jzQRDt+R2ksOAvsigfe1yeqyA5Kyp3Q91Bv5iEEEwaVBeRaXFqDMsE2qzm9s2
	 HIMds8TSKYSA7fAem438+79PnVnhbV88uErWbO8jTNGxqflJj4wYRM9nMStyn+x3m6K5B
	 0hGCj+IYjry3X75JvBzemRJdSKNN3jEETosUttoJts4MYbvKbAWtH8/fC4Kgj8pKGLKOu
	 K48WIZbnt0Scbg4OFpyRcazc12NptV0PqnYjfI0gUiz3Y4XLAaD2CRIsEYJT2jHGXv9W/
	 LV8i72nBCNKfjJZM3nFNVVh4JCoVW328NBeDLDyuG270N94dDIYE7LhcPK220bi/8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199960;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0i4h6kKi0lOCynpaFu1Wso96mC9Ogr9pVl0Yghy9Pxs=;
	b=mLBzDA15ouuSzRTNxIzws7RtyyUUEjW/LscVppq07odIRVP276qe7u2xZHAC6KOkJkDf
	 U3O+3SUidN3OUYHe3M10m3rShOTDmRX+e0av3hL7FK0PFjKdXW3gAW/37uiJQSkBqV/ok
	 NFyZmMJ91uSwEfydVNLy/Cw6SuS2FWhmbbPD7EkQVBLQ18ziDKnOoEpNISqxQ0iLidSNA
	 rJXXc8eiO2YA+d2yqTAsr4apPpmV2RK/uzdZ5oH89Fik6tYo/xpQEI0sIMdQ3U6dcNLcW
	 SLkGGAP/1G1B8dsddMGGunRYUMWFoFf1hnxVnpcqc4R6jWGtccuQ1ifwY/Wwjr2+sHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dLNySZQu;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E5F606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dLNySZQu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796199957; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=0i4h6kKi0lOCynpaFu1Wso96mC9Ogr9pVl0Yghy9Pxs=;
	b=dLNySZQutRA+3ArPUYI18mSJZYpJ78Lv6ZaBYBKYDWi3eseuiAw3GDqYOfPZXwbk3+QaimfO57aTPz8GbPbpuPui/shGGcfOYcP2M4Owi1H00D3q8PHt5/Tkvky79AamcZXa13Ds9eG5WO8ApN3XLr3+ouusLtZByQCDQajp0RQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=33;SR=0;TI=SMTPD_---0XG8MFsu_1796199954;
Received: from 30.246.164.13(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XG8MFsu_1796199954 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:25:55 +0800
Message-ID: <ab3b61f8-37c3-45a1-830c-48205fc0db3f@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:25:53 +0800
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
Subject: Re: [PATCH v7 01/10] riscv: stacktrace: do not report the walker's
 own frame from arch_stack_walk()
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
 <20261110013750.36800-2-xueshuai@linux.alibaba.com>
 <sashiko-outbox-206002@kernel.org>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-206002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/10/26 9:52 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: stacktrace: off-by-one frame unwind in
>    __walk_stackframe() for !FRAME_POINTER
> --
> 
> commit 0ad8b77869cf04ae7e9c217cd0f43219461f68f7
> Author: Karl Mehltretter <kmehltretter@gmail.com>
> 
> riscv: stacktrace: do not report the walker's own frame from arch_stack_walk()
> 
> This commit moves the stack walker into an always-inlined __walk_stackframe()
> helper called directly from arch_stack_walk() and reduces the skip count in
> return_address() from level + 3 to level + 2.
> 
> Link: https://lore.kernel.org/r/20261010132712.46931-1-kmehltretter@gmail.com
> 
>> diff --git a/arch/riscv/kernel/return_address.c b/arch/riscv/kernel/return_address.c
>> index c8115ec8fb304..4da1cfd249d3d 100644
>> --- a/arch/riscv/kernel/return_address.c
>> +++ b/arch/riscv/kernel/return_address.c
>> @@ -33,7 +33,7 @@ noinline void *return_address(unsigned int level)
>>   {
>>   	struct return_address_data data;
>>   
>> -	data.level = level + 3;
>> +	data.level = level + 2;
>>   	data.addr = NULL;
>>   
>>   	arch_stack_walk(save_return_addr, &data, current, NULL);
>> diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
>> index c7555447149bf..28c5744889bac 100644
>> --- a/arch/riscv/kernel/stacktrace.c
>> +++ b/arch/riscv/kernel/stacktrace.c
> 
> [ ... ]
> 
>> @@ -102,10 +111,18 @@ void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
>>   	}
>>   }
>>   
>> +void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
>> +			     bool (*fn)(void *, unsigned long), void *arg)
>> +{
>> +	__walk_stackframe(task, regs, fn, arg);
>> +}
>> +
>>   #else /* !CONFIG_FRAME_POINTER */
>>   
>> -void notrace walk_stackframe(struct task_struct *task,
>> -	struct pt_regs *regs, bool (*fn)(void *, unsigned long), void *arg)
>> +static __always_inline void __walk_stackframe(struct task_struct *task,
>> +					      struct pt_regs *regs,
>> +					      bool (*fn)(void *, unsigned long),
>> +					      void *arg)
>>   {
>>   	unsigned long sp, pc;
>>   	unsigned long *ksp;
> 
> [Severity: Medium]
> Does the !CONFIG_FRAME_POINTER version of __walk_stackframe() still report
> walk_stackframe as its first entry before scanning the stack?
> 
> arch/riscv/kernel/stacktrace.c:__walk_stackframe() {
>      ...
> 	} else if (task == NULL || task == current) {
> 		sp = current_stack_pointer;
> 		pc = (unsigned long)walk_stackframe;
> 	} else {
>      ...
> 	while (!kstack_end(ksp)) {
> 		if (__kernel_text_address(pc) && unlikely(!fn(arg, pc)))
> 			break;
> 		pc = READ_ONCE_NOCHECK(*ksp++);
> 	}
> }
> 
> Unlike the CONFIG_FRAME_POINTER version, which initializes level = -1 so the
> initial walk_stackframe placeholder is skipped, the !CONFIG_FRAME_POINTER
> loop passes pc = (unsigned long)walk_stackframe directly to fn() on the first
> iteration before reading arch_stack_walk()'s saved return address from *ksp++.
> As a result, when CONFIG_FRAME_POINTER is disabled, stack_trace_save() still
> starts one frame too early, and reducing data.level from level + 3 to
> level + 2 in return_address() causes return_address(),
> ftrace_return_address(), and CALLER_ADDRx to stop one caller too early.
> 

Yes, you are right.

Will fix it in next version.
Thanks.
Shuai

