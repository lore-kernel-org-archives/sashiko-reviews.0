Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783158;
	b=T7dLsAfRXgGbelRYWC06aKxeqIRxFIfdERCQMtvJutMp31/3iXm16gMLzAsuDNOolvIB
	 Ayf4AvONARqfFI8OB2UGA27QHtEzVVYi0TGVI1JY6RBSmr5mquy4thqCWLDULL2XsOcWu
	 030d/lUl42mlW2RXY5sRRLoHorFpVuz0cSm1cfeD7pMRT980dNQpZhhjXS7uCJKAyxTpY
	 /xJ8O0StlIQ9CEfcz9rdlfbk3DMBDNtGj2jpWsoEqCb/rMp5gYHRIbGtHjJBya3PX3khV
	 /k3QryjovwlBPHCJ86OYsgvz5IKpiRutXiuH6sbafhxF2iB22At5ZbaLUg0rcNESSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783158;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8PlNU2fjAyowpkbevTK0UzxKKFY2A0nbeL2X7+uQ+lo=;
	b=n86+AG1Jzq9Bapkn57J/Gr/eI1ncZy8+D2dc0hOp3buL706Q9uxvCERuCaCQeMm7G5z6
	 951tukn+BKdjB4o2zgQrMSu5FnwZp06fRYO9gOMt4h5tb3YBQWBUQEOW5rHyY7r4LbDbj
	 RgGts/s6+pboj6xzNoUtN+WOZddJc/n8KrOnx9EweWcorhos4z1q8IgsYLdNqLgLOZLD+
	 IX2/2h1X1KgfSxeUIna955PdZW6Y/ZqaTHtOWqB5gWZSSBQFlb0RurzRdatEa0MdF3juT
	 x5LhPuCDKg7ev9EHsJLLlL6na8pVJp4/XxEGvWOW6Quvuxam5AAddr/poQSiGkAEeZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ay1GmYvg;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731FC606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 02:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ay1GmYvg
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783155; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=8PlNU2fjAyowpkbevTK0UzxKKFY2A0nbeL2X7+uQ+lo=;
	b=ay1GmYvgVr72mlHpUxQYJeBzBSXv4KQjeFXi7KbooOvkn3n7ffEq+ERb1UVJZUaln+RuCC37EcDLbGFlAv+nkozi+E4y9MuVW5d63ZdNXeXBOFZCHTuebfkMGifUsON5okqFlFME79qVH+ktAJkPbut2v8fSamV7oYFjLW9WJTk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGpytcY_1796783153;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGpytcY_1796783153 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:25:54 +0800
Message-ID: <274ef82c-3abd-4329-a110-fa16c1c8ce7f@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:25:52 +0800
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
Subject: Re: [PATCH 1/3] nvme: add a tracepoint for controller state changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-2-kanie@linux.alibaba.com>
 <sashiko-outbox-256563@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256563@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/8 21:02, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ctrl_state in
>   tracepoint
> - [Medium] nvme: trace_nvme_ctrl_state() outside ctrl->lock allows
>   out-of-order traces
> - [Low] nvme: duplicated ctrl_state_name() table in nvme_ctrl_state
>   TP_printk()
Changed in v2, thanks.

Best Regards,
Guixin Liu
> --
>
> commit dac1b2d090ea15abea1c865815e00f15cd907e22
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for controller state changes
>
> This commit adds the nvme_ctrl_state tracepoint and emits it from
> nvme_change_ctrl_state() on every successful controller state transition.
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index 436e87ba41d6c..b0b2b87b4e2c9 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
>> @@ -660,6 +660,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>>  	if (!changed)
>>  		return false;
>>  
>> +	trace_nvme_ctrl_state(ctrl, old_state, new_state);
> [Severity: Medium]
> Can calling trace_nvme_ctrl_state() after releasing ctrl->lock record
> controller state transitions out of order?
>
> nvme_change_ctrl_state() updates ctrl->state and calls
> wake_up_all(&ctrl->state_wq) before dropping ctrl->lock.  A woken waiter
> such as nvme_wait_reset() on another CPU can acquire ctrl->lock, perform
> the next transition, and trace it before the first CPU emits its event:
>
> CPU0                               CPU1
> nvme_change_ctrl_state(..., LIVE)
>   WRITE_ONCE(ctrl->state, LIVE)
>   wake_up_all(&ctrl->state_wq)
>   spin_unlock_irqrestore(...)
>                                    nvme_wait_reset()
>                                      nvme_change_ctrl_state(..., RESETTING)
>                                        trace_nvme_ctrl_state()
>   trace_nvme_ctrl_state()  <-- recorded after LIVE -> RESETTING
>
> Moving trace_nvme_ctrl_state() into the if (changed) block before
> wake_up_all(&ctrl->state_wq) while ctrl->lock is held would keep the
> trace records in transition order.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index 4fb5922ffdac5..3679140392c07 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -138,6 +138,45 @@ TRACE_EVENT(nvme_async_event,
>>  
>>  #undef aer_name
>>  
>> +#define ctrl_state_name(state) { state, #state }
>> +
>> +TRACE_EVENT(nvme_ctrl_state,
>> +	TP_PROTO(struct nvme_ctrl *ctrl, enum nvme_ctrl_state old_state,
>> +		 enum nvme_ctrl_state new_state),
>> +	TP_ARGS(ctrl, old_state, new_state),
>> +	TP_STRUCT__entry(
>> +		__field(int, ctrl_id)
>> +		__field(enum nvme_ctrl_state, old_state)
>> +		__field(enum nvme_ctrl_state, new_state)
>> +	),
>> +	TP_fast_assign(
>> +		__entry->ctrl_id = ctrl->instance;
>> +		__entry->old_state = old_state;
>> +		__entry->new_state = new_state;
>> +	),
>> +	TP_printk("nvme%d: %s -> %s",
>> +		__entry->ctrl_id,
>> +		__print_symbolic(__entry->old_state,
>> +				 ctrl_state_name(NVME_CTRL_NEW),
>> +				 ctrl_state_name(NVME_CTRL_LIVE),
>> +				 ctrl_state_name(NVME_CTRL_RESETTING),
>> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
>> +				 ctrl_state_name(NVME_CTRL_DEAD)),
> [Severity: Medium]
> Does nvme_ctrl_state need TRACE_DEFINE_ENUM() declarations for the enum
> nvme_ctrl_state values?
>
> Because NVME_CTRL_NEW through NVME_CTRL_DEAD are C enum constants rather
> than preprocessor macros, TP_printk() stringifies their names verbatim
> into the tracefs format file.  Without TRACE_DEFINE_ENUM(), userspace
> parsers such as trace-cmd and perf cannot resolve those names and fail to
> decode old_state and new_state.
>
>> +		__print_symbolic(__entry->new_state,
>> +				 ctrl_state_name(NVME_CTRL_NEW),
>> +				 ctrl_state_name(NVME_CTRL_LIVE),
>> +				 ctrl_state_name(NVME_CTRL_RESETTING),
>> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
>> +				 ctrl_state_name(NVME_CTRL_DEAD))
> [Severity: Low]
> This repeats the same seven-entry ctrl_state_name() table for both
> old_state and new_state.  Factoring the state list into a single macro
> (which can also drive the TRACE_DEFINE_ENUM() declarations) would avoid
> duplicating it and keep both tables in sync if new states are added.
>

