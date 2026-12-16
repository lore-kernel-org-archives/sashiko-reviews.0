Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422672;
	b=rMc9zUVRCBGeccYJvR8C1CEA5owgCaQvb+t1F5KxH38GFJctOSIBkELEXdRePesKG8fz
	 RBVXYoXrXxvYxZEKwkZrh3toVBBfkDKhLhbf3aCfatk8UxmJZmkTzLMOn3mO8fGwT7GZi
	 sFgQIfkp3YxhZNxBeAQiwjdfheyb1SCSbhjIczGWXjBJ17ujoV5+IeCQgtU0JwEZNaUtx
	 em39kvaYmXNFfQdaSj+lJStvXE4JaofJpYuvJPXOk5AK+/80UhnXVFmuHoDUO93E2ULmG
	 5eb5F1Qeqlxly9QQVpmOkJP1FiB0rF/IrneCgSExf+Nun2P4moco5fBzzOS4BhAU89Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
	b=Yt0qRCNcltc0kwyO6dHgGFXyexJH/mfutJEGyD5pTBylsEVD0oiBSm5S0AZzEVG91eXr
	 P8LWcSmblu7w0H/kjn1/6HSSE9S0rf+TFv0o5EwfiuX0GUTz9aQmQWfyZrHYjBKM4EBtm
	 LUE9qkgFu/pFa+wLQ+leyW0AYJ+7fhscPEOfVd4FUsX+nw2+Mx6L01OoXa8cU8mJCWOsW
	 +WOb4GKO4IvKH7NvKeP19lIYaPLEDMA6+bgA/Lsve79BSUJvO8BnP2mphVSdnOT4OqoZl
	 /INfu7zsUqLmrfHuBa1xhARDEAcMf7K+sSku4C3RNd+87fr2d7AHuCuQXBevoeS51pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=IZAQTGNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6E2606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 12:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=IZAQTGNB
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c565af87cffso21367466b.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 04:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797422670; cv=none;
        d=google.com; s=arc-20260327;
        b=X8ImggM6q1A/THsg5qot68FVc8Lqw9mhWpLzyVbpBeXJPwee7A+n7xIdbBlswWIhGK
         iWlcxrakcAu+ped3AkslfncwBjttvcQOwCHvkpGl6VIh3KdVDTgsCzxQaloZDtGgg0hd
         APWukXqC/H90AxW3H6kdh4yOyZs0cPLydWKiVnVveapaPd2ahe0mdHX3nFg2o5QoIiow
         jX0WPlqWFHkCporVzb7MWHV8Al8zR953i1n68HhAdQlX1Du8mzPGvo+KbuK3D7fpBz4Z
         LO5lf91JUM9GfWO5/4PATlKzsbITzSHm+6SrMu6FtBIgKwzlWPd7M8FFHICFhlNp6GD3
         ttMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        fh=mTP6TkWV1IhQRgyhsEpYqIpiXvhDlZKdHAfNRdOTDjk=;
        b=TuidugpXUEUVGmno59RY44omub30F7W/4xyDXSUSRrDTrAguRC7WXSXLT2qJUTGSVA
         N3OIEZ6/lAwMbeai8onc9PSPUZ/FV4OOwNnRDy05JHBPKu6Uv+lgaKU/k9EKz1GqJd2+
         wM0h3RhUaG9rLmKPtGulcKUT3JPHg9EnlH3eh6CkwRCC9MgAXMvxakZSE0Os3MyDLJW+
         SmQtui6hiKPPm1qnxX2d8/GjzVeNMfvVFHrT7L+KgoMag0n/DxDYlY3o9kFoLVOgNVVq
         Jh5tkb5a+SZt4iNVU+RqLIzL6jg0qtTITbTF5XuSA7hSkWujCW2xteKJnab1/8YTcZ31
         pbsg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797422670; x=1798027470; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        b=IZAQTGNBGtps6jmdP3IqxOc8BLWI1tB43cA9KmI2siKU9GyA8O2x92fJAAZhxLtwuz
         ckcyzkO/hYxZ1lyCM/WTQUurlwXEf0xt4PJZ02ccOpcC4fHMOiYNNSKE4teEcRFeFjHK
         YRv43vPLyJvAifP3lY7s8TdMW4/vxkWw/32YBm3+PzNS6OWMhCiHXdUbRZ9Uzkx5W8BE
         m3t6g3IAv8+z/3TJv4VBWuyhxxpdVKAacw0/jitmoxy9iq9oNAXJQ6MY74HnDHNOBCG8
         /uBpFxK4LIIsOeZeypbP9w0Ye9NRlDBl5k7mV3ro73YVJZyzk9LFj02UAVKS0HLOaC63
         VIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422670; x=1798027470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        b=bEXgswFwHwR5fnDw+8QRLaYlNnTBkXtl2Ry4bRt7DSlXfZYrOSvUBcD1Tarj35XJhA
         aB7C3JmYrOFdSwcKbIy+S6yKUa+LoKv9h3khOKoBiP79jmfa/Smhv2i6+CwcdXETOqrh
         L5ZM6ivUVCog+8ArptvTzHKyFUkQAuJWpbEzJ/Q18M15MSYb30+CAKZttyLrf+2U6hbn
         dVvJvhas2aZdcb8rmnviQ+JsDn+htAHS/fTqK9Uwb82fkg+BzDHeP/dGVfjWnMfOrUbq
         A1URZwKXTM4znhyxShoJk6QOzG3LioS3Ui/h51CcOv6BQqwBCpNJdTTF3L9kkQXxvfU9
         Xcnw==
X-Gm-Message-State: AB4q+uHwnzeYwWX241F1/8B6bkEMMheALe3nQKpqq5XIhG9VK6Dw1fls
	hwJaHqAfYhUZdUtBWWMeIQKkHjSFN5hQ+Jv0bnckX5KlynsZQeVKhtMtRMOVD+Vgkhy+Mp3ZqDf
	hJiPm3eq5BQmXnhdwt9P+9Gus/GR4VE71/X6YXPNRMZ8m5jk5473YgIk=
X-Gm-Gg: AZFdTZd+bSFnPYLWU7Ubw4WwEZ6ByQ7nZ9WiiY8S2QHQ+6UjHYgSkkUral5FletAS6b
	GxGo18JSw99CeCPi0Dlpr7hKYT42Tz4eQ4Vb43G925wAizmPQ7B59zbyIO8HE/8syXQoI8NzGZZ
	A+UcPR4NJRxwiT1LjTJpVRFOyNKzPnbg1YRzXSZvE7HNirJMKj6mtVLa7zFhUghGJW24hAoe6PS
	o6oCi8U/2lH37F+9EMmG+uIZJ+D+pa5TBPVR5jg0IAubNy9YqxHu14pqlmAXpAKRhwBa2eAuZjL
	ByF4cn4rNAPjL+8Q1kNz5/AFI5lO1e4w7K6Zla5zyJXnB1r4oPejkuJWUVaizH78aZWr8OpEiJ3
	zUcf4NWRkcPtXFapzTUS1K8mh8Pl1LmdDb5yYtbMCJ1L6BzkAplf5QtrCmA==
X-Received: by 2002:a17:907:c96:b0:c55:8557:5a7d with SMTP id
 a640c23a62f3a-c566e41c76bmr222642466b.1.1797422669876; Wed, 16 Dec 2026
 04:04:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
 <sashiko-outbox-272842@kernel.org>
In-Reply-To: <sashiko-outbox-272842@kernel.org>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 13:04:18 +0100
X-Gm-Features: Aa3M54pGb02MzHoD2o7p-_5xFnnK1CQygeiWQXl88TGQNDkxl7XdHZJPEqFYsz4
Message-ID: <CAMGffEnnH59DtiGcM69VOmq9NsNa3BZUrHduBfvFw_e07S9u_g@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the feedback, both points are valid. I'll work on the race
condition and documentation in the next version.

Thanks,

On Wed, Dec 16, 2026 at 12:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] block: blk_disk_commit_limits() races with bio submission on
>   q->limits
> - [Low] block: undocumented concurrency and lock rules for
>   fops->suspend/resume
> --
>
> commit 23902af691304d6ce418b815b16a6911da546f54
> Author: Jack Wang <jinpu.wang@cloud.ionos.com>
>
> block: suspend bio based disks around queue limits updates
>
> This commit adds optional ->suspend() and ->resume() callbacks to
> block_device_operations so sysfs queue limit updates can suspend
> bio-based disks before taking q->limits_lock instead of freezing the
> queue under q->limits_lock.
>
> > diff --git a/block/blk.h b/block/blk.h
> > index ed21724726223..980abf56078a9 100644
> > --- a/block/blk.h
> > +++ b/block/blk.h
> > @@ -661,6 +661,27 @@ void bdev_set_nr_sectors(struct block_device *bdev=
, sector_t sectors);
>
> [ ... ]
>
> > +static inline int blk_disk_commit_limits(struct gendisk *disk,
> > +                                      struct queue_limits *lim)
> > +     __releases(&disk->queue->limits_lock)
> > +{
> > +     if (disk->fops->suspend)
> > +             return queue_limits_commit_update(disk->queue, lim);
> > +     return queue_limits_commit_update_frozen(disk->queue, lim);
> > +}
>
> [Severity: Medium]
> Can calling queue_limits_commit_update() without freezing the queue race
> with concurrent bio submissions reading q->limits?
>
> Without blk_mq_freeze_queue(), bio_queue_enter() still succeeds while the
> disk is suspended, so __submit_bio() reads disk->queue->limits.features
> and enters disk->fops->submit_bio() concurrently with the plain struct
> assignment q->limits =3D *lim in queue_limits_commit_update():
>
> CPU0 (sysfs store)                CPU1 (bio submission)
> blk_disk_suspend(disk)
> queue_limits_start_update(q)
>                                   __submit_bio()
>                                     bio_queue_enter(bio) (succeeds)
>                                     read limits.features
>                                     md_submit_bio()
> blk_disk_commit_limits()
>   queue_limits_commit_update()
>     q->limits =3D *lim                bio_split_to_limits(bio)  <-- data =
race
>
> In md, md_submit_bio() calls bio_split_to_limits() before
> md_handle_request() checks for array suspension.  A concurrent store can
> cause torn or inconsistent reads of q->limits, such as max_sectors tearin=
g
> to 0 and failing valid I/O with -EINVAL in bio_split_io_at().
>
> Bios already split under old limits and parked at the driver suspend poin=
t
> can also execute after blk_disk_resume() violating the newly committed
> limits.
>
> > diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> > index 0c20102306329..0011b7c0740fc 100644
> > --- a/include/linux/blkdev.h
> > +++ b/include/linux/blkdev.h
> > @@ -1601,6 +1601,13 @@ struct block_device_operations {
> >                       enum blk_unique_id id_type);
> >       int (*init_dma_buf_io_ctx)(struct block_device *,
> >                                  struct dma_buf_io_ctx *);
> > +     /*
> > +      * Optional, for bio based drivers that cannot be frozen under
> > +      * q->limits_lock: stop I/O around a sysfs limits update.  Called
> > +      * before q->limits_lock is taken, with no queue frozen.
> > +      */
> > +     int (*suspend)(struct gendisk *disk);
> > +     void (*resume)(struct gendisk *disk);
> >       struct module *owner;
> >       const struct pr_ops *pr_ops;
>
> [Severity: Low]
> Should this comment document the concurrency, lock ordering, and return
> value contracts for ->suspend() and ->resume()?
>
> queue_attr_store() and flag_store() call blk_disk_suspend() and
> blk_disk_resume() with no outer lock held, so concurrent sysfs writes can
> overlap.  Implementations must be thread-safe and refcount nested suspend=
s
> so one ->resume() does not unblock I/O while another update is in flight.
>
> Both callers also run under kernfs active protection, which del_gendisk()
> waits on, so ->suspend() and ->resume() must not acquire locks held acros=
s
> del_gendisk() or q->limits_lock.
>
> Both callbacks must also be set together, and ->suspend() must return 0 o=
r
> a negative errno since non-zero values are returned directly as the sysfs
> store result without calling ->resume().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.60=
9655-1-jinpu.wang@ionos.com?part=3D1
