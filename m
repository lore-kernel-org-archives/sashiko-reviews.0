Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464539;
	b=baizA8JCFhgbt5dp6htqJhzoJd22Qlkv3saIIwumBLN2SZ+KbMXcSpNVpFtgdK7eUSLz
	 G4soLjpxBdYS89FUWCvXkP6Lk9qCQE+2HpSVRhPE5KTHHdh8NrUGg2fZCVaLog/BgbdZ+
	 I3hVHPpeEJjHkw/pGrBsa6bKg5zvJQ4JXJMSe09iplZmpKLNf5Za+o41yM6ivXU7lbtL6
	 HcN+BLb6AakiKzjCCrwFsqZDAtItOHIlvTUkutYZWyesCPzfrEOINpDIY+ltzIPGM22E5
	 RQvshWE4wAvJnOi2t7i7vAD6/JXuUiRpZUlYK6pqdC8RUIzQUu+K9pdudXCJlw522kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
	b=nw9BfhNPtC2JkpQ02cpusQ3nY2bYHSlNgxNSvx0nRl5n9JQuMQ5sqPaByVroTYwPpqrc
	 0oEzklKCp4s+bay/MyFrgd/S2BuZHcFpZYHxE+Qbqq8Z7dGsdjYLuiOKI6ZKfkFO1F8yL
	 cj0zeARtpJjDxIR7FJSmjNEPU/akFzQMLlMReP8WYq/Q3qCWrFUTqNixfXskQOKSgS/2M
	 1W8CeGpn59YNEhRWG0A34yH5nrM+qiAPKdjU8BhLa7gdZPJfq8q76Kn1tRPKzCigEd3PJ
	 oY9KkzZcjEAi79zf3Z3F5wQFzUQ0T9mwSeUG9NAD45tHS1CKVreRLMiRVGeXb24Wqsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWOM29ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC73606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWOM29ul
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so32632915e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:28:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464537; cv=none;
        d=google.com; s=arc-20260327;
        b=FnWNH9KrpONsPGOgDF2YdKkwGu+qctZd6501vJNILu5stJdIrF1nJIPk9Bmzg7iDwH
         gzyblX+pv9uXC5ymZlq8gzcelL6/CeGMYop2nY9/dUxRqaJLzrl5MwHozfReUHj5zDhs
         ybuWvJqvQ15SpNcQzpuyVXSBctsQ/IQX8FTkmEuDWY3sTBT5LpgmIlvkarw7SCzEA0Cz
         +VQLn9ggdhkn9ZjvJ0wvCjNGQUnmPGRXVYk1pDKH/9e37PAdevwE7wvIygIu/4rvBRD/
         /Fv1+vandnDT6CARpwix2SI/B4dnlIjlXHPRoazjR54KD+9lrtmJNY/xE9srQBNtnaeG
         aRCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=NbUKdbLC+1eDBOkpjm6O3/un5W+5BcvkmJjmSJOn9jbvORkZX8TX7DxRTh3YSgzgGG
         SS2MZ38ebKXsEIS+H0U63xKTwcJrUF9mgoR930bDV3Tj3udhuSMP2ifruuosa4xVSyAm
         sbrJmB7W7Ro01HZOxLhOMjYqleZgRPVxYfKw+9h/LKwu2CHPPpL5OlEGazsrUAs5n8Z/
         1K/ET6gnErW/OfEA/YWFLN1/vgTdrMAF9B0nnHBHLMCOYXThII7VY8Yh60ZQv9FxqShM
         bkhVjAika5OeV+NQS3DslrWyAOjJxQvMpgfk7GLb96t8oOYUgjsBkj6bJ7g4nhnWLI8N
         zS8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464537; x=1799069337; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        b=BWOM29ulgzsEuxALxdRnmfBTnu+HAwDjY04vyAkc/1dN4Y+AwBVrd7FwMBWdWM4pHt
         2KTAp3ON/IpXZbn1NSqOat3UzQfeeCnatgSDMNJWbfET7uj0J/bDSIpR9i1z62++xVkD
         jj4VR/cbbGNuSvrx/yInzC6zuxt0KcaRiqP9TD8XnHTEVllyKLy6LwWulS4zDtAwl6Qd
         ijO3q8guUvllXIqNkbIrhxQWPuuENaH8/oJh5P0wJ8b0fERISZTHnlnBBGejQtaTAvLk
         CXFDa7xOEjpOOMt8i3QQcSai2dpvAzHhWPe0283rkwIGfw8neqBmwn5yVUwww/flh3Ic
         P9Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464537; x=1799069337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        b=YgUQRqZhqlg6xgSvpPTQ1EFBgcUhiJP7LgvSbj5+NRD2SZf46b4eiVfc7WELoC9nay
         y4Jf6Yd7m7i9b6Dtnd76xj14X7/qfpTco+orkCPPPKLSGTT66Oot9EswYRviWSvVrq6L
         B8/1HlETWw3dWX2iW8W9xmgqaTP+7APnAAbHqOBfxtHgKHNkXVLQAilhYtf4ewSn/W2c
         TrwOcjgCdo4SiZBDLSjbcKnsozlaRZ3eQ550oDRRkIvrwQt1VMhOgTzbpnCvkFjpCDRo
         7Yhiw/l+3lJ9N1H8da+xx3SWolL+Z18r8kAylhbuVMuA69qoXTba5tS3KC2wQUMyrHKK
         j4Vg==
X-Gm-Message-State: AB4q+uFfEbMqAJqKpdXJvfWAnO6aKoLdy9tj2zOJXn5yd/yPuoY4r4D+
	i2I/a+LHUvu7O36OTTMTZ4kEQQxhi8ejh4qC29nuwPRv53xF3v64canYKWinAyeSkBRJ0mqzDkj
	V6DAblJMQ9BDfElxcf7ngZgAmDZ3VftiaITYS3PE=
X-Gm-Gg: AZFdTZexV24Q8hmN2iNHUBiI21Sured1OK7bBG7llPFuO6uGM4ass0zCtnmbObdzns2
	3zRJWNQdC9GMLss3DYGRffyrfosOfSNLOvCnmLLiKX6skFDzN/aposwsABzAzW1bW36ScqBCJNx
	+uiZGqM0P46JRhSmCtrnzMBcJlyh56Hyw0+Dpl0zpbKzvjrobnE8tFbyKCmTphFZw9cmYMGGWzi
	rDGzergiGaR/su1ivmcw3PwGhvKLuMk+xAIk3zfKxORsyHSF+8TzLaBFkHeZZQ4IYVZTYLaGccQ
	Ptm9j0DQdNAXSVCy0ZSpah15qf+V/HUA88oBTIi5FzPTVAY89Djvpamo25ecgY00ZkiHh65caGb
	YzCDQAdSyo0iza67nsgXZLYWUInxIsmwNvOxx50wAqGGItdpZdwgUDNHTeoKYUEtA6Xsp6AwsB4
	FQ0Z37MCNjdcjObhiEI0yzz4+nmvr2mGPjbJ3oggyA58Cc8Gk8ABHkrHsxruegkNzNAQflrqHRY
	2tW3urmxk2j7rk87kM0PY0/YW37h011I/hu07ECBA==
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id
 5b1f17b1804b1-4bdd50f5b43mr370754265e9.15.1798464536675; Mon, 28 Dec 2026
 05:28:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-8-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289848@kernel.org>
In-Reply-To: <sashiko-outbox-289848@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:28:30 +0000
X-Gm-Features: Aa3M54qj2zriW3nDC56MEfNEUE9GiYXQsdUAeHbRK7NMClbwCLzE4SuYMeFOFMo
Message-ID: <CA+V-a8uA37v9u3L-59KVX1Von3sg=moFgN28_VoC9raWXnj7Dw@mail.gmail.com>
Subject: Re: [PATCH 7/7] PCI: rzg3s-host: Support multiple MSI receive
 register groups
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] PCI: rzg3s-host: non-power-of-two multi-MSI leaks padding
>   bits on free
> - [Medium] PCI: rzg3s-host: missing barrier before
>   READ_ONCE(msi->groups) in MSI ISR
> - [Medium] PCI: rzg3s-host: unallocated MSI groups stay enabled while
>   skipped in ISR
> - [Low] PCI: rzg3s-host: GENMASK() UB and partial clear for nr_irqs > 32
> - [Low] PCI: rzg3s-host: missing MMIO flush before updating msi->groups
> --
>
> commit 899d639a25d2f6243fe240a5f0c29a972f681880
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Support multiple MSI receive register groups
>
> This commit adds support for up to 16 MSI receive register groups on
> RZ/G3E and RZ/V2H(P) SoCs, raising the MSI pool from 32 to 512 vectors.
> It tracks active register groups in a bitmap so the MSI interrupt
> handler only reads status registers for groups with allocated MSIs.
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index aa0320371895c..f9a64ba635c09 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
>
> [ ... ]
>
> > @@ -625,23 +640,30 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, vo=
id *data)
> >       writel_relaxed(RZG3S_PCI_MSGRCVIS_MRI,
> >                      host->axi + RZG3S_PCI_MSGRCVIS);
> >
> > -     for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> > -             status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(reg_=
id));
> > -             bitmap_write(bitmap, status, reg_id * RZG3S_PCI_MSI_INT_P=
ER_REG,
> > -                          RZG3S_PCI_MSI_INT_PER_REG);
> > +     /*
> > +      * All groups share INTMSI_RC and there is no summary register. O=
nly
> > +      * read the groups that have MSIs allocated, every MMIO read is a=
 round
> > +      * trip to the controller and this runs once per MSI.
> > +      */
> > +     groups =3D READ_ONCE(msi->groups);
> > +     for_each_set_bit(group, &groups, host->data->num_groups) {
> > +             status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(grou=
p));
> > +             bitmap_write(bitmap, status, group * RZG3S_PCI_MSI_INT_PE=
R_GROUP,
> > +                          RZG3S_PCI_MSI_INT_PER_GROUP);
> >       }
>
> [Severity: Medium]
> Can an MSI from a newly allocated group be lost here because
> READ_ONCE(msi->groups) is not ordered after the relaxed clears of
> RZG3S_PCI_PINTRCVIS and RZG3S_PCI_MSGRCVIS?
>
> On arm64, writel_relaxed() emits a bare str with no barrier, so the
> normal-memory load of msi->groups can execute before the posted MMIO
> clears reach the PCIe controller:
>
> CPU0                              CPU1
>                                   rzg3s_pcie_msi_irq()
>                                     groups =3D READ_ONCE(msi->groups)
>                                       (sees BIT(0) early)
> rzg3s_pcie_msi_domain_alloc()
>   WRITE_ONCE(msi->groups,
>              BIT(0) | BIT(1))
> endpoint fires group-1 MSI
>   (latches MSIRS(1), MRI, MSI)
>                                     writel_relaxed(PINTRCVIS_MSI)
>                                     writel_relaxed(MSGRCVIS_MRI)
>                                       <-- clears group-1 summary bits
>                                     reads only MSIRS(0)
>                                       <-- group-1 MSI is lost
>
> Previously, reading MSIRS(0) unconditionally kept the ordering within
> Device-nGnRnE accesses.  Reading back the cleared register and adding a
> memory barrier before READ_ONCE(msi->groups) would ensure the summary
> clears take effect before sampling msi->groups.
>
Agreed, the relaxed clears are not ordered against the load of
msi->groups. In the next version, I'll read back RZG3S_PCI_MSGRCVIS
with readl() after clearing it and before READ_ONCE(msi->groups).

> [ ... ]
>
> > @@ -712,16 +734,48 @@ static struct irq_chip rzg3s_pcie_msi_bottom_chip=
 =3D {
> >       .irq_compose_msi_msg    =3D rzg3s_pcie_irq_compose_msi_msg,
> >  };
> >
> > +/* Must be called with msi->map_lock held */
> > +static void rzg3s_pcie_msi_update_groups(struct rzg3s_pcie_msi *msi)
> > +{
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned long groups =3D 0;
> > +
> > +     for (unsigned int group =3D 0; group < host->data->num_groups; gr=
oup++) {
> > +             if (bitmap_read(msi->map, group * RZG3S_PCI_MSI_INT_PER_G=
ROUP,
> > +                             RZG3S_PCI_MSI_INT_PER_GROUP))
> > +                     __set_bit(group, &groups);
> > +     }
> > +
> > +     WRITE_ONCE(msi->groups, groups);
> > +}
> > +
> > +static void rzg3s_pcie_msi_clear_status(struct rzg3s_pcie_host *host,
> > +                                     irq_hw_number_t hwirq,
> > +                                     unsigned int order)
> > +{
> > +     unsigned int reg_bit =3D hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
> > +     unsigned int group =3D hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
> > +
> > +     writel_relaxed(GENMASK(reg_bit + BIT(order) - 1, reg_bit),
> > +                    host->axi + RZG3S_PCI_MSIRS(group));
> > +}
>
> [Severity: Low]
> Can GENMASK(reg_bit + BIT(order) - 1, reg_bit) trigger undefined shift
> behavior and leave spanned groups uncleared when nr_irqs exceeds 32?
>
> With the bitmap expanded to 512 bits, bitmap_find_free_region() no
> longer rejects order >=3D 6.  In pci_msi_vec_count(), a non-conforming
> endpoint reporting reserved QMASK values 6 or 7 yields nr_irqs of 64 or
> 128, which passes order 6 or 7 into rzg3s_pcie_msi_clear_status().  For
> order 7 (or order 6 on 32-bit), GENMASK() shifts by a negative count,
> and only the first group's RZG3S_PCI_MSIRS register is written.
>
> Rejecting nr_irqs > RZG3S_PCI_MSI_INT_PER_GROUP in
> rzg3s_pcie_msi_domain_alloc() would avoid this.
>
Agreed. The driver does not support MSI-X, and MSI allows at most 32
vectors per function, but as you point out the PCI core does not
reject the reserved Multiple Message Capable encodings. In the next
version, rzg3s_pcie_msi_domain_alloc() returns -ENOSPC for nr_irqs >
RZG3S_PCI_MSI_INT_PER_GROUP.

> >  static int rzg3s_pcie_msi_domain_alloc(struct irq_domain *domain,
> >                                      unsigned int virq, unsigned int nr=
_irqs,
> >                                      void *args)
> >  {
> >       struct rzg3s_pcie_msi *msi =3D domain->host_data;
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned int order =3D order_base_2(nr_irqs);
> >       int hwirq;
> >
> >       scoped_guard(mutex, &msi->map_lock) {
> > -             hwirq =3D bitmap_find_free_region(msi->map, RZG3S_PCI_MSI=
_INT_NR,
> > -                                             order_base_2(nr_irqs));
> > +             hwirq =3D bitmap_find_free_region(msi->map, rzg3s_pcie_ge=
t_num_msi(host),
> > +                                             order);
> > +             if (hwirq >=3D 0) {
> > +                     rzg3s_pcie_msi_clear_status(host, hwirq, order);
> > +                     rzg3s_pcie_msi_update_groups(msi);
> > +             }
> >       }
>
> [Severity: Low]
> Should rzg3s_pcie_msi_clear_status() flush its writel_relaxed() before
> rzg3s_pcie_msi_update_groups() updates msi->groups?
>
> On arm64, the relaxed W1C write to RZG3S_PCI_MSIRS(group) is not ordered
> ahead of WRITE_ONCE(msi->groups, groups) in normal memory.  Another CPU
> running rzg3s_pcie_msi_irq() can observe the new group bit and read
> RZG3S_PCI_MSIRS(group) before the clear reaches the controller, seeing
> stale status bits.  The same ordering issue applies in
> rzg3s_pcie_msi_domain_free().
>
> Reading back RZG3S_PCI_MSIRS(group) with a barrier before updating
> msi->groups ensures the clear completes first.
>
Agreed. In the next version, rzg3s_pcie_msi_clear_status() reads back
RZG3S_PCI_MSIRS(group) with readl(), so the W1C clear completes before
msi->groups is updated.

> [ ... ]
>
> > @@ -742,10 +796,19 @@ static void rzg3s_pcie_msi_domain_free(struct irq=
_domain *domain,
> >  {
> >       struct irq_data *d =3D irq_domain_get_irq_data(domain, virq);
> >       struct rzg3s_pcie_msi *msi =3D domain->host_data;
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned int order =3D order_base_2(nr_irqs);
> >
> >       guard(mutex)(&msi->map_lock);
> >
> > -     bitmap_release_region(msi->map, d->hwirq, order_base_2(nr_irqs));
> > +     /*
> > +      * The MSI handler skips empty groups. Clear stale status (W1C) f=
or
> > +      * the entire reserved region before releasing it, including any
> > +      * padding from rounding nr_irqs up to a power of two.
> > +      */
> > +     rzg3s_pcie_msi_clear_status(host, d->hwirq, order);
> > +     bitmap_release_region(msi->map, d->hwirq, order);
> > +     rzg3s_pcie_msi_update_groups(msi);
> >  }
>
> [Severity: Medium]
> Can rzg3s_pcie_msi_domain_free() actually clear and release the padding
> bits from a non-power-of-two multi-MSI allocation?
>
> When a driver requests a non-power-of-two vector count (such as 3),
> __pci_enable_msi_range() passes the unrounded count through
> desc.nvec_used.  rzg3s_pcie_msi_domain_alloc() reserves 4 bits in
> msi->map via bitmap_find_free_region(), but only maps 3 virqs.  On
> teardown, irq_domain_free_irqs_hierarchy() frees one virq at a time:
>
> kernel/irq/irqdomain.c:irq_domain_free_irqs_hierarchy() {
>     ...
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
>         }
>     ...
> }
>
> Because nr_irqs is always 1 here, order is always 0.  Each call clears
> and releases only a single bit, so the padding hwirq is never cleared in
> RZG3S_PCI_MSIRS(group), leaks permanently in msi->map, and keeps that
> group bit permanently set in msi->groups.
>
> [ ... ]
>
Good catch, you are right. irq_domain_free_irqs_hierarchy() calls
->free() once per virq with nr_irqs =3D 1, so the padding of a
non-power-of-two allocation is never released. This is not introduced
by this patch, though. The driver has leaked the padding since it was
added, and on RZ/G3S it eventually exhausts the 32 MSIs after repeated
bind/unbind cycles.

In the next version, I'll fix it in a separate patch placed before
this one, tagged with:

> > @@ -811,10 +872,17 @@ static int rzg3s_pcie_msi_hw_setup(struct rzg3s_p=
cie_host *host)
> >                      RZG3S_PCI_MSIRCVWADRL_MSG_DATA_ENA,
> >                      host->axi + RZG3S_PCI_MSIRCVWADRL);
> >
> > -     /* Set MSI receive enable */
> > -     for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> > +     /*
> > +      * With Message Data Enable set, an MSI is recorded in register g=
roup
> > +      * n when Message Data[31:5] matches the group's message data, at=
 the
> > +      * status bit selected by Message Data[4:0]. The MSI data is the =
hwirq,
> > +      * so give group n the message data n * 32 and enable it.
> > +      */
> > +     for (u8 group =3D 0; group < host->data->num_groups; group++) {
> > +             writel_relaxed(FIELD_PREP(RZG3S_PCI_MSIRMD_DATA, group),
> > +                            host->axi + RZG3S_PCI_MSIRMD(group));
> >               writel_relaxed(RZG3S_PCI_MSIRE_ENA,
> > -                            host->axi + RZG3S_PCI_MSIRE(reg_id));
> > +                            host->axi + RZG3S_PCI_MSIRE(group));
> >       }
>
> [Severity: Medium]
> Can an unallocated or freed MSI group still latch interrupts in hardware
> while rzg3s_pcie_msi_irq() skips reading and clearing it?
>
> All 16 groups are enabled here with RZG3S_PCI_MSIRE_ENA and their
> RZG3S_PCI_MSIRM masks are never initialized to mask unallocated vectors.
> If a late in-flight MSI arrives after a group is emptied and cleared in
> msi->groups, or a misconfigured endpoint writes to an unallocated group,
> the hardware latches a bit in RZG3S_PCI_MSIRS(group).
>
> Because rzg3s_pcie_msi_irq() skips groups not in msi->groups while still
> returning IRQ_HANDLED, that status bit is never cleared.  With the
> controller MSI line configured as IRQ_TYPE_LEVEL_HIGH in devicetree, an
> unmasked pending bit can keep the line asserted and trigger an interrupt
> storm.  Enabling RZG3S_PCI_MSIRE(group) only while the group has active
> MSIs (or masking RZG3S_PCI_MSIRM at setup and disabling the group before
> clearing status on free) would keep hardware reception in sync with the
> ISR.
>
I don't think this can happen. The PCI_RC_MSIRCVMSKn registers reset
to FFFF_FFFFh, so every vector is masked until its irq is unmasked
through rzg3s_pcie_msi_irq_unmask(). The mask registers control
whether a received MSI status bit raises the interrupt, so a masked
vector can latch a status bit but cannot assert INTMSI_RC.

So an unread group cannot keep the level interrupt asserted, and there
is no interrupt storm. Enabling or disabling MSIRE per group on
alloc/free would not add any protection beyond what the masks give, so
I'd prefer to keep all groups enabled at setup.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.15=
2862-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
