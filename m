Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190320;
	b=bzZFVxoNbqDAWxhDrUb/aMDrXkgr2cIWjdDxsY10kCN7AOXwpXsFHXeeIDrNYSlzFsMa
	 Gr4ToawKEEEVqWINKnUufLXHKd7rLSyCLTng+YGmajJjUdpKD3MAZzYkPUXwpVnqpba+m
	 OCWlBptYXnREGpiZ2oGYpjRFhJdxz+iyLTfFLeVJQQGXZ8fY76dQ4Jrjs1oDSUEs24NEJ
	 Ugq6Lc/xic6Obma/WWNKTa8WSluTw/cHEQ3e2//i5srDZG2hQU2smFmXvJMT7ruF2lHMC
	 5yg31RFUyTDncHg80MC5evPbjxAEuHUyMEWflBjei4vF39zYUSdPTU5F30CHR6xvQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190320;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hN2OluNVj5vASK7hGZCaSnV9TSKQnDhFd0/tPA0KAPw=;
	b=nANSncVORkqDfLaWGg+bfn1H5OcWpU1QVzqtRst5L79s+iKlDkrxGTbQ/lXKlsVbohi0
	 UqgDTkUgcPa7rVdZTWBBpqAIgY9YkCaycUPNwuASdFgaU7tEC9wz9xGQNeUIZUgfAL/wF
	 E6pRyJdiG7mDHPrgahUD4rLvMm1CwnSKSXaXN1BugGamPQVtcwS7ZqmEiPojHPaCY6acV
	 nvjnLh7iWGJBgH3H5ZoVDM7OXDRYACGyzH5HrdlPcD0K36YAU8cBQ5aRoqd+Q5yQZMmwr
	 WiCPVBjnE4nQhDxB/+hMjcfObgsWncq8lfTPFd5AK6vEKC1kpwkq4207EO6NDaDYCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RvZKy1T+;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF286606A339
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 05:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF286606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RvZKy1T+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796190316; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=hN2OluNVj5vASK7hGZCaSnV9TSKQnDhFd0/tPA0KAPw=;
	b=RvZKy1T+VN0V2Z4On+3tiCOvRSYcrFWTBOVqY+QvhjIoH/ohcO+2olEmiGLXLLyp4Aav5NmZVvh1eLYMOUwTSj/003fL6ZL6hW/3LWVt6l9bRQe6cam0xYh45lTzlx5yCdtPpDoMV2jRBiAp0tRCfVCt15vlVznq77uPEbbqW2Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XG6zg.K_1796190315;
Received: from 30.178.67.223(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG6zg.K_1796190315 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 13:45:15 +0800
Message-ID: <a8369117-975b-496a-834a-5a6e919ebce6@linux.alibaba.com>
Date: Wed, 2 Dec 2026 13:45:14 +0800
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
Subject: Re: [PATCH 3/4] nvmet: snapshot the passthru command before
 completing the request
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
 <20261202034707.3844378-4-kanie@linux.alibaba.com>
 <sashiko-outbox-244819@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-244819@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/2 11:59, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvmet: premature nvmet_req_complete() in
>   nvmet_passthru_execute_cmd_work()
> --
>
> commit 188f07fd6a69f723caceb270fb65872dac163f43
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvmet: snapshot the passthru command before completing the request
>
> This commit copies req->cmd onto the stack before nvmet_req_complete() in
> nvmet_passthru_execute_cmd_work() so nvme_passthru_end() does not read
> req->cmd after the target request may have been freed.
>
>> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
>> index 32ae4b6b59bf0..791540bc8fce0 100644
>> --- a/drivers/nvme/target/passthru.c
>> +++ b/drivers/nvme/target/passthru.c
>> @@ -226,6 +226,7 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
>>  	struct request *rq = req->p.rq;
>>  	struct nvme_ctrl *ctrl = nvme_req(rq)->ctrl;
>>  	struct nvme_ns *ns = rq->q->queuedata;
>> +	struct nvme_command cmd;
>>  	u32 effects;
>>  	int status;
>>  
>> @@ -247,12 +248,19 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
>>  	} else if (status < 0)
>>  		status = NVME_SC_INTERNAL;
>>  
>> +	/*
>> +	 * nvmet_req_complete() may free req synchronously (e.g. the loop
>> +	 * transport), so snapshot the command for nvme_passthru_end(),
>> +	 * which must run after completion to avoid deadlocking against a
>> +	 * concurrent reset.
>> +	 */
>> +	cmd = *req->cmd;
>>  	req->cqe->result = nvme_req(rq)->result;
>>  	nvmet_req_complete(req, status);
>>  	blk_mq_free_request(rq);
>>  
>>  	if (effects)
>> -		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
>> +		nvme_passthru_end(ctrl, ns, effects, &cmd, status);
>>  }
> [Severity: Medium]
> Should nvmet_req_complete(req, status) be moved after
> nvme_passthru_end() instead of copying req->cmd?
>
> Commit bc8fb906b0ff ("nvme: handle effects after freeing the request")
> required nvme_passthru_end() to run after blk_mq_free_request(rq) so the
> host request rq transitions to MQ_RQ_IDLE before flush_work(&ctrl->scan_work)
> waits on a quiesced admin queue during a reset of ctrl.  It did not require
> nvmet_req_complete() to run before nvme_passthru_end().
>
> Calling nvmet_req_complete() early drops passthru->ref via
> __nvmet_req_complete() -> nvmet_put_passthru_ref() while ctrl is still in
> use, and signals completion to the initiator while ctrl is still frozen or
> before ctrl->scan_work has finished updating namespaces:
>
> CPU0 (nvmet_wq)                   CPU1
> nvmet_passthru_execute_cmd_work()
>   nvmet_req_complete(req, status)
>     ...
>       nvmet_put_passthru_ref()
>                                   __nvmet_passthru_ctrl_disable()
>                                     wait_for_completion(&passthru->disable_done)
>                                     ...
>                                     nvme_put_ctrl(passthru->ctrl)
>   blk_mq_free_request(rq)
>                                   /* host ctrl removal frees ctrl */
>   nvme_passthru_end(ctrl, ...)    <-- use-after-free on ctrl
>
> Moving nvmet_req_complete(req, status) after blk_mq_free_request(rq) and
> nvme_passthru_end() avoids the reset deadlock on rq, keeps req->cmd and
> passthru->ref alive across nvme_passthru_end(), and completes the target
> request only after command effects have been applied.
This is better than mine, changed in v2.
>

