Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582106;
	b=LqrZJwVcB+1JEyXeT7vmvEmTEAbQ3P3pVCZNF8d7MTKKDN1etJgEIAhNROoiyYzibwRq
	 +RWbC7BdwNqDO8z8lzcDfWNFfT3dEBJ7X83QQdv2g+7gPi7zuRJ+PHibq5EtwNbUHZKtv
	 hdB0lOyLuTAccUZnvHdMSnr7BYzHXxGBrcLbayZveBcnRO0dJge8ZJceEevRxSM5FRDJF
	 TVOJO3BTDf2K6V4GjhYrBbooxXYHArAKsz5TjtTSsRpXytGfcjHbUtmCuxAgW8rQeibIS
	 RycIgJPJ3GjOHv6Fhkky/4HJvGCUbljhM8QqC2CJ3WQC6l6rPZ2T3iMISzqSMYAplTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582106;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6jwf1ZnyFJnwnOSq85TohZU90VnGS9LhKn5s2t02liM=;
	b=mq7E8ttSaKe+lffPD0WDGM/lfc6DKZemU2eKtXVXI2komyi2JPD379PZg9k+ok7+xiFi
	 8TsP24CE+DIVAqok0VfRrxEfcSdyNvnLGtx7Stb9kNodLS9rLNbN5DHsVUJALS3sdbYsS
	 SCC/oziHKFJ4ySDiMpl9Djhu3T51AV5BcLCjFaW/Z4Wcu4PzqLA9WtPdhcu4EIVHxI6TD
	 ByQC3gUS3r7FRK+BD5M8CCiEb2v19glLDeX1CWRFv8I2tbu/FKyedGcjw0ZoOK29UClFV
	 Qxd3A8zUHEFuttuWdXnf55e0GZWsMzuC42SW31TPBLjDgQ+D3DgJqetLeEpCgP7XTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xHOKxH5U;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957C2606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 18:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xHOKxH5U
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8D/quwN7AJTDy0ZMd4rkN2Hk1bZl7DR6npg6ZV8ncdc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796582103; v=1; x=1797186903;
 b=xHOKxH5UEnTNdsWepzTaJsbRtbVnkNkW7lDlGrNlswf1m7kZKUVsofCehEJFOielSTxDIKS7
 4G2FtoORaSEhJhq/9CVxg2bqLeH9ePuPzUt7bfge9/tiOALID/asS4VMz+7MHoqSitKEM7Y0okC
 HPHe8QAhm6WnimJdFTMocMXk=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id f6f865f318805ea2;
	Sun, 06 Dec 2026 18:35:03 +0000
X-Mizu-Trace-ID: f6f865f318805ea2
X-Migadu-Flow: FLOW_OUT
Message-ID: <2e1308e8-b7e0-421b-ae9f-5f997333d0fd@linux.dev>
Date: Sun, 6 Dec 2026 18:34:58 +0000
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
Subject: Re: [PATCH v9 19/29] scsi-multipath: failover handling
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-20-john.garry@linux.dev>
 <sashiko-outbox-204067@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204067@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:15, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] scsi-multipath: infinite bio retry loop in
>    scsi_mpath_clone_end_io()
> - [Medium] scsi: multipath: premature master_bio publish in
>    scsi_mpath_clone_end_io()
> - [Low] scsi-multipath: commit message describes scsi_cmnd request
>    failover> --
> 
> commit 8db30403f561c839e4114d28ecdf086eb7458c31
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: failover handling
> 
> This commit adds failover handling to scsi_mpath_clone_end_io() by
> requeueing the master bio onto mpath_head->requeue_list and scheduling
> requeue work when a cloned bio fails with blk_path_error().
> 
>> Failover occurs when the scsi_cmnd has failed and it is discovered that the
>> target scsi_device has transport down.
>>
>> For a scsi command which suffers failover, requeue the master bio of each
>> bio attached to its request.
> 
> [Severity: Low]
> This isn't a bug, but do these first two paragraphs describe an earlier
> request-based design?  The patch handles failover in
> scsi_mpath_clone_end_io() based on blk_path_error(clone->bi_status) and
> does not inspect scsi_cmnd, check whether the scsi_device transport is
> down, or iterate over bios attached to a request.

It's a bit late to comment now ...

> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 008bcafe73ad2..4c965650c2bd3 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -262,6 +262,20 @@ static void scsi_mpath_clone_end_io(struct bio *clone)
>>   {
>>   	struct bio *master_bio = clone->bi_private;
>>   
>> +	if (clone->bi_status && blk_path_error(clone->bi_status)) {
> 
> [Severity: High]
> Can requeueing master_bio on every blk_path_error() without checking or
> disabling the path cause an infinite bio retry loop?
> 
> blk_path_error() returns true for any status other than BLK_STS_NOTSUPP,
> BLK_STS_NOSPC, BLK_STS_TARGET, BLK_STS_RESV_CONFLICT, BLK_STS_MEDIUM, and
> BLK_STS_PROTECTION.  When a command fails with a status such as
> BLK_STS_IOERR (for example, from ABORTED_COMMAND or DID_ERROR) while the
> scsi_device remains in SDEV_RUNNING, scsi_mpath_is_disabled() stays false
> and mpath_head->current_path[node] is not cleared.  mpath_requeue_work()
> then calls submit_bio_noacct(master_bio) -> mpath_bdev_submit_bio() ->
> mpath_find_path(), which repeatedly selects the same active path and
> resubmits master_bio in an unbounded loop on kblockd.

If there are no paths when we requeue, then the bio is failed. The 
original path should be cleared by this point.

> 
>> +		struct mpath_head *mpath_head =
>> +				master_bio->bi_bdev->bd_disk->private_data;
>> +		unsigned long flags;
>> +
>> +		spin_lock_irqsave(&mpath_head->requeue_lock, flags);
>> +		bio_list_add(&mpath_head->requeue_list, master_bio);
>> +		spin_unlock_irqrestore(&mpath_head->requeue_lock, flags);
>> +		bio_put(clone);
>> +
>> +		mpath_schedule_requeue_work(mpath_head);
> 
> [Severity: Medium]
> Can releasing mpath_head->requeue_lock before bio_put(clone) and
> mpath_schedule_requeue_work(mpath_head) cause a use-after-free on
> scsi_mpath_head->bio_pool and mpath_head?
> 
> Because mpath_bdev_submit_bio() calls submit_bio_noacct(clone) while
> current->bio_list is active, mpath_bdev_submit_bio() drops
> mpath_head->srcu before __submit_bio_noacct() submits clone to the
> underlying queue.  If clone fails during queue entry (such as on a dying
> queue) or completes asynchronously after request teardown,
> scsi_mpath_clone_end_io() runs without mpath_head->srcu or the underlying
> q_usage_counter held.  Once requeue_lock is dropped, an already-running
> mpath_requeue_work() on another CPU can dequeue and complete master_bio
>   while the last device reference is being dropped:
> 
> CPU0                                  CPU1
> scsi_mpath_clone_end_io()
>    spin_lock_irqsave(&requeue_lock)
>    bio_list_add(&requeue_list,
>                 master_bio)
>    spin_unlock_irqrestore(&requeue_lock)
>                                        mpath_requeue_work()
>                                          bio_list_get(&requeue_list)
>                                          submit_bio_noacct(master_bio)
>                                            ...
>                                              bio_io_error(master_bio)
>                                        ...
>                                        scsi_mpath_head_release()

bios are only submitted by the scsi_path_disk. The scsi_mpath_head can 
only be released after the scsi_path_disk is gone. When scsi_path_disk 
goes away, then we flush the rework queue and the queue for the disk 
must be flushed, so the bio below has to have been put at this point.

>                                          bioset_exit(&bio_pool)
>                                          kfree(scsi_mpath_head)
>    bio_put(clone)  <-- use-after-free
>    mpath_schedule_requeue_work(
>      mpath_head)   <-- use-after-free
> 
> Calling bio_put(clone) before acquiring mpath_head->requeue_lock and
> calling mpath_schedule_requeue_work(mpath_head) while holding
> mpath_head->requeue_lock avoids this race.
> 

