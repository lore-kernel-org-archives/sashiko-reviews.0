Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867043;
	b=wXGaSwIVp+WAv2BWv2XGkKqcmh1YwoM6F49j8lksnNo5O/MG0H+ojQsviJTlNMp+U9wP
	 bNkkCWY8DNm51PB2U6vN4jQ7Z8Ezb2AbHnd7iyYvb1xwebpjxBwwebYlGH3Gngf4oHLOX
	 9NLxyxw6vtXs4Fv+vJPmTl7UbxHojwwDUPDpxZL6tyLNVhT4iklc5SVLN+9bjHCrsnJA0
	 uz+8BAUpfcxufxOk78xcER68VEk9K0Wi+DOePQVI4sydniqo9myQSLcxXG27DZXFDnQhi
	 sGLrVyvj44XWAp4D2ciTnSLTY6PZR7wYlCJIFHiTva5d13AZGRMXCzRjQNMmF00nElw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
	b=0NqYKsLAMF8cImwOtE64xe6vKAi6RAKneuUVER90mTomoi9tlsyCFL+CsB0kgZioGfBZ
	 UUPekO+NBRL83ytSIDc/u7EBdGVrQE8nGAOtVzJKt5oeO4RqgPEPVfM5W9QZbNw15zuST
	 /oo1TU2w2dSKrNmzxa72KEwIXx05rx9/6IpbMJ21z6I6D0xvw0Wc65m2U6zKW8f6dTTAB
	 9eEqRxemOM15nXjJKq9MC7WrIveEuOnNlthtgCEvNvaXSgZeQTqZJqRDuC+l2lW9/v8Fr
	 EWSFdUUnH77p1pc7gxm4N7P4MK229NW1yX3KSs2hgnbUlMBvoTd8F0Mrx/EmFVjHgmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wYAf/XTL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B035606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 01:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B035606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYAf/XTL
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f02042fd22so929857e0c.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 17:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867042; cv=none;
        d=google.com; s=arc-20260327;
        b=F/PvSYDsQsKJzMH7SFf9HC1zNNYdCA9hveB0QzIOd/+ldBw2qQ8v1wzkRWmTn6ExR1
         Pd3OYfAP9MeZ0StVs8jBvGWX026786l/NSiKlc5UkdwvhhXuXL5HGf6biXn9Ui4L3Y2g
         rxmedG4/hhMFQVaGGeK4Gfp3SAmSI+g+oIBw4jdBrLYsmU7Lc67ZLtKLhnkKTNUb71N4
         NEn5MMUhB98sKi3tFVepP4Yz5uDtdikGTZiE2Xap7pizCBonjGEsj/Z92I1cZZvW+ZWc
         uowRHDqx8z3ZaJ2q7YmK27JGZeHY5NG25qieP5R9AnRp0GLFQ4QRaAtBoILb0y/qvW5U
         77NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        fh=XkD28yGguXi1F7yEVOIjbe5hsgLiaTiqjVMoTT7ghvk=;
        b=dCOELxbD2uNdEXuKzsvK94nniDOOsc5tOP4Dn6815FUg7T5uJGs2/Fh0IYcQO7dOI/
         ++GTTvDcJkJD/oiLKsZHiMd+2ie6TRnSOcgg/fM39M6jVK732ERKZgko5C+DVkfRdT9z
         yFzkY8rtcpYluM5lMZgKKmqHKM5+OUybjtcVwSaP42UeJcs9LNO+C4kfNYSk5ePZb85z
         mLsmhELl2P+MVNvVEQFG/7VTUH41IOVJPXodoSzDSmSGAN8u1H+dn85eQkX6+n7A0ce8
         G8wWOSdbXS0Dh+POF4dvpowyGgVDb5+XOBor48f5TYVMI9miLEIG6eak5EB4Qb0IaCaG
         PTlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867042; x=1797471842; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        b=wYAf/XTL7hd7IZ+RYljwKV7/LnwM1hhJ8cCw2TAZaRUUfMD7pl8aHIBjGqXrg6dbCv
         vBFz9CW1c1YnJnkrKBmSdeEOtWELlQdxUKlhnjW6Gl2TjO09yJsRHTZTF+OV3yfG/2fn
         B7lhcegydbOsEYLQKhIn9M5DVk/TCU2/mDmC9WFJkIBsPNbBmbU2Wm5blJHuW3mmCnyY
         RyrdEAeuKlA3TWEPo+e5p68srBVzU1EYWgeS0LClZrhABHF/NCR7luhTvg9jAyYULy4Z
         s4y7LnxapYEdoG5vgt2Nx+OWewETMrm/nMoUv60R8i4uQAZamMd4ApNW4X5IaPLJ2PqV
         1OMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867042; x=1797471842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        b=MG8Fjg0DgC2S0ZjI8OXnaR65ys8ovoUFkQAm/JJCne1bJQGR19FJ916doFPbPhoG7N
         qPOB5eULUSR3yhMnuZ2+1lYf0Bt3grzvycAC9nDhtscvaGBq3GKn80kPGelsAkZ4zpsk
         W5Q4hr9XF0YDrlqnhi2w8XT9XoZwO1MVngaFCx3783xjSgYhllXoM1RHJe2lmrAVcbB2
         kpwQ+hn6jcVCcC6oFUHpSmDH0FQSDvqxu10vPnhBGVCYV8dykWPqwNWR4L6z+lYM/IlR
         BaWVSDvpWYXeXlvpP6uQijP7mA/skSR/neYnFVSdJ48XG71VUbAirCbghXD7JV1+4sUx
         YPhA==
X-Gm-Message-State: AB4q+uH2IarnD6RfzcqII2PYcXS9niaTaICKBHYOvP1ZJ53PR8g5u7fA
	5GtBneMGX0LZmwGJvMWUH/zMmiSdA1r81IfDR7tzirf8qCofmCHtyNmOCHd+EAX8ruuw33wyRyn
	x43MorJm5cYXa9j5z8DcthxK8M2KXaKZyl6uFQ8M=
X-Gm-Gg: AZFdTZf8QAe9UMDjqCuC5cianwZKNu3i71MClXgCpsMB4mgA1pV3I0rOQvCe/epCZJD
	LPmHEOasv1cFTIg+CHuYcih6b7FBfDCU/bCl3YqOZeOG5R3sIhE/v+jcd9nDAK5tNcwlZOdi3Gz
	WDKnMhnNWaj2utiVYftusRh0BWVOBtxS3AR2NOZqqRd6K02TADkdYHL4zNAmDJ0luDY7jLUnDTW
	dE9KoVHdXZGKvvK6dKo7Uesj1VBIR8JXKb2jC6qVMUryyQOqTvLhcahvnvbU1g5v3FTFG7iqzpG
	fAxFs3DU9gO4pja+Vt/nAN5w71cLIApLelAnFN3ssjAYjbghA2rHmGkqbZNjnZNc72LfsOf3Sy5
	gIkJYaDq++zYl9ZGaH5u8OXYJJ6q8SjjCh+MgAtivqtUE8HyGDJm735KUcI2VEKIs2yR7aSq0ng
	8TH8pis2UtraGBHEnAeMWuvKFvkWjmIY73/46lTzf2BNCRMrYYxjxPLCte6I6RU6IrmD/g4PtUy
	YXjmxWdF5lWFoSYMhLS+ZLX6ILJ2ztFVRIsMKkZqXBhFw4C+Yoi
X-Received: by 2002:a05:6122:514:b0:5f0:31b5:2d9e with SMTP id
 71dfb90a1353d-5f0532cc915mr2577821e0c.12.1796867041975; Wed, 09 Dec 2026
 17:44:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
 <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com> <sashiko-outbox-259946@kernel.org>
In-Reply-To: <sashiko-outbox-259946@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 18:43:50 -0700
X-Gm-Features: Aa3M54oiaGDpG9PabmdKNPu7MITvugT94sIsWEa9AgM2Bcr0jfWWxPamL4io59I
Message-ID: <CADvTj4orb4usZFJpAsPncgEmke8bggrgOJ2BXJBxhTZQ4UZK1w@mail.gmail.com>
Subject: Re: [PATCH v7 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, =?UTF-8?B?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, 
	David Woodhouse <dwmw2@infradead.org>, linux-mtd@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: concat_limit_ops() and concat_{read,write}_oob() ignore
>   devops.ooboffs
> --
>
> commit 0509f9a15406ae7d6d38cade4740da56c02b37b4
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> mtd: concat: pass each member only the spare bytes of its own pages
>
> This commit adds concat_limit_ops() to clamp each subdevice's OOB transfe=
r
> length to its remaining spare area in concat_read_oob() and
> concat_write_oob(), and fixes concat_read_oob() to advance devops.oobbuf =
by
> devops.oobretlen.
>
> > diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
> > index 354cc71cd722d..d409b3580a481 100644
> > --- a/drivers/mtd/mtdconcat.c
> > +++ b/drivers/mtd/mtdconcat.c
> > @@ -244,6 +244,31 @@ concat_writev(struct mtd_info *mtd, const struct k=
vec *vecs,
> >       return err;
> >  }
> >
> > +/*
> > + * Limit @devops to the part of the request that @subdev holds from @f=
rom.
> > + * Spare bytes continue on the next member only with the data, or when
> > + * there is no data.
> > + */
> > +static void concat_limit_ops(struct mtd_info *subdev, loff_t from,
> > +                          struct mtd_oob_ops *devops)
> > +{
> > +     u32 pages;
> > +     u64 avail;
> > +
> > +     /* The data ends here: the member handles all remaining spare byt=
es */
> > +     if (devops->datbuf && from + devops->len <=3D subdev->size)
> > +             return;
> > +
> > +     devops->len =3D min_t(u64, devops->len, subdev->size - from);
> > +
> > +     pages =3D mtd_div_by_ws(subdev->size, subdev) -
> > +             mtd_div_by_ws(from, subdev);
> > +     avail =3D mul_u32_u32(pages, mtd_oobavail(subdev, devops));
> > +     /* A member with no spare area left rejects the request itself */
> > +     if (avail)
> > +             devops->ooblen =3D min_t(u64, devops->ooblen, avail);
> > +}
>
> [Severity: Medium]
> Should concat_limit_ops() subtract devops->ooboffs from avail when clampi=
ng
> devops->ooblen?
>
> mtd_check_oob_ops() subtracts ops->ooboffs when computing maxooblen, so a
> cross-member request with a non-zero ooboffs can be clamped to avail and
> still fail with -EINVAL on the starting subdevice.

A request with a non-zero ooboffs gets the same result as before this
patch. If its spare bytes fit in the member's spare areas after the
offset, the limit leaves them unchanged. If they do not, the member
rejects them before any I/O, whether it receives all of them, as
before, or avail bytes, as now.

> Also, when advancing to the next member, concat_read_oob() and
> concat_write_oob() reset from/to to 0 without clearing devops.ooboffs.
> Because ooboffs only applies to the initial page of a multi-page OOB tran=
sfer
> (as in mtd_io_emulated_slc()), subsequent members will skip the first oob=
offs
> bytes of their page 0 spare area, shifting spare reads and writes or fail=
ing
> with -EINVAL.

The members do not agree on that. Raw NAND applies ooboffs to every
page of a combined read, in nand_transfer_oob(), and rejects multi-page
OOB writes with an offset. SPI-NAND and SLC emulation apply it to the
first page only. The in-tree callers that pass a non-zero ooboffs to
mtd_read_oob() or mtd_write_oob(), MEMREADOOB, MEMWRITEOOB, NFTL, INFTL
and oobtest, all transfer at most one page, so none of them sends an
offset on to a second member.

> Clamping devops->ooblen to avail - devops->ooboffs when
> avail > devops->ooboffs and resetting devops.ooboffs =3D 0 alongside
> from =3D 0 / to =3D 0 would handle non-zero ooboffs across members.

That would give concat a meaning for the offset on later members that
raw NAND members do not share, for requests no in-tree user sends.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-submit-m=
tdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com?part=3D1
