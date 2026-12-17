Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516988;
	b=bi+oqAHRP9AN5zFX2OA5ll4DqKHr5+aXhdqO/QtJ0LkTwCyVb/C2NPTMz3IMvejPqvYR
	 FdMvgmAdyoAiaZf8Q2mM43pusgtbFBO+AAMY6K+ymwgoXRlL6xzn3406QIio9jjfe3ELU
	 ECHxrru+nkNee2HHt0h/gBt/087cFjQ64+evFmg6Rn+rzVOPgBLUbytoWaUIAQILqJU99
	 5mXLqscR9q9qeZ8XrYFk7wSi957ZxTUsP6O3jY4wBMPM9Xbn5/4Lz5DuR4n5CrEVYg9Eq
	 JsHJN+FACyHkwW2kLUyTJZUdiuiCzHqhX2AIq74SWH9vUNRuNe5tlLp3eSKMFjzsRfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516988;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=HsxEGFGKx5qeMFD9QVkcGckRrq5Nw5jWMZJQ0XkP47w=;
	b=nZw0ADtSaAzQHKSJk7UEr6owzsezuf6l3ZsLsZcmRlV+Y60M/YKNOMCZKgeA437kB3zJ
	 ZCz/vspzjWfWEF0HwAry3OZGyItRnTnripaw/fAvnWjEE8Utm/pDwJRFlx9abP4N+hArv
	 UqFxZ55S0IqsUTYpBhE0u8uTHiKXkH4J9XECsGxvVEXI3HRCvbWtZvp1cRvMxKCj0LZ1Y
	 HCZFpQZf4vULmF1fR2Q+JuAMh1RJJGLDOCigSSChhykLkaXtaItPiiWzk2m6zAjy4lJp+
	 59qzdRMWDmJx+DHOwM7/ZrmhbaJW0lIMAQuue9aXjAxHUn5MlSIyPs4sKq3bvI21Faw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OlAdU0eT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8499606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8499606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OlAdU0eT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HsxEGFGKx5qeMFD9QVkcGckRrq5Nw5jWMZJQ0XkP47w=;
	b=OlAdU0eTsgMVNbwjOACxsOPUJGf6co3OVrNul/CXL/K8Jt9qpXm6MUUFNukaK2S/E9C6vR
	hXN2qTne6rJqsZ3V0a2PHJBLju4ApiCUQVVq5LQwOlwFe81RC6/P9efacwRjTLOQC7MqZr
	mVlzj+Sfz4tu+3oHF3rVGAnlufMBqnw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-257-_yzapqyQPFKIYmB1vu7FwQ-1; Thu,
 17 Dec 2026 14:16:24 +0000
X-MC-Unique: _yzapqyQPFKIYmB1vu7FwQ-1
X-Mimecast-MFC-AGG-ID: _yzapqyQPFKIYmB1vu7FwQ_1797516983
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 84E451800488;
	Thu, 17 Dec 2026 14:16:23 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 025F7436;
	Thu, 17 Dec 2026 14:16:21 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:16:19 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [RFC PATCH 2/3] virtio-blk: Support long serials
Message-ID: <ayPus0DFTi_IPNCG@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-3-kwolf@redhat.com>
 <sashiko-outbox-274093@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-274093@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mXe0BtNf063KtUK_qbXz5C7O085FW3ZTLL2Msx1mND4_1797516983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 16.12.2026 um 23:10 hat sashiko-bot@kernel.org geschrieben:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] virtio_blk: serial_show() virtio_cread() races with PCI
>   device reset
> --
> 
> commit 8df581e75a803775d21691cc567f1a78aa91422f
> Author: Kevin Wolf <kwolf@redhat.com>
> 
> virtio-blk: Support long serials
> 
> This commit enables VIRTIO_BLK_F_EXT_GET_ID and reads serial_len from
> virtio config space in serial_show() so virtio-blk can retrieve serial
> numbers longer than 20 bytes.
> 
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 9b51806489cd4..5eefd2ee7df2d 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> 
> [ ... ]
> 
> > @@ -932,13 +932,25 @@ static ssize_t serial_show(struct device *dev,
> >  			   struct device_attribute *attr, char *buf)
> >  {
> >  	struct gendisk *disk = dev_to_disk(dev);
> > +	struct virtio_blk *vblk = disk->private_data;
> > +	struct virtio_device *vdev = vblk->vdev;
> > +	u8 len;
> >  	int err;
> >  
> >  	/* sysfs gives us a PAGE_SIZE buffer */
> > -	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
> > +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID))
> > +		virtio_cread(vdev, struct virtio_blk_config, serial_len,
> > +			     &len);
> > +	else
> > +		len = VIRTIO_BLK_ID_BYTES;
> > +	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
> > +
> > +	/* Unsupported? Make it empty. */
> > +	if (!len)
> > +		return 0;
> >  
> > -	buf[VIRTIO_BLK_ID_BYTES] = '\0';
> > -	err = virtblk_get_id(disk, buf);
> > +	buf[len] = '\0';
> > +	err = virtblk_get_id(disk, buf, len);
> 
> [Severity: Medium]
> Can this virtio_cread() race with a PCI device reset?
> 
> During a PCI Function Level Reset, virtblk_freeze_priv() leaves the queue
> unfrozen (only quiesced) and resets the virtio device, after which
> pci_dev_save_and_disable() disables MMIO BAR decoding.  Without reset
> synchronization, a concurrent serial_show() reads the disabled BAR:
> 
> CPU0                             CPU1
> pci_reset_function()
>   pci_dev_save_and_disable()
>     virtio_pci_reset_prepare()
>       virtblk_freeze_priv()
>         blk_mq_quiesce_queue(q)
>         virtio_reset_device()
>       pci_disable_device()
>     pci_write_config_word(...)
>                                  serial_show()
>                                    virtio_cread(..., serial_len, &len)
>                                      vp_get() -> ioread8()  <-- reads 0xff
>                                    virtblk_get_id(disk, buf, 255)
> 
> Reading the disabled BAR violates PCI reset quiescing, can trigger PCIe
> Unsupported Request errors, and returns 0xff (255).  serial_show() then
> skips the !len check and queues a 255-byte VIRTIO_BLK_T_GET_ID request
> that fails once the queue unquiesces instead of returning an empty string.

This is not the only place that reads the config space from a sysfs
attribute function without synchronisation: The same pattern is
pre-existing for cache_type_show/store().

If reading 0xff is the only effect of an invalid access, serial_show()
still does the right thing. Requesting 255 bytes is allowed and a
correct device will supply a NUL terminator, too, that ensures that we
don't read garbage up to the 255 bytes limit where we put the NUL
ourselves.

It's worse in cache_type_show(), which will run into a BUG_ON(). I
suppose an ignored config space write in cache_type_store() could even
lead to an inconsistent state between device and driver/queue and
eventually data corruption on power loss.

> Caching serial_len during virtblk_probe() or synchronizing config reads
> with reset would avoid this race.

Caching serial_len would indeed be the easy solution here. Considering
that cache_type is affected, too, and it has a write side, for which
caching doesn't help, I suspect that we'll need a solution that actually
properly synchronises things and lets sysfs handlers wait until the
device is ready again. It feels a bit out of scope for this series,
though.

What is the preferred way forward here?

Kevin

