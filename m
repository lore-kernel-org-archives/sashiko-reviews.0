Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334458;
	b=DdcuWDTgm9EoXaGYfNigIyJdvOLcj8p2bOcUW0LPYJS0Chq4kCPRPhqXm4bqfR/9CSDE
	 EBwenw+qx6q2uPNtH0miUjRGYm0UCKBV7axBgmO+ASL5OFzO3TwPhcIqYShZBybbQGEsS
	 U+dfXu/r6dOCC3Z7w3QWvFEwrjRZ2sadKNANIrnWEQo14bGFd992VDh9z/Fr3Dj1eIPQt
	 ayC9/wEsflLTrofBws1WJj3S9p9JWms0HJ+DM0ky/LPFA4fVf0M3GlO43mifXPxIqx84z
	 BnyF/i/8h2EZxFSTrt4S9ke2aE+J9QVqm3vO8rCHi9APnhayDfvVmqdTskicHM0sZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334458;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6zMbE03fDwyuGWuyqQIgD93qMjGj9Zhc1x3LDX8t0Tc=;
	b=a8yZLw6YAsbFDmGUhpxR5TtFKkjOKr7ZQkKg6OZDwM3I0MLvdlxzEQt1dkgCfeltityD
	 NjslnaNMrjf5/s8An2JYlnP8X7SZ9Lhsi6MtMwZEbBBijXwCwm8TuNBQqLIwAbajlon4V
	 pZhxDPcm2NPKOw6drZuhkad0159sfQKrMV85lDpdB0q8Xghs2Xu4LBfs8U5js074dxrFy
	 eX64lJAsY2s8lhYFktFIDDBYRS/dpGCPD9hZN/K2n6fDC/nfeczmsiZuZl/Mh3zOte+Wq
	 ZMWuDnv+4Nar+UeICz8N9LOr9B5vLEN1HCLSNbwrQNvEOgaT4OYvpYzsuVyHOhVQAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=X3j6qDtX;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B704606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B704606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=X3j6qDtX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6zMbE03fDwyuGWuyqQIgD93qMjGj9Zhc1x3LDX8t0Tc=;
	b=X3j6qDtXvR/6zmbNqTRMM/XkTjSmITr92OCin1bx/bxbkBKTjvf8sx0Jk5MTkL/wWaIT6DOhv
	hl0tqXSqIJVxNlQGIRGDGE5FSfo1gxYlG9Xh+xflH2YSBOvCNHuTc6B7smw/FjvWWrAvF6I5xG3
	1EQbBO0LyMftkLj1VFvX++M=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jpZfD3mXDz1K97L;
	Tue, 15 Dec 2026 19:32:36 +0800 (CST)
Received: from dggpemr100005.china.huawei.com (unknown [7.185.36.162])
	by mail.maildlp.com (Postfix) with ESMTPS id 4DBE140578;
	Tue, 15 Dec 2026 19:34:08 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100005.china.huawei.com (7.185.36.162) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:34:08 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:34:07 +0800
Message-ID: <d94626be-d3cc-474f-aea2-7431badcb504@huawei.com>
Date: Tue, 15 Dec 2026 19:34:06 +0800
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
Subject: Re: [PATCH v2] ubifs: cancel write-buffer timers before stopping
 background thread
To: <sashiko-reviews@lists.linux.dev>, Ziheng Wei <zihengw03@163.com>,
	"Richard Weinberger" <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>
References: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
 <20261215080850.363967-1-zihengw03@163.com>
 <sashiko-outbox-270190@kernel.org>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <sashiko-outbox-270190@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/15 16:20, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ubifs: redundant open-coded hrtimer_cancel() loop in
>    ubifs_put_super()
> --
> 
> commit 75a806c6ba28682acf7306c9c227421f9b65b988
> Author: Ziheng Wei <zihengw03@163.com>
> 
> ubifs: cancel write-buffer timers before stopping background thread
> 
> This commit extracts ubifs_cancel_wbuf_timers() and calls it before
> stopping the background thread in mount_ubifs(), ubifs_umount(), and
> ubifs_remount_rw() so armed write-buffer timers are canceled before
> tearing down mount state.
> 
>> diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
>> index d0c9a09988bc7..b6e62bcaef6a2 100644
>> --- a/fs/ubifs/super.c
>> +++ b/fs/ubifs/super.c
> 
> [ ... ]
> 
>> @@ -1669,6 +1674,7 @@ static void ubifs_umount(struct ubifs_info *c)
>>   	list_del(&c->infos_list);
>>   	spin_unlock(&ubifs_infos_lock);
>>   
>> +	ubifs_cancel_wbuf_timers(c);
>>   	if (c->bgt)
>>   		kthread_stop(c->bgt);
> 
> [Severity: Low]
> Can the open-coded hrtimer_cancel() loop in ubifs_put_super() be removed
> now that ubifs_umount() calls ubifs_cancel_wbuf_timers(c)?
> 

I think sashiko is right.
> fs/ubifs/super.c:ubifs_put_super() {
> 	...
> 		} else {
> 			for (i = 0; i < c->jhead_cnt; i++)
> 				/* Make sure write-buffer timers are canceled */
> 				hrtimer_cancel(&c->jheads[i].wbuf.timer);
> 		}
> 	}
> 
> 	ubifs_umount(c);
> 	...
> }
> 
> In ubifs_put_super(), that loop runs after kthread_stop(c->bgt) and
> bypasses wbuf->io_mutex and cancel_wbuf_timer_nolock(), right before
> ubifs_umount(c) cancels the timers again.
> 
> Calling ubifs_cancel_wbuf_timers(c) before kthread_stop(c->bgt) in
> ubifs_put_super() and dropping the redundant else branch would remove the
> duplication and keep the timer-before-bgt teardown order consistent.
> 

