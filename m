Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783188;
	b=USxXRjdOhPdlL2Ge7RnuvH2/ERjQXiRtheatv40ijLwL/hHhhYbrL+fMxVBrP9gEA++p
	 wcuAENnLy1IEa8Z+gq8HcYXoaok5Dn3E8cT7FDoIxASDIclt63U7g0rXk45xpyecnajrE
	 XdkLqmC/W1KeGcQpVnh+ICEwumt3fiLBPGyK50wxKDjkOVnYC0thmq35w+NlMasJL90rm
	 sZ5nzuO6NVrOMEqXQS6Aleg+yX0B3JOPexZyiO20Dk6dBsz/LLe/Eptt5hFid29AW5a1R
	 3A9har9siQG9zNpPt1QsjNqcnrwlCdER/n9Q4ugIO6OsycnFOZwB25a3DtMnRFkf+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783188;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jFWJO7mr/TqDKDfe5dfzWndxGnQyFIWsmKAbbV+PN9Y=;
	b=jNp7D4IKVI/2kc3/FeHEjwczJmYY3Q1nhbnE2ucUoqLkWB5PsONJ0RHdBvfKbBWmossQ
	 n/VK+SfCb8QuKsDBj4vSATBkHrxt9FN5pANlH8PUyqI2UysGHF4OmdytkfSmz2qztzrAY
	 w13rZzR2CnFEcrT2utXW9ht1P/6MbuLb400LhkNf3yCh3IhizZB15vzYfJUNFU2qih2Pp
	 Mih7Wz1ZEJfdTKQ98PAKj4twdnP7bzDh+aXWVX4va3uw4uiZV5UasWW7wytr/HxhpN9tT
	 paV5PU0uuHzLw212M5zUlXSmF1FLzHrIRyXP61awJkEEvlpkIUm7hXhvghoDtURouXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aRmAfztL;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6F8606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 02:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aRmAfztL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783185; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=jFWJO7mr/TqDKDfe5dfzWndxGnQyFIWsmKAbbV+PN9Y=;
	b=aRmAfztLncOEPp0dxqxDDsOzp0VSF1jU8X1vaQaN6evoSMdlhXtMa92jeqm3+3hV+ikp47/7s0gI1sjtBsr4QKzDhxR8L5KDme/6RhAhPEyasLpdKCym8/PvNz+z+NjQ69tkRCG/gnb+wY+gBgUlvfGCUMkgU3yWoieZGufU3kM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGq6JvB_1796783183;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGq6JvB_1796783183 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:26:24 +0800
Message-ID: <561602d0-e738-4e36-acad-4555714be1d4@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:26:23 +0800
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
Subject: Re: [PATCH 3/3] nvme: add a tracepoint for ANA state changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-4-kanie@linux.alibaba.com>
 <sashiko-outbox-256565@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256565@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/8 21:03, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme: build failure in nvme_ana_state tracepoint when
>   CONFIG_NVME_MULTIPATH=n
That right.
> - [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ana_state in
>   trace.h
Fixed in v2.

Best Regards,

Guixin Liu
> --
>
> commit 84c22af268673254424140f9421c3f02f196f2bb
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for ANA state changes
>
> This commit adds a nvme_ana_state tracepoint and emits it from
> nvme_update_ns_ana_state() whenever a namespace path changes its ANA state.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index e4f2620808a8f..bd3d2bd2b799d 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -211,6 +211,47 @@ TRACE_EVENT(nvme_failover,
>>  		__entry->retries, __entry->flags, __entry->status)
>>  );
>>  
>> +#define ana_state_name(state) { state, #state }
>> +
>> +TRACE_EVENT(nvme_ana_state,
>> +	TP_PROTO(struct nvme_ns *ns, enum nvme_ana_state old_state,
>> +		 enum nvme_ana_state new_state),
>> +	TP_ARGS(ns, old_state, new_state),
>> +	TP_STRUCT__entry(
>> +		__array(char, disk, DISK_NAME_LEN)
>> +		__field(int, ctrl_id)
>> +		__field(u32, nsid)
>> +		__field(u32, grpid)
>> +		__field(enum nvme_ana_state, old_state)
>> +		__field(enum nvme_ana_state, new_state)
>> +	),
>> +	TP_fast_assign(
>> +		__entry->ctrl_id = ns->ctrl->instance;
>> +		__entry->nsid = ns->head->ns_id;
>> +		__entry->grpid = ns->ana_grpid;
> [Severity: High]
> Does this break the build when CONFIG_NVME_MULTIPATH is disabled?
>
> struct nvme_ns only defines ana_grpid under CONFIG_NVME_MULTIPATH, while
> drivers/nvme/host/core.c defines CREATE_TRACE_POINTS and includes trace.h
> unconditionally.  With CONFIG_TRACEPOINTS=y and CONFIG_NVME_MULTIPATH=n,
> expanding TP_fast_assign fails to compile.
>
> Guarding this tracepoint with CONFIG_NVME_MULTIPATH would fix the build
> and avoid registering an unused event.
>
> [ ... ]
>
>> +	TP_printk("nvme%d: %snsid=%u, grpid=%u, %s -> %s",
>> +		__entry->ctrl_id, __print_disk_name(__entry->disk),
>> +		__entry->nsid, __entry->grpid,
>> +		__print_symbolic(__entry->old_state,
>> +				 ana_state_name(NVME_ANA_OPTIMIZED),
>> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
>> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
>> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
>> +				 ana_state_name(NVME_ANA_CHANGE)),
>> +		__print_symbolic(__entry->new_state,
>> +				 ana_state_name(NVME_ANA_OPTIMIZED),
>> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
>> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
>> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
>> +				 ana_state_name(NVME_ANA_CHANGE)))
>> +);
> [Severity: Medium]
> Should the enum nvme_ana_state values be registered with
> TRACE_DEFINE_ENUM()?
>
> Because NVME_ANA_* are C enumerators rather than preprocessor macros, the
> event format file keeps the raw enum names instead of their numeric values.
> Userspace tools such as perf and trace-cmd then cannot decode old_state and
> new_state into symbolic names.
>

