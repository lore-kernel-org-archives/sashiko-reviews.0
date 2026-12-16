Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421943;
	b=tNHkzFS60/h2dCJ3iMKhqy1LXnP3YtyXkfgK8csIkmCQHRIVlqed+yxXxst0ALRg0zK8
	 4+LcZ/LCXCmsQbhhfvbAcsyPsnGTGtWm/B1Zd6EDZEMZNmq3/7b3kD+jX248WBDXIAXHQ
	 H0qRYflP3ZWJwnE6SeyF3zmh0Q0+QYeWv2CADP6Cv3ODCjQPipva3LTcc9TcimTjcMZU8
	 DyITNHyRHBsqbVNAyoRLMPwNwYMrk6MC5ZGIF9bViPrQauQ19w97IEWo2lHFPRkksbpyW
	 mSMHeZqoWlOFdlQjZ0y44gqMd5YeHeUatIooAKdbDZ9ajq3qrHVg4Blm+tCC+4QtdLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
	b=DPKUB7Y9qTejcAmO9hICMZPqW7O9wAwPqMKftWnA3B3jaa06id6SA7ub6HdXcOlhHPxX
	 a8AMEICmdG4Z6uubgpqwzkXi7lev6oYtuehiJmjnoEi4WE1+B4LxzZMx0YbEdikTEQJ8e
	 E0z9LOANZCrutPvIF52YrxO1iHUlz92ytvSnzxSB526Y5nwZ2oJbzTKX9jM1caf81S9Wk
	 SJcBY9x+S9DkiMzZoKoU0xaSaN+lm4kPE7y63OtGImNlgx7ksviEr9UdxUp6zRh78l5pQ
	 d/t08PG+jFQKt5bsOVG+Nn15ys//90/bxzT8seq29RpLUR+BZZKFsOFcqE+93b6MirQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=KGqiZV91;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0076D606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0076D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=KGqiZV91
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c558b4e6057so28922266b.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 03:52:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797421941; cv=none;
        d=google.com; s=arc-20260327;
        b=lzDvHZMP4IsPeiEyo7hrKgkAJDPXzitMzWsi9ud0sypjb7iFNXRszU9SAEhIRK7X6Q
         UAjc4TJNbtobnBk76jfnLJ9QYk918FbFZ21xKxArv9j2UBnzJduBhZKCJJipa3n7wE11
         KAEb9KVDRsMQSPtIJp5j7My2D33KUoN8Em5Ac/hcOWbsLcZv2xU4FwVr3ww15CKi0ltQ
         WCG6n29O0rCJQkuNsBK7suYbUc4jm5FLg2Jp9fKg0ZKqgMuIkqqG6dPrR30p0zMdivXR
         8twYbXdr+BNYHBciJbnlzCWTIs1F1aqUzn+XS2swrikNabZNS6Uuu2pbB2q+sGiVcib3
         +uWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        fh=mTP6TkWV1IhQRgyhsEpYqIpiXvhDlZKdHAfNRdOTDjk=;
        b=Bw42I7ee40CsywNvHgQgIcnh3cnXxpZaU9bMMUJe2TRcTMgo/duOrCueJkOvGDmUrA
         E3TlZu07KkeLKGrCp0sWV0n6Glpidz7dgAxwbcfdPBq9GpB/lPlJL2xRBYHsBHo1n1vE
         E/gDogsqR5rI6QJ1oyn6ejT0jtAUNZ94DXbShnDDvIzkPavKLwsmqvq2BUBytSI9Eiu3
         EV37CaAbsuC40mdSqvFHZRudkknp5WlfK498wWhBLJBfAsz6HGR7gXCafKW8L1JFx4+q
         qQcWgvxoPmrhP+I65YiqnP+qVupc1DGApuZTvq333hrWZSZ5JsZyammKBEsgcsfO3h4a
         EWJg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797421941; x=1798026741; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        b=KGqiZV91AN4N3XtzgVwHib7LiUKatAA/RWiUcBFtCbLU0y807qwcIEtMqocdmyn7nf
         O7Oro9pYMSrsGczRY+YWVAUpTuYJE1g43BTtpaWNAe32cKdzYnBPJrmMLXPSD2zzDoW9
         cEp3YvRIa1r2og0vd9aHLsmnyytreOKdBn6/+QyI3eI8qUVVGH/PjVpVpQmCfrCvaDIB
         w0s6ddqtsaHVLnH5XCRjSxjRwG9qlaZHlNYFJ+SWJFm1geqB8BBTqEcZ0JscfRUxi95C
         Why0AnJwh4N1FpSLfys5NiQExJmr7aH9wqsFMwVFfSK367d9vj1BFkVD0WoODGui/+xC
         JffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421941; x=1798026741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        b=SEIKvInKA258PTgU2KM6SmI6Osv5UbmbFYADTU6B+RdEycW0sU3JiOQIgEuWz/0E7Q
         vOUySS8qWNwfafSYYu78RlPmFNn8IVtPbKL+KPjfN1jw/+ftTRZaiGf9s4dltxA8Svpx
         jgt8npFcaDf5LHsgs+sWMh7tEDTbYMTp2ZMNLKuKQXhJqm7EBG/GqVzPTXR9NcsM8dC5
         LTaNE4sVZsmwKyO0iU4YjlVc/dPLRY5UDfmurUXJYVUdZniER2uk6LlpQduN1eWDQQmz
         Jc5HC21rEthy4g5g7X+J0IQJbPtnZlIEP56Nt+uQXR8zGuH66RfPBT8jA91Mq0T3dUB7
         hY4g==
X-Gm-Message-State: AB4q+uGaT4ENfEsaJ5ZfkcTmXkgQwkFwUIg9AQMEGtbLw3RtIuQtXEtf
	ZRckXICTx10SgXf7dXfXynqAAKwnILBIncor9YkFkXlRCsx/NL2/ezHAHeUpd9p9DlLHzjksfH3
	NANri6lGLyF72tYcBoSvENSm7kCcbU6XZVdfmigbXAdgncTzy5UJaeo8=
X-Gm-Gg: AZFdTZd3uR3uXrTv1XsWyNvq8617sjCGje+7UTl9o9m8nvpRFRuqZuZrl1h53ccBmGO
	j9B8pCQY2oVe6aXv8fU6nrSt+hLQW3lPjcwQ39DyLmC8xCniWn/9sLH0RBGMhbwjZ1HvmP57FLi
	XSFS+Igpl3N81Nn8m4+FytYOioO49MCCbg1GdAtCYHdDPo00a5IseycoVWxFQcfNYdwS4m631uB
	TtC9EbDru8Hj123X90lkLebUf4uLvFDbFnPPilrDitbyTzLQwWK5AgPvdJc02IJS+j8xERIsOLI
	BmuEGItpkgbL1RfznQ0fQPI5CWY1AzN5Af41wUez9tEunKndUqyXOoR912bvRv1t7903l/RY1SS
	+eYciMa6hwwF3grdlSaFLG9E5qatX1FNxb72EoGLVV85PnZNdW/Y94mGwow==
X-Received: by 2002:a17:906:ccc6:b0:c51:f757:12ee with SMTP id
 a640c23a62f3a-c566e6090d1mr214853966b.3.1797421941328; Wed, 16 Dec 2026
 03:52:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-3-jinpu.wang@ionos.com>
 <sashiko-outbox-272859@kernel.org>
In-Reply-To: <sashiko-outbox-272859@kernel.org>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 12:52:08 +0100
X-Gm-Features: Aa3M54p-llE5hn2hm7ah-ZU5BbpyUYCF-YNO1wr0cXCPr18WmCxypHxftTFGfQs
Message-ID: <CAMGffEkL4r099AzE+hW=v+pKM8NO3iNAQmp8_C4JWdyad_6qmw@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] md: suspend the array instead of freezing the
 queue for limits updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review.

I will address the issue in the next version by moving
bio_split_to_limits() in md_submit_bio() to run after active_io is
taken, so mddev_suspend() waits for the split as well. Will test.

Best regards,
Jinpu


On Wed, Dec 16, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] md: data race on q->limits during md_suspend_disk() sysfs
>   limit updates
> --
>
> commit fb4e7f8f7b2ddc5bf9fab4b497ad2f4a5d3fd5eb
> Author: Jack Wang <jinpu.wang@cloud.ionos.com>
>
> md: suspend the array instead of freezing the queue for limits updates
>
> This patch wires mddev_suspend() and mddev_resume() into md_fops so that
> sysfs queue limit updates suspend the MD array instead of freezing the
> block queue.
>
> > diff --git a/drivers/md/md.c b/drivers/md/md.c
> > index 03e35386a8028..c9fa4e99569a7 100644
> > --- a/drivers/md/md.c
> > +++ b/drivers/md/md.c
> > @@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendi=
sk *disk, unsigned int clearing)
> >       return ret;
> >  }
> >
> > +static int md_suspend_disk(struct gendisk *disk)
> > +{
> > +     return mddev_suspend(disk->private_data, true);
> > +}
> > +
> > +static void md_resume_disk(struct gendisk *disk)
> > +{
> > +     mddev_resume(disk->private_data);
> > +}
> > +
> >  static void md_free_disk(struct gendisk *disk)
> >  {
> >       struct mddev *mddev =3D disk->private_data;
> > @@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =3D
> >       .getgeo         =3D md_getgeo,
> >       .check_events   =3D md_check_events,
> >       .set_read_only  =3D md_set_read_only,
> > +     .suspend        =3D md_suspend_disk,
> > +     .resume         =3D md_resume_disk,
> >       .free_disk      =3D md_free_disk,
> >  };
>
> [Severity: Medium]
> Can committing q->limits under mddev_suspend() race with concurrent
> readers in bio_split_to_limits() and fail valid I/O with -EINVAL?
>
> When md_fops.suspend is set, blk_disk_commit_limits() calls
> queue_limits_commit_update() without freezing the queue.  Because
> mddev_suspend() only drains mddev->active_io and sets mddev->suspended,
> newly submitted bios still enter __submit_bio() and md_submit_bio() befor=
e
> md_handle_request() checks is_suspended():
>
> CPU0                              CPU1
> queue_attr_store()
>   blk_disk_suspend()
>     mddev_suspend()               __submit_bio()
>   blk_disk_commit_limits()          md_submit_bio()
>     queue_limits_commit_update()      bio_split_to_limits()
>       q->limits =3D *lim;                 get_max_io_size()
>                                           lim->max_sectors  <-- data race
>                                       md_handle_request()
>                                         is_suspended()
>
> queue_limits_commit_update() performs an unannotated struct copy
> q->limits =3D *lim concurrently with unlocked plain reads of q->limits
> (such as lim->max_sectors in get_max_io_size() and limits.features in
> __submit_bio()), which triggers KCSAN data-race reports during sysfs
> limit updates.
>
> On non-word-atomic memcpy implementations (such as generic byte-wise
> memcpy or rep movsb), updating max_sectors_kb across a byte boundary (for
> example 64 KB to 128 KB) can transiently tear q->limits.max_sectors to 0.
> Since bio_split_rw() has no zero guard, get_max_io_size() returns 0 and
> bio_split_io_at() fails a valid read or write bio with BLK_STS_INVAL.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.60=
9655-1-jinpu.wang@ionos.com?part=3D2
