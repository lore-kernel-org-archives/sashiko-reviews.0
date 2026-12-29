Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543761;
	b=hynuBZ+x+SnxEbIuKafyM88vme7JoAXlBEq4zd5joaG8k1ldDV9hYcja49HxuyU461Rg
	 TUEm2X7ABQssxxaCWm/DbKG0tjpRK+LyaVaSPqvYjFigS/jS6BydzgCOWzZaknQz6Q1Mt
	 abzFaXUREwzi60ZR3khpJLdH4qdu5Fz6nav0J3qCZLfzTu5EZhEx6ufPYM2Ar2qH+YWsp
	 DoVonyKsjDMvvuUXw93cQjBqHyBtc4S2TQ/zTwKwm+6WE/IgeRmnWY/WS5WWOxtSJc71l
	 c7r+TIGbv4hii1q6h+gbFjFtMPZn+Cbg7gxonsTVzH+JCboI0RVY7IeCdY6NQYbNBVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
	b=Zms4hMfn46ZNJB9WFl6X3n2FhG043cntamG/a0d+S9uLJ9AiBOfVswG5OC37rzDozZP0
	 DaeiqJUMvmShynVINMUb0Qow6vBPblpU/XLZM8d7S3xDMY1JRuyvnF9rbdk41pqvNmLAj
	 vRnp7vjDU50ItJlpEFoJ2P/13cabrOAhlzG+Pr8ekFoJjPEANNJdzxLkE4LYo3MipQdjY
	 xaK1Z+R9dpNe+p0gD36FRt/2qrwSxaY4evMhDih8S7azA+wDDG1luRiomLQ5DCZQP4hCn
	 YhUxCh/mHROOIG26CokqJibkmJ9p6gAolK4A5Jyj9ebn+jkSwJUrOs81o58YbO/lIwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZHuPeEx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A32606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZHuPeEx
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9266fa1334fso27062896d6.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 03:29:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798543760; cv=none;
        d=google.com; s=arc-20260327;
        b=e/A7bEilHk7zpqjxQroEO1TrQNYtDmjdSsRggUz9w7rkrKL9E6JL6GCX8sljyW5g0s
         T8WDgBV+GYP9wWHzqEMK041Q2FZhZw8799Bw1IXIV9kGHrOd/8fvrNvs1PRQyWS0+cE+
         B7jXb0kuPrB6A2h9ufGlT+4BFyE0yT9cgRf5im4NpM4RmwpS3ucVVBknBI5JvFO2zs5o
         ZS5CE47tUsWMHHAN7ooYX1J7k/Ptsj85TwNFyRhLlFxCz1vJQqt+yt9Nsoci98aGJ9Ns
         Hnslatf2euUgIBe2WggGoutiOmPfQlsqVamzhlYcOqiB5RxbRwT5dvUJ1JQJ4CRUizae
         BV7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        fh=X1JhxaYjkbjgjoCSZoI2I3ZVv4DFxCGR4AlR/ahFtqQ=;
        b=nHDaTzzVFznPUl393tjR48TyKbOxT1f/p5fZIL8jZ20EALm98o8zvrWYpSi5JAOKdc
         B5unrkimDlxBJkQB2chW6A304dSWuZiLMEgl9N2wN7OqN+ZOTxcasmt6O4ZBVODTM4bb
         /oDrkfpwFseCrdy/5RDLG85iWkBgtcHXJ7sGtmQhSSY+rva/IZcTSuVqAPDSHY5SUB7Z
         cViGa2tbBe29i0kmuPirhNQsKNPsGgsrkvc/d2AE3KgdII7513euOnVa6FalRm60Tozl
         aHsBV3M6j441b+aPkXSbHw1juQRzy8o0v7E4i8qrvNGeMGi2Yx2+RGc1YUp9ZJTMWQ8X
         Lb/g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543760; x=1799148560; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        b=qZHuPeExlj3QONGLz6rCgE4vw8jHxtzRcgnxDgvWX34Y8b/2zJ+ddtTKp75K98Tv3v
         Z7j8bfZLuWiF5HoMDtTEyb3ePeLICvyN8dc4BFXcZfoWiJjPDnC/QwAZeoroy9dA58Xc
         vTjvI/1CHy2ZecUA1wAaFLV07DR7CRjR2qIwZCdjMNCH65WRsOiA2u5CQ9gKu89rAyEp
         7SrLH0iKz1TLErm6+JYFiomcFuKL6U9uzbMhNrsCTek9xVHFEmdpfXFyiAPd0HV7TE2g
         l/+M+TMNvxDt13/+XsbYc9Op2c3laOebzcpVAm7Il4Q3YqAj3uIIy/8jZD24Sh3fJWuD
         LCyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543760; x=1799148560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        b=kjvrBbuQgOnkOWLC/y6FZ6B1eTyqUa3Mdo5/zRCo5qlJmltcopQzC7y6AQTUEdgs1R
         AlPa0b12TWZWrr7ovogP8l1w/tytYAJSiiGL7YITnSwC6JVSIwi/OqlP8poEuCDXEsHA
         WU6+86yvBMuz/WjyPCwNeflqLeIFB+HUPQp3KER9guEtr2ceEhajK1r0tt14HlNQ9C2u
         VtUWz3e+ssIsI1ZQkIZBxbf6GQu0fmdjojcmBEF+sFMhbQpy+NroZuLqRiaRPUJ6JjYW
         xSlqqrQbi6mpvHjDBItG8/cjLNYVL/owbk+wbD+gJtWa5U1s8Z01jGq4CwFHXqySyuho
         /+TA==
X-Gm-Message-State: AB4q+uGBrcP4DmG6ywfXmBPuLe2tb/mexjH3E8g/3maoWz/LNZ5TOUAo
	cTJQa/nPCNLzDIyuYqBkW59Ec7qF9jjRy4+jSW/IhcmAN3xkDQ7O4OnPlzWsPAXRAA1ELULvVnd
	o0pOP1lpAZ+pqz88Be3vXnWVYP/hHlWwC2tBoTM4=
X-Gm-Gg: AZFdTZfUcmCysnO+7IrVpStnDQMEvwqOjG859RVonzGVT7J3djHgYNqCLcd3OiQKGao
	6xRkyYp/hG3mkSdkIPJzb7dwAkS7t+3nWWoHYBgNWiI1YaFKhmOxJ4H1pT1g7nYUfNFgt2ficbn
	qGrP9kiaYvos8dmRjIAwFtv7bknI8wDfVRbsSApgQ2pMZ6eLKXVbTP8ScLySXebD2SDYf1LN5Bk
	vvRyTRd/wXEZAJr+AurxzebggkTWNszMVfLwxLVi3VnEXM7LgQaiC570drJT8yB3QoD65gmWXfW
	diiGsu5UY/ccb2eifJbl1gOUWrSup7n3IxsGd1pWZEDy8Qhvpqa5HVhprN0BbALFHmnQjFeMRBb
	5Dg7g2qCoTZ2MvfZHcVmVsyr/WTnbjhfksObRnae4a902n92JkF5HKcvZveWTpHVjEgVZHC+/IL
	8+wynrh6pHGOlcI5n2kAMwaN0W4drNA1ONm2lttAzSOYNQhPmzRpFPmnj1iKb9J0EpH82Esr7iF
	uA5VkNcjppKyebfrgvrThfj8fe2ho68FRUKLFSMYBp/SA==
X-Received: by 2002:ad4:5d6a:0:b0:926:4f0f:c38 with SMTP id
 6a1803df08f44-9264f0f0e1emr355632126d6.20.1798543760033; Tue, 29 Dec 2026
 03:29:20 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289205@kernel.org>
In-Reply-To: <sashiko-outbox-289205@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 16:58:55 +0530
X-Gm-Features: Aa3M54pAphKQIPymKCDuEDLSGak0h7_y3SaJkwd-0F4cZOi2a_YraV8FJqAFdbw
Message-ID: <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, nareshgottumukkala83@gmail.com, 
	paul.ely@broadcom.com, mkhalfella@purestorage.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> hold it across queue_work()?

It is correct as it is, but I agree that it is not nice: today only
nvme_change_ctrl_state() takes this lock.

I used it because the state check and queue_work() must be atomic with
the change to DELETING. Otherwise ioerr_work could be queued after
nvme_fc_delete_ctrl() has cancelled it.

A flag in struct nvme_fc_ctrl would also work. The delete path would set
it under the nvme-fc ctrl->lock before cancel_work_sync(), and
nvme_fc_fcpio_done() would check it and queue the work under the same
lock.

Keith, Christoph: would you prefer that? If so, I will test it and send
a v3.

Thanks,
Soumyadip

On Sun, 27 Dec 2026 at 00:58, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-fc: direct acquisition of nvme-core ctrl->ctrl.lock across
>   queue_work()
> --
>
> commit f048dcb7632f0728abeed7358b7448a4177544cb
> Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>
>
> nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
>
> This commit moves the ioerr_work queueing in nvme_fc_fcpio_done() before
> the op releases its controller reference, skips recovery for ops aborted
> by association teardown, and queues ioerr_work under ctrl->ctrl.lock only
> while the controller is live or connecting.
>
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index f9e25261d408e..c55f657f1b83c 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
>
> [ ... ]
>
> > @@ -1875,6 +1882,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work=
)
> >       nvme_fc_error_recovery(ctrl, "transport detected io error");
> >  }
> >
> > +/*
> > + * Start error recovery after an op failed. The op must still hold its
> > + * controller reference. ctrl->ctrl.lock keeps the controller from mov=
ing to
> > + * DELETING before the work is queued, so the delete path can cancel i=
t.
> > + */
> > +static void
> > +nvme_fc_queue_ioerr_work(struct nvme_fc_ctrl *ctrl)
> > +{
> > +     enum nvme_ctrl_state state;
> > +     unsigned long flags;
> > +
> > +     spin_lock_irqsave(&ctrl->ctrl.lock, flags);
> > +     state =3D nvme_ctrl_state(&ctrl->ctrl);
> > +     if (state =3D=3D NVME_CTRL_LIVE || state =3D=3D NVME_CTRL_CONNECT=
ING)
> > +             queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +     spin_unlock_irqrestore(&ctrl->ctrl.lock, flags);
> > +}
>
> [Severity: Low]
> Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> hold it across queue_work()?
>
> Everywhere else in drivers/nvme/host/, struct nvme_ctrl::lock is private
> to nvme_change_ctrl_state() and no other transport locks it.  Reaching
> into it here couples nvme-fc to nvme-core's state-machine locking and
> nests workqueue pool locks inside ctrl->ctrl.lock.
>
> Could synchronization against cancel_work_sync(&ctrl->ioerr_work) instead
> use a transport-local flag protected by nvme_fc_ctrl's own ctrl->lock, or
> an explicit nvme-core helper?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226191451.45=
645-1-soumyadipsaha1990@gmail.com?part=3D1



--=20
Regards,
Soumyadip Saha
