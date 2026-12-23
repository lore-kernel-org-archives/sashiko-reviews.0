Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993960;
	b=opO9UwnO+11R+pByvIfhdo8ETv+cYbmJpi455ORgtH+jh2gR8ffO1JTSGotLr1ergno6
	 Frqpw6CNQKekL7X40syAhCypwQkbtZZGeNzcBUmDNTYfnSCuTL6NULrD7NEqH+dCR9qR0
	 iZ4JPj9qxm61jZmZKTXxZiMlvHbAvVou039kRhDm51GCvyGbloFqwz2Ig2jFoe5owCtDb
	 JcOZur3yrCDgoaMkoboV2pDVnCbMysdIaP5zoBOz0ynA9FoLqaN/skxLDebtVh+S6ppFy
	 ggbF91ob7bN8fLn1NvuQzPVT+mE4Mbdj2Jav2Dohdbgak5lMj2vtJm58Rg/AvzYvNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993960;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wJK9RX4mpL+BnvUg4Ov0CGdYLovdFWnfNePxQgoD8tI=;
	b=UaRalatnuCNTma2eja42F5DGggog6Lhqv82K1Y1RHFcC3HP1951LV2jV2elLwlYY73FK
	 +MrSfRa8kQrbTdIKhKYcFxbxvz/8OU2qJGvdpJuGna36eya9FjL2Yy8lR9g5QfY8Z0ACi
	 U044tz9ORLqdPJjWw657JaxGeHwzrLjAHaeAeiWFiaV16TPJL7c+Ajz/jw9PDr6q/epZM
	 fPFL5N0OWvM1dk8CY4mYErU0AWk2N5eenAnRhQqFAmTq2xJLruqk3NAVqKpsR8Ghp/+fm
	 LllfNxYW/IAQL8h3Knca4mqJnM8bsyWF3Y+Iu6dXyhgJmz5u385cx8xeyyVNIAa2MSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uPiaVocv;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A45606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uPiaVocv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797993956; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=wJK9RX4mpL+BnvUg4Ov0CGdYLovdFWnfNePxQgoD8tI=;
	b=uPiaVocvRHhVF7QdAGoHnRoqnHvAiOzODSw70wjU/ge1YUv4vwgRnC9doHZNE6u2t8sFMis6DAL5t7z2VUG2rlCyms2mX6zrUtOC6tWpsEGQZudhrowSZU7ugEeui1JCELU436WExczTanK7D02dJ2bnNo/Lg1hzEgEq+VX+yCs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XICJOxp_1797993955;
Received: from 30.178.67.27(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XICJOxp_1797993955 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 10:45:56 +0800
Message-ID: <2eb86763-d80c-4036-ac5a-7a9dcfc04984@linux.alibaba.com>
Date: Wed, 23 Dec 2026 10:45:54 +0800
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
Subject: Re: [PATCH v3] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261222092755.3950316-1-kanie@linux.alibaba.com>
 <sashiko-outbox-284086@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-284086@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/22 17:43, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme: nvme_mpath_add_disk() calls nvme_finish_ns_ana_state()
>   while ANA pending
Well, this is a v3 regression, fixed in v4.
> --
>
> commit 06118284783713e481128fdf092ab67462f8c7eb
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This commit splits nvme_update_ns_ana_state() so nvme_mpath_add_disk() can
> store ns->ana_state under ctrl->ana_lock only when no state is set yet,
> while leaving nvme_finish_ns_ana_state() and ana_work queueing outside the
> lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..b3e3aa3c17a40 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>
>> @@ -1518,24 +1533,44 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  			.state = 0,
>>  		};
>>  		int ret;
>> +		bool assigned, pending;
>>  
>>  		mutex_lock(&ns->ctrl->ana_lock);
>> -		ns->ana_grpid = le32_to_cpu(anagrpid);
>>  		ret = nvme_parse_ana_log(ns->ctrl, &desc,
>>  					 nvme_lookup_ana_group_desc);
>> -		mutex_unlock(&ns->ctrl->ana_lock);
>>  		if (ret == -ENOENT) {
>>  			/* ANA log buffer gone: fall back to non-ANA */
>> -			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>>  			ns->ana_state = NVME_ANA_OPTIMIZED;
>> -			nvme_mpath_set_live(ns);
>> -		} else if (desc.state) {
>> -			/* found the group desc: update */
>> -			nvme_update_ns_ana_state(&desc, ns);
>> -		} else {
>> +			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +		} else if (!ns->ana_state) {
>> +			/*
>> +			 * The path is linked into the controller before we get
>> +			 * here, so an ANA log update may have assigned its state
>> +			 * already, from a log newer than anagrpid.  Keep that
>> +			 * state and the NVME_NS_ANA_PENDING flag; only the log
>> +			 * update clears it.
>> +			 */
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>> +			if (desc.state)
>> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +		}
>> +		assigned = ns->ana_state != 0;
>> +		if (ret != -ENOENT && !desc.state) {
>>  			/* group desc not found: trigger a re-read */
>>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> -			queue_work(nvme_wq, &ns->ctrl->ana_work);
>> +		}
>> +		pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +		mutex_unlock(&ns->ctrl->ana_lock);
>> +		if (ret == -ENOENT) {
>> +			nvme_mpath_set_live(ns);
>> +		} else {
>> +			if (assigned)
>> +				/* state assigned: finish setting up the path */
>> +				nvme_finish_ns_ana_state(ns);
>> +			if (pending)
>> +				/* the log update clears the pending flag */
>> +				queue_work(nvme_wq, &ns->ctrl->ana_work);
>>  		}
> [Severity: Medium]
> Should nvme_finish_ns_ana_state() be skipped when pending is true?
>
> If an ANA log update assigns ns->ana_state before nvme_mpath_add_disk() takes
> ctrl->ana_lock and the group lookup finds no descriptor, both assigned and
> pending are true.  nvme_finish_ns_ana_state() then calls nvme_mpath_set_live()
> while NVME_NS_ANA_PENDING is set and before ana_work is queued.
>
> On a zoned namespace where ns is the only live path,
> nvme_mpath_revalidate_zones() -> disk_revalidate_zones() ->
> nvme_ns_head_report_zones() calls nvme_find_path(), which skips the pending
> path and returns -EWOULDBLOCK.
>
> disk_revalidate_zones() immediately exhausts its two retries before ana_work
> runs, failing zone revalidation with -ENODEV.
>
> When pending is true, queueing ana_work alone should be enough, since
> nvme_update_ana_state() will clear NVME_NS_ANA_PENDING and call
> nvme_finish_ns_ana_state() once the new ANA log is read.
>

