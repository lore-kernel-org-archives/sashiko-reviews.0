Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648227;
	b=e/AvF5xJiji+tVT1BJ4CJWBSRsR7p4JRbNuc1Gmue/fx8GEOekTTGcumDeBTFsPjOLUA
	 5WqeKUiCZtX30PcJnllzUsR0ReNCGWYVTiPsLmr2jZKscI4gf0C1T+KgKFxzkqCkwGuFP
	 lVtpzU3lG7e6vW9t6QM3OielUeqSQj4C6hKuEf7Q8K48roIENkZ07guQ1sWk2aJHdmhPv
	 XNhHqTUZgLZWeuV/iQGegaZydLMXo98xBey5GnYSSg68QMqDK6zGjoCZ9PyGn0JD0gYL7
	 cQqW/BLQPh+miLNShXJqybTzoFjcT0KF09SPG1GbmIKseM8W4WZkY/TNeA832ES8sSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648227;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
	b=3h5EBBHMy3L4/UtzgSuz+i/hg050vHA1Rhl4ATg8DMnQOebI9Nu4ZT2qkVtP3G4y+AX4
	 XIK5cxrZqqK91K49lnHCjiv7ZaKYc4kNZPBKx7YmqzP/FitT3THa6NG8Sge4VIEyYXUR3
	 xVP//TS6lw0tKd2A2HXGpRUBFWV2lTlilOaQrtwNFMWiTqM5QchnUQxm4ucfMSGFJC6qi
	 GonXR2r2Zc3Q1webyXTTVSs4rwRnWF/6sZp6OGLJo2QvlLqMiYejVsNOVG4quMApvA211
	 3jHYnYL4d9tX0m64g9UDNnumaBo2WV4vjXCsllNNAsFsH7Y4vLYN4mszMaTZnta90Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YCRqFEik;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95D7606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 16:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YCRqFEik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798648225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
	b=YCRqFEikymr/ZphfbawnZBSiTI53TRYAQncZBfqvdf+XtQA8B/5uP+NrzgLiuovMcfeHNp
	e3xhIJyIeLYli/ORT6GIPxbEGjX4gHB3T0L3TEts09f/c8qWhlTl7IaLARetm6jCFiPcmL
	818l5dqnct7KDbti7sooeaUB3WSaf1o=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-459-wUcQXtJMM4WEwwpyc_eNQw-1; Wed, 30 Dec 2026 16:30:12 +0000
X-MC-Unique: wUcQXtJMM4WEwwpyc_eNQw-1
X-Mimecast-MFC-AGG-ID: wUcQXtJMM4WEwwpyc_eNQw_1798648209
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f16611b2f6so1664819f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 08:30:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648209; x=1799253009;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
        b=mUkRPSrvYBYDdC59ZO9aCz/1C9I4XkYOa7Uh67vCkUZWZWQOTTqp5lVaBRrZOvGbDg
         86Gaa/0rd6N8UtqfSrLa+58RIrdKQGtidk2VQdbXxNKh19SkqDqpu7+S7dHiwwp78Dou
         YgnVFAc7uF2qhZorWkaX++tflfVmuMtomGHwax+8JP6Q2ZDtb7m3wZqiWW0uGc5IS414
         eIlXvqvpmFF04xQekkX/kMAbCTcop7yMJmPbZVkrPAr0Y6gXlaJtPJ5qFs9GjZm/3WqP
         8BcrR6RsKaftaXG1531c7iK6Cum09Nc55tBaMeNTFa1S+z5uxkrdSDfi5AwAR/qnVVQL
         cGvg==
X-Gm-Message-State: AB4q+uEMxiE6pUOiF0FO5Prvo5VsGo3cUDsxjcLt8NbH0pk5sMBIAhck
	6QXmiczqW0iH/utO1AL07MeRFLw6hZ8D7Y+0Zb2FrWQFdDvJJhppy50oHCGtej4/riDBk0NpzOF
	lRyQTioPJe3BUdM6/0KWyrPffs2hfeRPbS3z65hqBJxKxQPE28Xf4KoFdCveTAzAXpeHZ8X6K8T
	tpKckMyotioUUL2clgjMyHKky59gPJgVoPIU1xpcv4xYm/Z4U=
X-Gm-Gg: AZFdTZdMAtRCLniNqtQrbdcmfzvp3Aui/qbz5JK9dhXKA1+m5m8i9Q2uXWYOGGeP5qH
	dYPyC56VWWBLgsgsqT6Fg9CVxr0Y5LDRE+RZj1RbOGN3FepXz3eNwHS1NXnRMegRJlI0a3uFC1L
	32l2h6OQ5kppOOEhDY7N3UR21/cKSKDUczRzEfKmGRKJt4yY5S8wm/CDFh8VEL5Irg7DycBkb/X
	4lNeg7D75Z08WrTE3QKipQYS430cyOuQsDw4fCvnpwO+pH9s/cWEprnN8jZUWKQ8Ov6OYPaWtaM
	tyxEnSOViDUmcCCwemUHYUCG6bFCa2CvZL392B75J04NmS0ZZ2nn8xFjq1ztiQVHo/9ZPNTFRhk
	e0I0KYX0cj6G7qu1QPZEIu2Sv9reCGsllOMD+bdxEm+rlmHCMYxD6
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr326103265e9.12.1798648208434;
        Wed, 30 Dec 2026 08:30:08 -0800 (PST)
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr326102935e9.12.1798648207837;
        Wed, 30 Dec 2026 08:30:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm15165197f8f.12.2026.12.30.08.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:30:07 -0800 (PST)
Date: Wed, 30 Dec 2026 11:30:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: Shahar Shitrit <shshitrit@nvidia.com>, virtualization@lists.linux.dev,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v2 1/3] virtio_pci: Use GFP_ATOMIC under admin virtqueue
 spinlock
Message-ID: <20261230112908-mutt-send-email-mst@kernel.org>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
 <20261229161905.37776-2-shshitrit@nvidia.com>
 <sashiko-outbox-293054@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-293054@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1hKp7r8X0aSMLVX-IzDkJ7Zkux-Q8grfEuwhQRdUWos_1798648209
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 04:18:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] virtio_pci: GFP_ATOMIC indirect fallback causes unbounded
>   ENOSPC spin loop
> --
> 
> commit 1ea87e9b41d9fdd04e4e806eda990d638f4c3992
> Author: Shahar Shitrit <shshitrit@nvidia.com>
> 
> virtio_pci: Use GFP_ATOMIC under admin virtqueue spinlock
> 
> This commit switches the virtqueue_add_sgs() allocation in
> virtqueue_exec_admin_cmd() from GFP_KERNEL to GFP_ATOMIC so it does not
> sleep while holding admin_vq->lock with interrupts disabled.
> 
> > diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
> > index 28ccb2130e277..78b9972fbb169 100644
> > --- a/drivers/virtio/virtio_pci_modern.c
> > +++ b/drivers/virtio/virtio_pci_modern.c
> > @@ -101,7 +101,7 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
> >  		return -EIO;
> >  
> >  	spin_lock_irqsave(&admin_vq->lock, flags);
> > -	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
> > +	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_ATOMIC);
> >  	if (ret < 0) {
> >  		if (ret == -ENOSPC) {
> >  			spin_unlock_irqrestore(&admin_vq->lock, flags);
> 
> [Severity: High]
> Can switching to GFP_ATOMIC inside the unbounded -ENOSPC retry loop turn an
> indirect descriptor allocation failure into an infinite busy-spin?
> 
> VFIO live migration (virtiovf_read_device_context_chunk() ->
> virtio_pci_admin_dev_parts_get()) passes scatterlists of 256+ order-0 pages.
> alloc_indirect_{split,packed}() kmalloc 32 bytes per SG entry, so GFP_ATOMIC
> cannot reclaim or compact for these multi-order allocations under pressure.
> 
> When indirect allocation fails, virtqueue_add_{split,packed}() fall back to
> direct descriptors and return -ENOSPC when vq->vq.num_free < total_sg.  If
> total_sg exceeds the ring size, the cpu_relax() loop spins forever without
> cond_resched(), causing a soft lockup and starving vp_modern_avq_done().


> Could the -ENOSPC path yield or bound retries when direct descriptors cannot
> fit, instead of spinning indefinitely?

preferably wait until some are consumed.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229161905.37776-1-shshitrit@nvidia.com?part=1
