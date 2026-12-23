Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027759;
	b=P7OCj9I/HyQLREBVdpQPRDHPFq2waAX2eOvmvZwG6ov1sn2G6YN1vfmLCodX1xKwWFQg
	 xgEthhFpLHSuUE3SqiPE1zsD6qnblO6EWH/EWOgQBs9dmXPNv+TuC3F8uAGx6hbP5QG4K
	 skdtKtu9Bwn24Lz59Wbmr7IBFnOm2IsxOvxENj7Lz2VxGQZVuFIs4h8tR0RaUX5gdr2c6
	 jsix9HpmjoQoU9eCAHMQar+WjtokHqosiGErRgHJa6EDCz1YgFFaDGzYZP0QRqu0GQD6S
	 b7dOq5SRzHZbmUjpgOK/Fzaq2JK00Oov6jSl1vPhcMx1C39UGVg+RroYbhJqxXqyeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027759;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=On3BupAjbAbbBGdm6yrV0IAcq5ouY7/1ROqyiACr9Fw=;
	b=ppAUnJL33WCyDbJhDX8qKBeEOdKVhLSazgfDVPfzq6WyJEW2AHV5YC0oxS8cqhLPlxQx
	 ejRI7bm/jRxhu5kGPpAyLoIPEHTXYUTFbRn5Z7G1ypkDhIIqfPE0fH/mWGh1AL7kErMOD
	 Ze/epPuebd+a1xgwXRPBfNpJIUMB5ruwWX/yipfJyS1+KW7LUSOzzaX/ClvTbXZpw8pwz
	 rYYGvYdUsUL03gx8MdpFihlhHGjFYqf8wQOGuxWbHpGLZFjzQSzKExSygNxr0MEX/1KX0
	 IkdppJUR+01Dwk+2/AnkiWwKJcZVzLcUQ3yRIRXXNX+8W/QhklCUPPTx5j4CWMlqbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Vl+eywsw;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07F4606A680
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 12:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07F4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Vl+eywsw
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=On3BupAjbAbbBGdm6yrV0IAcq5ouY7/1ROqyiACr9Fw=;
	b=Vl+eywsw7O5J1ymr2J/yEiy6hvPJxOjkUsVWr1HWXqaTjH8QGuOpqelQ/DZIiZPuSzdnJNF9F
	o7NCKlQAIfe1N4ZJBgtBMAS0z7M2IjyG0V+XIjbgZkvl8XUxubQiDn9LrMrwSa19Oo+9Prok1Ro
	zSo2k8HC21x+OMBgOY5esqw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvW2X21cFzcZy9;
	Wed, 23 Dec 2026 20:07:16 +0800 (CST)
Received: from dggpemr500018.china.huawei.com (unknown [7.185.36.199])
	by mail.maildlp.com (Postfix) with ESMTPS id B0AAF4058C;
	Wed, 23 Dec 2026 20:09:13 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500018.china.huawei.com (7.185.36.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 20:09:13 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 20:09:12 +0800
Message-ID: <6851c0d1-22ef-4132-b3f5-d5ec82dbbe4a@huawei.com>
Date: Wed, 23 Dec 2026 20:09:11 +0800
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
Subject: Re: [PATCH] mtd: ubi: fix improper error handle in ubi_wl_put_peb
To: <sashiko-reviews@lists.linux.dev>, Ryder Wang <rydercoding@hotmail.com>,
	Richard Weinberger <richard@nod.at>
CC: linux-mtd <linux-mtd@lists.infradead.org>
References: <SY4P282MB1611224C24081AFC9CFE7BB0BF27A@SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM>
 <sashiko-outbox-285788@kernel.org>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <sashiko-outbox-285788@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/23 16:17, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mtd: ubi: missing valid Signed-off-by trailer due to
>    indentation
> - [Low] mtd: ubi: missing Fixes trailer for ubi_wl_put_peb() bug fix
> - [Low] mtd: ubi: redundant schedule_erase() retry in ubi_wl_put_peb()
> --
> 
> commit 5c57aa8c28aa3aa1b5030be29cf8c46669727901
> Author: Ryder Wang <rydercoding@hotmail.com>
> 
>> mtd: ubi: fix improper error handle in ubi_wl_put_peb
>>
>>      In the function ubi_wl_put_peb(), if schedule_erase() returns error,
>>      this node will be inserted into ubi->used tree.
>>
>>      This error handle is not proper. The original sources of this node can
>>      be different, so it's incorrect to move it to ubi->used tree
Hi Ryder, In addition to Sashiko's opinion,
I think this error handling branch can be approached in the following ways:
  a. Let UBI enter ro-mode
  b. Retry schedule_erase for multiple times
  c. Return the entry 'e' to the used linked list(Current implementation)

Option a) is somewhat crude because UBI has not reached the point of 
metadata inconsistency and irrecoverability.
Option b) cannot fundamentally solve the problem. For memory allocation 
failures, no matter how many times the retry is performed, it may 
succeed on the N+1 attempt.
The problem with solution c) is that after 'e' is placed in the used 
list, UBI may lose an available PEB in some scenarios. For example, in 
try_recover_peb->ubi_wl_put_peb(ubi, vol_id, lnum, new_pnum, 1), 
new_pnum will be permanently retained in the used list, and UBI will 
experience a space leak. In some scenarios, this may not be a problem. 
For example, 
ubifs_create->ubifs_jnl_update->make_reservation->reserve_space->ubifs_find_free_space->ubifs_leb_unmap(ENOMEM), 
the syscall fails, but lnum can still be used by ubifs in the next time, 
and the file system can continue to run.
Therefore, I think that the problem should be fixed based on specific 
scenarios.


>>      arbitrarily. Additionally, the only possible error of schedule_erase() is
>>      exhausted memory, the error can mostly be temporary, so the retrying
>>      of erasing operation is necessary.
>>
>>      That's to say, we can improve this error handle, just like
>>      __erase_worker() which has a perfect error handle for the same case.
>>
>>      Signed-off-by: rydercoding <rydercoding@hotmail.com>
> 
> [Severity: High]
> The entire commit message body is indented by four spaces, including the
> Signed-off-by line, so git trailer parsers do not recognize it.  It also
> uses "rydercoding" instead of matching the Author header.  Should the
> leading indentation be removed and the trailer updated to:
> 
>    Signed-off-by: Ryder Wang <rydercoding@hotmail.com>
> 
> [Severity: Low]
> This looks like a bug fix for the schedule_erase() error path in
> ubi_wl_put_peb().  Should this include:
> 
>    Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
> 
>> diff --git a/drivers/mtd/ubi/wl.c b/drivers/mtd/ubi/wl.c
>> index 5a0db928a90ea..526a1bf585511 100644
>> --- a/drivers/mtd/ubi/wl.c
>> +++ b/drivers/mtd/ubi/wl.c
>> @@ -1330,10 +1330,29 @@ int ubi_wl_put_peb(struct ubi_device *ubi, int vol_id, int lnum,
>>   	spin_unlock(&ubi->wl_lock);
>>   
>>   	err = schedule_erase(ubi, e, vol_id, lnum, torture, false);
>> -	if (err) {
>> -		spin_lock(&ubi->wl_lock);
>> -		wl_tree_add(e, &ubi->used);
>> -		spin_unlock(&ubi->wl_lock);
>> +	if (err != 0) {
>> +		/*
>> +		 * Memory allocation failed. The entry is not in any tree
>> +		 * right now and the caller has already unmapped the LEB,
>> +		 * so this PEB must be erased eventually. Retry once before
>> +		 * giving up. If the retry fails as well, destroy the WL
>> +		 * entry and switch to R/O mode, like '__erase_worker()'
>> +		 * does, instead of silently re-attaching the entry to the
>> +		 * @ubi->used tree which would lose its original state
>> +		 * (e.g. erroneous or scrubbing status, torture flag).
>> +		 */
>> +		dbg_wl("scheduling erasure of PEB %d failed, retrying", pnum);
>> +		err = schedule_erase(ubi, e, vol_id, lnum, torture, false);
>> +		if (err) {
> 
> [Severity: Low]
> Is the immediate retry of schedule_erase() useful here?
> 
> The only failure in schedule_erase() is kmalloc_obj(struct ubi_work,
> GFP_NOFS).  For small GFP_NOFS allocations the allocator already
> reclaims and retries internally, so an immediate back-to-back retry
> will not recover from a transient memory shortage.
> 
> The commit message and comment also say this matches __erase_worker(),
> which instead destroys the entry and switches to read-only mode on the
> first schedule_erase() failure.  Dropping the retry would simplify this
> path and match __erase_worker().
> 

