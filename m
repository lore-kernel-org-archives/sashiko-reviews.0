Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400169;
	b=Z2OePQXvrO2ZlnKobArZp+6iqulPTTU9njhwicM9zGm45UiTqyOgwm3n3sFA9OhOBpDp
	 haARFpdI6PKrA6xngiG6Lz3XvidzN3ud3cUefjlEsA7GrqU0W3DvTr0QU3Qhyw/8FzkVp
	 zY6VDTyu3zgmpuj3VYe3PuMCShNM7UxW5t+LOyVThWgGsi5UCkwAwqvaCoPdjFZ1kmSTE
	 NjwHBnlRd2NxUvuEcL1Z3FEy2uwuy89mxLNrKnvaLQ2g645+k6xjuhUIx/DW+7dt1ntTH
	 lwyPIioiZ/sJ/8XTS9k7tnaGRUcfQBmPMYaZJs70fQHPPIFnp9Od/AOG4+3FExrXYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400169;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Ardt3n8HlUeApMhNSgWRKvJk1BGjE1l9qo+rbMVbH5A=;
	b=hXcT7VBSFDofHdBRZwmSuttNDXZSN1oDo9XP9JtcK4A990R3G5EirLllAV2PNl1ThfZP
	 ohsg/2rQ+hnGY5MlKvRvX8OA8+Ok9Qn2Ys0qQL6Okau45tHj4bVROQumUzXF0WOvKC6VN
	 ySrNjDyoz6udVP8k4g96dRgOXSQun75R0GslJC6hxofdHrfeOnUYPU1+/n2wDPG0YiBZQ
	 +M5CrD+E1EoEkbLkrmS28SxbBJ0RYRmwP4w8RgvDn3g9w7BxqnQ4HQkqyW4vZkCcnyYME
	 FUpzN08rTJDnodyeygvT4jnyICXmYtEU4Q68Xa4O4ZkW/5aMvwO4xTAlUe4IHQkrrzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dJVT48xn;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C1BB606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dJVT48xn
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 1CA4620B716D; Tue, 15 Dec 2026 21:49:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1CA4620B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797400168;
	bh=Ardt3n8HlUeApMhNSgWRKvJk1BGjE1l9qo+rbMVbH5A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dJVT48xnSPwHjyJifMDE5tLjZRCzPjm72zl4jsJCANVOD19G5ziN9VsgUIsVybt2I
	 /Oi0oqDwfoZP+fxXG6X75A4xYuOLpJ1P/Opfq9VTeSYtL25P4bL2somXI19VMWz1uP
	 ndo6UJOqfVF1a2ZNXWH5NQezvj14bcPeWm5SXEIE=
Date: Tue, 15 Dec 2026 21:49:28 -0800
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Message-ID: <ayImaC++mlqAPrAw@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
 <sashiko-outbox-255872@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255872@kernel.org>

On Tue, Dec 08, 2026 at 06:34:54AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: storvsc: missing lower bound on max_xfer_bytes in
>   storvsc_probe()
> --
> 
> commit 29b26f8f0b5d8af3e913d7fe7089c6a96db973d4
> Author: Shradha Gupta <shradhagupta@linux.microsoft.com>
> 
> Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers
> 
> This commit rejects VMBus packets whose length overflows or exceeds
> VMBUS_MAX_PACKET_LEN in vmbus_sendpacket_getid() and
> vmbus_sendpacket_mpb_desc(), and caps max_xfer_bytes in storvsc_probe()
> so storvsc requests fit within that limit.
> 
> > diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
> > index 58b6ae96d03ff..3ee526788f7a5 100644
> > --- a/drivers/scsi/storvsc_drv.c
> > +++ b/drivers/scsi/storvsc_drv.c
> 
> [ ... ]
> 
> > @@ -2063,6 +2075,7 @@ static int storvsc_probe(struct hv_device *device,
> >  	 * protecting it from any weird value.
> >  	 */
> >  	max_xfer_bytes = round_down(stor_device->max_transfer_bytes, HV_HYP_PAGE_SIZE);
> > +	max_xfer_bytes = min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
> >  	if (is_fc)
> >  		max_xfer_bytes = min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);
> 
> [Severity: Medium]
> Can max_xfer_bytes still bypass the STORVSC_MAX_XFER_SIZE cap when the
> host reports max_transfer_bytes smaller than HV_HYP_PAGE_SIZE?
> 
> In that case round_down() produces 0, leaving host->max_sectors set to 0
> and host->sg_tablesize set to 1.  When scsi_add_host() runs,
> scsi_add_host_with_dma() overwrites a zero max_sectors:
> 
> drivers/scsi/hosts.c:scsi_add_host_with_dma() {
>     ...
> 	shost->max_sectors = min_not_zero(shost->max_sectors,
> 			dma_max_mapping_size(dma_dev) >> SECTOR_SHIFT);
>     ...
> }
> 
> Because vmbus_device_register() sets a 64-bit DMA mask on VMBus child
> devices, dma_max_mapping_size() returns SIZE_MAX on non-SWIOTLB
> direct-DMA guests, turning shost->max_sectors into UINT_MAX.
> 
> Since storvsc sets virt_boundary_mask, scsi_host_alloc() also sets
> shost->max_segment_size to UINT_MAX, letting a single-segment I/O larger
> than STORVSC_MAX_XFER_SIZE (such as a >256 MiB hugetlb slice registered
> as an io_uring fixed buffer) reach storvsc_queuecommand().
> 
> vmbus_sendpacket_mpb_desc() then returns -EINVAL.  Since
> storvsc_queuecommand() only handles -EAGAIN, it leaks the kzalloc()
> payload buffer and returns 0 without completing the command, hanging the
> request because storvsc_eh_timed_out() always returns SCSI_EH_RESET_TIMER.
> 
> Enforcing a non-zero lower bound on max_xfer_bytes (such as
> HV_HYP_PAGE_SIZE, or failing probe) would prevent host->max_sectors from
> being left at 0.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208061221.755016-1-shradhagupta@linux.microsoft.com?part=2


This problem already exists before this patch, but I will fix it in this
patchset after some confirmations from the StorVSP team.

Regards,
Shradha
