Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798736647;
	b=2/TA+bG20dVu5dW2vnR/QA2pcM/6f8FAecNtF35E3ADnt5BEvUQz6j30JVKRV+WTPiy9
	 ZI5DHmmXe4jlKNjJzHiv+61Dvg3KW5oJrEvD8kiVBMDlIAGJud3XAFhAvEJ1XUHj6QMIC
	 8xvRmsZrzSPRbgW1WPZWu5+5iGEnv2/+Lx26xKn7IFsXRWdbJUI9dH4XAGsL5LOXDRbti
	 HIeUX+SGRgZqoVwmBKLa3W4LTFdUcJhJ8xyRryOCU+WF2Ox4smJER5r0sRshgNRNfGJR0
	 u1z5sKbHX5qj393C38HnchH1zA2B5xx2grc4twCKBjlwGmchKy8LxYS0AiJl4iABa7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
	b=s9q+qMB9IZg8E8NEYINSKdMHbA46wjp6lY0+WZzIcHEINbCAswKWqe4B7WsTYt1LL4R/
	 Tx+aIzkJYsnJkhoZa/zJgIEFWkb+B/Im8Z4RTFzYGfe2VYlOnngWVx4w1yd49zjgMeQNW
	 xYIidFaZvek2MC//zTUD8rWRMU6JHrTTh7vd4uyDyshhxbYPbiVJBKFizUJOGu7JKIMDq
	 0Kf21PRTnFDITbPfVSOmFABOfrLos4cAxXV0gVLEIzyruDksNJI+/6x7Mjq5OojJwUkEi
	 PC2URGq069mfiXB8t+GZeI/cYnYMpYiket5yKYLRyFk1q/RVv8mhU8JWRhjN7J8TCjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEhotMTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62EF606A684
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62EF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEhotMTe
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd7535c137so2147982137.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 09:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798736646; cv=none;
        d=google.com; s=arc-20260327;
        b=W7XmDQP+rP+7Wa2l+fG/fBXsrnS84SdGwgakrAWMnwArGvEbDrNoq3MccX3aRAtuCf
         c7nAbKFt6l1UbWQ3MbjBM497G2hTDV8kxFW9cSVPF9A65yX6jKZpu0UOqKJaWU+quaYZ
         DB0riDCDYD4eg0X+QClFEyMnMe2UvpKQTmBM2+qgZH+B+6/NBFJ+mYVCGppiwo/yYv7B
         eccIYHQRpbQfDEX4cz6LV5lxEWdXFs3RQmGwhGOVfxUbiGoNFRw3gJrG1RnDIo3vtzZp
         76XwqMPozJP3iw5Ami7cBaVmy9ek2thrGe8fBs5/HWObFHmX4AIGTZrq0LXeN2hO/l6l
         chiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        fh=3MYT/CeJUVXF2eItmtXjRU2XAesW4UirQMFDNw7epTo=;
        b=EqVQB2SawV/cJB+NJqaxM3Q03dAYhA5ZQxbSHSASzTnsZwmEnd3qnbHZXuwMdci4xx
         d4bYRr3lfV1N8KUnkcCYTox0IDLmiLbacQCac+DFKDXb80q9P+rDoP9op4sCeVbVs39j
         kEvE86e2+KO5ClTjQKT9Zqau/0KO5DdR6OumDR7aOgidxZXQKn6xR3LM5Xdbxm9OEZK7
         gNnvicI5G3I7dlnDwPFnBdQwajFcMRemVundJkIFp8j8nNkD3xPRIHWdhxxRZmqb0x4R
         uLcyhdLtpokpzoNps1+sYpg/5bXawT3zzzRaGkgFCaoiuY2C4Um0+6i9bpvOIv9nZOEU
         gwlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736646; x=1799341446; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=bEhotMTeWkgTxLB42mJWlHmFAD3+31wcAEulatl5Eu50WUQeJwV6xiHSOi25g2e7SX
         Sid8jfSndAGVASkVGMrHTpj4WVN8DuE3m4tCt3EJHb9puis3qBzam7XgMxXVmPliIOSz
         +Qgokl4O1aWGNdp20aVVXxNIT+NBZO2qSh+IXQZrWnDwfGYe2amw3zc/8aV5TWOFuyp5
         AIVTT9DJ7CDF98DKi7yX+R3TX/FA5lJLma/kQWYHPLmeKrmCVVMx+WhGIxyu+/ryPAui
         hSQCIiaRXqDF4KT9KI3a6fg3wgwd9FN76a8A/RvO20zw62C9Cs6T+Nw1wHCWZsJLcSdF
         CVzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736646; x=1799341446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=D/5/7yXIg1XbMX+V4SUUBdaysATzYckNirXMIHXR1vxp0k+q6L/CSjEkPU6Tr7GSqz
         NWn4DO3jAFor12Wfo4RkttM3bjZkQfdz9XFoIT+IkHUsndx5WnZks7HS2U5SGl0NVZ5i
         w/ODBnBhsLqoDDdicNuX+J11k8btm3h/u7aUi7aEnJuZjiq3xc+L3YmYp+tfEqE1jbqS
         5OdWEhKNiBpb6RhsynBBWIEBliq/t7Qptq46JoRKdaNyeITTIZM+o5NAvoqlI8cKN1aZ
         BZUIya/piRIyyQbHBRYm2FogZrhBQJglCqW3DtH2WFUpicahxfRRm/2O/zUARYBEUijY
         XWkg==
X-Gm-Message-State: AB4q+uFhy6jp5R2GUukfiCfa8H40o5FOxrPSuAPIsSd0bwd/CUdkHzEB
	QSTwfM1zDo0/2/nLwZIlk6uR3mgEyo4GPwJ00qBlTNiS3ou8+tEJ+06wXl7UPurbuuCfT6IkCXU
	rL7LzxMDDjqHtZUoIlDc6XUWUpSGPuVZVOkBj
X-Gm-Gg: AZFdTZeoeEgoJs5551dh/Sw8lvNipEjXk8OsIO+wZv4pApVIxB47YoZSYcvozdGBrl7
	zjRAXJamSh/b+y6K3USbNSvM2pkumeuIBhkZ/DFDmjABX6YUH/rHgvjyArBtVi03hTfzEFPhbMc
	QvtxEgE9S/m+WBDicXCVzRykwFIhqBct+u1A8f5PsVCyCwCPEYV6AFJ0UgRD3zYoVNIXAqrMUEu
	UZ7q9CzSeRJqZI0h5xl979EYu8PNPpd7epoI6pUCWi/dznYGJ6YCLa1bmxuFuvTC0f1I3/kJDsJ
	5yPTP9CZmEA+GrfoRgLBXJgQg3pdlAezvFD0fOa262eAi+Y+z0EAVCFl4wY0Si/9Mfokmcp2Oax
	vMYnbVz+PDPutPZAcZ+3AOdVafrQB5Rk6VoXGpbPeu2G8LmMJQ5MR10GG/u18bBjGLhd9Ru1wlo
	W2l4+/rIO/Q2WR3O6rmj7P1tP7W44Lb24lAxztQ9+RPxrBqH3yo36aNyBX96P6v1azWxxUFcBzz
	YAXMxgQsn6ut8fN0fQGWvHcnaGREQUYIY9/1uFD3l2kGLltkmp4
X-Received: by 2002:a05:6102:2b82:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7ddbff8d27dmr7962238137.8.1798736645702; Thu, 31 Dec 2026
 09:04:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
 <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com> <sashiko-outbox-294097@kernel.org>
In-Reply-To: <sashiko-outbox-294097@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 10:03:53 -0700
X-Gm-Features: Aa3M54qBKRMtSVczVGIRPAPzFhBLa9TlD9dD16DREtvXrpSAZc8aTiWM6lEBK5o
Message-ID: <CADvTj4pZJqmPxVxLBR9PMYAUwA=tLvdpAKxLcCAe436c6ANMig@mail.gmail.com>
Subject: Re: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, 
	Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 9:29=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: virt-dma: new terminate helper leaks prepared
>   descriptors
> --
>
> commit 3917e90cec7de32cf35f91b67f729ca38498dd90
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> dmaengine: virt-dma: share callback-safe descriptor retirement
>
> This commit adds vchan_terminate_engine_owned_descriptors() to clear
> vc->cyclic and collect submitted, issued, and completed descriptors for
> reclamation while leaving desc_allocated and desc_terminated untouched.
>
> > diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> > index abf2ae737c30c..41d7ab557f5ce 100644
> > --- a/drivers/dma/virt-dma.h
> > +++ b/drivers/dma/virt-dma.h
> > @@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct vi=
rt_dma_desc *vd)
> >               vc->cyclic =3D NULL;
> >  }
> >
> > +/**
> > + * vchan_terminate_engine_owned_descriptors - retire work until callba=
cks drain
> > + * @vc: virtual channel to terminate
> > + * @head: receives descriptors which can be freed immediately
> > + *
> > + * The caller must hold vc.lock and prevent further callback publicati=
on.
> > + * Before calling, detach any descriptors still needed by callbacks an=
d retain
> > + * them with vchan_terminate_vdesc(). They stay on desc_terminated unt=
il
> > + * vchan_synchronize() drains callbacks.
> > + *
> > + * Clear any pending cyclic callback and move submitted, issued and co=
mpleted
> > + * descriptors to @head. The caller may free @head after dropping vc.l=
ock.
> > + * Prepared descriptors remain available for submission. The completio=
n tasklet
> > + * owns descriptors it already detached.
> > + */
> > +static inline void vchan_terminate_engine_owned_descriptors(struct vir=
t_dma_chan *vc,
> > +             struct list_head *head)
> > +{
> > +     lockdep_assert_held(&vc->lock);
> > +
> > +     vc->cyclic =3D NULL;
> > +     list_splice_tail_init(&vc->desc_submitted, head);
> > +     list_splice_tail_init(&vc->desc_issued, head);
> > +     list_splice_tail_init(&vc->desc_completed, head);
> > +}
>
> [Severity: Medium]
> Can omitting vc->desc_allocated leak prepared, unsubmitted non-reusable
> descriptors?

Keeping desc_allocated is intentional and follows Frank's earlier
review [0]. Before submission, the descriptor belongs to the consumer.
Terminating previously submitted work must not invalidate a prepared
descriptor that the consumer still intends to submit.

DMA_CTRL_REUSE does not identify whether an unsubmitted descriptor has
been abandoned, so freeing every non-reusable descriptor on that list
would also free descriptors still held by the consumer.

> dmaengine_desc_free() returns -EPERM unless DMA_CTRL_REUSE is set, so
> clients rely on channel termination to free abandoned non-reusable
> descriptors.  For example, sun6i_spi_prepare_dma() calls
> dmaengine_terminate_sync() on host->dma_rx if txdesc preparation fails.
>
> Leaving vc->desc_allocated untouched strands those descriptors until
> channel release.

Channel resource cleanup still collects desc_allocated through
vchan_free_chan_resources(). This helper deliberately separates that
cleanup from termination of engine-owned work.

The dmaengine_desc_free() restriction is real. The sun6i SPI example
raises a separate question about disposing of abandoned, unsubmitted
descriptors, but does not justify reclaiming all consumer-owned
descriptors during termination. This series does not change
sun6i_dma_terminate_all().

[0] https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/

> Splicing vc->desc_allocated onto head lets
> vchan_dma_desc_free_list() -> vchan_vdesc_fini() free non-reusable
> descriptors while returning DMA_CTRL_REUSE ones to vc->desc_allocated.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-submit-s=
un4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com?part=3D1
