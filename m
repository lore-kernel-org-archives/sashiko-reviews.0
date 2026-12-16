Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400533;
	b=Pfh2QNgNrsl8VulJYTdxJRc7oXcqcG3tuvHMZNzE7XgdFPxcAzio8r0cFoTVkMgQxQ3C
	 NJO3Azy7a0HxFwZeRdsprdff9/IKKe0qOBWWpUZjiCU6qIyx6z9CyDUa+fYy+XwDrQY0a
	 XSq0BdCfOUwxPzRNmFm+sL4bRxQ1NZ8v1V8B7a0P8iGEVp5QVUepgV9G/351yPoU+za3q
	 /MUO9P6JM8owmelUsuoZ4uze6w1JZQ/rIXOmy2buPvadjFsw0err1ZBt0+tJXS9OBARnx
	 azjtS8/B4Am+fVuB9KJMcEnyYv2i4djU3dvF8uPyL1GJ9kFADLyKCV9anycxe3C5kQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400533;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=smyK7NkXArfHuuOQEZKwqcyisGiYHEHdiGG/nW3eTKQ=;
	b=dsed0wwZTFIZaAcsZyiVDxgkBzUKWJ6lLf32vFdXAHTk0NvDfeySWsAtzQa+jnKBk8Ou
	 z6ZKTmNEdURvC9inmDbeasOPm24Ol68CGous932vf5yLUT5jk1DeoTw8MfhRjAOQ9f/vl
	 jGcrd78X+EwbkYHh1hs7XluJ8xoO97ROic9wo/m9dgRQdQ5dhsGenFWCMgsM/4Rc5flDq
	 ga+RldOsB5QsBzP3/8Pb4Geb8gKn0BiwqzhJwNNHeBcRvvHCm2EUVIUdzf0O3xKZWOHWp
	 lT4OSiNK1vCsiYOFZmh8O9BvknKhfqXcfQdu1mBLiUfRMQRqsE/Kw8/FU5fXf15aatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WwcMERm5;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AE8606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0AE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WwcMERm5
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797400530; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=smyK7NkXArfHuuOQEZKwqcyisGiYHEHdiGG/nW3eTKQ=;
	b=WwcMERm54fKuDVcTLvTmQ8i2yZ31uWNA2QMnEZ2Lq21ug/6PX4wpjP6jXs0rMn+NGaWC7H8g3wM+Id7Th7gmtXbedgWNP/yAqVr95is0pNFBUB/duO19UIu18QJ5xMptZmv8malGWVRsBQENCUCdwe9gFKgT7SThUtlETZre4io=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHX3Stp_1797400528;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHX3Stp_1797400528 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:55:29 +0800
Message-ID: <f1891853-698b-48bd-a529-4d9884a5b5bb@linux.alibaba.com>
Date: Wed, 16 Dec 2026 13:55:27 +0800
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
Subject: Re: [PATCH v3 2/5] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-3-kanie@linux.alibaba.com>
 <sashiko-outbox-272051@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-272051@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/16 12:11, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: stale NVME_REQ_CMD_SETUP flag across retries skews
>   failover trace
> --
>
> commit d2bba0f0d1a3b1e62e5cf831aa9f4c54a9b13324
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This patch adds an nvme_failover tracepoint emitted from
> nvme_failover_req() and tracks whether a command was initialized using a
> new NVME_REQ_CMD_SETUP flag set in nvme_setup_cmd().
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index b30b82981804a..a74024b40d759 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
>> @@ -1155,6 +1155,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
>>  	}
>>  
>>  	cmd->common.command_id = nvme_cid(req);
>> +	if (!ret)
>> +		nvme_req(req)->flags |= NVME_REQ_CMD_SETUP;
>>  	trace_nvme_setup_cmd(req, cmd);
>>  	return ret;
>>  }
> [Severity: Low]
> Can NVME_REQ_CMD_SETUP stay stale across retries and skew the failover
> trace?
>
> Once nvme_setup_cmd() sets RQF_DONTPREP and NVME_REQ_CMD_SETUP,
> nvme_retry_req() requeues the request without clearing either flag.  If
> nvme_fail_nonready_command() then fails it over before nvme_setup_cmd()
> runs again, trace_nvme_failover() logs the prior attempt's command_id.
This is not a problem, we record the same command id.
>
> If a requeued REQ_OP_WRITE_ZEROES request hits
> NVME_QUIRK_DEALLOCATE_ZEROES and nvme_setup_discard() returns
> BLK_STS_RESOURCE after cmnd was zeroed, NVME_REQ_CMD_SETUP stays set and
> a later failover logs nvme_cmd_flush.
This is not right, nvme_setup_discard() returns BLK_STS_RESOURCE before cmnd is zeroed.
>
> Clearing NVME_REQ_CMD_SETUP in nvme_retry_req() and when ret is non-zero
> in nvme_setup_cmd() would avoid stale command state in the trace.

>

