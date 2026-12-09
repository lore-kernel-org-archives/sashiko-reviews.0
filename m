Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794645;
	b=qIcCVeYWYJTodvQW8RkEcMZmYwXarThn/7R10zAQK7gttLXcC9+y85tPSb+LIukRuH5+
	 ZBYG81oUWFAym/Qom1g09HwKBb+HPRbm8FJO4wxW/PMea2DEuwE9upOqw7xnbBh6LNljL
	 lUVbZ64vu/wm8xFKR9Fw8UG2T4iQqb+E1NgFUu1+iDZoon5QVvvIpvWFpHVx0QxIfaPNU
	 PyV1TSG/z+RFeYU9B0aFvXEJm+Bb6mky8WgP0Xi2VgJs2CssFk3hDpBkJAYZ4R63Vo8GO
	 1yNhRM8Z/4wQajYqCn8UveUwh2/cB8brDa8izIUuxi2mtGTI6Y9pIHVW7Tt6LJU3NKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
	b=N5q0sDklYpffX8Ewk7uvUsZcOe+FzqgtZFCYa5KXj2VmHDMrt0SY4LBdZx9GC4GooDwM
	 ZLEeoWpg91ZxuyU9zb6XILobTmV71TXhO2gQKTO3O4IGufWKXZl0TisKxo90Dr9ZwWo3s
	 9Y9shN05ddynk1Ow5CskIAgpiBcsOzZwKbFcYHGIZe9GIeeiotHtGgZcrk8lrkTqmLqhC
	 7gnUTThuiemhlMXMIL1QeHNkD2wzuP89pKvrBA6/ZlN7yyyjlnLWicDZxniiN5nEHg3pp
	 F9VhbjiZIp1JJL+jN5A6iHU2Ozvx2uhxODzU04mMEui0YNwD/SDeKXg7sAEQUJTtIwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk0JJsUB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E8A606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 05:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk0JJsUB
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so129011137.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 21:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796794644; cv=none;
        d=google.com; s=arc-20260327;
        b=gy2IK9ipwEgoAessxQBfohzP13A5kqY0tb4dZgQ/YZAz612vx6KJ0XQILSzYbXvRS/
         xmN3o0/05cen9dkdtjf5kOf5HfVPOxQVMzsO1rx+AmCvQdCOIkuT1+KrgmLRrytzmYrz
         CFUv6END7V9I2VP0uARopxM6pg18yosjgafHdDk2bKgRyrL4gHtnrjX9uLuzojHsb/38
         NKftYHP4X9+Ky1gC+l3NQUu/TX9UO4qbfuRPq9QWwJfLBUMJdIBgsmRQZAYo3sNd8XWx
         DLPcvOse90aZXjRGeJRbFQL3G9mhHEg5kzllQrpfw6lWTkP2ycskTVU45x/GVs/G9mzn
         nbyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        fh=GA8UsA/+tooSqgMco1dK+kfPwRB9VfSLMpQm8uMl15Q=;
        b=kXc4G5P/RghEJIx6JucqtEuUnuUjFXy8IE63TUM3bcy6w88w5aGi/Vcr3TqRbdvHD0
         gxPez1ZRONnKnXFs7pXt5t6y8ftV3bwo0uWUlM3X0HAuoCcSpErUW5bSVffDiFs3UTQ3
         v9tDKADuyM/XKxh+45hRaz0cC6Iau1r4DY9wh0zmG9A4qt5ZQCneLncXF8ri5olbwCf2
         QyqmAuoxRBaMDVhGq17lK9Uff1xsAjjaeP8ISVM6++HakNvsqDkiTXtu8Q85+XQwGfg8
         efq1I5XEzdHv8/KWt1PAB6KuFP7apUHH2vVQZNat4WZXl/FENOX1Geljlc6cDwxXODm0
         3tBA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794644; x=1797399444; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        b=Jk0JJsUBiz7pFHfv/Rkdt30uzrKhSvRoub1EudSW4xu7Q/vCz5yjXzL6QcFIKBAQL3
         Hpg23+SHjmyJSxFC6fT1Gwd4A8LtUES4L4skO4j3+oUGmTQEHoA/f7qk9bPwGmDwR160
         3o6e0tKV6oXv+mQtPGBcJQrunO4ruiYdbQhRWpdHboZadzykbK7tYqa19GgebU/+R3r3
         2P0NtaQ7x0B5WYM5kezg6Rk21KrVxEr6RR2K9zlD57WCiCuCvUbnHGxpXTmgtdHMyLRW
         yVWQ6wGr7Ebnw3ZjEg6At5nWFNxVnSjNQSpsG710nlVgtS/NvSQmQ7OYbqfTKQG7FyJj
         MmLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794644; x=1797399444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        b=JQMtD2DObGrnJr7fhQf1u7hbasw22PXBkOOUjfdS5y3etDRLR7FpphUDCNrGBjGeAl
         h/1PCa7vUWesEHPn+h5TUXLF3xa8+0nJF9kug7BNJSkkCXiQSi1ZV5RT1bqaC/oEmPwH
         eKcEZC8CnQNCdRzdfwXKGBiXLyAAvqr0M/sX2DOL/V9/fUxBpDq4DHv5Yf5MGgUDwjI4
         PmB8IdKmQg4oSJgqdB4yY0UbU9qn689LCE3KnghlwsV49tEoHkuWOewGI6KyO1IEpOXs
         1RHJGfYjQMv/8yp1eD+OVfu9vfDWT300h4EBtRgNYmnPdnkUOzCf/Aendi2MWPL20U8b
         g9pQ==
X-Gm-Message-State: AB4q+uGTMcGpQJmzGxphw1APVnE2S0PJMtK90j7/QRsjpM4jMeSQBhtd
	VxjxZHJH6ZG4I1jqjImXCKVLPLDST4F56M2xw+WZI1fB8mivjwG7q/sSXY+tSwzsFv5Ek9H2ng9
	9WesIfAHdhctG4Z2cyedh2pZoO1wSSREIS3N3BBc=
X-Gm-Gg: AZFdTZezFdYhTef7j4jZrG11BysMES7fgr5XKnSa4fvltFTpIuEy06DfVkkt0VWTdBZ
	85SVyYXP/VDFivdQ56NrwX/Y/fXyopr/AxsfqAXKMed0dLbC0kfX4OlESn8DvTbgPeIjJ/CpyOa
	eZQH5qd+y9+C+ZK97C1lRfQ8kmgdY3zkySoMJyQakoVrxezfUtCg3PgF6UjbpDcUPKRWFHCydJX
	IoKQfZHv4mt49H8xQE/b85MmgLBGOl5yBKXDionHqB37TqfK/+z1oggCspkeSQv5l229XT8CqGT
	X0mpEn0EcA5hyep41MYLhLx2YzSp8yIoezceWAekDhVuYnqOeoIoggNZuGxMXmIMrjuLkDaes8J
	D9xkPI+Wsu98xbRwLueC2qf2GI20KtesWPMorlEcdvwL5l1bXgaAQtG82fUpQHWuqZJPPoLA0nS
	t0jcCwq1WAEcMoO9BnkzmHHtDq9nb2oFFvm3a/ybYnlAmG77wjT8MomhEO/Ad/GpRNLfSNAGwoC
	UODllZYWQOhmWqp16j8EfHkEMqoBSc=
X-Received: by 2002:a05:6102:4410:b0:7a6:85d6:8ae0 with SMTP id
 ada2fe7eead31-7db48ae0087mr627970137.1.1796794644172; Tue, 08 Dec 2026
 21:37:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
 <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com> <sashiko-outbox-258057@kernel.org>
In-Reply-To: <sashiko-outbox-258057@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 22:37:12 -0700
X-Gm-Features: Aa3M54rh3CchlkWBQN2gqr_aL2Db4P89WtthkYebWVwS8cGpdo2xAo5yzTG27lA
Message-ID: <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration with removal
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Yuqiang Sun <izaiahsun@gmail.com>, 
	linux-mtd@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: BLKPG returns -ENODEV after add_mtd_device() publishes
>   /dev/mtdX
> --
>
> commit 1878fdb56937eefd0570b1ec8d82df58b012366b
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> mtd: serialize dynamic partition registration with removal
>
> This commit adds a partition_updates_allowed flag to struct mtd_master,
> protected by chrdev_lock, so BLKPG ioctls are only accepted between the e=
nd
> of mtd_device_parse_register() and the start of mtd_device_unregister().
>
> > diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
> > index b170c3144ca8f..3033e19ae35a8 100644
> > --- a/drivers/mtd/mtdcore.c
> > +++ b/drivers/mtd/mtdcore.c
> > @@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info *m=
td, const char * const *types,
> >               register_reboot_notifier(&mtd->reboot_notifier);
> >       }
> >
> > +     mutex_lock(&mtd->master.chrdev_lock);
> > +     mtd->master.partition_updates_allowed =3D true;
> > +     mutex_unlock(&mtd->master.chrdev_lock);
> > +
> >  out:
> >       if (ret) {
> >               nvmem_unregister(mtd->otp_user_nvmem);
>
> [Severity: Medium]
> Can setting partition_updates_allowed at the end of
> mtd_device_parse_register() cause early BLKPG ioctls to fail with -ENODEV
> after /dev/mtdX is already published?

Yes, that is intended. With CONFIG_MTD_PARTITIONED_MASTER, the master
is registered before parse_mtd_partitions(). If parsing then fails, for
example with -EPROBE_DEFER, the error path removes the master with
del_mtd_device(), which leaves its partitions in place. A partition
added through BLKPG in that window would stay registered after the
driver frees the master. Until registration has succeeded, BLKPG cannot
know whether the master will be removed, so the update is refused, as
it is once removal has started.

> add_mtd_device() calls device_register(&mtd->dev), creating /dev/mtdX and
> emitting KOBJ_ADD before mtd_device_parse_register() finishes.  With
> CONFIG_MTD_PARTITIONED_MASTER, this window spans parse_mtd_partitions()
> (flash I/O and module loading), and even without it the master is publish=
ed
> before mtd_virt_concat_create_join() and register_reboot_notifier().
>
> CPU0                                CPU1 (udev / mtdpart)
> mtd_device_parse_register()
>   add_mtd_device(mtd)
>     device_register(&mtd->dev)
>   parse_mtd_partitions(...)
>                                     open("/dev/mtdX")
>                                     ioctl(fd, BLKPG, ...)
>                                       mtdchar_blkpg_ioctl()
>                                         return -ENODEV  <-- spurious fail=
ure
>   partition_updates_allowed =3D true
>
> Tools such as mtdpart invoked from udev rules do not retry -ENODEV, so
> dynamic partition setup on boot or hotplug can fail even though device
> registration succeeds.  Holding chrdev_lock across registration until
> partition_updates_allowed is set would let early BLKPG callers wait for
> registration to complete instead of failing.

Built-in drivers normally finish registering before userspace starts,
so only a device registered later, with a caller that runs BLKPG as
soon as it appears, can see this. Neither mtd-utils nor systemd's udev
rules run mtdpart when a device appears.

Waiting instead would mean holding chrdev_lock through partition
parsing and the MTD add notifiers, which can attach UBI to a partition.
Every ioctl on the master and its partitions would wait for that,
including the MEMGETINFO that udev's mtd_probe issues on each new
device.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-m=
td-partition-publication-v1-v4-0-75c711c0a746@gmail.com?part=3D1
