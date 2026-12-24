Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131891;
	b=TQLzVfSA3rH4flz5cbzmMAePdlZLcDLZcq9p/LQSnvJckhmDd11LP2m8X1mXIO9MsI0m
	 TUzSwCV1mRCF6EG10bVPojYgicvlDDy/2ynYyz9sdZeC4dDsM0ykRT/mN8xo30L35xUSY
	 zjloNWldPMi/AM3XwMgqkadN7PmRRQLMEB7lAF4FBj338ZWFJIkVeMfJub7PvhBxFbVsN
	 kHRHbln6kd1/QNJobT1K9r3uo2QcZY6RAN9ZM5xD/x5b/RH+plLDheiHCS/iML0TpDeBc
	 lEDGtROQTtmLE8kIIBsbsMk8546MliVzHVjpIj9JS/sG02SkHpDiKmDGsQSdZhEz3NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
	b=hRfHbO5Kr+skAK973OHOcA15ANFDhd5F6eJbUm7oddarjJ4N7jz4xy5iH+zOORg3OfRi
	 feL1V4cfRmHpcmPBfo/CamyXWo/E0ZCfq3WFAB31OQiGK5ZKrtCwHoXcxXwhQWFHO8NQ+
	 TK+ogMgPtrwfBaY8oFaF///7K+2JHQWN76QAy+YQ2U+cltg1jrlgnsntBaCIvdOZtyjfo
	 y+aOmw798PP9fL3rJsczAUcdUOwbPnmhdxeACXOCnhz4ZsyZzrL0IO5AproK7yHpZORap
	 Ezl2Go7W3K4j45diQ4qiYRLF/TGEUhGTFjxAwfCde+Pvh0MquvECpRdGymv4Z7Nxhng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJCpK7sl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9579E606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 17:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9579E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJCpK7sl
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b9217a01f6so22190467b3.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131889; cv=none;
        d=google.com; s=arc-20260327;
        b=i2YpruU08gaTr+hUetLnP8z+yNewPdGAVUuC8KIF/LsHrC3At33mLs/yVyr5OQ7MeA
         XTjYPXSExt0MrGtJVHw5Ts+slfhbJl+3tMmWoYGRaJMTu+btRWAwcn6OCbXat5ReitRe
         IhiXcSlz8qILSGMehk10Rphu0d05OvBF5+iGsTztIHOfWvM+g/+8Mc/TQegbOBGZ6SF0
         B5E10m0/nSfnwB7aNhX5/Ffvavq7SWtuL6WoIuL8joWI6tRKSYJCBFVBlri1UvqQhVVe
         foFmmwpNISK0OexaqDGCo6NXb7jz/A4r0I/NSPqMWHkeDKbwWly23Q9F9NQFkXZqZ5Vq
         /nXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=aQUU+VZ6r7tirlhzlrxN5eY1UQc7B8ax4LqBz5RFXqfWkmBXnvDTXBESFGu1J6fbH0
         nysGeBvHLoy2s8VpLha88ty9TQ6fJ9XkZvkYRaf1aJkZeycA7EHG0xWXwGAWvXf4n4gq
         BAS+xM5HmAQJDA/6ba1novgeBeX8wjG6pI9v5SiQJ4l1e71RiEr/5heNREcj6YCz6p3q
         cieLGhjJWwYi82EHer28eMHbnofTEq3mjTR3/e8xkiIrNjba9fcdBWWCO2FeSuJ59QWi
         Yvybbzirb0hhQMXT7vhrweI1bzEN2kpNeDnPyb2ZWlGZpNO+mSneRL5/G6aGMm66kip+
         VJNw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131889; x=1798736689; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=XJCpK7sljiuYjI+z2qaAPept+kBkNMmOExaZLktRP45D2ZqNQKxKlpFK4xbefVFI0c
         CSt50U+K/MGgquD1IrYnWYrWnhVxVhKSPRbToKN4VZF+wsbGS4zdNaJ0x330Np6MSFAU
         Zs09uy+H/5Purt8iDBrsYmDlwVfbJn93PMujHntoqq7IvVCR63mRmffY8V8AxRmDs/f7
         lVs4NRdy1wizhc49tK6lGwVQF/wLAO4Ly65F8fHWM1BBl9fIF19NQTaIGB9b877AuLlI
         trHycUEHbI2YeVH6ptTQQbZpf/yN/bhQwgUuvDTJvKcka3RxFYV81uIkvum+RwPpeoa5
         GPDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131889; x=1798736689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=WvL0q1Gw7pcu4EPd+a97s8+9JJrjrwB8IZ+QrMgYTCbWlIPvY/gXb3q2qInbXJbaMB
         8Pjr0wv8E3UQiK/ftfDysApuQRuEYQw9XV+Xe6FMvGUqeAegAZR8HZGEYMyi3iauIunw
         8Z73DXjrOBc2CRvNT+QVDnPCCYV0FZzshHxn8TUX/Y2QR5uhsJUdcjXYWyjnnu5S1WkJ
         /8FGMFBxoxE4rh6twnRFxdegVNqXAB8PQTGyfKnmUEZldQu58nRlbSwYowcz5PTpLs4o
         nfStKnB4GGE3AgwcoUrUTsVDlPh6kIJkq4kIjDvxkbL4kMRRQ4u55J/DI6uATVkx2wCm
         yfkw==
X-Gm-Message-State: AB4q+uGhoaxSIEsgUzht8C8NW69PXxIoUdeuE5ZV9P4p3yfODfAEo84j
	0kJ5va+z9AEASKyemJ/LHVT3u1ri8z64RPeVs5lFq90pSDH7uhOqXYzp8VWnLKH6T4jCw1PaBz0
	tPK4Bu2zc/TOg0WxqGzOBtnUhmnmzJTiGD4Oic5KLXwUc
X-Gm-Gg: AZFdTZdBH0xjoaDTqXv+BhBB6SLKqLfhCw/9goScIkEGrSeu/cws5zATmMdVVejGTnR
	Kb/1FMNX82BD22QND5zQHF+rROQ9wztxP8nCLCSs80+5GfbmuMZ5T5xKEDn8J0haXSe5fFA9EsW
	YauUeLbTiw1ESZ8RQhwuo6iebw0nC9583V2DiLVnPM6wFErq6kHGFjzlMZDq8WlZmTBv5ZwJFZ2
	duqnj6As4pD7vjEe/xzK3uGjAoQn+7sRZGBmLO6urBC/7+f00xnOCOyQbxTG+N0onEK8ocqyf7g
	ZGyOJb9lXRnXvgazmzejx197kSkzV0CA6+2DJWGqnuXvjLocN692G8QGegGm5Yl2C5uAd0vw5G0
	1TgpzeheWvEHI8smROSOJKfmDiaF8JY21M42BkvkhbpWhApCA4Eqzb9uaN5kGZly0o+MogQlMPz
	KRHr3rtDJsecAYNJNXs9uAxqET7ZVezEIRlPIYYfxKv8S/LlpQwWX9EGQ1bU64eGcJSJsme3E4M
	c4=
X-Received: by 2002:a05:690c:498f:b0:8b9:3834:15b6 with SMTP id
 00721157ae682-8b9383419a7mr11158077b3.32.1798131889291; Thu, 24 Dec 2026
 09:04:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-5-robimarko@gmail.com>
 <sashiko-outbox-287548@kernel.org>
In-Reply-To: <sashiko-outbox-287548@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:04:37 +0100
X-Gm-Features: Aa3M54raBKTRb9UOyD9UtucpqVZzOXjKMC_U1h43Fl372ALcSoDsRyNPyNEZxWQ
Message-ID: <CAOX2RU7SSBgBK_KNyDHuKPfT4KzACMzE_R-Ar+dq0wm1pUTCRQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 18:03, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] cpufreq: qcom: indefinite probe deferral in
>   qcom_cpufreq_link_cpr()
> - [Medium] cpufreq: qcom: qcom_cpufreq_link_cpr() breaks IPQ8074 DTBs
>   without CPR
> - [Low] cpufreq: qcom: private links.status access in
>   qcom_cpufreq_link_cpr()
> --
>
> commit ef751649876f02ced3dffd7c1244c0452123d4bc
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq-nvmem platform devic=
e
> to the IPQ8074 CPR power-domain provider before attaching CPU power domai=
ns,
> so CPUFreq tears down its attachments before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..eaac7e206ac62 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .link_cpr =3D true,
> >       .pd_names =3D (const char *[]) { "cpr" },
> >       .num_pd_names =3D 1,
> >  };
> > @@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
om_cpufreq_drv *drv, unsigned
> >               device_set_awake_path(pd_list->pd_devs[i]);
> >  }
> >
> > +/*
> > + * The domain attachments belong to the CPUs, but this driver tears th=
em
> > + * down. Order its removal before the shared IPQ CPR provider disappea=
rs.
> > + */
> > +static int qcom_cpufreq_link_cpr(struct device *dev, struct device_nod=
e *cpu)
> > +{
> > +     struct of_phandle_args args;
> > +     int index, ret;
> > +
> > +     /* CPR cannot bind without PM and the CPU OPPs require its voltag=
e votes. */
> > +     if (!IS_ENABLED(CONFIG_PM))
> > +             return -EOPNOTSUPP;
> > +
> > +     index =3D of_property_match_string(cpu, "power-domain-names", "cp=
r");
> > +     if (index < 0)
> > +             return index;
>
> [Severity: Medium]
> Can this break existing IPQ8074 DTBs that do not describe a CPR power
> domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> Commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074")
> enabled CPUFreq on IPQ8074 without requiring a CPR power domain.  With
> .link_cpr set unconditionally on match_data_ipq8074, qcom_cpufreq_link_cp=
r()
> now fails probe with -EINVAL when power-domain-names lacks "cpr" (or
> -EOPNOTSUPP when CONFIG_PM is disabled, before even checking the CPU node=
),
> disabling CPUFreq scaling on older IPQ8074 DTBs.
>
> > +
> > +     ret =3D of_parse_phandle_with_args(cpu, "power-domains", "#power-=
domain-cells",
> > +                                      index, &args);
> > +     if (ret)
> > +             return ret;
> > +
> > +     struct platform_device *cpr __free(platform_device_put) =3D
> > +             of_find_device_by_node(args.np);
> > +     of_node_put(args.np);
> > +     if (!cpr)
> > +             return -EPROBE_DEFER;
> > +
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Medium]
> Can qcom_cpufreq_link_cpr() still defer probe indefinitely when CONFIG_PM
> is enabled?
>
> CONFIG_QCOM_CPR4 is a built-in-only bool option requiring QCOM_SMEM=3Dy,
> while ARM_QCOM_CPUFREQ_NVMEM allows QCOM_SMEM=3Dm and does not select
> QCOM_CPR4.  When CONFIG_PM=3Dy and CONFIG_QCOM_CPR4=3Dn, the CPR device n=
ever
> binds and qcom_cpufreq_link_cpr() returns -EPROBE_DEFER forever.
>
> That leaves qcom-cpufreq-nvmem on the deferred probe list, retrying setup
> on every subsequent driver bind while suppressing errors.  The same occur=
s
> when the CPR DT node is disabled or fails probe permanently.
>
> Checking of_device_is_available(args.np) and returning
> driver_deferred_probe_check_state(dev), as __genpd_dev_pm_attach() does,
> would bound deferral cleanly.
>
> [Severity: Low]
> Should a consumer driver take device_lock(&cpr->dev) and read
> cpr->dev.links.status directly during probe?
>
> struct dev_links_info and its status field are internal driver-core state
> updated under device_links_write_lock() in drivers/base/core.c.  Reading
> links.status without driver-core locking while holding another device's
> lock couples this driver to undocumented driver-core invariants.
>
> If atomic supplier-bound verification with link creation is needed here,
> would a driver-core helper or device_link_add() flag be a better fit?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D4
