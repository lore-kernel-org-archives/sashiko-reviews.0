Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811097;
	b=1dQelzRLLcQ83HOi/NfpuG1DikvcI8L4wAlgkO7UuHbYL1v+8oF8amSLHUNPdyw3o5Ue
	 vMGifgclZus5LnPFUgYn197SYw0WRPSs5Qrn0/bEHq5+mdNFczqs2UrO877bf94wF7X9p
	 GYuChIXumEXdTpdPx7yw29PIiQPhHGF476YEGAr7kD7bb76nEKCJfCwNKZ1Q7ADu/vR8j
	 MhearnRNaIRP5K9Y3km8grsQ5mBjtVm8Npjz9vd39054P9xEssMYRb3gJ/6Z7MUkzNvT+
	 Mb6tp/DQOyNpzTOlNeuCFrik+gsocP90WEJ4Ue7I0SDgoPrEDc+t0NIVoPfO62/pu3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
	b=iJ32lI4wZPUmU2wEMnqJBL1XeEShg+QHgrW1KMpPKauG9wmZ0pphNHp35nsYGWa2r77h
	 WitphTm0l6DW+yvWHUOuNvc4qs6Onr3ViB03yLttp/fq4p5+z37aRVrr9s7oDU11S8Lzp
	 NxtjcQN/BO3PlSrHH5no9F2wSoip5l/UJiNeoc5FS6ZSa+ds8ehSBWZc89mPNFtooOECN
	 jEG3t/bY+dAxnCcz/b7eUFye02RIJbJit6idfzhzWMrI+Mlvg5II256a6OFCopt3VR7nR
	 nJP27JcPpAB+aHnWwQIgnKDxPVXCVhik2qb4s6WqRvEk30shRW3kVRBMTw7BGFx984g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxbTOUar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C341606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 10:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C341606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxbTOUar
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-98301b325c4so205837241.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 02:11:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796811096; cv=none;
        d=google.com; s=arc-20260327;
        b=QgrtNlGzUTUdfBnrGSiAr4gj4B92sk1gPHWW2Mdpwv1OpI7PhC3HgOQ/7bKGAOhpf5
         qg7GzJJmyuMR8FKEb0x6xkf6vmqt5PUY64uH5Jv5TzkreypvIjYF0XZLRq1ZOWHvRCgH
         4ioULm8qs5ToVEhWJ4kL/MtGOlCs4MptTy9rZs727QJMdbOQvDznRUhizwfXfIsYUSNW
         SNKRJA11W4YeWCbG+HX/sknhYJ8obc587AVhgKwzylEpFwtARYy4e4k/qwV0P7/OYZ5M
         C21n9aTW/t7ArRngMukF/+QYRnNYJKIvuaAhrumwAB3Qpl7SShL0EXGoprzULQBAQ1O+
         XDEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        fh=V2p3blLqFzCeONeKtksP4UkIiIQmOCuayoRy4B+alTI=;
        b=G7iYY4nLubDd8jAjn1UCY//0r5DZDV+4wtQYxL4K3b7U0Efr/V6w2lQQXKLCP7o7Ei
         ccfeY6oF8xGrlWrdPPImYa9ovWtNYUJsyQbv3jednSQnvQUdFURqT5jukmwiJ7QoY3h4
         CgfMZG40tbiRd7CePwaBEtWb/p2XNgqr+kFUN9frYWG2G6aa52aW9E6wwD6wW3Hp+xqz
         Ya5ci0LHvyY0SySopbgouqfq7UjFdSP1Rw6EJg7KWdDriX6VNEK4lIamD9F4n6ZM16vq
         EGyfUO+G8h6ye6DezrQtVr2oPNR7cNtUlRxc7o88Qi7FTmHwHrKhlH54fgoJX0Pj295S
         fAsg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811096; x=1797415896; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        b=VxbTOUarBB6S3S3WO4UN69Z9jeEXLk7nlsfCCGdugAOceCksuVDpoBqqV9kr2SJGLa
         l+cq9LvkgzeUKcQgvGuxBQfXOybfoJreC+t2yk3CRRvJmetOwH95M5WcZGA2gvAfwjdN
         U79tYQ9DJomQy/NOj9813wMcUXwfsFk5q7KOf6xazTOojIH8zb9EnegkBzcAUa36CAVL
         cck37S1Nz0HAMRr6HOnKBCs1m+Dh6zutPsmeVULZ02waEjx6lV5JplRJJTdlY7ZUaRZf
         kGCMsSk/kf04GBDjwVkx/rlpggfRLZBwrkpJuL5eVX0W/m2pCMS2b7m5zONLImIaFEpE
         j8jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811096; x=1797415896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        b=hysC7+gE7eudmVp3GDtcqyXhHAZ5xlq9bypGT4KMi1dA0RrL0vnul9JgD6pLQE1KRh
         1Hqw+ch3XeGgOJiPERjhIBQjOJH/+WHkGtdHnpEMZhpg6A//4oGDS4NgcFGEhweBtZG2
         VNh7nSvEuVEfvjE5hAjPa3FzMs9LEYjntjbmm9L3Xi2B8fqd8AmaJJfmdttsewvB80Xc
         iUPH3rVcodoBC3Vb8BeJhvrXlwSPbJPwVKua3mGedGQVSOQmJ1Ak2IWUzF+YfznkhqAF
         LAwm7Ss/uNxyVdbAVLOvDc8B+OGkAeJqX/RG1qgnRxhW1tzArcE1WftjEQYRcIEgSF17
         k0Jg==
X-Gm-Message-State: AB4q+uHjhP/6yim3h8vf95pD/t/ECLkHzBzSfGf/RQtx3VSvQwiyK++P
	aIM44+69c5xr1xsgJoGQmcSHBvVbDJ8HW/ikIsYwPDrRwlhAbCrYqgzM6jMF/cx9ZO4FLqTEepv
	1nx6JvwHS+LBT0TSJc8oSD+CPf1bAy3c=
X-Gm-Gg: AZFdTZfxOnff/VTz/TK+NzLZUnyDXtj/Vy5KtESb2csdT331+K2aKVkZw18iB+tHPag
	rZ+Yar7fCeBCsTiKmz3lSrrmVDjGvkUIhmJm+7h4062D1B8/hhpD7kbHflXKJxTmvxYyMVxsHUQ
	jGkBJZb4DMeLkS6FEoKVMiBAjMujvv46RUWP0djr02H6EA4cPcZ84r8DGJ+CpYFGz/MAcSvkgas
	J0gHouVZmaRy0eicgpH+e+RPDdI808Ije+afnriwFjCLm2bTNR60qID0OJ30PDZcPS9Uki3pNMU
	P+l62KjwDtALhLrU1URf++RTlxB8Bm0UZ7kQQhLQVXTqoirbd+jfELl4FtOHLqdqZWxLYxdH3uf
	DCzBQjDFZlwQKLXDUwqGgRMX5+OFcklwU5LtroaLj3hgLdXvEyqU1VvAjKymbS6wEbJdh9Xejm4
	P2HFyw0AzrvVOnazQYAyQSt/jeGdgtWC/BIqjrvkqOM959p/+Wv2OIIIN6ogNKCdUBbO45hKe7N
	V65cVYrljXmzBcLwsSMDIwA5LCBDAnz7Sq+juoxdzSQLNIYBPQh
X-Received: by 2002:a05:6102:4414:b0:7c1:6de4:9f67 with SMTP id
 ada2fe7eead31-7db48ae30e5mr717416137.2.1796811096215; Wed, 09 Dec 2026
 02:11:36 -0800 (PST)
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
 <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
 <sashiko-outbox-258057@kernel.org> <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
 <87pkva4vvy.fsf@bootlin.com>
In-Reply-To: <87pkva4vvy.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 03:11:25 -0700
X-Gm-Features: Aa3M54oNE1xs_KRPneVIQRMfJYp0P2jeqI4sw3Jq8b6ndQ0YfOXu1PbwK1bt7jk
Message-ID: <CADvTj4oi23AdneXwANTsxHYhGem+nRQqDPgQ-4bLv12KXgtvuQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration with removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Yuqiang Sun <izaiahsun@gmail.com>, 
	linux-mtd@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:59=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 08/12/2026 at 22:37:12 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Tue, Dec 8, 2026 at 10:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue to consider:
> >> - [Medium] mtd: BLKPG returns -ENODEV after add_mtd_device() publishes
> >>   /dev/mtdX
> >> --
> >>
> >> commit 1878fdb56937eefd0570b1ec8d82df58b012366b
> >> Author: James Hilliard <james.hilliard1@gmail.com>
> >>
> >> mtd: serialize dynamic partition registration with removal
> >>
> >> This commit adds a partition_updates_allowed flag to struct mtd_master=
,
> >> protected by chrdev_lock, so BLKPG ioctls are only accepted between th=
e end
> >> of mtd_device_parse_register() and the start of mtd_device_unregister(=
).
> >>
> >> > diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
> >> > index b170c3144ca8f..3033e19ae35a8 100644
> >> > --- a/drivers/mtd/mtdcore.c
> >> > +++ b/drivers/mtd/mtdcore.c
> >> > @@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info=
 *mtd, const char * const *types,
> >> >               register_reboot_notifier(&mtd->reboot_notifier);
> >> >       }
> >> >
> >> > +     mutex_lock(&mtd->master.chrdev_lock);
> >> > +     mtd->master.partition_updates_allowed =3D true;
> >> > +     mutex_unlock(&mtd->master.chrdev_lock);
> >> > +
> >> >  out:
> >> >       if (ret) {
> >> >               nvmem_unregister(mtd->otp_user_nvmem);
> >>
> >> [Severity: Medium]
> >> Can setting partition_updates_allowed at the end of
> >> mtd_device_parse_register() cause early BLKPG ioctls to fail with -ENO=
DEV
> >> after /dev/mtdX is already published?
> >
> > Yes, that is intended. With CONFIG_MTD_PARTITIONED_MASTER, the master
> > is registered before parse_mtd_partitions(). If parsing then fails, for
> > example with -EPROBE_DEFER, the error path removes the master with
> > del_mtd_device(), which leaves its partitions in place. A partition
> > added through BLKPG in that window would stay registered after the
> > driver frees the master. Until registration has succeeded, BLKPG cannot
> > know whether the master will be removed, so the update is refused, as
> > it is once removal has started.
> >
> >> add_mtd_device() calls device_register(&mtd->dev), creating /dev/mtdX =
and
> >> emitting KOBJ_ADD before mtd_device_parse_register() finishes.  With
> >> CONFIG_MTD_PARTITIONED_MASTER, this window spans parse_mtd_partitions(=
)
> >> (flash I/O and module loading), and even without it the master is publ=
ished
> >> before mtd_virt_concat_create_join() and register_reboot_notifier().
> >>
> >> CPU0                                CPU1 (udev / mtdpart)
> >> mtd_device_parse_register()
> >>   add_mtd_device(mtd)
> >>     device_register(&mtd->dev)
> >>   parse_mtd_partitions(...)
> >>                                     open("/dev/mtdX")
> >>                                     ioctl(fd, BLKPG, ...)
> >>                                       mtdchar_blkpg_ioctl()
> >>                                         return -ENODEV  <-- spurious f=
ailure
> >>   partition_updates_allowed =3D true
> >>
> >> Tools such as mtdpart invoked from udev rules do not retry -ENODEV, so
> >> dynamic partition setup on boot or hotplug can fail even though device
> >> registration succeeds.  Holding chrdev_lock across registration until
> >> partition_updates_allowed is set would let early BLKPG callers wait fo=
r
> >> registration to complete instead of failing.
> >
> > Built-in drivers normally finish registering before userspace starts,
> > so only a device registered later, with a caller that runs BLKPG as
> > soon as it appears, can see this. Neither mtd-utils nor systemd's udev
> > rules run mtdpart when a device appears.
> >
> > Waiting instead would mean holding chrdev_lock through partition
> > parsing and the MTD add notifiers, which can attach UBI to a partition.
> > Every ioctl on the master and its partitions would wait for that,
> > including the MEMGETINFO that udev's mtd_probe issues on each new
> > device.
>
> Do we agree that the patchset is fine as-is, or do you intend to send an
> update?

Yeah, I think this one is fine as-is.

>
> Thanks,
> Miqu=C3=A8l
