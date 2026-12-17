Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517722;
	b=ZSfufdPt756xHkunb056rhHMFhEESdBUgJx5qx/GGb2raeIHCuJDhK1PJqNZVoc6VXCS
	 eSePc7vRPfk4yADggGrQJIwHMAPMOTZxDagmYBBWeQNuI4we/n7jgUwtcOKYWAZGCCOWY
	 l39UXeNytO0zir0I8wGvNE6AaKC66qrHifhg55oeIkZYtcT7ew/5Jdbd3SVkshVgpm/yb
	 I/5DnlDt/5EtMHwFirWYs6MiDMIBKA13UcYIdckh5U5R/0sMPnl0m0FSRN7GrytQ9nQuk
	 c8og5m1ps2ZF/Xc0b6IE4fuz/m1BoDVUm1gXRXS94jZNs1wSTGU9yB83eYV2aD85+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517722;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=rHbMv+7sHlfwMrSkwVG8AAYd1AwxYnnkY67p5O6Mxnc=;
	b=c6qB+hzR8Oa6j0QqV/0QskNecz6sYldlGO2tRfgm2/xjGHxi6Tq4XED4uSkUnNbf+KEx
	 ix3VmYKIaczpFQlcb5P/q2985cOQZiaN66Z0TGwhH4XxxHTUGHhg+SXJGBSAhJNwfNctF
	 D8VdqXXCnP1C2dM/LfAzGAPFaQNhowg89mCrzxrrcTfF2vTfygq4+v29zTSMGuUKRg1rf
	 aRNBLkRgksGShNkqUunH91w3IK6cyz+4MRuNiWMEL5YCFtRNvZ6q7v/yO32/uujRisaPB
	 o7cSHm5HEZMDB9b/ZsMCFUKR8rDoL7CXigt9Ue2VJLActJMPkwD/KdM5CBD9bYQ+zsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Aj6bnt/M";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0F5606A33C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0F5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aj6bnt/M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797517720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rHbMv+7sHlfwMrSkwVG8AAYd1AwxYnnkY67p5O6Mxnc=;
	b=Aj6bnt/MT0uGjOyPmA0t3WiS82KILHw6RM7cvNjpQeqTeo6D0z/2RaZwhue1Hd1la4hX+K
	vuQI+CQeRuLqlhFBDcD8eUvcw9KoxbPQVRVnK9Bod70lrP0XBC7u7CKpTAwsrqoZdmF7p/
	KfJ13uylD3A4xG/lo0x6YeO4s53HiKA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-552-64tUnBBWPFOiRy1wXEagYw-1; Thu,
 17 Dec 2026 14:28:38 +0000
X-MC-Unique: 64tUnBBWPFOiRy1wXEagYw-1
X-Mimecast-MFC-AGG-ID: 64tUnBBWPFOiRy1wXEagYw_1797517717
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7BBDF1800544;
	Thu, 17 Dec 2026 14:28:37 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.31])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E6346180034F;
	Thu, 17 Dec 2026 14:28:35 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:28:33 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [RFC PATCH 3/3] virtio-blk: Support device_id and scsi_name
Message-ID: <ayPxkUraWh7LOViu@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-4-kwolf@redhat.com>
 <sashiko-outbox-274091@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-274091@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: j2UDv8zUEWg80e7kAsgjIrRM0Dw9tbwOn1p5Sz2joHw_1797517717
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 16.12.2026 um 23:09 hat sashiko-bot@kernel.org geschrieben:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Critical] virtio-blk: virtblk_attrs_are_visible() reads config before
>   feature check
> - [Low] virtio-blk: missing Documentation/ABI entries for device_id and
>   scsi_name
> --
> 
> commit df1adb10c4e21510df78d95eb168732b7eeca767
> Author: Kevin Wolf <kwolf@redhat.com>
> 
> virtio-blk: Support device_id and scsi_name
> 
> This commit generalizes virtblk_get_id() to take an identifier type and
> exposes device_id and scsi_name sysfs attributes when
> VIRTIO_BLK_F_EXT_GET_ID is negotiated and the corresponding length is
> non-zero.
> 
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 5eefd2ee7df2d..8d55bb8ed9ec6 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> 
> [ ... ]
> 
> > @@ -1220,6 +1254,8 @@ static DEVICE_ATTR_RW(cache_type);
> >  static struct attribute *virtblk_attrs[] = {
> >  	&dev_attr_serial.attr,
> >  	&dev_attr_cache_type.attr,
> > +	&dev_attr_device_id.attr,
> > +	&dev_attr_scsi_name.attr,
> >  	NULL,
> >  };
> 
> [Severity: Low]
> Should these new sysfs attributes (device_id and scsi_name) be documented
> under Documentation/ABI?  Documentation/filesystems/sysfs.rst requires
> all new sysfs attributes to have ABI documentation covering their format
> and visibility.

I skipped this because none of the existing sysfs attributes in
virtio-blk are documented there. If documentation is desired, it should
probably be added for all of them.

> > @@ -1230,11 +1266,25 @@ static umode_t virtblk_attrs_are_visible(struct kobject *kobj,
> >  	struct gendisk *disk = dev_to_disk(dev);
> >  	struct virtio_blk *vblk = disk->private_data;
> >  	struct virtio_device *vdev = vblk->vdev;
> > +	u8 len;
> >  
> >  	if (a == &dev_attr_cache_type.attr &&
> >  	    !virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
> >  		return S_IRUGO;
> >  
> > +	if (a == &dev_attr_device_id.attr) {
> > +		virtio_cread(vdev, struct virtio_blk_config, device_id_len,
> > +			     &len);
> > +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> > +			return 0;
> > +	}
> > +	if (a == &dev_attr_scsi_name.attr) {
> > +		virtio_cread(vdev, struct virtio_blk_config, scsi_name_len,
> > +			     &len);
> > +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> > +			return 0;
> > +	}
> 
> [Severity: Critical]
> Can this call virtio_cread() past the end of the device's config space
> when VIRTIO_BLK_F_EXT_GET_ID is not negotiated?
> 
> virtblk_probe() calls device_add_disk() with virtblk_attr_groups for every
> device, so virtblk_attrs_are_visible() runs regardless of negotiated
> features.  Devices without VIRTIO_BLK_F_EXT_GET_ID (or later config
> fields) can legitimately expose a config space smaller than 60 bytes.
> 
> On modern virtio-pci, vp_get() hits BUG_ON(offset + len > mdev->device_len)
> and crashes the kernel during probe.  Checking virtio_has_feature(vdev,
> VIRTIO_BLK_F_EXT_GET_ID) before virtio_cread(), or using
> virtio_cread_feature(), avoids reading past the config space.

Will fix.

Kevin

