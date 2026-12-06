Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581612;
	b=3P3tO4uCDhwMfydqQCUgTkDPVFUfrUyTBtvePavA1XXFLsgY9JJYGzahyg73l5fXD2ht
	 VJg0oLT3S4oVc2XzcbUUZoi5A1cP/chJR4/ZbefoT+5lLiC8ywRLX+r0kQxz93DrjPtfF
	 KHRZxMTfXbIOnIXhXivr2KynUapN/2eBkQ1GNXRd+f5ayxhY5y0LWcSIIBM2LLmqW7wS/
	 jxPet2Cf7EyUHGmGjeBN4ZYAGBWGo6n6fIp4bFfKt7kZL1cvqn9CeNr8B81kFWi90dwK3
	 rXdv+9qnF/SkqiNh84p0rLrci0DJxmtznkL5PHI86vdXsSfMdq6IY23/Eg+2Z9SIc+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H3Stwdfd4WJnU0Jbs3OHRZgaIHAxUjCSC2BKf+IuRSI=;
	b=tH10mbOgkA8VNRS94xB3UbCKwPrblMngpArcoK80rtYAmd5m0VaJh8Ts4LdtrEZQzGup
	 5SSTeTdBp8XHr2lwu8soJVrOUL5a9WhLEo+JBTFZ8up1hvHT2pnnKhnKVjdpK4D/BXyr+
	 YlPDywvEZseh7mvBL0JN9ipTRU4TQfPK79lXWApILD3OKNRlyMN8SsqEIWfPAn2WZPKQ2
	 dsq/wvsPM33CvmRb01mI98qmKXnGVGPaz8OaLrpk4KTYTNLelqSJSq5DNoyPwrFNH0zv/
	 sOzQGuGvXd+j/paIQKA0XjA9g6sP0otbYkRRMxlm6qqXHCNIjU3rLCjtASqaO+3B/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VMt+ec3r;
	arc=none smtp.remote-ip=95.215.58.66
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0622E606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 18:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0622E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VMt+ec3r
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=AKu7GEkYyVFXOtCt9nYam+AXDKg0qXiUQ6KZUjjtrF4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581608; v=1; x=1797186408;
 b=VMt+ec3rAPWdGiZG2VbEX9hUDLlEpQyjZHrOfe3i5YsL+2WrLxSlpDfN2kL72EcurYPsD5en
 Q5DRC/CfqtOzF3Fgii6+Udu/A6dt9Ad6gp5tC1fSFQqbTBRyO8BOMPQK/9HhZ44/bNpP2+BHbhX
 DOa025TMj+9IdL1Eaw/bkfI4=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 8df5bfeb0f536a53;
	Sun, 06 Dec 2026 18:26:48 +0000
X-Mizu-Trace-ID: 8df5bfeb0f536a53
X-Migadu-Flow: FLOW_OUT
Message-ID: <ec1866c2-3a54-480e-98ed-175960e92c8a@linux.dev>
Date: Sun, 6 Dec 2026 18:26:47 +0000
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
Subject: Re: [PATCH v9 18/29] scsi-multipath: revalidate paths upon device
 unblock
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-19-john.garry@linux.dev>
 <sashiko-outbox-204059@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204059@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] scsi: multipath: race in scsi_internal_device_unblock() on
>    scsi_mpath_head
> - [High] scsi: multipath: use-after-free in
>    scsi_mpath_revalidate_paths() requeue_work
> - [Medium] scsi: multipath: race in scsi_device_block() accessing
>    scsi_mpath_head
> - [Medium] scsi: multipath: premature scsi_mpath_dev publish in
>    scsi_mpath_dev_alloc()
> --
> 
> commit ed012aa632cd8957f54296618fde6fa312555b38
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: revalidate paths upon device unblock
> 
> This commit adds scsi_mpath_revalidate_paths() and calls it from
> scsi_internal_device_unblock() to clear paths and requeue bios when a
> multipath SCSI device is unblocked.
> 
>> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
>> index 1950034f580f4..4dbd01484b4a5 100644
>> --- a/drivers/scsi/scsi_lib.c
>> +++ b/drivers/scsi/scsi_lib.c
>> @@ -3121,6 +3121,8 @@ static int scsi_internal_device_unblock(struct scsi_device *sdev,
>>   	mutex_lock(&sdev->state_mutex);
>>   	ret = scsi_internal_device_unblock_nowait(sdev, new_state);
>>   	mutex_unlock(&sdev->state_mutex);
>> +	if ((ret == 0) && sdev->scsi_mpath_dev)
>> +		scsi_mpath_revalidate_paths(sdev->scsi_mpath_dev);
>>   
>>   	return ret;
>>   }
> 
> [Severity: High]
> Can scsi_internal_device_unblock() race with __scsi_remove_device() and
> dereference a NULL or freed scsi_mpath_head?

I don't see how we allow a scenario to in which we are removing a 
blocked device. However, again, like the previous comments, I need to 
check if we can make this more robust. Maybe we can free the scsi mpath 
head later.

> 
> Callers such as scsi_target_unblock() and scsi_host_unblock() iterate
> devices with shost_for_each_device(), which pins sdev->sdev_gendev (deferring
> scsi_device_dev_release() where sdev->scsi_mpath_dev is freed) without
> holding shost->scan_mutex.  Because sdev->state_mutex is dropped before
> calling scsi_mpath_revalidate_paths() (and
> scsi_internal_device_unblock_nowait() also returns 0 in SDEV_CANCEL),
> __scsi_remove_device() can tear down scsi_mpath_dev->scsi_mpath_head
> concurrently:
> 
> CPU0                                  CPU1
> scsi_target_unblock()
>    scsi_internal_device_unblock()
>      mutex_lock(&sdev->state_mutex)
>      scsi_internal_device_unblock_nowait()
>      mutex_unlock(&sdev->state_mutex)
>                                        __scsi_remove_device()
>                                          ...
>                                          scsi_mpath_remove_device()
>                                            scsi_mpath_remove_head()
>                                              scsi_mpath_put_head()
>                                              scsi_mpath_dev->scsi_mpath_head = NULL
>      scsi_mpath_revalidate_paths()
>        mpath_revalidate_paths(mpath_head)  <-- NULL deref or use-after-free
> 
> In scsi_mpath_revalidate_paths(), &scsi_mpath_head->mpath_head is at offset
> 0, so mpath_clear_paths() and mpath_schedule_requeue_work() dereference a
> NULL or freed mpath_head.
> 
> [Severity: Medium]
> Can scsi_internal_device_unblock() also observe a partially initialized or
> freed sdev->scsi_mpath_dev during LUN scanning?
> 
> In scsi_add_lun(), sdev is already on shost->__devices and starget->devices
> and set to SDEV_RUNNING or SDEV_BLOCK before scsi_mpath_dev_alloc() runs:
> 
> CPU0                                  CPU1
> scsi_add_lun()
>    scsi_mpath_dev_alloc()
>      scsi_multipath_sdev_init()
>        sdev->scsi_mpath_dev = scsi_mpath_dev
>                                        scsi_target_unblock()

Is it really viable to call scsi_target_unblock() when the lun is being 
probed? It does not seem viable, but I can make more robust by 
publishing sdev->scsi_mpath_dev later.

>                                          scsi_internal_device_unblock()
>                                            if (ret == 0 && sdev->scsi_mpath_dev)
>                                              scsi_mpath_revalidate_paths()
>                                                mpath_revalidate_paths(NULL)
>                                                <-- NULL pointer dereference
>      scsi_mpath_unique_lun_id()
>      ...
>      sdev->scsi_mpath_dev->scsi_mpath_head = ...
> 
> If scsi_mpath_dev_alloc() fails later at out_uninit,
> scsi_multipath_sdev_uninit() also frees sdev->scsi_mpath_dev before clearing
> the pointer, allowing a concurrent unblock to hit a use-after-free.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 67e9010d54782..008bcafe73ad2 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -240,6 +240,14 @@ static int scsi_multipath_sdev_init(struct scsi_device *sdev)
>>   	return 0;
>>   }
>>   
>> +void scsi_mpath_revalidate_paths(struct scsi_mpath_device *scsi_mpath_dev)
>> +{
>> +       struct scsi_mpath_head *scsi_mpath_head = scsi_mpath_dev->scsi_mpath_head;
>> +       struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +
>> +       mpath_revalidate_paths(mpath_head);
>> +}
> 
> [Severity: High]
> Can mpath_head->requeue_work queued by scsi_mpath_revalidate_paths() run
> after scsi_mpath_head is freed?
> 
> Transport target teardown paths such as fc_starget_delete(),
> iscsi_remove_session(), and rport_dev_loss_timedout() call
> scsi_target_unblock(..., SDEV_TRANSPORT_OFFLINE) immediately followed by
> scsi_remove_target():
> 
> CPU0                                  kworker
> fc_starget_delete()
>    scsi_target_unblock()
>      scsi_internal_device_unblock()
>        scsi_mpath_revalidate_paths()
>          mpath_revalidate_paths()
>            mpath_schedule_requeue_work()
>    scsi_remove_target()
>      ...
>        scsi_mpath_remove_device()
>          scsi_mpath_put_head()
>            scsi_mpath_head_release()
>              kfree(scsi_mpath_head)
>                                        mpath_requeue_work()
>                                          spin_lock_irq(&mpath_head->requeue_lock)
>                                          <-- use-after-free
> 
> Unlike scsi_mpath_device_iopolicy_store(), which calls
> flush_work(&mpath_head->requeue_work) with a comment noting that
> requeue_work could otherwise run after mpath_head is gone, neither
> scsi_mpath_revalidate_paths() nor scsi_mpath_head_release() /
> mpath_head_uninit() flushes or cancels mpath_head->requeue_work.

We only get bios from the scsi_mpath_disk. The scsi_mpath_disk must be 
gone by the point in which the scsi_device/scsi_mpath_head is going. And 
we flush the requeue work when removing the scsi_mpath_disk - see 
mpath_put_disk()

> 
>> +
>>   void scsi_mpath_dev_clear_path(struct scsi_mpath_device *scsi_mpath_dev)
>>   {
>>          struct mpath_device *mpath_device = &scsi_mpath_dev->mpath_device;
> 
> [Severity: Medium]
> Can scsi_device_block() hit the same race against __scsi_remove_device() or
> scsi_mpath_dev_alloc() when calling scsi_mpath_dev_clear_path()?

Yes, I have commented on this previously.

> 
> drivers/scsi/scsi_lib.c:scsi_device_block() {
>      ...
> 	mutex_unlock(&sdev->state_mutex);
> 	if ((err == 0) && sdev->scsi_mpath_dev)
> 		scsi_mpath_dev_clear_path(sdev->scsi_mpath_dev);
>      ...
> }
> 
> Once scsi_device_block() drops sdev->state_mutex, __scsi_remove_device() can
> transition sdev from SDEV_BLOCK directly to SDEV_DEL and run
> scsi_mpath_remove_device(), freeing scsi_mpath_head and clearing
> scsi_mpath_dev->scsi_mpath_head before scsi_mpath_dev_clear_path()
> dereferences it in mpath_synchronize().
> 

