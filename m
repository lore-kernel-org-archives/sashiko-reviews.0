Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583603;
	b=Qo3xAaHBOJSJiExjyZjBRQr2d/tBH7Dexyk1GgUS1J7nsvX9THCjhwK+o/liRQ9d0N6h
	 1kU1XlLAedSZqZOoUuNqJxr1nxiAOXgYhfyMn25MQIo8P8rPia4pEdoxC/bxjNyvOcQza
	 tdrTsDPdjiPGmwD64IAlwi0D+yTBJzh7z/uXYQE/Gl8+OJOe6fDmW6QngYg97Tvb9JID+
	 T4GOjQvGmGWHcNVX8WSENVFxhEH9iA/nea3saKQbVTaxdRBgdAl7RvWdWUupUnOQPxdXo
	 nlNERMd+yosxV+XefaeebMfyxW8eR7H6SqIbfqeCLTIf8HZVCJlkkeid6WMz8AMJjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583603;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BlX+ZeX6IqLr8daiPrRRGEmLii4EV9wZ+NDoe4t92Fs=;
	b=Vp/AgiNwDC/KhiehJX2s1Pk1B3Rm+qhcVIK4CliM1gwEa9QjWMRshBD4nV6L2Qr9OD3p
	 4U1PkVDT1SYzicbaaXz7Ba9OVFGslKQDCfR7cN+r7ZH2E9VXU5/LiTh/PcPYac15/8cTk
	 Oev00VaExeRbQIM5sp6VwfmKGvBKxFaRAmiGaQtXcrPusytzFVNSd9yXcTyDxDfVCywDY
	 iDi3x5TNaQ7N44ejmTx4djwWgBdhq15KVnQMknaGTUFOI794lq56EzMkwY8h/VjG1cbWf
	 ac42iVZzFBj0Xay2RBAbS6F0q2inuS1B1kZ62r1BoIniNBhnHUvRmkHHo8fl3WGDtHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxSK7kyV;
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A504560A2616
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 19:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A504560A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxSK7kyV
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=46DrEW8S5Awn/wv4ZpoqJTVI0wyasDppoRWMlFVKDuo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796583600; v=1; x=1797188400;
 b=IxSK7kyVYZTdVqxoDQwkCH2qHxn/yLzrXAZJMPiRf9brUtrX44w9h7cK769ELWqf0XGvqw7+
 /u0/KIaZwEpPub5Rj+Rf2PXqJHb2wBfwdhaxNb7l/NwmsjAp9o72bbWaerQLextgYqNUe0YWqLu
 12Brd5pRuBgANp0J0ukmY4eU=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id b547b073904bcf81;
	Sun, 06 Dec 2026 19:00:00 +0000
X-Mizu-Trace-ID: b547b073904bcf81
X-Migadu-Flow: FLOW_OUT
Message-ID: <e934d977-c20a-4272-bdc7-8ccaa2e33a8e@linux.dev>
Date: Sun, 6 Dec 2026 18:59:55 +0000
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
Subject: Re: [PATCH v9 22/29] scsi-multipath: update request for terminal
 request queuing error
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-23-john.garry@linux.dev>
 <sashiko-outbox-204064@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204064@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] scsi-multipath: NULL dereference on bio-less request in
>    scsi_mpath_end_request_no_update()
> --
> 
> commit 6015c0421ae4c77548304e8f223ec4e93492aa00
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: update request for terminal request queuing error
> 
> This commit adds scsi_mpath_end_request_no_update() and calls it from
> scsi_queue_rq() when a multipath request fails with a terminal queueing
> error, updating active request counts and I/O statistics.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 93a4545f1dbf7..bec6dd94f3be8 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -614,6 +614,41 @@ bool scsi_mpath_end_request(struct request *req, blk_status_t error,
>>   	return false;
>>   }
>>   
>> +void scsi_mpath_end_request_no_update(struct request *req, blk_status_t error)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct bio *clone = req->bio, *master = clone->bi_private;
>> +	struct block_device *bi_bdev = master->bi_bdev;
>> +	unsigned int nr_bytes;
>> +
>> +	/* Don't generate error logs if we are going to try another path */
>> +	if (blk_path_error(error))
>> +		req->rq_flags |= RQF_QUIET;
>> +
>> +	if (scmd->flags & SCMD_MPATH_CNT_ACTIVE) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_dec_if_positive(&shost->mpath_nr_active);
>> +	}
>> +
>> +	if (!(scmd->flags & SCMD_MPATH_IO_STATS))
>> +		return;
> 
> [Severity: High]
> Can clone->bi_private cause a NULL pointer dereference when req->bio is
> NULL?
> 
> blk_kick_flush() initializes fq->flush_rq with flush_rq->bio set to NULL
> and copies REQ_DRV (which REQ_MPATH aliases) into flush_rq->cmd_flags:
> 
> block/blk-flush.c:blk_kick_flush() {
>      ...
> 	flush_rq->cmd_flags = REQ_OP_FLUSH | REQ_PREFLUSH;
> 	flush_rq->cmd_flags |= (flags & REQ_DRV) | (flags & REQ_FAILFAST_MASK);
>      ...
> }

ok, I can give the same treatment as scsi_mpath_end_request()

> 
> Unlike scsi_mpath_start_request() and scsi_mpath_end_request(), which
> only dereference req->bio when SCMD_MPATH_IO_STATS is set,
> scsi_mpath_end_request_no_update() dereferences req->bio unconditionally
> at function entry before checking SCMD_MPATH_IO_STATS.  If a flush
> request hits a terminal queueing error in scsi_queue_rq() (such as when a
> path is transport offline), this crashes.  Deferring the req->bio and
> clone->bi_private dereferences until after the SCMD_MPATH_IO_STATS check
> would avoid this.
> 

