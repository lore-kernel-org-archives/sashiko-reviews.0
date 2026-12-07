Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681469;
	b=3AzxL+r/vL9jORgsYg9+Ap3OwjinFHOdr0UssIXCjBox+NVa3Rr9Y5PN7+njZp6mTqiD
	 Wp+JLgMUq0zVUlAH+CMS2zABY0IXlxSUC30kDS1pSjFZBC9rkBpjueaIqr2Ny4xZa6E2w
	 /0Rpfi3vg8bkB6abwdy8zC8wY/D3vvN4luerK0tZM0u2/5CgbSTP4o6utG9kVzKASH5y/
	 sG8WVCvWW5g3chGzfnO0icTWriy1qqq+rkR+x5V6GI3+lBxIEy+nbEFwgOCJRw9KoiDRs
	 Wx/Zzuv/Fzvs1rr+NPNIQzgohl7g2ousVV/43W8o4AWvZUlQW3OK4noF7xE1wti/adA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681469;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=r9WXKWjMoFDL+1v2Ld9tw8QH5x1RZ7uBvbqhwz0Lssc=;
	b=0F4ExwXaW8VBdq1Q1QWZ0M8spQTPd/0k7pX6uc/97rOBhRFUjP+oHNwZ4EguB5sXgbV2
	 ybHsuQ8HkOiOCNuhsNBQ7Ov7zh3VKcGNn2XW1F4p+0fhL3jREkPOTBBXGeOJaNGV2uqYT
	 hwOt4a6p9dds2HZ5vsjad5OW0K4gdPEYBb3hNPSw4lrop+usAxo58g0fZbG6wWuugX/wS
	 yY/wfC9KstT37wpHzwj9IZP1ueqgex7DRbR1+zPbOxOrkQATFv0ANqtCjfIjTPppNkZxD
	 WiAmUBDZZ98TvHxhg/T/nAbx0FSiIdz6jly6ehk5CgTLgphJKQ30ZiBdstgFF1xEHgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzUG3dQQ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32986606A335
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32986606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzUG3dQQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796681468; x=1828217468;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=r9WXKWjMoFDL+1v2Ld9tw8QH5x1RZ7uBvbqhwz0Lssc=;
  b=EzUG3dQQvNpfEU8z12J6THO4QbvDofCYehu34HFtT2hFBvSoabrMwkvB
   pNEWlPEaqxsABL8RU6d7DiKW7WNutpN7eJnxPfSt/6DV0GPCPeGr31HUk
   6QCyqqMJ6gpoU3euLGZYxP3Ipe9un80rLaPHF/Aqq0B+r6DmEL9sMh4n5
   kDE5e1YnWnNffp0SmIDo0ILs6vGldS8GWND+YCefw8AaCMQWl9ml8fXta
   PMDc+yUXiW1s+0Lyuwuy9Gw+XI+e8UdgRHuAwxXqNhh/0KVUg4ogfyck5
   yrKkzMS4hgupaN+ghWpRm0iagVJ1gaHOmm0sJ4xhbugYm/yq5qUsyId9O
   A==;
X-CSE-ConnectionGUID: SI+DvL/FQACbg7CKK7baBA==
X-CSE-MsgGUID: jOcWd6pXTuW1TV94U3W2Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5719131"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5719131"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:11:08 -0800
X-CSE-ConnectionGUID: SVIQZIupQ7OGkprIx+/Hxw==
X-CSE-MsgGUID: 2ME1IBBGQSefNnVZD7ysbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16463163"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:11:06 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 8 Dec 2026 00:11:03 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org
Subject: Re: [PATCH 3/7] PCI: Don't log disabling an already disabled bridge
 window
In-Reply-To: <sashiko-outbox-255244@kernel.org>
Message-ID: <3d486d3f-83eb-4e52-067e-a481caa1e09f@linux.intel.com>
References: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com> <20261207213748.2954-4-ilpo.jarvinen@linux.intel.com> <sashiko-outbox-255244@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-353816197-1796681463=:1155"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-353816197-1796681463=:1155
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 7 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: pbus_disable_unused_window() sees size 1 on
>   zero-initialized windows
> --
>=20
> commit b0e4408d683e2ed0f1bf8f0694c65a0eb411f543
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Don't log disabling an already disabled bridge window
>=20
> This commit changes pbus_disable_unused_window() to check
> resource_size(b_res) and IORESOURCE_DISABLED instead of
> (b_res->start || b_res->end) before logging that an unused bridge window =
is
> being disabled.
>=20
> > diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> > index 536819e19062c..65fd7def4bebf 100644
> > --- a/drivers/pci/setup-bus.c
> > +++ b/drivers/pci/setup-bus.c
> > @@ -1059,7 +1059,8 @@ resource_size_t pci_min_window_alignment(struct p=
ci_bus *bus, unsigned long type
> >  static void pbus_disable_unused_window(struct pci_bus *bus,
> >  =09=09=09=09       struct resource *b_res)
> >  {
> > -=09if (bus->self && (b_res->start || b_res->end)) {
> > +=09if (bus->self && resource_size(b_res) &&
> > +=09    !(b_res->flags & IORESOURCE_DISABLED)) {
> >  =09=09pci_info(bus->self, "disabling bridge window %pR to %pR (unused)=
\n",
> >  =09=09=09 b_res, &bus->busn_res);
> >  =09}
>=20
> [Severity: Medium]
> Does this regress zero-initialized bridge windows into logging bogus
> disable messages?
>=20
> On architectures where pcibios_fixup_bus() does not call
> pci_read_bridge_bases() (such as arm64) with preserve_config false, bridg=
e
> windows remain zero-initialized (start =3D=3D 0, end =3D=3D 0), and
> pci_bridge_check_ranges() sets their type flags without IORESOURCE_DISABL=
ED.
>=20
> Because resource_size(b_res) computes end - start + 1, it returns 1 for a
> zero-initialized resource, so pbus_disable_unused_window() now logs
> disabling [0x0000-0x0000] windows where (b_res->start || b_res->end)
> previously suppressed them.

This, like other window resource ->flags handling issues, is going to be=20
fixed by the other series mentioned in the cover letter.

--=20
 i.

--8323328-353816197-1796681463=:1155--
