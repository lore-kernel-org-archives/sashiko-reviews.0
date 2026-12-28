Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464849;
	b=m1oNXZSN+ogNLliv/cXmlRkv0eXADfrm6JwpxuKd4S2/c9VaZunzUqsFZzAfziE6YAAq
	 lDAWHIQwQKq76lp0aDX3nolwMqxjpVNxmm7kr6f9Vt67vJ603Ng7QewJT3qoCmCGMTnUh
	 Je4EXY0+q0wz8gtdkIRO37K7+Nb/XoMeVYcSZtduHeyeAwbfPwkTfeu+QTrOMnkxcNteQ
	 ZWMTZ2fSVz32lias8I1mD0n5IYZKx/FzSMxda4oKZ74yTAWL1z3+Qmpt4PH02LUjXLoTL
	 6kqCfYHr4BY9C4dyGM4gvdx0AK3n3jnAs4jESvRgOSjE96am9/jne/0Xzdx2irtTQWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
	b=iXLiEslTDbjRM/UxKZSo3jAIKIYsfMtVlfbyIrzHOMuZ+CAD1b+vRUvrOLUUNFNkKZFw
	 7JNuySfaKF/R8tSgoCvO/6fiNRdMMziCx2GyEjJgj4OFbLAHsHwKZyh6EOTjopl9SABnj
	 morBQEen1nuunaRdEwd4Im9Bw4vNmMfzHM2DOx3q2w0RPMFjhzCXLRaihZGHlkdtcpmhk
	 YSY4EdGtvku54F4hUMGwCaXnzVu4sZWo1AeREmMALGKRzHHjTXckU9XRK5ByAC595Obzh
	 a237BMZ+VkEz+n8ryMYTKSK3sM3/MyMFv33HtBnrvsI2bKWw24CKfUhM9t6J0NizYlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVhdt1DD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7F6606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7F6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVhdt1DD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f16819c856so820032f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464847; cv=none;
        d=google.com; s=arc-20260327;
        b=p8JBcXSRMcI2n8kUsDLFO4xwfZHsE3m7ZwTkewBxSK3nEF/Ndy0LYDeWtBCdn7JI3Y
         ZAcWRbB79dTyyqV44XmoGxiBuxovqQMsgXB6tKYbZod23Maxq+3gxL0eU+8XUNYW/Ekm
         6YRATLhhKCokroZyG41CJZ2E6JmBSjawvdxDwXtYUax2+TRrvQRDBuXetsMOluNjgv4S
         BSZFjhvPZRfsAujUa6yvAOgtpNJ1hq/72KxFpTOryintmIdBXfNHjaph8D54P/Yh1sqh
         rvtvP3AwaMYP1tY12qa6NOdhzy1O1cMnFg1PyuL/VOoSyHIGc19zV6uamvE2o+BynDCs
         lLIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=AmN6k6isPBJTwol32pTt4vTKzrjorSfS9c2kXZGy4clKBda8nNaniTvlYzIBYuA8cs
         zQkMrO1Sw7BQiTfJi1Dsx3NM02g2m2PMIHnA63UexanUe8k8KK/Ld3/3nHyfPyl+vvMI
         RqJGtswpFSf22vMJg8dxBlqr2x8oUFyU1mjmwiOF8x+0VENQaOISnbGYAWFFD5eTOnpw
         0IkpOEqvSJK68KlhlZ1nIFZKbtVEw1Yj33ytYPXf5Picohu2nHGPpkB3Zia0BhOt+UXc
         0e1uLFeE8MAT+krGEWmg//WMMXSnoIdjw6DtpI6TBg4MHmBHMnJPJ9fqPOBISuH/lARH
         qFFw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464847; x=1799069647; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        b=RVhdt1DDUdtfEaxt224Y2Lm2A3nc0NjtzkBREMxwch9dHhrw+0gBCRpohgByrYpYSv
         IZOlWiM3bzkJ4TLYZpq10gjFtjfDDDrfY44NLyyq/DVUYFLGPCyVZxFtitqGyXBn9d/m
         ut2UTi2vee7tDcX1XSve/IFSqg2V+BVawtlMZpd57ZusqVgbNEVq14WMZSLPW9WBpTv5
         hZjhU2OziK5w6NZUct5DGldaGnslPMwrTkOrM1i7xqS4gmCHU7p6UnvuLc7FyVg0TPfo
         +4T+yvfu5cUqI5v1vaO+IFXpBAiMaJO7PTqfM4E+P4nr71blaYiMFDI6+slXmc56KuXm
         O82g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464847; x=1799069647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        b=KrOWSEqb/RtlJQInrWnoKf2ewstZLii/xjtd1MghMl2ouhavygbFsxuk67VKxgT+73
         WZJQn4oiM1re1LCzMcPaDNiOE6KYJyLZ5ym6oSOSFm9zWDvN6733YfXD/LiDghqaRdqJ
         4kA1ZkGtb7ZAAjDuDkMZhtQsWJqjqFOVR+tAp1QMsdTGOubTjYm2GpjJXkfdf7x8zQlQ
         Qealg3AzNSPphJdu3JhCueektPD0XKTTlnLy5VSaqSFoNUzV1LcvfquC/GlVMWS4+vB8
         VQqqrFj/41QbUSkNt4yGQbwGew86n0PTES9BTNyfsaTGWB3WI5HOruQtnDb6cfcIQtRg
         TDhg==
X-Gm-Message-State: AB4q+uGJS22JCbsXwOEjwl/TdY9W0Cgrke+GElOJaDYEdarDF3TDADbP
	jYoeCX2GBMQcu/Pqfi4zgKTAencRnEbu2TSdVP1ycEL/4HShDe1iPxMXT3Dou/KeoUbk0MW5YHE
	1y4DssNn030ot5G0fwinkDPq2FPhaPdzI6Rom6j4=
X-Gm-Gg: AZFdTZegfiyXAlWoyoaPIc5/VlaPRlNqEO4vELI7RBI/2/NUiyhls3lHusWqYoAtjX1
	S7O4r2JewpOdsyrouRpSdLEy/vhnaClUU/UHa153eQbp5HNC9IcC9PBnGYE4hluIG+Wtgg/dLYR
	tJ8VMoFTb1ewuaIHZKagWRb6PjCYH857IDhSjXKj8EnQVivxlhbnqaC1+p7eF4OrmT5M9umocj2
	aw72poGTPry/vq+4IPJiSUA+PRkA0HNJbwi9fVUEsZbOu/SlYPazG1WSxR2SyLI2xP6HyhgL5Ah
	WLVu2pLGRF8gtaRVs1c5Yj0KTx/Bg5RKFvk8LdeG/benZ4R0tH8r4tgkKh55j//VlwIZTdeaONU
	6haCM9KYtCkiZhi13EgCRY4OSod+HGnQGPTHEZcD8W3/pq9aJECjbyUDCA4jtYWLCK8FOhwZi9L
	tdrXu5zjSYGhowPuRVDvuq+cTbNyISYOR6E3Xbwq4Y3PY4ANdiroYIEGPPxazoL5Mu3Gp//Lz+y
	DZrpLPYOlX+IRQr74NRi3fmTejBmrhXiNHGjmspXQ==
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id
 ffacd0b85a97d-4f1532c4b58mr14648552f8f.17.1798464847344; Mon, 28 Dec 2026
 05:34:07 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289842@kernel.org>
In-Reply-To: <sashiko-outbox-289842@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:33:40 +0000
X-Gm-Features: Aa3M54piveZUnecSCRGNMy0bqSdjVsYfZ71bR5v3_cTeiyAJhw2xupNPwWICct0
Message-ID: <CA+V-a8sYLJSTv_CxhUVSReC6nD3Tap2ZK4XSWSKNn_6394HwBQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] PCI: rzg3s-host: Add LEQCTL configuration support for
 RZ/V2H(P) SoC
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 10:56=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: rzg3s-host: rzg3s_pcie_config_init() writes 4-lane
>   LEQCTL in 2-lane mode
> - [Low] PCI: rzg3s-host: rzg3s_pcie_config_init() overwrites LEQCTL RX
>   hints and RsvdP
> - [Low] PCI: rzg3s-host: raw magic numbers and offset-value table for
>   LEQCTL config
> --
>
> commit 276cdc0c86862da70c07dc35b8e6235945a55e03
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
>
> This commit adds a per-SoC LEQCTL register table to rzg3s_pcie_soc_data
> and programs the RZ/V2H(P) Lane Equalization Control registers during
> rzg3s_pcie_config_init().
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index 0be786a987004..313ffea6a57b9 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
>
> [ ... ]
>
> > @@ -1219,6 +1234,13 @@ static int rzg3s_pcie_config_init(struct rzg3s_p=
cie_host *host)
> >                                                 host->num_lanes));
> >       }
> >
> > +     /* Apply LEQCTL configurations */
> > +     for (unsigned int i =3D 0; i < host->data->num_leqctl_entries; i+=
+) {
> > +             const struct rzg3s_pcie_leqctl *cfg =3D &host->data->leqc=
tl_config[i];
> > +
> > +             writel_relaxed(cfg->value, host->pcie + cfg->offset);
> > +     }
> > +
> >       /* Disable access control to the CFGU */
> >       writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
>
> [Severity: Medium]
> Does this loop write Lanes 2 and 3 LEQCTL (offset 0x1c0) even when the
> controller is configured for 2 lanes?
>
> Each lane uses a 16-bit Lane Equalization Control register, so 0x1bc
> covers Lanes 0-1 and 0x1c0 covers Lanes 2-3.  On RZ/V2H(P),
> rzv2h_pcie_setup_lanes() supports 2-lane mode on Controller 0 and
> restricts Controller 1 to 2 lanes, and both pcie0 and pcie1 default to
> num-lanes =3D 2 in r9a09g057.dtsi.
>
> Writing 0x1c0 while RZG3S_PCI_PERM_CFG_HWINIT_EN is enabled writes past
> the Maximum Link Width programmed just above into unimplemented HwInit
> space or an adjacent extended capability header.  Bounding the writes by
> host->num_lanes would avoid touching unimplemented lanes.
>
Agreed. The RZ/V2H(P) HW manual only requires PCI_RC_LEQCTL1 (61C0h)
in 4-lane x 1 mode. In 2-lane x 2 mode, only PCI_RC_LEQCTL0 (61BCh) is
written for each controller.

In the next version, I've dropped the table. The registers are now
written per lane pair, bounded by the Maximum Link Width read back
from PCI_EXP_LNKCAP, which is programmed just above from num-lanes. So
in 2-lane mode only 0x1bc is written.

> [Severity: Low]
> Can writel_relaxed() here clobber the Receiver Preset Hint and RsvdP bits
> in the Lane Equalization Control registers?
>
This is intentional. The HW manual's initialization procedure requires
writing 0808_0808h to the whole register, and doing a
read-modify-write would not help here.

> In the Secondary PCIe Extended Capability (PCI_SECPCI_LE_CTRL), bits
> [6:4] and [14:12] of each 16-bit lane entry hold the 8.0 GT/s Receiver
> Preset Hints, and bits [7] and [15] are RsvdP.  Writing 0x08080808
> directly zeroes those fields instead of updating only the Transmitter
> Presets described in the commit message.
>
> Using rzg3s_pcie_update_bits() like the neighboring PCI_CLASS_REVISION
> and PCI_EXP_LNKCAP updates would preserve the Receiver Preset Hint and
> RsvdP bits.
>
> [ ... ]
>
> > @@ -2139,6 +2161,11 @@ static const struct rzg3s_pcie_soc_data rzg3l_so=
c_data =3D {
> >       },
> >  };
> >
> > +static const struct rzg3s_pcie_leqctl rzv2h_leqctl_config[] =3D {
> > +     { .offset =3D 0x1bc, .value =3D 0x08080808 },
> > +     { .offset =3D 0x1c0, .value =3D 0x08080808 },
> > +};
>
> [Severity: Low]
> Could these raw offsets and values be replaced with named PCIe
> definitions and a lane-based loop instead of a static offset-value table?
>
> The other configuration writes in rzg3s_pcie_config_init() use named
> register macros and FIELD_PREP(), and include/uapi/linux/pci_regs.h
> already defines PCI_SECPCI_LE_CTRL.  Defining the Secondary PCIe
> capability base offset and looping over host->num_lanes (2 bytes per
> lane) would avoid struct rzg3s_pcie_leqctl, the magic constants
> 0x1bc/0x1c0/0x08080808, and the 2-lane overwrite above.
>
Agreed. In the next version, I've removed struct rzg3s_pcie_leqctl and
the per-SoC tables, and added:

- RZG3S_PCI_CFG_SECPCI (0x1b0), the offset of the Secondary PCIe
Extended Capability, used together with PCI_SECPCI_LE_CTRL;
- RZG3S_PCI_LE_CTRL_{DSP,USP}_TX_PRESET field masks and
RZG3S_PCI_LE_CTRL_TX_PRESET_P8;
- a lane-based loop in rzg3s_pcie_config_leqctl(), enabled through a
program_leqctl flag in the SoC data.

The value is now built with FIELD_PREP() rather than the 0x08080808 constan=
t.

Cheers,
Prabhakar
