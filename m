Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795976255;
	b=pDWyhwWScY9fqH4BBDpSdh2FlJrWhO0b+Gco0RP+Vwew79tryYscz/HQhjJiFThualh0
	 DdxWspVlYUHkAd1jbWsUWFmaN6X+CM/NUs76vQ1WIqsQ09veft+zGqTe5IafRTG4/ZTMq
	 t8gAMIF6kbLn1cL5Rp1bFR+BcQsj6W3sPm59avt2YW4R4/hiu0N0WEH4rPSAmRX/tU8bx
	 lr7oIcmC7EvKq/XFnGZAl3bG4M0zilXWj8QB412ZSbSoJFFz2o+/29JflsGnLpmbua4Dg
	 uO5ubKOdfjpHRXVlceKvmfPsR5CqblCtnbCwx+fNBvUU9GyRMG2ayDKnvYOR2Ef42IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976255;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=BzFRFdFWV8cT0KB9surfu6Hu9Ssamn9j6H8hCiENcu0=;
	b=h+NKkZZWYcfOwreebT0yPMNxUStanuaVvXtaVDuIIFEf27SBa92nDYCuXnw/mTMcbC+1
	 Uv2e8scUyrHNVSvZEIO92OY3Fc8UQQKPbtAj88EiJDEfxT6jxf7Qb2D0oEfkbXLwmWN7v
	 biBJ3lNqhWfAzYL4IVyBMv0D4PWhR61vw+RuvbH2tysM7t+admw2qJp0V4laYFch+ly4C
	 vuSWjEPV1cqCWpNIVVMgMJXg47rMt7aW1fhvNmt2kbZGL7xncNqFUUz5Z1O6WZZS7bEsB
	 5q5VZ2AD+9Iltz8ObU3Oy6JhHRgxn5A0M1mR9NoHL4SrX3+l/X6lQ4ncecfgbahmegA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=F2xI+Emk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF41606A31C
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 18:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF41606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=F2xI+Emk
ARC-Seal: i=1; a=rsa-sha256; t=1795976253; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=f2ZymYQIwEycqO6JkjcEKiT7DsCWFmhsjO+bQr89WQJxUj8hOd7IAWd2hXvwiH7z+M9n5o62b/cMmSDE4NDUwPfRdkS6kHKqXRgK+HLuFfFfJqPJCQWrytRzcSEPzcpVuRjdkVtwtXDjR6ToBVCQ2Lb9xT71UDkvMSNaCCg9o34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795976253; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BzFRFdFWV8cT0KB9surfu6Hu9Ssamn9j6H8hCiENcu0=; 
	b=AM/iOpiMCUpb7iHBkb7DXS7nv8M4RNnUiKUwFuNsAsoT/j1ehGuxwmVbPdTqfZNNoXDdgQXPTjwqi7ZQ3jZKO4yCX7RtDaBDLkH4lZvvBrJYcI3zM1jsuvNO3mrUPf4oN5jnA1uYms9MrLjCM8tx50FyG2zeSwk9JNJQbD/71uk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=F2xI+EmkhJDFiVP3ZyLh/0RB+YyFIktbHcZZKSf6u+qIE7Dg4o7AJ8LRC1h648BNavpy0jyd76ctR+A/igFY61PtRI/zdVHKkZEsone03pxVkyIFNqhlJvDq8yeHVMhevHhvnVxiguJwHmFTcgKDub8V8Fbfilt2hl/r9qxrbVtnIjT14fQR+5YadMnOXoy5i8Rpubjln9sfGxxjoeQcx8EKzyMnG9qRAw2AzLy7NyUNGQi3m6h+kOlUoG5iwZdZtT0HWGInLI13h/9gq96Cg2W4gu0QZvb8OzJlNozrxvPAFty5ptGe1V9+pO0TWT+MIV/Dty8JczTN5S/uMdpKjg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=BzFRFdFWV8cT0KB9surfu6Hu9Ssamn9j6H8hCiENcu0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795976251821140.90399908566008;
	Sun, 29 Nov 2026 10:17:31 -0800 (PST)
Message-ID: <6154c6be928a0af6c39cad363f933549dd6c15c0.camel@rong.moe>
Subject: Re: [PATCH v5 03/13] HID: haptic, multitouch: Check haptic
 prerequisite properly
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-239880@kernel.org>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
	 <20261130-hid-haptic-kmod-v5-3-4903f73d8cac@rong.moe>
	 <sashiko-outbox-239880@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:14:26 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1-4 
X-ZohoMailClient: External

Hi All,

On Sun, 2026-11-29 at 18:10 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] HID: multitouch: inverted guard in mt_input_configured() skips
>   haptic init
> --
>=20
> commit 9de6cdc8393811c21adee3b9cba77ef4b2490c87
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic, multitouch: Check haptic prerequisite properly
>=20
> This commit tightens haptic touchpad prerequisite checks by validating th=
at
> all HID_DG_TIPPRESSURE usages share matching force units and annotations =
on a
> single HID_DG_TOUCHPAD input device, and gates runtime haptic calls on th=
e
> matched input device.
>=20
> > diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.=
c
> > index f63d6f6550bd8..e017eff9b784f 100644
> > --- a/drivers/hid/hid-multitouch.c
> > +++ b/drivers/hid/hid-multitouch.c
> [ ... ]
> > @@ -1954,14 +1954,8 @@ static int mt_input_configured(struct hid_device=
 *hdev, struct hid_input *hi)
> >  =09struct hid_report *report;
> >  =09int ret;
> > =20
> > -=09if (td->is_haptic_touchpad && (td->mtclass.name =3D=3D MT_CLS_WIN_8=
 ||
> > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
> > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
> > -=09=09if (hid_haptic_input_configured(hdev, td->haptic, hi) =3D=3D 0)
> > -=09=09=09td->is_haptic_touchpad =3D false;
> > -=09} else {
> > -=09=09td->is_haptic_touchpad =3D false;
> > -=09}
> > +=09if (!td->is_haptic_touchpad)
> > +=09=09td->is_haptic_touchpad =3D !hid_haptic_input_configured(hdev, td=
->haptic, hi);
>=20
> [Severity: High]
> Does the !td->is_haptic_touchpad check invert the condition and prevent
> hid_haptic_input_configured() from initializing haptic touchpads?

Whoops, missed this when I was restoring is_haptic_touchpad in the code
path below. I will fix it in the next revision.

Thanks,
Rong

>=20
> During input mapping, mt_touch_input_mapping() already sets
> td->is_haptic_touchpad from hid_haptic_check_pressure_unit():
>=20
> drivers/hid/hid-multitouch.c:mt_touch_input_mapping() {
>     ...
> =09=09case HID_DG_TIPPRESSURE:
> =09=09=09set_abs(hi->input, ABS_MT_PRESSURE, field,
> =09=09=09=09cls->sn_pressure);
> =09=09=09td->is_haptic_touchpad =3D
> =09=09=09=09hid_haptic_check_pressure_unit(td->haptic,
> =09=09=09=09=09=09=09       hi, field);
>     ...
> }
>=20
> When hid_haptic_check_pressure_unit() succeeds and caches haptic->input_d=
ev,
> td->is_haptic_touchpad is already true on entry to mt_input_configured(),=
 so
> hid_haptic_input_configured() and hid_haptic_init() are skipped.  Convers=
ely,
> when td->is_haptic_touchpad is false on entry, haptic->input_dev is NULL =
or
> ERR_PTR(-EPROTO), so hid_haptic_check_prerequisites() fails and
> hid_haptic_init() is unreachable.  In addition, non-haptic touchpads that
> report HID_DG_TIPPRESSURE in grams or newtons without haptic trigger repo=
rts
> are never cleared by hid_haptic_check_prerequisites(), leaving
> td->is_haptic_touchpad true on an uninitialized haptic device.
>=20
> This call is later removed in commit "HID: haptic: Convert to a loadable
> plugin module", but it breaks haptic initialization at this point in the
> series and in stable backports of this commit.
