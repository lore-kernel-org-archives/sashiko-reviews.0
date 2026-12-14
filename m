Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=OIMWzPc5zOxXmzUHi/yGM5tsy86J140xpJaX3k7Iuh5SCIIHHmEeicM73LymhWCtoBBL
	 gBoT2SBRvdod8h/+WhYiHY1U6enI/K/0quW1rlJHywzGuoI8mH2FGt8yxwKyP2OqidXls
	 EWwBBMo3vjzMIo4zMHmms8G+hjxy7h19QsxjGeRsYUWuVlvgGq97NjjiJdFNByTBf53Rl
	 SCtMz8+BlomV9124eBz5es5wbMV35hiQl8I6u8LAXXmodnXN7rt1WliZeabzwQh39Le3/
	 PHCdpKP1ojnWvEUSIedtA/SNgX8DBE0LMaJxpjpQ2lDw2isvh4pcnNDtuGAAg8o9jPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=5eD59ss1823Tc/XPPsCg9zlu/e/iRZo8s56RbnmWsKpjQMOt8Yy84SoscMU/5V+WqXbC
	 rK1rR2cY+Uq8qHThM3CSYQ4Ts2/1DIJMVPb1USntq+T69ER3mCSJu5jC4KcOwc5hOrUk4
	 J6N0XBhqYqLBdZoXruNYLTRqkpwjujf6QQOS21eKeLz8stf0bVHIt0TtogvtVw5iuVHip
	 GJ5Ty1LrwS5TSN0GPSFVJGLh5exY4hehwaCg89xGcE3x0EhT7o3dpUgS4+8kxL0tdLJGc
	 tW5kb0RUwKVRxnGJvT2KhL3kojRm+gIsPahJ0EY5qZjVW105vm0yij7rzAojKwyPmPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AB7606A685
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AB7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7a47e4595so629337b3.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=gbqWfIrTozRgYi41WDN3+/IzmK1ftFZpOmH0CFjOBQOwQm/M6Inn09Oq8ey4wQqCQG
         tREVfrX++4Iu0IX9sgoBpRcFg/ZScXGmfqh4mBCTyRdLXGYHaMM2cKtNyoBxgUI3Umv0
         APpr3Z//L8WFcWoOvZambpcaKcK4jt3kd0PcjtYTYgy/raD12wD0ok3qN1A7irv5M62a
         DX0V3oIqCJqkCQUvB2H9USWQfQYC7TrK+c/EIDx2hzViscteJbUypw2Rb6UniasK1ht6
         OIeZvY1blRgnrtaC3UWBxu/iTo9zAo7SoM6VEcIPUACk7wCMojDcfM7/z0g8vvjs2pFV
         nr0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=FfgPshBRBBoNtUz2uVWt+f/LUHWBSqW8lLMKLngvBeg=;
        b=cN5nTttex7BndfmhZ+nvxFXv7CKc4DJ0CIWpaB0Ey4oxSaKCjxRVWigQcJ9SoAstf2
         E/bXcxT+n2aYtJgX12HGsljp7hywaNeD4EUS+jEdPw8ot/naT8+S0YfkipbpVyMzJZJZ
         /xOoNaGzv1SCfr2H5zFY77p1aql4QUNAbONopdCJZe6S8tHCpkDohNTyJmXHxE+l7Fcm
         zUro48xqE2QzCx15po73N8/sRvFemdQu+b1ZTt1VulToPs5YgT7u7Npf++08NLttqKR+
         AlEILj+gJhMSqH2Vwd1zHUfAqRchWSbY8esaPLFY54i6DeXhkMhnRfccUO9LJqUCYZ/6
         W1Gw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=qhJuG2gMKSU3W7X9+9KQui4kaNooDq9DMLi+RNI2dcYkLhVnsY/SgsJUmDQc7czWoj
         CjLN+mcQXjO5QPLGXhkPy/Jl+ZD44AGoOzSBlR+6A/4h4gms/zpJMe2aFQe+5xHp+n4I
         MX172Xtdk+dO+LoGBL7NSikpIzuMb4SikVIcQ2eAg4CyVinyosRzRGRSkXxiL8Tm2JY7
         QWEBSYZaz357JWb6/Ebx2yZOVoS7yY/Ef0bH8CSbfiaRG58JOtPzgcUcnisu+dgGU44v
         92kq9QgDN6PDgQncFif8s6SlWZxtVYJtRvYpJCj0CKgn0Ctd6zrZcOYcpvFOpemcW3+w
         jWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=gXVtLl20EW+G7vp4AYfadwUp5vU7B6sgQDDyWk81QO302N2aFGGkgcRB/yWcxFors+
         pWiIQCPfUBomQSnqyMU9SmxaccUmQpUJ6VsM9zCPUWK9VzpKksRGhILN03AuUx0Yev15
         TeDZcN7n3aoTM4YUbFR+uBYOvOIQ64ZnXMQ6U/uiMfReY2OTXIC0DbUc+YUzcBlcsCib
         +lqC3FzoP5YCpH4aF8T4cPRPILYmE79wwYSDfjHp5Rd/0wW3x7BSpIaWYobu9Sf1opn9
         BPR1tzhXM1bPQN3DHlU+qv9hE/XX31ARc4aJH9CapvXID5pJX4OJburagPVSuSxPfEU3
         sbrw==
X-Forwarded-Encrypted: i=1; AL+hErGv9QKMlHRScY7fhvXUtAb+goPdg70x+nTrzrMam7pVe/hyNDnf4T4c4orfKEVKQ2l7u6dN3W2aX4Vi6hqAuHQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEV8YLIeGLPVWGsdU1ulNxUDbl4vAXRMguYqLN3ptivugTVeSlP
	onCPllt3Vg7gWdDySbdJQVdkCWqw+6uayq/jXhZ0laiL57syV7MXHfYE6M1aha0uE28OPXRdHEJ
	E7CTiUUydTjCN2YKqC6kHMdJvsPWF7jM=
X-Gm-Gg: AZFdTZeLKxXwnTRXsqCw3tS2crv6p/ZD2IQ8OescVSVs+kHOm9Ap7pJ1xmGeJxQyP2I
	emq4TKTj2alm1zRdPut8X6BQmEiIUEfbHDII+9ihJQSKfJKxBKjXSP0aGQPLuVaVDM9UetfcjYf
	B/H+gBzJOLj0QsLeea76dQrBpK2UrHoZTDmI+N95rLEe4HqNIsa+QTqzTy2PP+PhrJYVRCrQT+w
	AsMCkXrvrMFY93PnHswOXuLEZpKvmpCsDdhBcTN+EllgnSzE7KjkuiBPaQt5AspNq7tcski60Xk
	dvM1t6YnWmyMaRILaoNIldCcTv1iA9PF1cKmJMPhs5t6UhXbjD6hWeRrUQ0yQlvC4cVpIa8c6DA
	FWlUmeKRtn8Q/f9akG9OQ9OBgL/i7NV/gCVsU
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
