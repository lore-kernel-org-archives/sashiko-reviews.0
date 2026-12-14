Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280407;
	b=VLLU9Y1p5A3Z2dSru/JrE7XV3LfCxMLarFTWmMTjlUEZtH/oF3ZNjEqOdP1Y7WuLY6aI
	 6JN45jRyZbzmtS2zovwfYjMAngRqxJb39Je7n87CH0k7DK0VqKnmMK4lrIvw8pyO57kuL
	 Qc5ArUHLT5+BEFTnO6NWIaaeFg4tMkT00mzgVKoqdtvYLaoIidPzia8e6cHARjfuqnpxf
	 fZab4yza/8Ky50XGUBwROJrm3gzXcMAE1RFFgyvOBpClt5JQweW6MhzRmLAbDyH95W7Ep
	 OZ8J6hoAFH6RRK3B4Xo/b4cdO3gK2LhCTr2BorvaEiJvZvTDe07gejhKnavQa+0hViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=T4hINDiazKGIF+3cOLbi/Hokq+LHEmRh8Anpaeravow=;
	b=PjRGNngAeRq/eSKomyGokOUH99Cl6TWQlhDKaAxA5kiub3dzc2uWk2kLt4GJDBaNRVYW
	 2udrL9KkONH+GVqnaJG6lKFpGicreycKF71NdUSkF/pbslyiOl0rOWAfa16Yl0sp7cCef
	 gMPPVQ30fhq+yRED20bv23KkhMS8jzGYlcjav+O+pcBjoBzwa6b3/H96f/BFtAXmii3uB
	 qa+d97xIzUWRQLbrubjwFaIp38j5B4og1N81u52HN/+fYN1tjIPzwmlDXkBoJpY8vhjWU
	 CnFdi/81RmvZPYzYpfjR1i1YwDxyJAq7V9RKAa3k/ARqNo174zKa+yuI1EfhIyLKMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Me8Qks8H;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF56606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 20:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Me8Qks8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797280407; x=1828816407;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=T4hINDiazKGIF+3cOLbi/Hokq+LHEmRh8Anpaeravow=;
  b=Me8Qks8HSXNFakZG/0HYgluv2vNUTWt9/2rHdYS63M9fUQRQal5xy4g3
   8Fgm3bY25ZgIbFKjjkB1zIVE2OlJwq6Jpr9nD2sLDsy5bVbhOjqQVWcsK
   Efr3cgFyrERhCO67geJUSm5XtSP+5FkwGUeNV72SZiERgvMNXNwYXPmIA
   sHJ7jwDyOrd6Z9fkS0T7Dxko62OlyUOGK8lgEItHMdQWzMl6b03vl9yuU
   2/TOE+QQj4rlz9ZoEPwmJ39WBr1zIiKEl/bLfY38RbVlF0Unv9LuDhKDM
   WiwbR8rcaaEIoYFMd1ikBS0huTerNapnYhwTdKPh1CM7Qic0e2tFl8bPz
   w==;
X-CSE-ConnectionGUID: tTrPsVXSQn2Y85JMUku0xQ==
X-CSE-MsgGUID: cLO+lJx5Q4Kd4M3xSTfKoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333924"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6333924"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:33:26 -0800
X-CSE-ConnectionGUID: TSki/uR4QMKpR99yUa66og==
X-CSE-MsgGUID: KmcMTv82QYudVnwMO5TEDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16690538"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:33:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:33:20 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
    amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
    intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 14/16] PCI: Add iterators for devices and resources
 in bus windows
In-Reply-To: <sashiko-outbox-269383@kernel.org>
Message-ID: <a664a0a2-ee3f-231d-bedc-b1b42a091852@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com> <sashiko-outbox-269383@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1006813236-1797280400=:44090"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1006813236-1797280400=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: unsynchronized dev->subordinate access in
>   pci_bus_next_window_dev()

Out of scope.

> --
>=20
> commit 676c737c5347a806836a3daa91f2ce98721be565
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Add iterators for devices and resources in bus windows
>=20
> This commit adds pci_bus_for_each_window_dev() and
> pci_bus_for_each_window_resource() to iterate over devices on a bus and
> behind its transparent bridges, along with their resources in a given bus
> window.
>=20
> > diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> > index 655ed53436d3e..c44a949ce06b2 100644
> > --- a/drivers/pci/bus.c
> > +++ b/drivers/pci/bus.c
>=20
> [ ... ]
>=20
> > @@ -490,6 +491,41 @@ void pci_walk_bus_locked(struct pci_bus *top, int =
(*cb)(struct pci_dev *, void *
> >  =09__pci_walk_bus(top, cb, userdata);
> >  }
> > =20
> > +/* Return the device after @dev for pci_bus_for_each_window_dev() */
> > +struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
> > +=09=09=09=09=09struct pci_dev *dev)
> > +{
> > +=09struct pci_dev *child;
> > +=09struct pci_bus *b;
> > +
> > +=09lockdep_assert_held(&pci_bus_sem);
> > +
> > +=09if (!dev)
> > +=09=09return list_first_entry_or_null(&bus->devices, struct pci_dev,
> > +=09=09=09=09=09=09bus_list);
> > +
> > +=09if (dev->transparent && dev->subordinate) {
> > +=09=09child =3D list_first_entry_or_null(&dev->subordinate->devices,
> > +=09=09=09=09=09=09 struct pci_dev, bus_list);
> > +=09=09if (child)
> > +=09=09=09return child;
> > +=09}
>=20
> [Severity: Medium]
> Can dereferencing dev->subordinate here use-after-free the subordinate
> struct pci_bus when callers hold only pci_bus_sem?
>=20
> pci_bus_for_each_window_dev() documents pci_bus_sem alone as sufficient,
> without pci_rescan_remove_lock.  During concurrent removal of a transpare=
nt
> bridge, pci_remove_bus() drops pci_bus_sem before freeing the subordinate
> bus while dev is still on bus->devices with dev->subordinate set:
>=20
> CPU0                                CPU1
> pci_remove_bus_device(dev)
>   pci_remove_bus(sub)
>     down_write(&pci_bus_sem)
>     list_del(&sub->node)
>     up_write(&pci_bus_sem)
>     device_unregister(&sub->dev)
>       release_pcibus_dev()
>         kfree(sub)
>                                     down_read(&pci_bus_sem)
>                                     pci_bus_next_window_dev(bus, dev)
>                                       if (dev->transparent &&
>                                           dev->subordinate)
>                                         list_first_entry_or_null(
>                                           &dev->subordinate->devices, ...=
)
>                                           <-- use-after-free
>   dev->subordinate =3D NULL
>   pci_destroy_dev(dev)
>=20
> Separately, dev->subordinate is read twice without caching or READ_ONCE()=
,
> so the unlocked dev->subordinate =3D NULL store in pci_remove_bus_device(=
)
> between the check and dereference can cause a NULL pointer dereference.
>=20
> During bus rescan, pci_alloc_child_bus() also stores bridge->subordinate
> without pci_bus_sem or release ordering after bridge is already on
> parent->devices, so on weakly-ordered architectures a reader can observe
> dev->subordinate before child->devices is initialized.
>=20
> Either dev->subordinate publication and teardown need to be synchronized
> under down_write(&pci_bus_sem), or the iterator needs to require
> pci_rescan_remove_lock.
>=20
>=20

--=20
 i.

--8323328-1006813236-1797280400=:44090--
