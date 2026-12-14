Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288974;
	b=nJfcI4t4a6jd8emRBkjx5NpPZwgqsT4wLdAOWkAagaaGyTQ7XnnHXIcxgDtmCp4TJuBC
	 VRrB3i9oDiXciSgq9EiVJuikpwR6mUfzz4a9RdrOQjV6QAfQBTwgyOUz56o8GkGZ+Yx9f
	 uig/bA0aXQs11gspYoq12FqZGZmOfl3PcFw2USDpfbauCUT7JMUaDNZZ1IAzDsmQ3OLCU
	 Ct/5t3wJtX8mRHDQAL8oKGPWztHhsZZkfTJax1IgBN5qzBD6/37OI1P/QWxmud4H2YGTl
	 KVRft2eZuNdaei/Yd+j2HhtzbTMmG8zAyeGfRx0xs5AYDP+0GY4rY05nyEWvhYbJj/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
	b=qZgcx2nlBi8/JUyd0FX2csjPrbtg03Nhw0MbWyGiUSCSmZfxo3CSdDt53ZSGF27UJBYO
	 DDJGy6kHg5snvSXsTO0+y+QPAGI4YSFaJ98Mb4ogrPXJSaleGOij7AlCKurNF8Qx4SS5Z
	 wIJopUiwwLsBqDy52MKAvYq49ETBhYsuhA9L76AlzDu7tozwRnmSl2o/8kJz3NZNKJoJp
	 5N094S3ZNCMbSr1CItRRBdjlp5D2PXwCICXZ6wsY7HtbjLKL9LuVtY4WmwmWjrr7A+x/E
	 btYCfNptM/PWTWbZ9YtT1IJo82jlrHdLcilmVZ4skCHuqDzcQ79VF8VPik/zkB9+Kgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EF6ebJMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D65606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 22:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EF6ebJMK
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57ed77076aaso53069b6e.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:56:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288973; cv=none;
        d=google.com; s=arc-20260327;
        b=VjXJkoW7YXPY+XdRYkwDd6hQG3kwCew4iJvzjWEeB2YSM8vWNNWVkoEijlxITpRFx8
         IFIPK50znI/O1NkbBmPwurRTwcR2E+aHBFH/FedYveGmSL6m0cDqNrlRFX0JTJT8OIf3
         mV9UCoJaALYsx1iHxf8jmTVMRTdtfv8L0yYQPLw3GhJ85sFinSTvVSzkDpwCol7zLTzW
         yxyQQrDkDJdG0v4A0E4uhE///Emxnp3NNGuYPixO6ksHlE2U0VMZU+3zAWqMxw+BSPjT
         qMNYADI/RAvfulOGh7zF9C5JXxtE6fq6QeqdiPPk1DuC6l6BJEOauq/qJ4VrW+4wBmDk
         vtgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        fh=/qU+yrYvr4MDoF1NVWDDCongjaKy85ReHk7GnUSfThw=;
        b=Oi2XoTLZCFD2jwLti1iuO3LuZjnfzdWzuu6VCp2OBR/CWFEYjZQACC2QyzeG7CwNva
         sAycCMB21FLEjm3/TIBGCiV1+/9VnDmXzqegmbNBFO0kflAkD8gtdVO6BUNw16fdk2Nl
         WzX4ND5YF2RuYWmVzcgqa8QyMBPtD/0f1bxSUAY71aNhlwitAkx3vsfhvp5x7oxjo2BJ
         8+pum23A9M+48TyJVROzIsMuQeThDHghgouvKK5CgStR/d0gL+izQIQ8eNcmneU6A4d9
         oeO+YLyVe55Sxk2kX/Zlm/o4Ju7uDshUrH72lcicZnLYPD9bLYbMB4ZaZv8Ji1scy1Ry
         9r/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288973; x=1797893773; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        b=EF6ebJMKxVMXMq4TFUEECaAnn1iSQQ22/PTaGnAI/ulhgE0pY4EdfIZTX29b4SrG9e
         5TfAj/ZVyIhPzE0lcyxWlbJRc/pkeXOeSInRNfCTJLqeU//7ynU3kH0LZysLcdyKB+LF
         pi8I6/7zqxdBn+ZhnMxFmDIIIrG624PTof0U15/g6YTASP5P2KqdceYzwldPuLKgPjCz
         1pLkVwrWWMl/11JrprwnbxBWjL6W2jw5AkMSfNuIN9+w03HJNSiiSiuSTMlRj8TJ4/QT
         KH9DBjtAslewVS0BIOFEhLs9f2I/kXG80XxCljhZBRhFsI4h3F+73e3B6Y12AAFDnEmk
         cdeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288973; x=1797893773;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        b=tNDR/i5vnjCOCxo/R2Ci5Rg8h9TF1z6SmJg7MLjvcYxqSswMQ8TXrhOYUzv0aGNYSy
         MSmFlo9GJ0EHYSe5rAaIjZIVu1MDPHKNL9ajuc7ob798ShZqdiokzYLB7/3Ttbnp2rhL
         /2rGkMse/YEGNBRFo7KC5VRng+VGLrHH4ofw3B04Kml9dovp94xcYCMY749syDdAs64S
         Iwnru7dht8M5CadvoUZEaGO6z2zMW4HZ1UfmByk+2aCeE4SvXrqxGq7NzSJ31b1EUJyf
         fBeB9AgVPDZ6cWBBePcGAYwGvmuCpiWpcC3H++0Yc4pW/nRHa0uwwU2RiFdUilKFR33u
         77wg==
X-Gm-Message-State: APuU4Z+YH/H5coMahVY/WHuN0NY00c7ZjRRnZFVbJ/Yx8NPz+f0IAbG8
	3CdpVVzZGFZODN5/rRNfP2yzrjXZ4Ak9drrY/a01upjhGZfHdwCuNFX0Q3cIVqVA8VjhRVOD1se
	jFuSgNDeMc+AF+z/Fpz23gKoTFZvOkmykMm4uuZdMhngBRkQoiK7U1vhHg0I=
X-Gm-Gg: AZFdTZfsubiHujMlUtHPqjXY/0/tRaTdS14+H+E0dzOEz59fDzdxQglesgSP9QKVPvJ
	kyJsSP1R5zClPck+q1zJvVJtPr1NCctEs2DdUJXzY6WkXCo/DcIiO+AhwZrqDxALcH57i7aSoZM
	oFuz+/j8iaFIe8ItZU5mo6bSKmKQvfsx19DgKeT3ipJJAwYb/zGtps/295aZs+yKeOFmw0p4Oka
	xvl7EHX+0IfvcQbEqeo5auxwGkZ0bA5Ov4TqZ60Dr1wHM/cqJIWGkhDgsIua+ZytxXw/4Kup0ve
	Px8c/e7wBdsWkFmylKQpHLFQpStmTZVV1enkEV/LRy9K1wQb/ft8elmFA2WUdaws1d4u500FkMc
	k0GeSUjnbq3aveSkpvg/Gt45ogPhWHuqrH+JNL8HtfrL7SiPPKq9rGyRvwBKeSkgpSeeHAnAJFi
	esixmJqyeKi7heb65ygPqNBVk42NbN
X-Received: by 2002:a05:6808:151e:b0:4f9:6348:cd3b with SMTP id
 5614622812f47-580405d6871mr286171b6e.41.1797288972657; Mon, 14 Dec 2026
 14:56:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com> <20261212022755.747945-3-jmoroni@google.com>
 <sashiko-outbox-266219@kernel.org>
In-Reply-To: <sashiko-outbox-266219@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:56:01 -0500
X-Gm-Features: Aa3M54pJ8YDrZIQrFE-VDBEelo2PoD6MwL6jpGpadXYXXdpfophpsBI5BP7Dtqk
Message-ID: <CAHYDg1T6_t7U2p4h9B2=bM1YLqK5otJL_oPJq9nZ+-NPN8JOMQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?

Yes. This is the same case as the device_lock finding on patch 1 and is
intentional (see my reply there). It needs a manual unbind/unload of
irdma during the reset window. After the timeout the dereg fails as it
does today; the series trades an immediate failure for a bounded wait so
that memory is not released while the reset is still in flight.

Thanks,
Jake

On Sat, Dec 12, 2026 at 9:28=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/irdma: device_lock inversion with AFTER_RESET in
>   ig3rdma_core_remove()
> --
>
> commit 3f4abd2dcd2706903520cc24e4e9db63663ee0bb
> Author: Jacob Moroni <jmoroni@google.com>
>
> RDMA/irdma: Wait for reset completion before releasing memory
>
> When a destroy CQP command fails due to a pending reset on idpf, this
> commit waits up to 30 seconds for IIDC_RDMA_EVENT_AFTER_RESET before
> returning success, and completes the wait early on WARN_REMOVE or during
> core removal when no reset has started.
>
> > diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infinib=
and/hw/irdma/ig3rdma_if.c
> > index b3e49e5bef104..e7a88e0c135bb 100644
> > --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> > +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
>
> [ ... ]
>
> > @@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_d=
evice *aux_dev)
> >       struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info=
;
> >       struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> >
> > +     /* Reset events cannot be delivered during core removal. If idpf =
has
> > +      * not started a reset, it cannot start one until removal is done=
, so
> > +      * stop waiting. Otherwise, let the destroys wait for the timeout=
.
> > +      */
> > +     if (!rf->hw_reset_started)
> > +             complete_all(&rf->reset_comp);
> >       idpf_idc_vport_dev_ctrl(cdev_info, false);
> >       irdma_ctrl_deinit_hw(rf);
> >       ig3rdma_decfg_rf(rf);
>
> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?
>
> During an idpf hard reset, idpf_init_hard_reset() delivers WARN_RESET and
> polls for reset completion while holding adapter->vport_ctrl_lock.  If
> rmmod irdma or sysfs unbind enters ig3rdma_core_remove() in that window,
> it holds device_lock(&aux_dev->dev) while waiting for AFTER_RESET:
>
> CPU0 (rmmod / unbind)             CPU1 (idpf_init_hard_reset)
> ---------------------             ---------------------------
>                                   mutex_lock(&adapter->vport_ctrl_lock)
>                                   idpf_idc_issue_reset_event(WARN_RESET)
>                                     rf->reset =3D true
>                                     rf->hw_reset_started =3D true
> device_lock(&aux_dev->dev)
> ig3rdma_core_remove()
>   idpf_idc_vport_dev_ctrl(false)
>     ...
>     irdma_dereg_mr()
>       irdma_wait_hw_reset()
>         wait_for_completion_timeout(&rf->reset_comp, ...)
>                                   idpf_idc_issue_reset_event(AFTER_RESET)
>                                     device_lock(&aux_dev->dev)
>                                       <-- blocked until 30s timeout
>
> Both driver removal and idpf LAN recovery stall for 30 seconds with
> adapter->vport_ctrl_lock held and LAN netdevs detached.
>
> When irdma_wait_hw_reset() times out, rf->hw_reset_done is still false
> even though the reset already completed.  irdma_dereg_mr() then returns
> -EBUSY, triggering WARN_ON(!list_empty(&ufile->uobjects)) in
> uverbs_destroy_ufile_hw() and leaking the pinned user MR pages.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.74=
7945-1-jmoroni@google.com?part=3D2
