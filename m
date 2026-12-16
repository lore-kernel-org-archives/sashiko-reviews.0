Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383669;
	b=yNfDiH3HGQ9529zP1Y4Gid/+v87AUDGj5M7zFjX7wroXuSdEsNjIXUpLfib9JaiVY2K8
	 euMmStFGNSHhdLZ1lJzhKYiWDKjz93y7CU9Ib70w/q0e6rXrUYGRfTBNyRcQUWv5D7lQ2
	 m35pChFzmFWUIBJsKB8EGgmifbvA7ZI5RLfGzsDkuhikqNwtQYvzXWqIdVvvP6tbf64tj
	 zGpzODm2/x5tZ2rieHfHLU8kivIj+y/c3EoXoNohCl7wCFCXWJFKsO1Bh307knzorY4Lp
	 29I7Y/J9Nb4n09aV+yBOZopwGHR74TFKsC6ChkOmooo/ZUH/MWdXhVlCCG8NZ9xMSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=D0KfJMdzmavPqKLC8LgVZJpPJH89sWYFK3m3OX/GQJM=;
	b=qkT8E9marBv4jMwO6aBNf1GQ5HLmlNkQJuJrM9+FqKPYsfqpHQCeO62gnydqjgJmPTEy
	 Y+Z6tYUusdr+eQTkPQVo/jgJLydIxwH7g5P+WuHeHWbVOxndbBNR7w7e6DfscX6G/Bycn
	 EbOmD0bt5ZXqeg66eIzsC5tHk+ZKFjlZhryWUsixCpQR0Dx0HIeOcMsEye+yQ+NMOb42d
	 50kT333a6clHv2yptIJ1BxkLRT//Yof7NRNyyMFvCOhjbUMA0m6z682Yp4+2TViKVZF1K
	 Sp+f0cI+L1+Vtv8OJF6/ntUEmrtswTjoyQ1PrGo2x6C6UL8w0sQR6TO3zyIZPWt+0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fWnvybcj;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A294606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A294606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fWnvybcj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383670; x=1828919670;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=D0KfJMdzmavPqKLC8LgVZJpPJH89sWYFK3m3OX/GQJM=;
  b=fWnvybcjCody+vIbGC7iUQhPWyvY/DQNNmCoUaGxlVVFAddy78RsSeeO
   /36i6MjjhjXsTcTRG10ninhrciS5IfczAaHUlSZxqear+dMTfcwv4eTAb
   L/Ckwlh0Odm+xVk5dj/9DgF49oqWyfUE5rk07xO2ukcX1OcEgr3Ly/TgM
   QD0zXkrjet8mkPfPWAxel+VAwmrp++p+RWg1+Qs1h/VfLbUjMVFHhsQln
   JBghnni6tnnfoyqDeNcw5m2W/22J4wgSlbKYUhjZ+mlOo4nPKTPiCzWaY
   FtJrTLAuyID+PYea8xq17/rLyp2kQK+Z053UpImVTi4wCYdKdwysJZJBW
   A==;
X-CSE-ConnectionGUID: 4VntWDXgT/m8Kmh1PHUqtA==
X-CSE-MsgGUID: w3ZNYxEQSamdTP3sTDsLmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6478817"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6478817"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:14:29 -0800
X-CSE-ConnectionGUID: LiY6kPDnRqa/UC6qlfmiqA==
X-CSE-MsgGUID: CaSyCxpkQ2+oQwB6kg6oZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17428286"
Received: from unknown (HELO vcostago-mobl1) ([10.241.243.162])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:14:28 -0800
From: Vinicius Costa Gomes <vinicius.gomes@intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v2 8/8] dmaengine: idxd: Don't flush the descriptors on
 terminate_all()
In-Reply-To: <sashiko-outbox-234461@kernel.org>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-8-25a4691dfb9e@intel.com>
 <sashiko-outbox-234461@kernel.org>
Date: Tue, 15 Dec 2026 17:14:28 -0800
Message-ID: <87ld5q10y3.fsf@intel.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dmaengine: idxd: use-after-free of idxd_chan on quiesced WQ in
>   synchronize()
> - [Medium] dmaengine: idxd: terminated descriptors resubmitted on
>   invalid int handle
> --
>
> commit fcece576ebf908c4c4a2589f3aea6943e129e474
> Author: Vinicius Costa Gomes <vinicius.gomes@intel.com>
>
> dmaengine: idxd: Don't flush the descriptors on terminate_all()
>
> This commit marks the DMA channel as terminated in idxd_dma_terminate_all()
> to suppress completion callbacks and defers draining and flushing pending
> descriptors to idxd_dma_synchronize().
>
>> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
>> index 9937b671f6376..f8ce06274ef46 100644
>> --- a/drivers/dma/idxd/dma.c
>> +++ b/drivers/dma/idxd/dma.c
> [ ... ]
>> @@ -47,7 +50,8 @@ void idxd_dma_complete_txd(struct idxd_desc *desc,
>>  	if (complete && tx->cookie) {
>>  		dma_cookie_complete(tx);
>>  		dma_descriptor_unmap(tx);
>> -		dmaengine_desc_get_callback_invoke(tx, &res);
>> +		if (!READ_ONCE(to_idxd_dma_chan(tx->chan)->terminated))
>> +			dmaengine_desc_get_callback_invoke(tx, &res);
>>  		tx->callback = NULL;
>>  		tx->callback_result = NULL;
>>  	}
>
> [Severity: Medium]
> Can a terminated descriptor that completes with DSA_COMP_INT_HANDLE_INVAL
> still be resubmitted instead of aborted?
>
> Earlier in idxd_dma_complete_txd(), a descriptor with status
> DSA_COMP_INT_HANDLE_INVAL is queued onto idxd->wq via
> idxd_queue_int_handle_resubmit() and returns before reaching the
> terminated check above:
>
> drivers/dma/idxd/dma.c:idxd_dma_complete_txd() {
> 	if (desc->completion->status == DSA_COMP_SUCCESS) {
> 		res.result = DMA_TRANS_NOERROR;
> 	} else if (desc->completion->status) {
> 		if (idxd->request_int_handles && comp_type != IDXD_COMPLETE_ABORT &&
> 		    desc->completion->status == DSA_COMP_INT_HANDLE_INVAL &&
> 		    idxd_queue_int_handle_resubmit(desc))
> 			return;
> ...
> }
>
> Because idxd_flush_pending_descs() passes IDXD_COMPLETE_NORMAL whenever
> desc->completion->status is non-zero, both idxd_wq_thread() and
> idxd_flush_pending_descs() queue the terminated descriptor for
> asynchronous resubmission on idxd->wq without unmapping or freeing it.
> idxd_dma_synchronize() then clears idxd_chan->terminated and returns while
> idxd_int_handle_resubmit_work can still resubmit the descriptor to the
> device.
>

Yeah, valid issue, but pre-existing. I have a fix on the v3 that I am
planning to send.

>> @@ -196,18 +200,43 @@ static void idxd_dma_release(struct dma_device *device)
>>  
>>  static int idxd_dma_terminate_all(struct dma_chan *c)
>>  {
>> -	struct idxd_wq *wq = to_idxd_wq(c);
>> -
>> -	idxd_wq_flush_descs(wq);
>> +	/* The device still runs them, synchronize() waits for it */
>> +	WRITE_ONCE(to_idxd_dma_chan(c)->terminated, true);
>>  
>>  	return 0;
>>  }
>>  
>>  static void idxd_dma_synchronize(struct dma_chan *c)
>>  {
>> -	struct idxd_wq *wq = to_idxd_wq(c);
>> +	struct idxd_dma_chan *idxd_chan = to_idxd_dma_chan(c);
>> +	struct idxd_wq *wq = idxd_chan->wq;
>>  
>>  	idxd_wq_drain(wq);
>> +	if (!READ_ONCE(idxd_chan->terminated))
>> +		return;
>> +
>> +	/*
>> +	 * Not wq_lock: dma_release_channel() calls this under dma_list_mutex,
>> +	 * which the WQ removal takes under wq_lock. The removal waits for
>> +	 * wq_active instead.
>> +	 */
>> +	if (!percpu_ref_tryget_live(&wq->wq_active)) {
>> +		wait_for_completion(&wq->wq_resurrect);
>> +		/* The WQ is quiesced, disabling it flushes them */
>> +		if (!percpu_ref_tryget_live(&wq->wq_active))
>> +			return;
>> +	}
>
> [Severity: High]
> Does returning early when wq->wq_active is dead cause a use-after-free on
> wq->idxd_chan when idxd_drv_disable_wq() later flushes the pending
> descriptors?
>

In my mental model there are (at least) two different problems here.
This is problem (a). Daniel (in CC) also noticed this:

https://lore.kernel.org/all/20261211152138.597608-5-daniel1.byrne@intel.com/

Will leave this for later.

> In idxd_dmaengine_drv_remove(), idxd_unregister_dma_channel() frees
> wq->idxd_chan before idxd_drv_disable_wq() stops the IRQ and flushes the
> remaining descriptors:
>
> CPU0                                  CPU1
> idxd_dmaengine_drv_remove()           dma_release_channel()
>   mutex_lock(&wq->wq_lock)              mutex_lock(&dma_list_mutex)
>   __idxd_wq_quiesce(wq)                 idxd_dma_synchronize()
>     percpu_ref_kill(&wq->wq_active)       percpu_ref_tryget_live() -> false
>     ...                                   wait_for_completion()
>     complete(&wq->wq_resurrect)           percpu_ref_tryget_live() -> false
>   idxd_unregister_dma_channel(wq)         return
>     ...                                 mutex_unlock(&dma_list_mutex)
>     kfree(wq->idxd_chan)
>   idxd_drv_disable_wq(wq)
>     idxd_flush_pending_descs(&wq->ie)
>       idxd_dma_complete_txd()
>         dma_cookie_complete(tx)
>         to_idxd_dma_chan(tx->chan)->terminated  <-- use-after-free
>
> Each flushed descriptor's tx->chan still points into the freed
> wq->idxd_chan, so idxd_dma_complete_txd() writes
> tx->chan->completed_cookie and reads
> to_idxd_dma_chan(tx->chan)->terminated on freed memory (and idxd_wq_thread()
> can do the same before idxd_wq_free_irq() runs).  idxd_dma_synchronize()
> also returns to the caller while the IRQ thread and DMA mappings are still
> active.
>
> In addition, paths such as idxd_int_handle_revoke(), idxd_misc_thread() and
> idxd_halt() quiesce wq->wq_active without disabling the workqueue, leaving
> pending descriptors unmapped and leaked if idxd_dma_synchronize() returns
> early here.
>

This is problem (b), I am trying to find a solution that more or less
fits into v3 (as the series tries to fixes some error paths).
Let's see how it goes.


Cheers,
-- 
Vinicius
