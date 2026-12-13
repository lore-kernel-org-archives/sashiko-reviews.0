Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157894;
	b=vumnZxcZsB7njWoKYwlk/PNnA8luP+b2hwWtr+VTXD7bPYbL6hCbgvPvlOYBDAEIQ3Xf
	 4XgQSlm6ALgkL9Kkvr1dRkSAfSh/v7SNTbZ2HZzFaSKbdvJtXzKKDcI1pAy5aTm3mHl/m
	 EG1Y9ml+xbNvglh/RteJTplmT7Nnu2v6OnfcXT3gL9zCMxjPE0Rt2zaf9fySv7TiSA9cK
	 Bm/KzRXlNIF8q8W8WxYPu88i34c17/rRv/IVpJyuyeFKWY2EX1qk5ZcuNbLhrbdtjLLcT
	 YA159NFItcSa6KAZVJUNc/JaPFus1QaLBw8tcimVjB7YA/ml/9yZQqyOZ5nVm4AKVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
	b=eMYLcZxBWUFiv66nWNXSkBREzl83QGCbT53e1EgiZyGvzwLsKH61Y8F9M2HeYwdWs34W
	 qeOHXsIMrdMr8/nBTpI+2LXmfy+OLK/63zuTFhINmxHvzoBzOBnd2kpC2K35GzPKRXwzo
	 uQaMXisnq2iM3FzCcekDtz+hZ2O8lEFfO0xZjAg+/DVDd/HSVnSmk7uJ8D556L+/5ekyu
	 fgdxANu/TOooNytnGUHG8XSxjfBem9Uscc05BA1WGX102NmJm5V+V3JR8EL5B7SvvO9yQ
	 JVdbKL47NbjZy5zo/WtujwH1Rgj4Ht/lX0aPhZ1otIqBjJMK5GRuXsnlh5S++xDGfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKhP3Et;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49630606A686
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 10:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49630606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKhP3Et
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1208321f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 02:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157892; x=1797762692; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
        b=PGKhP3EtCeajeWWMeEo6svfRoLznimGPlhFPTQciD3ougKlEqEpI8BcGnIvGDVxgWo
         5Xk3Bw/3JZkOcQ92s57QYntzPSAHtq7pKoQPjfo74kp3yC7uVdJF9ra0CgweLgTaSj4F
         /nyBPmMnaxJrJHs18AMWMu4Uf1jhR9pcfCe4kkSDc2UZK9/jYlENlUO031kw943kwG0q
         d0LKaVFrXbXYm0vSobSI6lMtmMz98dL4kpJSFcp9wc669Kuxf6LvieJh8Mv64gDaQE3E
         uSZ7q40t4nPW/1TxSNENk6QDLRGe17l8zes3IHbwW1oe7azLQZU7WwqTcoe2DVgq+vl6
         lnIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157892; x=1797762692;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
        b=yQh9wdRDbmZzdmvZiMy6JvxX6X2WACkENcC/VUNU7HkVaHHe+eiK6ZxyT9J4lNqgGM
         4Nc07AAXXbXDlz9vLH1FmS0KAQWWNrUlAmpA1p+lpXLV4XkVHePNd6sxGSqdpwuwiJ5m
         +QO2lNUyhhGZoDltxlin3iFQ+jEw/B5r1XnlT1grxQQDPQi4HLjbjUBxJVnnCI/ODbPN
         axDH8B9+7u+xapQkhD9oh5UvRmUiLTITs14n3ZJcOqkeuyVfQ9oB9h/SyhlnYDigH0DQ
         ayaL8Woj4F136Ab7wOR2BEatdgimzX0FeSYHKmq6TAdBJBolT3Jm+e/UxzYjALMSPhem
         upMw==
X-Forwarded-Encrypted: i=1; AL+hErF14o9F+R5SRLkaeL9hpuDsliXXfr/QOZoCxcL/5rqD0twys1GYyQHYwtxsj67f1VIDOIooSRLmPcPLQ2EaQL0=@lists.linux.dev
X-Gm-Message-State: AB4q+uG85QgRNWbbX764BFnVDcQgzGQ0EYrzwrCnkA/4cYNacwBHE7Mt
	RZCHhyJngs50iFZU9Me6xukPWzYUZbwM6p8YawEkDQaUvXMz45NGZ36S
X-Gm-Gg: AZFdTZdBp3uBXzsja9Lfl88XkwrXvk0O7873XxFRcZKV46e6DfB9LAYN4668pkAMaT8
	fp+1ueJnHp6fSCag0QgiF4dHPVIMEIpO9Aw0fwVd64Ggqv6FBk4h/9QkwsonCJ2gZBVztxezjvX
	bMbT16GrAvly9C/zr+NS6exsXMIpHZrBLr5FvHZOqxk3+y43VZ18ddMnaEQbDDqSKeulB8N5M52
	Avq4Vosf82eVJ5ZIym1/804NkW8AtXD1GbV95n8VpUAp55BlDSFELlxr/heea+qH+iB4/hbnsEe
	A2K5FWaLn5Rq6vidaDNPZd//75kuvXKtbx14jFbhVAXBwlAA+TlKOXcTHz6yEH80popZEP0W6GT
	HlG+0zVHyHpt/OiSCVbQwCuUyIAiYtTua5BWaVS7s8T+QuX14YBDed5dOqEMfKj5NawEfkjN4Pd
	FvLQgq5b/f/HYAGi2q4XFEV8ZIBf6HQxgkE4nA3Im0/yglIT/iOh04Tv0++vM9tV9cyBh547RhF
	QmR369sTd/7ImewXJy9A+MMJJw+i45xtj7jfMkYy6VVTMTpPum27e6eaAl/FPIRWggQpR5EI09d
	g9rjt2H3o8zbnvQXvRF/HQim0EKtuVLvabhXuXtvcdV+RJls8DqXqoX+2fUtYlfXoQ==
X-Received: by 2002:a05:6000:4912:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4e4b76c2c0cmr8446806f8f.26.1797157892493;
        Sun, 13 Dec 2026 02:31:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ccf2sm2938441f8f.41.2026.12.13.02.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:31:32 -0800 (PST)
Date: Sun, 13 Dec 2026 10:31:30 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Tobias Laas <tobias.laas@posteo.de>, Laurence Oberman
 <loberman@redhat.com>, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, Johnathan
 Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?=
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Jason
 Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>, Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
Message-ID: <20261213103130.4117b1ae@pumpkin>
In-Reply-To: <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	<sashiko-outbox-256317@kernel.org>
	<E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	<7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	<52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	<c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 16:20:47 +0800
Baolu Lu <baolu.lu@linux.intel.com> wrote:

> On 12/10/2026 4:00 PM, Tobias Laas wrote:
> > Intel Haswell client processors have two DMAR units, one for the
> > integrated graphics (dmar0) and one for all other devices (dmar1). While
> > the latter supports superpages, they must be disabled when the integrat=
ed
> > graphics is enabled to avoid DMAR faults. According to section 3.1 of
> > volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
> > and 329001-007), the BIOS is required to disable superpages in this cas=
e,
> > but unfortunately some implementations fail to do so.
> >=20
> > This can result in DMAR faults such as:
> > DMAR: DRHD: handling fault status reg 3
> > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> >=20
> > Before v6.13-rc1, the superpage level used was the smallest common
> > denominator across all DMAR units. Since the Haswell graphics DMAR unit
> > reports SLLPS =3D 0, superpages were not used when the integrated graph=
ics
> > was enabled. In this case, the BIOS exposes two DMAR units; it only
> > exposes one DMAR unit when integrated graphics is disabled.
> >=20
> > Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> > changed this by determining the supported superpage level independently
> > for each DMAR unit. So the non-graphics DMAR unit can now use superpage
> > mappings even though the graphics DMAR unit does not support them,
> > resulting in the faults described above.
> >=20
> > Various non-graphics devices can trigger these when intel_iommu=3Don,
> > including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
> > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).
> >=20
> > The issue is more easily triggered with commit 9b8b84879d4a ("block:
> > Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
> > max_sectors limit from 2560 to 8192. Since a superpage mapping can be u=
sed
> > for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers =
the problem
> > on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
> > connected to the Intel AHCI controller due to DMAR faults.
> >=20
> > The issue can also be reproduced with the following commands:
> > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
> >                                                  # v6.17-rc1
> > echo 64 > /proc/sys/vm/nr_hugepages
> > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> >      --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=
=3Dlibaio \
> >      --runtime=3D30 --time_based
> >=20
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present (using INTEL_HSW_IDS from
> > include/drm/intel/pciids.h ).
> >=20
> > The issue appears to be limited to Haswell client processors: earlier
> > Intel Core generations do not support superpages in their IOMMUs, while
> > both DMAR units support superpages starting with Broadwell.
> >=20
> > Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
> > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> >=20
> > Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> > Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@novas=
ilicon.dev
> > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Reported-by: Aigeus <info@aigeus.net>
> > Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@li=
nux.intel.com
> > Reported-by: Tobias Laas <tobias.laas@posteo.de>
> > Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo=
.de
> > Suggested-by: Bart Van Assche <bvanassche@acm.org>
> > Suggested-by: Laurence Oberman <loberman@redhat.com>
> > Link: https://askubuntu.com/q/1565093
> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> > Link: https://bugs.debian.org/1112627
> > Link: https://github.com/omacom/omarchy/issues/12550
> > Assisted-by: LLM
> > Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> > Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> > Cc: stable@vger.kernel.org =20
>=20
> I would like to express my sincere thanks to everyone who helped report,
> test, root-cause, and ultimately put together this fix. Great team
> effort across the community!
>=20
> > ---
> > Changes in v4:
> > - Resending because my email client broke the lines incorrectly
> > Changes in v3:
> > - Minor update of the loop to only call risky_device when there is a ma=
tch
> >    to avoid warnings for devices where the quirk does not apply
> >    (identified by Sashiko AI review)
> > Changes in v2:
> > - Fixed a logical error in the description identified by Sashiko AI rev=
iew
> > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> >    DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
> >    include/drm/intel/pciids.h as suggested by Sashiko AI review
> > ---
> >   drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
> >   1 file changed, 29 insertions(+)
> >=20
> > diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> > index 5a2e705a2f2e..4121656cb269 100644
> > --- a/drivers/iommu/intel/iommu.c
> > +++ b/drivers/iommu/intel/iommu.c
> > @@ -23,6 +23,7 @@
> >   #include <linux/syscore_ops.h>
> >   #include <linux/tboot.h>
> >   #include <uapi/linux/iommufd.h>
> > +#include <drm/intel/pciids.h>
> >=20
> >   #include "iommu.h"
> >   #include "../dma-iommu.h"
> > @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x=
2e30, quirk_iommu_rwbf);
> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwb=
f);
> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwb=
f);
> >=20
> > +#define INTEL_DEV_ID(_id, ...) (_id)
> > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> > +	INTEL_HSW_IDS(INTEL_DEV_ID)
> > +};
> > +
> > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > +{
> > +	int i;
> > +	/*
> > +	 * Haswell requires superpages to be disabled when integrated
> > +	 * graphics is enabled
> > +	 */
> > +	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> > +		    && (intel_iommu_superpage !=3D 0); i++) {
> > +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> > +			if (risky_device(dev))
> > +				return;
> > +
> > +			pci_info(dev, "Disabling IOMMU superpages\n");
> > +			intel_iommu_superpage =3D 0;
> > +			break;
> > +		}
> > +	} =20
>=20
> One minor suggestion: could we return early if
> "intel_iommu_superpage =3D=3D 0"? For example:
>=20
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 4121656cb269..2b9e6351d56f 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -4152,12 +4152,15 @@ static const unsigned short=20
> intel_haswell_igfx_dev_ids[] =3D {
>   static void quirk_iommu_no_superpage(struct pci_dev *dev)
>   {
>          int i;
> +
> +       if (!intel_iommu_superpage)
> +               return;
> +
>          /*
>           * Haswell requires superpages to be disabled when integrated
>           * graphics is enabled
>           */
> -       for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> -                   && (intel_iommu_superpage !=3D 0); i++) {
> +       for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
>                  if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
	&&
>                          if (risky_device(dev))
>                                  return;
>=20
> > +}
> > +
> > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> > +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
> > +
> >   #define GGC 0x52
> >   #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
> >   #define GGC_MEMORY_SIZE_NONE	(0x0 << 8) =20
>=20
> If you respin this as v5, could you also address the findings from
> "./scripts/checkpatch.pl --strict"?
>=20
> Thanks,
> baolu
>=20

