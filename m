Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560975;
	b=yLmpel/35kFvvZ/ey7XEyx7r6kfmGeEwtIdPsyJksV92d3YDPHJaqwNZzqlbyshWPA0R
	 GP9u5XUPqlcxzHiccaE7RBtEyRmK2NWDqNObxSG+M8IULTlDef9WL8AUHK7nxjmlndSo5
	 8UYUu/+yzHeOu3MKgg0gpr3KNbB2g/ZEEGEbpAA+ZKGfpsRv+z2mBbID1g4Qw+WXcSdLY
	 pcYfcaFsAPiXzNLFkHQAaqwGEIya+CbuIn2uCq/4AIwAWsuNngc5KPji9I+HKe/HTd0lg
	 ASSMgL3ekaMzRqgE+39Yc7UHhnFPupQruM5xT3qJn1UxPmnMsXQ8LJn2d+gQu4jmEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560975;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AkFgicONU0rg4BWPNC/moKfrcU9Qk+hcWyTr5G9vZBw=;
	b=lqokcp0K3BVyr0YOP+3Z9BGu0KsKWZZtjQp4qV0d4KSQB1D+0EzFUEJqghvveMasco6J
	 MmoCzBbPFj4U49kdlNIHeWQwe2aV/PeUJMueDcLVuXAM5PeCckmMoXBwmqEa9wrYfl7zz
	 GNSO1+O/xRk03+VO3qC0dbzVyxmDwQ+8pl5bXpiyHbTA8vQzP76n64ii14D1t+h5ETUAe
	 pv+37eXmRGx8MoZE+Thd9jC7d0qJlIIYzoxkqIt6c1roJdjyob68Je0WbJ5NWlf49289z
	 fTFr7zwtrEcf124ajRDGCJNT/pniW2WDjHC8iPV0eQVF+kMEyeNfeIR6p7JXSsRNY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MZoeEqjh;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D6A606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MZoeEqjh
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797560966; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=AkFgicONU0rg4BWPNC/moKfrcU9Qk+hcWyTr5G9vZBw=;
	b=MZoeEqjhcSai8tSd7rE+KIogssStRlDWntP4t64ILqpAQDSbV8QdErrVm4Y3FESlYSMbWgQHVdV+MMyCFyQXuXG/TnPaxBtTRsm/xGl3EdOrEz0Be/V2T7oevmkjcfWPmjrkRv4Y25crdub/V011kNn+RO5sk7QFOL8UNNhrD/8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHd2pPM_1797560962;
Received: from 30.178.69.18(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHd2pPM_1797560962 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:29:23 +0800
Message-ID: <d5de89d8-a5b6-48e0-bb38-8b825f1a82dc@linux.alibaba.com>
Date: Fri, 18 Dec 2026 10:29:21 +0800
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
Subject: Re: [PATCH v4 2/5] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-3-kanie@linux.alibaba.com>
 <sashiko-outbox-274945@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-274945@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/17 17:57, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] nvme: commit message example shows impossible flags=0x15
> - [Low] nvme: stale cmd_setup across retries skews failover trace
Alright, fixed in v5.
> --
>
> commit 02950b11694e622e38e3f57db5bc363d485cc6ce
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This commit adds the nvme_failover tracepoint to nvme_failover_req() and
> tracks whether a request carries a prepared command via a cmd_setup flag
> in struct nvme_request.
>
>> Example output:
>>
>>   nvme_failover: nvme0: disk=nvme0c0n1, qid=7, cmdid=4161, nsid=2,
>>     cmd=nvme_cmd_write, retries=0, flags=0x15, status=0x371
> [Severity: Low]
> Can the example output actually produce flags=0x15?  struct nvme_request
> only defines four bits in flags (NVME_REQ_CANCELLED through
> NVME_MPATH_CNT_ACTIVE, max 0x0f), and cmd_setup is stored in a separate
> bool field.
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index b30b82981804a..7a18db91875f9 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
> [ ... ]
>
>> @@ -1155,6 +1157,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
>>  	}
>>  
>>  	cmd->common.command_id = nvme_cid(req);
>> +	if (!ret)
>> +		nvme_req(req)->cmd_setup = true;
>>  	trace_nvme_setup_cmd(req, cmd);
>>  	return ret;
>>  }
> [Severity: Low]
> Can a stale cmd_setup = true survive across retries and skew the
> nvme_failover trace?
>
> On a requeued request, blk-mq keeps RQF_DONTPREP, so nvme_setup_cmd()
> skips nvme_clear_nvme_request() and cmd_setup stays true.  If
> nvme_setup_write_zeroes() zeroes the command buffer and
> nvme_setup_discard() fails, a later failover logs cmd=nvme_cmd_flush.
>
> Similarly, nvme_retry_req() requeues a request with cmd_setup still true
> after genctr was incremented, so failing over before nvme_setup_cmd()
> runs again logs the previous attempt's command_id.
>
> Setting nvme_req(req)->cmd_setup = !ret here and clearing cmd_setup in
> nvme_retry_req() would avoid both cases.
>

