Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465515;
	b=fHL2hTMhjNRYARG3SyX+fpoaGoPPNggF9VM2DqChdr8vBhjctWoyEgLBktfK0JWee5Eh
	 8vucKAD3wuZgN/qhcaExgjto9EGf0eyzSN54v4KTX+9b3GzXwNXm4UJsDXJbvBSS46FTF
	 chlJX+e2sBF7AAv2ZQnI7I0wDgMBt6Ki0mNXdUmamtQ7r/HzIAUaigwXex8JqSKvNBpnQ
	 D82Wc1Q5iD7ACkvM7XLk8mBwF3PSmWF+B2kZlT7Rfe+0WepYPvsjhQLrovwkuu9REnqAr
	 1RhmUf+dmqSA4Xlo9FFOfoSlrLDZ8cZih3MccBXdGYtbMQQCuHGoZi3ZPwJiTVz/szg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
	b=IYQwOCeogxygDl1iv3zu3hq/NoU5pcCO6OF/C8bx7RaAW8M+nZr327c4vpFZJIjhBrUZ
	 6hVyu1vXyr4yJRkaOKlcUDJUEkoBaWpx1TSNYC9N9plXOx8NPZ4LbzyPwSv2fP3+/Vy01
	 XxOtijmv1JDHaEhH7zlkjkbWFr0kIbK52k+9NnqZWNUYuvc6Ebk8vxVTxaOm+ZJoDNwz+
	 nR+yWEv6WzbnP1+w8J/37FWDNDBBm8c0xJA9gpWAM6t/4d+GNtEfjHKkEyMWFKpDTBm8c
	 k8ZWvtsBt1MonbHnXF470LhfAtxGNIdGDXzMxhFoLXiTxph3GsIOOcCLnv5a7UilX1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaKr2Fju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A220F606A685
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A220F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaKr2Fju
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b92a98d179so27127277b3.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465514; cv=none;
        d=google.com; s=arc-20260327;
        b=divcrfb91SgkNVHRQBHD+5LhdlgkdVauLOVqOcrxwbNxdIN3uT8jlTcFmvm5d9r5jg
         +Qzo/kVPk02CUvJHms0J2OX1PQQTcWJq2mfiP6egcCO8zQSygRMdK+4qY8Cu7RrKFjOR
         IdgWzbYY4zJNGZvz8Zk0g0De2KRRQ+XtaKgXxloPlX+A8lKwDAXuYuwCAp6Q2HzHUbAe
         cJcpTSZ8GxRAvxCC78V+sq5cFQ+gWLRGXyzVb68SAvl/faJkqMpiRuyapH23wOu6SzE9
         ZArNXPOcEPEq8zz5CS0Bkh5hV++T73Xm6Bs0s+59NFaU/jlklr0FETow06GklYiw6Yy/
         N/XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=c2fAHcLuoDcTgdquVLSh1C62bVDaG120rCtjxyTbMv20AyPsQwSeVgeNyxJ0kniQGl
         IOjbtOLvz6c88cqQIQ6s0q4q4aYctdHL1LhUjIRt7YcTh5m9IHYqt+umvAX4qFLN1cD4
         5OuD32eUaR5mGcJt7GRdrCIHu+yBFQaCQDJwQIGmnijZ4TQvuyYI/ALvkzOuBqzrDDEZ
         i94YjvfpFyOVuUEN7Np9EdhlZH0mqfWuWYLF4oOat02lwgXJDFojqXP1F37hjMGcvGg8
         vM+jUvsNaV0CWbj7fGRx2m2Q0vPTxEqJr180kz9THUQt7c/RDaSP2U7SIIBDJClfy0j0
         qKhw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465514; x=1799070314; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=jaKr2FjubkvtEpTP4wJQw1sQepOOq1Agx6Y3YqGiOvd77z70qRTFzBAvW8UYmjqc3N
         O6HO/b+mbKHTNrJbiCA4RkbBoKuz9kzG725wOVZWEWnB1sMl2McgOOAMb24F97KqNFm4
         svFe4kfhBuLzcvl25AKs1WgkUxj0kx/Bh+HJjlV9+dbYjCvIWkeupPRcJ2MPVMwOMstT
         mCOXVhp37lQd1PMdxnTTl5J/+MQAkPhv+6RxgTwqxEnhjiFSGJf4DBIgP4XYuK/XnvuA
         khEZdXWh/yun0I6lA9oXoPTWiMSOB445pRCR2G6ViZkRbd9Smlmk7IuYVNaToeMWYOdB
         meuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465514; x=1799070314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=x0HdmjjMuroKbyY6A16zI7nK01OPxrLm4YqZe/e8LE/N7sS+H+yBFELUZqk4NqAi7e
         gyq17b5tL4TqX+fy8VmXYm1FIt55c1f7XFb6EB3wWar8doLzCirjiQDGyE7LnOZr/9X5
         yH+9z4cLhSgHdo3zCCy6PfD4Co8FsOtmW01lHTTa1aJeU0unzkR0nhxdBwaHzMtbyPq7
         dYOKXD/WX+1KYHn1i7KM3N5lJCsPq3op5GkTOsOb+/rHE4ucgq0iCq3CdLOvg+dMBz8/
         FObXIXwV6QlrCl4IBrVhEUEDdpW1Rs+ABr38FpMi9fC/2o4pjsTm/EtlK3iNY2+ywHPy
         lF/w==
X-Gm-Message-State: AB4q+uEIGDWabTzUQ6HSTvg3lI2jUT7vSJOFr/9kQwFcfL+c/x90z1JO
	QngFCpIOiJg9fZHYEUD7k/qBrOhf9lCw+BE/yLagg0Ij/pXTcEFhETJbidkwX3E9KUYlZwUUldh
	jFx77Z7GfamBrIVX9zC8Fd+CRubUHcOb/qoLZBbex6g==
X-Gm-Gg: AZFdTZfXpVHPB/+dTNx/JedWnZOXFDrnv7/hKJhw2sFs2MDnWAzhcqLFZ1CKVdU7ysn
	GgfY7hhHFrc9whjQa5yKhgUJgL+kyB++tAh/SShi5/H2Av9FKzomvEMkvlVnogJJkr69BQZLlgW
	cKSCKkgBC+o8toUMvTEc9/TYTyrHVkC2U6yHuL2JEtjXKusv5ob/0Dpk4DC4L3wOsRiUaMZXrKU
	VdsrXwOZku4Tggb1gXeItApOApC1sQHzhaSLktRU6Sb3hacJoxtmYP8EYrm6nWsvyzs9f0VwjIh
	5eUp7msNDYNglK6Lwt68yWz72HtCrvBjHFmipA1JZyDQ1ER08ky5VmI0pjR8081tkzHoyv042te
	ly0LqCKhE72tPgOmgg+2S1sxLFpajnbpbQav72Y7EL25dsPElsJWe7dMKIVv5ckuCqmmwjjIhvf
	NNIScMMiR9h0yEnF6ECQoVZ1bxmSfvqPlihH9ypTbASencWbi7eX2H4nUbeRLXtoW7hI5aQtXjl
	M0=
X-Received: by 2002:a05:690c:f13:b0:8b9:3456:48a4 with SMTP id
 00721157ae682-8b934564ac6mr35823977b3.29.1798465513534; Mon, 28 Dec 2026
 05:45:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-5-robimarko@gmail.com>
 <sashiko-outbox-290420@kernel.org>
In-Reply-To: <sashiko-outbox-290420@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:45:02 +0100
X-Gm-Features: Aa3M54p3jlmnmEgtuANGks3uAcdoFxYpKoAhhwhckX7l4IbV-RFdQkXqibclMlc
Message-ID: <CAOX2RU6Xu+RvHqgknnQwgoWjX=fFaG_V7b1r5j50-LXHkzi_eA@mail.gmail.com>
Subject: Re: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:06, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpufreq: qcom: private links.status and device_lock in
>   qcom_cpufreq_link_cpr()
> --
>
> commit d4929e54a970c5861d2da068c626e3953d009d18
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq platform device to
> the IPQ8074 CPRv4 provider during probe so that CPU power domains are
> detached before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..1b9b8c154a50d 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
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
>
> [ ... ]
>
> > +     /*
> > +      * Hold the CPR device lock until the link protects the provider.
> > +      * device_is_bound() stays true while the core drops the lock to
> > +      * unbind consumers, so check for an unbind already in progress.
> > +      */
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return driver_deferred_probe_check_state(dev);
> > +
> > +     if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> > +             return -EINVAL;
>
> [Severity: Low]
> Should qcom_cpufreq_link_cpr() be reading cpr->dev.links.status directly
> and taking the supplier's device lock during consumer probe?
>
> dev->links.status is private driver-core state maintained under
> device_links_write_lock() in drivers/base/core.c.  Taking the supplier's
> device_lock() during consumer probe and calling device_link_add() under
> both locks couples this driver to internal driver-core locking.

The CPU devices own the power domain attachments, while the
qcom-cpufreq-nvmem platform driver is responsible for unregistering
cpufreq-dt and detaching the CPUs.

Consequently, an explicit dependency is needed to ensure that the
CPUFreq driver is removed before the CPR provider.

The supplier device lock is held across the state check and device
link creation to prevent a concurrent unbind from starting between
these operations.

Checking device_is_bound() alone is insufficient, as it can still
return true while the supplier is being unbound.

>
> As noted in drivers/net/pcs/pcs-xpcs-rk.c:rk_xpcs_create(), driver-core
> discourages taking a supplier's device_lock() or reading managed link
> state on a consumer probe path.  If atomic supplier-bound checking with
> link creation is needed, it should use a driver-core helper or flag.
>
rk_xpcs_create() also accesses the supplier's links.status directly
and explicitly documents the remaining race with concurrent unbind.

In this case, allowing the CPR provider to disappear while CPUFreq
still has active power domain attachments can leave CPUFreq accessing
freed resources.

I agree that a driver-core helper providing an atomic supplier state
check and device link creation would be preferable.

Is there an existing mechanism that provides these guarantees, or
would introducing such a helper be acceptable?

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D4
