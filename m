Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252273;
	b=ShxgXqrzV549M7tSW4wp4nE1fnVFbIfBUVjSkTRCOf2dVJ5L0I+t6zLUXq3ymRo3q4Dk
	 SjH6nKfY7JOIjbjhtDoRi67Zs24LdSbrJutKP8ZPInpsTiZk1FQmJELIwM01IfJUAw1HX
	 pYv39vF1MQe3OgC0OfFGHzB6vpvkH3FJvzyJ+oK/KG9ehUa1VbUBG3OJaiwC7X66TNKmz
	 jAPllmN/B/YvI+ko0nLfJpWymtdE8ojNX3iH6JtgwLEHZycV3osjPCOTUwecrJpYHlXU3
	 fXgK+l8MHiiY4AJkQDRktu8LiP3y3csUEFDGo6glaf+vzmiCgup0hpUCpvi9Poq882A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ep5P9+mJqb7GDrZ2UnbEtuGWqJ63fmlfkVF3YS/Ps54=;
	b=LcgDYKCbSazxyklNi9lL0Lb24PobLmu8H45Fus5b3CC2nh/zbpxsq2sKcnuq2l3k7lWG
	 GpELxpSLwOKHQbA/74bNYSQP1jg2SCh04t81cOL3egzauVFkMiOJVGYZjMZwUN9+fLJag
	 KnhPfiT72Wr+b9AXvzoIUx9oBJnUxO4javTG95miNp9rRS7k3/xlDhQfZtKM8Tm29ziDk
	 BB+AOdoMQNRCD3n9e22GqKLqSTIIGhA0To+HRwRtuK8izrNhdRwBC0G5/phEWLmVuzpYM
	 yRYUfmvNrwd8OfvEGYpZy9XD2qkhexCetePM37hPflyBYAq1xTZbEUHDaLADqyiLKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0DALJ1Y;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D313606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 22:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D313606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0DALJ1Y
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd8f943737so3486537a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 14:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252273; x=1796857073; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ep5P9+mJqb7GDrZ2UnbEtuGWqJ63fmlfkVF3YS/Ps54=;
        b=a0DALJ1YsKtyZo6KctsokpyKck1tyKi3CRaYEltOJC2ha1PaT6NvbkJQtEh5K+1MtD
         Ix7r9i2QV+jPZeiMECtMQftG6/h8tOGteI8ZVhp0szxCtgvwGblQ0i2iouBuYb2QCzmf
         5psuuBMIvPfkdSZlo+Lk9atCXpV0WpsA+7CoPo3AfaPI9AbwO2920oo3cSVbsV1e4C1D
         ivy8BWMFXUluF5tATz7D+uiq72/oqcMKTCOAm6KoZEkpaqycQBZ6QbN10wQGGSCQGUix
         g+F2AnNABqKhgSQ/ChLEvlGSmuqPtb0nsoGQ2Ls2qdu003wzlIB0zSo15L8c8EOWMrOu
         TtPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252273; x=1796857073;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ep5P9+mJqb7GDrZ2UnbEtuGWqJ63fmlfkVF3YS/Ps54=;
        b=aJYICp/7Q1OTDqUzNg+4DeDxUvNdAcwodwi70caM35P3+FRNOMidk9pi0c/+m+rZyP
         SF0iJ7zmkU39RXa1yYC41ZKoWKoxhN0hNRbH3NLjHlA1Gifyf0b6zYhkU7ntjljBmUNm
         +hr1LtrStE0icvzaGVRUq2s2CHSAeOuLi3D9rj9aNIejpYnKQs21e+HoRZ4HdjbVPQPq
         BO+YmhNLmMDVfVAlIWuEL6ESi2NwVCBsL4V6NhBan6b1rmcIahPuEyVKRAWkiEbl+Kvm
         mIpMpfuLHCZ6m/WB2RTl7tDmbPuIexlrxoT2WO2PyIPEYVEgNsEOOA0ERMez2v89qjgP
         fGCg==
X-Gm-Message-State: APuU4Z+A2JHh3YQm4sVrQ2FWeYqJepwPWOkLKkPEnOqO6Kb1PgipAPjX
	tMarW42AQZP2JnxypyHmUY2T8TIFbwL+gqEj1mvD4/slVHm+VgmOPp/a4QUSGIHqWYO1+jGQ
X-Gm-Gg: AZFdTZen4g9HzWqqoEBbmlkDXi8MHq6vcjrOHGqXDmOW+ZJGTjfA3QU+otHNyTmxHU5
	jkoou3je7gwtZloIKXCNIx9KUS6kyfp85APkMhDbUiR6Sbpxv0/iT/7stwfLth4/2cvX+o12t0l
	efzmNMa6aSzwUM+Xk1Yko8e/cD6qNfCDLsyo/p5mossjIMgfl27yKYmZMdgaD+LdwGg3tMIcswF
	7nhoH4h2G54IIRlII9ZWlEOx3zRaIYndCeIk644AArJPsPTrj/7Vf0E9QqUeWFh9PK2aoEY/C+V
	1BjuF4ndIN4Nc7VF7750vooTG0EK1V9P2BL+4rFtglcr/zDqr5Zv5XGLQpAjzBucnv7lxLqwDP0
	RHDH0X8qHCvVOoCVjtUqjLkGuiKv1TGWtY1VLUQoYQ5bVq79BJfY7hwInPe/dixow7Oam3Ei+BD
	ETi07DRSTmvMaDR/eiDeApBD3NmPyl6npe1Zhv6oz/lC3AGINCaZCx1IRFzyezBNpVL4IMQVeCQ
	fAGx+tIl/mEXLYs6l34KhgDEUvjkk8PHj12oeEk8vqmltuxDCpXdsLqMf+JUJl7ab51TKApCkS7
	9TCAVN+GxiKv16iPjFmPT6+qrzxY5XoiaiM=
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr41579848b3a.22.1796252272712;
        Wed, 02 Dec 2026 14:57:52 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm22874159b3a.47.2026.12.02.14.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:57:52 -0800 (PST)
Date: Thu, 03 Dec 2026 06:57:48 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <bc44c8f5-f864-4ec3-ae5c-d6ae3fa40335@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	/*
> > +	 * The event releases the next commit, which rewrites the other
> > +	 * command list and points the engine at it. Hold the event until
> > +	 * CFG_RDY says the engine has taken this commit's lists; the
> > +	 * interrupt then arms it for the following vblank.
> > +	 */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in that pass, not at the
following vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() arm and complete a_crtc->event before the
> DPU has taken and scanned out the new command lists?

Not a bug: a leftover CFG_RDY cannot show there. CFG_RDY is masked when
a flush starts, or, right after an enable, already acked with the
timing generator not running yet. CFG_RDY and VSYNC in one pass is the
case from patch 8, see my answer there.

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

See my mail to Thomas in this thread [1]. I plan to swap the two calls
in v5.

[1] https://lore.kernel.org/r/e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com/

[...]
> [Severity: High]
> What completes priv->a_crtc->event and stops DPU DMA when
> spacemit_drm_master_unbind() runs?

Will fix in v5, except the runtime PM reference: unbind cannot tell
whether the CRTC still holds it.

[...]
> [Severity: High]
> Can sdrm->priv be dereferenced after it is freed if an open DRM file
> outlives spacemit_dpu_remove()?

Not a bug: spacemit_dpu_remove() cannot run while a DRM file is open.
The DPU driver sets suppress_bind_attrs, and an open file pins the
module.

Cody
