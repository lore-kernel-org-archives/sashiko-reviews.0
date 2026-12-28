Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465463;
	b=l2uppm1UM49V97/eIUAYabM1bqWAyL4WZ3k0gDrYeEY3wjt02WtQzz7lJDEAREz2gGIA
	 f+u47ds8ZWhI2Tbzniw9AAdYbSmEkDE0b3w2i0vhmrMUKsK+durvoew+lHujbwEn8mEit
	 xjMn5bFHbARiV0And4UAPSzX0dczcS9CATaxCLvE/fK2X5bBmAlfKmecuewFcj1J0yMNI
	 esAHSt9O2guFonKOfzRVZurnzjAg/pb/SMirFKE3Oli2koAlO8hy31DQN9mPok7NFn5WI
	 gPdyGmz5QM+Hgs82dkeIcF3UkgCSeZrz/LOHGPG9cR+eBD5sgWSyBNf8ilBZI5rko2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
	b=kZ61WlYtKjdkMmU+InfQT2OgDUUx1zyxQKAMaWx3XtViZsiGsh2Og6rrHccfFJYjIwzG
	 X619IASMVvD+CBAfee0tZ1FSN5sZu0DMGmOzs6Wou/sJLRh88IFyJkNlQBPcx2tIO8vuS
	 5KTQOckJb1NPWLKgXCNWAP2iDvHK14OVQTbBGZIEFAg0pX+NqUrGKISGu5vGAbWJPFE2Z
	 Kg4RDunB9EJHjDMT3AOkF4QJVDqQjJSaMSJuyUlA1GwtxwSm61D7MsNvn6runQoEYvkHP
	 l3mboIJYu8g/h2ZD5hEShICDK4OsyJuFwRkNeN9J7Mr1cysdLUeG4EY8ni5COy3Vcuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqbDcydl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA7D606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqbDcydl
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b9694f4fa1so8663007b3.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:44:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465462; cv=none;
        d=google.com; s=arc-20260327;
        b=e6XRmRdGP12VexdxS1XbFw2i2SDm6lq0kPFIsKuNksbevIehCU2bYAXKsCzzICrc/a
         b0BCQGJwpW30Q62atBQbfG+cLiAwQBizNcq6oPLkXBJTsdLJr1G8OK5A5asfDiocs+3y
         WVQnqHLKkSROeC4JsK3EMHO556I23wPB82trnbzxqWP2/C7Lp+24sGfpeT38GsxjOM/a
         fMkah2QxTGbeeJDhpLBTBm3vzeZWDtFIgkzkh79/mEIbz7lb7HOJdiEFkks857MtMofH
         AcpGJLwhzkMzq+I+dquktOntY1vmJ8Dm4Xyln7gQPtXokNpb1R13eCdWNjmwY8Lg/Ode
         HhDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=VIKjlixyWnIzhEwJPc2lo7igKOXQz69bzxnYn4ZAQ/ASOX19GYjJrLSX4bVmLCW6Mz
         9EDUwGN2xPWTwXblEY50qRskIoJvT/F7O2Se8PuL/D2ZrhTTKN0C06DJ9U7poAw7BnjC
         yPg7bcN24DfcfbOGNacXibY1VYmpFZvJvX0uPjRpEzv4j2odI2edubZawngaDbGMs+YW
         WAre+j+v7G9IWyMa9KEA0Hlglf0Bo28uLzRkp9jbEu+6lNywQUcwSGv+tVgcIa9Y+9Xh
         XCnrJCd3q6RO8hoquyQYaG28lx5YwEjCwZ2o4xbvIRmrTQ34K/yyXsoBToRCS0/2KBuA
         nu4Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465462; x=1799070262; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=OqbDcydl8nfrdaEdSa8sq8DfbyLnS3P9JXxtjPy73JFvJ9LAqEp4yvOhvf04eQ/HVe
         CGrITl3RiLhVOdJboPRenWSm8KGY5p+YTAVBzX76Un4RwGU/wOJ0RPZ2U8+Jtx43+3Ea
         uUB5ntGIdsxwXPi8L9r11FsoXNI9NdE1mOOa1E+tuTNs6nU4495Y6W5Y5KBiKlKSHMyC
         +0+OrhidZdw1Bo0NE1VWHMDg+P8zOQKHBlvtppIwEKmhgr3UxlSEx8jzIi+ufUdIT8IT
         KYG5S5bAsVkdThsZzHHdw3MaHuRvnjOHi91yd5m5I88WN8yLHzFDsH8TUHL3Zfhd94BK
         6hhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465462; x=1799070262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=r5kfRArvtQcw9jDYXFzbiJ5x8YDMKWAHcj08bNCnLw9xtIFofORkop6wTIvctTQchf
         0W6ZzDc94LJruNy7GljqonQUbQJlNzKGlyAuF3IkYXX7BHgzFQqbxSEyiP4MbQm3u4+L
         T2i9DJn8Oa5Aonee0oSSsHDinS3YBokI5Wby6/UY2PFHvj91X85KH6tKAOVc0cvy/WxP
         EhmNNp2GhaVn7HN3oo74dNOUsR8zeH4YkywxYqTV3aUJluzyuG/Bn4DzNckZI4ssDF+S
         kf8k55+/a8Ur+JF4qptaXfRlu/gtF4DGrAxZ6CAfPXIutzYJeHOtYfnWZU5CVuHat+dU
         uW9g==
X-Gm-Message-State: AB4q+uGlFq3J2PGwLJxRGosbr8AVhlX6Axn7ZWqmZfdVL+S1DCvwtReM
	xCnN5g1dWtsPs734oCdOhz1MsuTXzIxPD4OIDk2jWS1t8ovzza6hglvjrOcaOAxMZnLvhjGq5Ud
	mXSc+DKVQK7fy7H5DANlKcMNA5ha7X137Y8Gsy1i4iA==
X-Gm-Gg: AZFdTZfOfxuGZYtOGMWWuKZ6MJf98dSJJe1nEb+jeTb7Dpk7fWGCutJGRfNKGNErtVQ
	Y/TX/WVqFLnfOmSLODlxxIJfiEJVuSckYcofv6KzKFOebu1NUx5z0O0dI0ryY3lIgv/cgCCwtT2
	qYTdm2Eht46XI8GUcTQ5pcVvqzFfpCPBZDwjFVTCQeJJ2PgOtFo3m1TLtL6YLCDHD7kqF33OE7A
	jZ1yd7K9eOHUiN1EjSEm5t/mIZpxkIKqM2RqrIBGlI+hkJpevJx8NxtMYG4RWHgWfFm6Xuo6P0Q
	IGKc/4IoN9zoBsNH9JBbxW4Ncmr0Vorb2NkuU7csStwq4+9ORUb27JqJGyx8gObM7QnEORaHd7G
	Yi2evdBtMC1AqLidR+vpfQ3/fGly0Nt4an5gEFnPPDiH6MEpWOspF4o76xFKB4FghWhzWNHzqtq
	b/SkcLZl/H8KkFfVF9jepTLJqRoisMylmzDVqfMo1V6Y4Vb+jutlq0s1HAsq+eZU6kbise8xJhm
	Q==
X-Received: by 2002:a05:690c:34c9:b0:8b9:3800:b664 with SMTP id
 00721157ae682-8b93800c2fbmr34198067b3.67.1798465461942; Mon, 28 Dec 2026
 05:44:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-3-robimarko@gmail.com>
 <sashiko-outbox-290430@kernel.org>
In-Reply-To: <sashiko-outbox-290430@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:44:09 +0100
X-Gm-Features: Aa3M54pkhBfV-RKu0ZCuUAM2xF8nwUGL2TrGzH7WPcz-c_aAX0fj7l8hZQwL7lE
Message-ID: <CAOX2RU6WsewzM_qFgdyri9cj9hehkTVr+Wwrp0v5wKB+Ks53PQ@mail.gmail.com>
Subject: Re: [PATCH v5 2/7] pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:12, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pmdomain: qcom: cpr_ctl_disable() does not wait for CPR4 busy
>   bit to clear
> - [Low] pmdomain: qcom: cpr4: cpr_get_apm() reads private
>   dev.links.status field
> --
>
> commit 1d959d7348ae8442959273e6cec4e8a7b1731b9c
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.=
org>
>
> pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
>
> This commit adds a Qualcomm CPRv4 power domain driver for IPQ8074 that
> derives CPU voltage corners from SoC fuses, exposes them as genpd
> performance states, and handles closed-loop voltage scaling and array pow=
er
> mux switching.
>
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@l=
inaro.org
>
> > diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.=
c
> > new file mode 100644
> > index 0000000000000..418090c787f91
> > --- /dev/null
> > +++ b/drivers/pmdomain/qcom/cpr4.c
>
> [ ... ]
>
> > +static void cpr_ctl_disable(struct cpr_thread *thread)
> > +{
> > +     cpr_irq_set(thread, 0);
> > +     cpr_masked_write(thread, CPR4_REG_CPR_CTL,
> > +                      CPR4_CPR_CTL_LOOP_EN_MASK, 0);
> > +     cpr_irq_clr(thread);
> > +}
>
> [Severity: Medium]
> Should cpr_ctl_disable() wait for CPR4_CPR_STATUS_BUSY_MASK in
> CPR4_REG_CPR_STATUS to clear before clearing interrupts?
>
> An in-flight measurement takes roughly 25-30 us to finish after LOOP_EN i=
s
> cleared.  When cpr_set_performance_state() switches to a corner whose
> voltage equals drv->last_uV, cpr_set_voltage() returns immediately, so
> cpr_corner_restore() and cpr_irq_set() run before that measurement finish=
es.
>
> When the old measurement completes, it latches CPR4_REG_IRQ_STATUS after
> interrupts are unmasked, causing cpr_irq_handler() to step the new corner=
 by
> one regulator step in the wrong direction.  Polling
> CPR4_CPR_STATUS_BUSY_MASK before cpr_irq_clr() would prevent this.

I instrumented the driver to sample CPR_STATUS, CPR_CTL, RESULT0 and
IRQ_STATUS before disabling the loop and for approximately 100 us
after disabling it and clearing the interrupts.

Testing on Qnap 301W (IPQ8072A) across 5051 corner transitions yielded:

    captures=3D5051
    busy_before=3D0
    busy_after=3D5051
    late=3D0
    late_steps=3D0

The following is a representative measurement:

    ns_after_clear  loop  busy  result_busy  irq_raw
    before          1     0     0            0x5
    938             0     1     1            0x1
    13073           0     1     1            0x1
    24271           0     1     1            0x1
    35365           0     1     1            0x1
    46459           0     1     1            0x1
    57605           0     1     1            0x1
    68646           0     1     1            0x1
    79792           0     1     1            0x1
    90834           0     1     1            0x1
    101928          0     1     1            0x1
    113073          0     1     1            0x1

It appears that disabling the loop causes BUSY to be asserted and
remain asserted while the loop is disabled.

Interestingly, the downstream Qualcomm CPR3/CPR4 driver also explicitly
waits for BUSY=3D1 and LOOP_EN=3D0 in its interrupt recovery path.

The driver already clears IRQ status again before unmasking interrupts
for the new corner, and I have not observed any late interrupts during
testing.

While these measurements do not rule out an in-flight measurement
during a same-voltage corner transition, polling for BUSY=3D0 after
disabling the loop appears incorrect on this hardware.

>
> [ ... ]
>
> > +     /*
> > +      * Hold the APCS device lock until the link protects its regmap.
> > +      * Check for an unbind already in progress, as device_is_bound()
> > +      * stays true while the core drops the lock to unbind consumers.
> > +      */
> > +     guard(device)(&apcs->dev);
> > +     if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Low]
> Can cpr_get_apm() avoid inspecting apcs->dev.links.status directly?
>
> struct dev_links_info::status is internal driver-core state maintained un=
der
> device_links_write_lock() in drivers/base/core.c.  Reading it directly fr=
om
> a platform driver couples cpr4 to driver-core internals; this check shoul=
d
> go through a driver-core helper or a fw_devlink/syscon supplier interface=
.
>

I would also prefer to avoid accessing driver-core internals here.

However, device_is_bound() can still return true while the supplier is
being unbound, as the driver core temporarily releases the supplier
device lock to unbind its consumers.

Furthermore, device_link_add() can successfully create a link to a
supplier that is already being unbound, in which case the link is
created in DL_STATE_SUPPLIER_UNBIND.

The APCS mailbox driver owns the regmap used to control the array power
mux, so its lifetime needs to be protected.

I am not aware of an existing driver-core helper that provides the
required guarantees. Suggestions on how to achieve this without
accessing the internal state would be appreciated.

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D2
