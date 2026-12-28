Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467247;
	b=HC4QNkCfaJM0cK7eqPVckcEUZNdBkXY+h6nquhBoOxmAWm3F8nyKgmxjBNes0ElmGNCb
	 fu+Jps5MBNs6xu31ttwgIecbkHuN1c83q8hrGDodIrciWVzB0vC70kr4JlqNvi17gV//X
	 0Jxqp18z42F/nala3qkdADf/unuI5+yuK2W8LaaLMzsRSjLiJJvpHeLObKmArhXLB/apc
	 WA2VIIJ4Dpl1tcIp9i3vlKOuAFMJoUm2Kv6kINAs6U0+fYGR8SlY5/07+ygRL9LG/foZT
	 YXrV9ugag7rWOa6EOMhkyLEx+0xfubwBthTY1yvRLR6zjx+ry9yeiUjDSYjWdIPs9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
	b=Sj2LzxpXubDen0D7Ip0tVgqe8kGvs9JL98RmRFSwOpjFvI2V6/RqxbfW1mpvutNisghT
	 tTn9WQfE0FSrNuplk3tKPguP/xPxhyCAzYRSpBualM4SLzZqCxAwU65Z0TVirMvzZ5ynU
	 sbjd9DCn+J6wgElFnICoS2ARjVytbRxElshzCDmwuU21Q3Sel+aNeeAD16AhSDuJxuMvg
	 DBBrFbZNk6xjsTJAmGs+z7OYFf44yGrnjKlFzatoro7NG03Mry6MrijqZByXomHR0s9d6
	 lZA+9u1KM99fj8mhdZ3h65Jlx7h1UWeSzYqyUj7ADXO46yrbnAP0gzxR1YzjKqMlsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fa2FuujE;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A302D606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A302D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fa2FuujE
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso337141a91.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798467246; x=1799072046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
        b=fa2FuujE7iqbzYmMtvDy39KNRe0qDLfX+nFgkQOzeA/mN1CgAaCAYY+llK0eqljMIi
         SRiHrQq0IYTfZO9d5h/SrnOwjH0w3ul0KLXzQEQeq4mgAlQV+YNCq9d7opR7hEEp7gCo
         2vBUXWjQJejP6Xye/kdcmGUj2HpQASNnhwpaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467246; x=1799072046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
        b=ChD3Vr8zHl0bxb5hl9Wq/SbYKCUBZM4H/thnYRL9dtPIeCtE2mjDawtSYsFbyiq2W4
         kZm1qFftqAQNrtfqJO/QR+t9oOJxsK2zF/gt778DtA/qRcuxoopXThcqRDu3uNKABtFj
         g70IKx1te9pFvfMxEr1PSAkXHyi3O1YptzYqC6vIe20BLNOjuNE+tiOoJ9J5q2JOvZDB
         5YscsfrSEQuFukpx1yfnF6PZ3Ibrc0LvKJRpw4btpVJX00BjQ2QNp7Nyw+kxxOMIPknX
         pDqBx8lGysnQKDSccjVWrYnmOnW+YSE+7UR0TeWfBZHoCufWhnaelMp18ZT/RioDTRpI
         7YHA==
X-Gm-Message-State: AB4q+uGIRtcqDoHfZHHvj2ylWQzvdkAFBd0Phbi7xvYNvEe1gsOU1SOn
	t9+KlA32TVWECYIW3WXC+qGlnm5l/MywSx2DuQE2S99JzzCgwC6ey7lszWwDWmrS1ZazWGqbSuR
	RAgU=
X-Gm-Gg: AZFdTZfI0DdTCMrSHq9yxQQhQzRDHNXPW0ws6X2ObbMluXrc8b0iq20+3XFd9q3LKK3
	msL2iQyVlpLgFMXhZ5Z9q89h9m45LvN5jgkmWwrbyHBTEz2YMt/AEaggCeGFSd0QwDo1eDb9KHO
	Dmfn9ZkMB6FJ3lOKAPWPYxxR9mH2swuD52ZsmKISJGsgYGuvVEoRBHbupRg//TJdgmDX3gOCbKh
	Q2WoS6Qtw5EJ+9q4/GVVGAtI6KqGKY1T8BghZoTADH5Rbtu4IN04wrhaCWhLZg13v52ffnCTkSj
	W1TWFAVitAT+qrYRloCvMsyG+5gT1wJn1gPk2Ulrzj5Vp2U/xNaO4MmVM/zqct835TBfxTGwt4m
	t8AHPJ8wQTMjR4eZtD0cCyd2+8UartTSbchUHsthN1cw2nytFw/7ostKHFkSTswM/49E5HTnn/i
	gkDn3tZ35NUCjFvGARU0yiCAgxnzuO9l1b4kuxOYi+pC9r0d/Tj8/3VQTWLHlNCd6rpnV+nBFkN
	T8pXsJyVLgMgEwkD4L10ub5DG6MGAMRfnWsnCWr5s33mpMulhpjJQoQB9QqiIS37LZehcuEbSl0
	LvBTZ02xJVBLw+FiItJekKBz24KJXiTG/nJyaCDyrpYgb0ZY0KcJ+v6U7wLwIQbqGX84NiCXBB1
	303On6VsbVk9S4V+59VVzOJx5n/a70tepnw==
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3bbbb49aeacmr14857600a91.47.1798467245925;
        Mon, 28 Dec 2026 06:14:05 -0800 (PST)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com. [74.125.82.171])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm41916401a91.14.2026.12.28.06.14.05
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:14:05 -0800 (PST)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10039380eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:14:05 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id
 5a478bee46e88-38b2795968bmr28827618eec.32.1798467243760; Mon, 28 Dec 2026
 06:14:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
 <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org> <sashiko-outbox-290269@kernel.org>
In-Reply-To: <sashiko-outbox-290269@kernel.org>
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 22:13:29 +0800
X-Gmail-Original-Message-ID: <CAC=S1niauVQXuUxJj7bEqGdG8k9ZggONhGTzyOFgPVezCsx1-A@mail.gmail.com>
X-Gm-Features: Aa3M54p6xjxLKy61OI-4rsH_ynKrR9mWts289AHyK4BFLrlAVH4UVPn6U265UTY
Message-ID: <CAC=S1niauVQXuUxJj7bEqGdG8k9ZggONhGTzyOFgPVezCsx1-A@mail.gmail.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: mediatek-gen3: missing IRQCHIP_MASK_ON_SUSPEND on MSI
>   and INTx chips
> --
>
> commit 71cd355a2f9b1df070a2e2422fb31ca87ee988b4
> Author: Fei Shao <fshao@chromium.org>
>
> PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system
>
> This commit sets IRQCHIP_SKIP_SET_WAKE on the MediaTek Gen3 PCIe MSI and
> INTx irqchips so enable_irq_wake() succeeds for PCIe devices during s2idl=
e.
>
> > diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/=
controller/pcie-mediatek-gen3.c
> > index 6c1e124e72a42..4ad4e3b5d5c55 100644
> > --- a/drivers/pci/controller/pcie-mediatek-gen3.c
> > +++ b/drivers/pci/controller/pcie-mediatek-gen3.c
> > @@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_=
pcie *pcie)
> >                                MSI_FLAG_PCI_MSIX              | \
> >                                MSI_FLAG_MULTI_PCI_MSI)
> >
> > +static bool mtk_pcie_init_dev_msi_info(struct device *dev,
> > +                                    struct irq_domain *domain,
> > +                                    struct irq_domain *real_parent,
> > +                                    struct msi_domain_info *info)
> > +{
> > +     if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> > +             return false;
> > +
> > +     info->chip->flags |=3D IRQCHIP_SKIP_SET_WAKE;
> > +
> > +     return true;
> > +}
>
> [ ... ]
>
> > @@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip =3D {
> >       .irq_unmask             =3D mtk_intx_unmask,
> >       .irq_eoi                =3D mtk_intx_eoi,
> >       .name                   =3D "INTx",
> > +     .flags                  =3D IRQCHIP_SKIP_SET_WAKE,
> >  };
>
> [Severity: Medium]
> Should both irqchips also set IRQCHIP_MASK_ON_SUSPEND?
>
> pcie->irq is registered via irq_set_chained_handler_and_data(), so
> suspend_device_irq() skips it and leaves the parent GICv3 IRQ unmasked
> during suspend.
>
> Neither the per-device MSI/MSI-X chip nor mtk_intx_irq_chip implements
> irq_disable or sets IRQ_DISABLE_UNLAZY.  Without IRQCHIP_MASK_ON_SUSPEND,
> suspend_device_irq() only lazily disables non-wakeup child IRQs, leaving
> their enable bits set in PCIE_MSI_SET_ENABLE_OFFSET and PCIE_INT_ENABLE_R=
EG.
>
> While the controller stays powered during s2idle, a non-wakeup PCIe endpo=
int
> sharing the controller can still fire MSI or INTx and spuriously wake the
> CPU out of idle until lazily masked.
>
> Adding IRQCHIP_MASK_ON_SUSPEND to both info->chip->flags and
> mtk_intx_irq_chip.flags lets suspend_device_irq() mask non-wakeup lines i=
n
> hardware, while resume_device_irqs() restores active lines on resume.
>

I intentionally left IRQCHIP_MASK_ON_SUSPEND out of this patch to
focus on fixing the -ENXIO error from enable_irq_wake(). I think it's
cleaner to evaluate it in a separate patch once it's actually needed,
though I'm happy to send a v2 (either squashing it into this patch or
adding a third one) if maintainers prefer to include it in this
series.

Please let me know what you think.

Fei

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-mtk-p=
cie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org?part=3D2
