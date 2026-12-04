Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380365;
	b=TEfxhNobi61joWgigXiit5aiD5t/oH4eQrFzr0VfIQYB790yd0RmdPeB2DxDVq4aX/vW
	 DQz6hjRXV9OESZd6gZcznHtX+J3Tnqvs5ijNVNevwjC+8pPXQ6+o4Jf7qRupgKyl337Zo
	 gZUR73XBmCQZL13wH+MwyNZZoV8qccF6Y9Tq+G1lNVjL4Vzfsn/QQQeQ08dGIpQBeOl+q
	 IsQw0DlD6rxA6SnO8tonAj2StiSZH29eNHZjjldh2cumxpzfM7T6HiQBS7TXaPBXeR15+
	 /ELYatH1Nqxe3uT6xa6Ntu4fvGYTa/fBElNdG8Zrzwo97Kx/rNbSdOa9euHoM+5V6kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380365;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=UwAFvs99O8iz3W0CS6HOfcFLoG794hw/nAu91DOWv/8=;
	b=idIqtExQaOjjyO6o71N2UqPIcCOq4wqMIwSFUMdgZuj6RlnU2qsLJgNkbLQ/btayRdq8
	 z2wzKhJQbGIM3QeSzzuUXS4uhlnZVTPdd172IJc8uwJFi5tkDqEV6yH7RfM/VMc+/baEq
	 1PHDIOrQ4S1uVJv8wN8p1UvemNE/ZHZHwSS6srzxhEef4+zUZCLG14q3Kj1NJ/2fDCVt6
	 Q9KXS1+1MWxldVtwgJWdctfh6FVbErwMRNWqhQNHfPoQEo+uOWmXYt4wMN79MuSJejCOf
	 geLnou2UPzhrMGwbydXbeCZ/j7FiOhq9TbMGWVdBd/s3bBA1QoixhLYFmwb4ryj7zQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZAyKBkJO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B574606A330
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 10:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B574606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZAyKBkJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796380364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UwAFvs99O8iz3W0CS6HOfcFLoG794hw/nAu91DOWv/8=;
	b=ZAyKBkJOGQeAWVJ0n32CIKXPEEIBBpiv0ZocOJ28kE+PLj8ysXO+ZAOIDhHb/xrfvBS5UQ
	yvcrd0a+dL4OMX5SaSrY5+u6C17ymIyjnOdCLT98D92I1/Blp3Neb8YGGoBUQcSIp3ZUDe
	ICR7k1JINBb3txyG6wIjRpOLSGOIVgE=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-226-FpiAeU5sOOqkfwtw4q7wiA-1; Fri, 4 Dec 2026 10:32:41 +0000
X-MC-Unique: FpiAeU5sOOqkfwtw4q7wiA-1
X-Mimecast-MFC-AGG-ID: FpiAeU5sOOqkfwtw4q7wiA_1796380360
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so5586445e9.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 02:32:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380360; x=1796985160;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UwAFvs99O8iz3W0CS6HOfcFLoG794hw/nAu91DOWv/8=;
        b=CA/N3Y965x5bpA7KOSyEe2L3fI2ZiPPm1j3fwU09dNghQOKDSElRVTrKB8XvSSmRGB
         kL13F2AnFY+/PJ/Pq4xukG/5Qs5WmywZ3ZRk8DXTHYeEtb3tmqD7ZI8y63n5CRFOLgfJ
         VfLr6MHD8J+T2mtYn4nODBdwVtnk47rUxb5skgdbro3wA31LAt24eXX8mxy1St1uuRMf
         QQUkrZboI8ooK7b+9tY09N5fP3ZT3nwKI5ortzj5ThBLYg7CjmAZaFWeCq6DrNvOiDDP
         94ZcrZd40Aitacpi93NSLx1Qmv97zMB2YLmwgcWVYbAhRKcnsDX+Ple0bDLLhoSKVPo4
         D1BA==
X-Gm-Message-State: APuU4Z/MFNMCo0850usZjO5XnAbChU3EWMtPrbnupeGWSndgq5gc+11s
	46Is35PtV1lqU8yAQpO7R+tN/+NMrTutdBZ6tN0oAEeOEO1CXLzCP7pWTQ2nY6nkYzWXqPGRK9O
	B4xpOj87aaqqf66QRSCYV3hkJvXk5FvOJsi6JdhsysmAkGHAA+4/hbYMG0TsE2B9IkgnCUhEhxg
	LndFgZsNGt7DO3MWt471Az1Fm8vhMvMsbUfyXCnR38B2CLkwg=
X-Gm-Gg: AZFdTZdWmN8Bi9+4HJvTYuLzd9rpu7kyIC9n2RXZjSuukONrDBZW0QBaWUJz6cd6Uq7
	EqMliDATFg0k1TX6Ee+eogoDFkQaBM6yZ94t254uw5GQ0loLKuLxclN5SKjHgR6Rxc9E/h2sJJ5
	ZBvje5ri6z4eCQzrxIq6iVoo5dzNE+d8IsQKTOHXG+S6VYeg5zaua0RFDnPxoVnLTRhS9uSYloJ
	2JFGWCaTUZvtRUjqwalgGDxSZdpP8vHv5s0Ng4rJGMHBZAVvUBNBq/vFxrqzd3zcRW4l52xy3W9
	uKNCDBW015VeuombQZlCFqqJWlZl1iTzMTuaGeSd1qCcZMp2Pq21x0Soq1zqOFaUf8ABctCjwYz
	X+RNBda8BnBaE2ys94uyRWnQhMw7YnmN7qc7R07j1VA==
X-Received: by 2002:a05:600d:12:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bbeb8dd849mr22138075e9.24.1796380359902;
        Fri, 04 Dec 2026 02:32:39 -0800 (PST)
X-Received: by 2002:a05:600d:12:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bbeb8dd849mr22137555e9.24.1796380359256;
        Fri, 04 Dec 2026 02:32:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea298de4sm34975165e9.1.2026.12.04.02.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:38 -0800 (PST)
Date: Fri, 4 Dec 2026 05:32:36 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v6] vfio/pci: expose ACPI _ROM through a device region
Message-ID: <20261204053151-mutt-send-email-mst@kernel.org>
References: <fc3a67c19998f3fbfcfa3511a87a56f07697c9a1.1796376699.git.mst@redhat.com>
 <sashiko-outbox-249587@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-249587@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0Tom3fYttWHegN6lH5tdMrRtgJzyihYTcvqs5RN3-1c_1796380360
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 10:19:57AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] vfio/pci: use of undeclared args in vfio_pci_acpi_rom_rw()
>   breaks build
> - [Low] vfio/pci: unbounded pos in vfio_pci_acpi_rom_rw() wraps on
>   32-bit ACPI _ROM
> --
> 
> commit 89f4506412531a6bddab13afe01a5db3c586ee11
> Author: Michael S. Tsirkin <mst@redhat.com>
> 
> vfio/pci: expose ACPI _ROM through a device region
> 
> This commit exposes a PCI device's ACPI _ROM method through a new
> read-only VFIO device region (VFIO_REGION_TYPE_ACPI /
> VFIO_REGION_SUBTYPE_ACPI_ROM) so userspace can read the option ROM
> contents.
> 
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index df88480876815..f9c225b0bc72e 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> 
> [ ... ]
> 
> > @@ -198,6 +201,85 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
> >  }
> >  EXPORT_SYMBOL_GPL(vfio_pci_core_do_io_rw);
> >  
> > +#ifdef CONFIG_ACPI
> > +static ssize_t vfio_pci_acpi_rom_rw(struct vfio_pci_core_device *vdev,
> > +				    char __user *buf, size_t count,
> > +				    loff_t *ppos, bool iswrite)
> > +{
> > +	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> > +	struct vfio_pci_region *region = &vdev->region[index - VFIO_PCI_NUM_REGIONS];
> > +	u64 pos = *ppos & VFIO_PCI_OFFSET_MASK;
> > +	struct acpi_object_list params = { ARRAY_SIZE(args), args };
> > +	struct acpi_buffer result = { ACPI_ALLOCATE_BUFFER, NULL };
> > +	union acpi_object *obj;
> > +	size_t available;
> > +	/*
> > +	 * ACPI limits requests to 4K, and some FW seems to only handle
> > +	 * full 4K aligned blocks. See
> > +	 * ad4a36263535 ("drm/nouveau/bios: split out shadow methods").
> > +	 * and
> > +	 * d1626a965141 ("drm/nouveau/bios: fetch full 4KiB block to determine ACPI ROM image size").
> > +	 */
> > +	size_t skip = pos % SZ_4K;
> > +	union acpi_object args[] = {
> > +		{ .integer = { .type = ACPI_TYPE_INTEGER, .value = pos - skip } },
> > +		{ .integer = { .type = ACPI_TYPE_INTEGER, .value = SZ_4K } },
> > +	};
> 
> [Severity: High]
> Does this compile with CONFIG_ACPI enabled?  params references args and
> ARRAY_SIZE(args) before args[] is declared.  Moving params after args[]
> would fix the build failure.

Ugh. Should teach me not to try hand editing the patch right before
sending( 
Pls ignore will retest and resend.


> > +
> > +	if (iswrite)
> > +		return -EINVAL;
> > +
> > +	if (!count)
> > +		return 0;
> > +
> > +	if (ACPI_FAILURE(acpi_evaluate_object_typed(region->data, NULL, &params,
> > +						    &result, ACPI_TYPE_BUFFER)))
> > +		return -EIO;
> > +
> > +	obj = result.pointer;
> > +	available = min_t(size_t, obj->buffer.length, SZ_4K);
> > +	if (skip >= available) {
> > +		kfree(obj);
> > +		return 0;
> > +	}
> > +
> > +	count = min(count, available - skip);
> > +	count -= copy_to_user(buf, obj->buffer.pointer + skip, count);
> > +	kfree(obj);
> > +	if (!count)
> > +		return -EFAULT;
> > +
> > +	*ppos += count;
> > +	return count;
> > +}
> 
> [Severity: Low]
> Should pos be bounded before passing it to ACPI _ROM?  Because
> VFIO_PCI_OFFSET_MASK allows 40-bit offsets up to 1 TiB, a read at an
> offset >= 4 GiB passes a value above U32_MAX as Arg0.
> 
> ACPICA truncates values above U32_MAX to 32 bits on 32-bit DSDT tables
> in acpi_ex_truncate_for32bit_table(), and casts buffer field offsets to
> u32 in acpi_ds_init_buffer_field().  An out-of-range read can therefore
> wrap modulo 4 GiB and alias offset 0 instead of returning 0 or -EINVAL.
> 
> In addition, adding count to *ppos in the final 4 KiB of the 40-bit
> offset range can carry into VFIO_PCI_OFFSET_SHIFT, though this is
> currently harmless because ACPI _ROM is registered last.  Rejecting
> offsets above U32_MAX (or capping below 4 GiB) avoids both issues.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/fc3a67c19998f3fbfcfa3511a87a56f07697c9a1.1796376699.git.mst@redhat.com?part=1
