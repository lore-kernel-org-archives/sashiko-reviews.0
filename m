Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810391;
	b=JM/PF2Cx7Leto+ZsbA8SKSNvDXB2wfHdnxkR2PC6nQnx+XktZjPLNExcOWHgfjTlBSsr
	 UxhcC2qlVFbc0XH7t7vzGKVFKtBSxLEXPdbLNAYyX89eswJItOeCaLK/GyMLYWwlkrWAG
	 dzJDFEzecdQhpexSrfcl3voeFBghVffQCG/rICj7uj4kw+POdE0eWTwmQiwPOeiI9LjGY
	 aPVgZ5wO0MQ5ttx2vFFm75l7FIS9F6IkrLb7h0/setf3Voi7XB4xN9XmckhdcKUIwxgQA
	 Lb5NJDwVeqhIr2S10lM1DWiNvawOSiA5JFJ1Z1o4U84VvPXPW6xW5+N50b1yBeWBZ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810391;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=2obxpFxq803hhktFTehdO6oHTj+qYsQVWwOQc6qOt5Q=;
	b=LJ09bAWN7jW9YQBqFawX+0RyfNji6SzzyrCRWvNuPGaEUWSLvIFOhqQmxvTml/TIeKHM
	 LhXdY0F+U/zJZOQDJYoXjtazJmYAAATuJan57bOhq7zgb8jWwBRXGtTazluiVgDAY4SJf
	 HZK9rtcKsxtPJPllueKprW+BwY+LtQBCxHxOXryJwze8UEPExb87FOcQvA+4XQ2wFovnI
	 rEBIza3Defc4OLXbNhkuCFamz/JwGynAXzvBvw9I+PdXvcNkGyp+L0Md1f63pSpUceHf6
	 nA1cMxVET33o0HTESohjipJnTTe3lHgp3OWLcyaiDv8sQdTTgFjmfwIHaMgOu93yuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X+dcbK6j;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29840606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 09:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29840606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X+dcbK6j
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 51E47C08CA3;
	Wed,  9 Dec 2026 10:00:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4409B601DE;
	Wed,  9 Dec 2026 09:59:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 715BC11ED075F;
	Wed, 09 Dec 2026 10:59:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810388; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2obxpFxq803hhktFTehdO6oHTj+qYsQVWwOQc6qOt5Q=;
	b=X+dcbK6jNdZVXOym1gOPCO0mrn2sOHxbLMOr2yBVvYljI8ajxiXKOt6bZ8Xtlk6E4kBbff
	IJgriw418zVg09WK41KpUO9KrDB728+NUGtGrjAjnzMU5YMxfBtvrrvnsSMwlua0jOOXBy
	gG0dRTIJKrWvgEsA+oXhHNxA0OG/KnI0MMFANwJi9dc5f9fbnOrVOt282Z0ji9Cp3kboMH
	VywcfyVMzTYG9DHMIcon9o+HHRHqQrRkU+uuYD0+ndltD8LeExtfsm201c18UK9fdPmZhT
	Wxp1EH0GTdyCw5w0q7hVkT59Zw2uD++IzVFQbdjhvYCQonZmUPZOYVyF7TcCxg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Amit Kumar Mahapatra
 <amit.kumar-mahapatra@amd.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  Yuqiang Sun <izaiahsun@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration
 with removal
In-Reply-To: <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
	(James Hilliard's message of "Tue, 8 Dec 2026 22:37:12 -0700")
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
	<20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
	<sashiko-outbox-258057@kernel.org>
	<CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:59:45 +0100
Message-ID: <87pkva4vvy.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 08/12/2026 at 22:37:12 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Tue, Dec 8, 2026 at 10:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] mtd: BLKPG returns -ENODEV after add_mtd_device() publishes
>>   /dev/mtdX
>> --
>>
>> commit 1878fdb56937eefd0570b1ec8d82df58b012366b
>> Author: James Hilliard <james.hilliard1@gmail.com>
>>
>> mtd: serialize dynamic partition registration with removal
>>
>> This commit adds a partition_updates_allowed flag to struct mtd_master,
>> protected by chrdev_lock, so BLKPG ioctls are only accepted between the =
end
>> of mtd_device_parse_register() and the start of mtd_device_unregister().
>>
>> > diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
>> > index b170c3144ca8f..3033e19ae35a8 100644
>> > --- a/drivers/mtd/mtdcore.c
>> > +++ b/drivers/mtd/mtdcore.c
>> > @@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info *=
mtd, const char * const *types,
>> >               register_reboot_notifier(&mtd->reboot_notifier);
>> >       }
>> >
>> > +     mutex_lock(&mtd->master.chrdev_lock);
>> > +     mtd->master.partition_updates_allowed =3D true;
>> > +     mutex_unlock(&mtd->master.chrdev_lock);
>> > +
>> >  out:
>> >       if (ret) {
>> >               nvmem_unregister(mtd->otp_user_nvmem);
>>
>> [Severity: Medium]
>> Can setting partition_updates_allowed at the end of
>> mtd_device_parse_register() cause early BLKPG ioctls to fail with -ENODEV
>> after /dev/mtdX is already published?
>
> Yes, that is intended. With CONFIG_MTD_PARTITIONED_MASTER, the master
> is registered before parse_mtd_partitions(). If parsing then fails, for
> example with -EPROBE_DEFER, the error path removes the master with
> del_mtd_device(), which leaves its partitions in place. A partition
> added through BLKPG in that window would stay registered after the
> driver frees the master. Until registration has succeeded, BLKPG cannot
> know whether the master will be removed, so the update is refused, as
> it is once removal has started.
>
>> add_mtd_device() calls device_register(&mtd->dev), creating /dev/mtdX and
>> emitting KOBJ_ADD before mtd_device_parse_register() finishes.  With
>> CONFIG_MTD_PARTITIONED_MASTER, this window spans parse_mtd_partitions()
>> (flash I/O and module loading), and even without it the master is publis=
hed
>> before mtd_virt_concat_create_join() and register_reboot_notifier().
>>
>> CPU0                                CPU1 (udev / mtdpart)
>> mtd_device_parse_register()
>>   add_mtd_device(mtd)
>>     device_register(&mtd->dev)
>>   parse_mtd_partitions(...)
>>                                     open("/dev/mtdX")
>>                                     ioctl(fd, BLKPG, ...)
>>                                       mtdchar_blkpg_ioctl()
>>                                         return -ENODEV  <-- spurious fai=
lure
>>   partition_updates_allowed =3D true
>>
>> Tools such as mtdpart invoked from udev rules do not retry -ENODEV, so
>> dynamic partition setup on boot or hotplug can fail even though device
>> registration succeeds.  Holding chrdev_lock across registration until
>> partition_updates_allowed is set would let early BLKPG callers wait for
>> registration to complete instead of failing.
>
> Built-in drivers normally finish registering before userspace starts,
> so only a device registered later, with a caller that runs BLKPG as
> soon as it appears, can see this. Neither mtd-utils nor systemd's udev
> rules run mtdpart when a device appears.
>
> Waiting instead would mean holding chrdev_lock through partition
> parsing and the MTD add notifiers, which can attach UBI to a partition.
> Every ioctl on the master and its partitions would wait for that,
> including the MEMGETINFO that udev's mtd_probe issues on each new
> device.

Do we agree that the patchset is fine as-is, or do you intend to send an
update?

Thanks,
Miqu=C3=A8l
