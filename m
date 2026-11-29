Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795976405;
	b=3ZfYfwsU6ctC2QvRcOcBISz0tp6El3OBIs5BmgKwgHPBqr9B3pLCiN5HHvv73EW/MR9R
	 K0AgWxfyJN25U3jz/sXpHCxHQvw5DVBdYOv9BTdvrrVlUbGXtoBabIHRYRfuGms5NfKiK
	 sduENdjeyWCBX30EwbAruYw2ymqKI4kbsIRrb5Nodhj+sJrTF27hi8B8jqtopU3Ein4RY
	 AE7BVlAcWm74y+kIPcVTL3vRKA0yymvKessMWMYzpR2a9eR0EC2Q9hMX4vMFZVYnVtS43
	 +Wn160SJSPdC2nZfbSyXAZ81CzooIh13HdNpKTbhzufX6d/yabz2L58EhxtZfsMjs9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976405;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=FPKOC0KK/vbekEWnPjMa9JE69RBn48wBjECrgrjDlCw=;
	b=nWnoMHk72X3XremGeJSYsGZbCf3QU7RzjQxDX8sg2OXKOCEF+6lzQKxYfDi50aFPJ6YG
	 +/oAg/0se31KmcYlgQhVg57q3DfoOrtZfpvG6uEMmQQg/MwOGA9VNusJRSAbvQWnqCEgm
	 7dKCDoIeLrKeNAKVEc7UyyMLNgsb22LzIEGY64ExY20xujp1E4SDZpdDyfS2C/PvoT8J3
	 bmDt/xtF/x1s7Ch/ZJIgmM2oRUjqVOzTllmJB7WGaAGEetf4yQGvJdi44QDN4NP6F/9Iq
	 hHSYVt15uDw+cGquT9pQtDETPJ2IJVqWzDWMGOH022E8cZ7bPZYZxKzD7y45Miq2JOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NCVITKbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAE8606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 18:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NCVITKbR
ARC-Seal: i=1; a=rsa-sha256; t=1795976403; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=b6hkYeQ+TRT2D0ZbaNOTQozBannM3OcgmP3TklsOXLvGlRBdvh4cZffUVb43Z7eBqvbQXhUlmPZlC6vVDIbl2iGHVDMmiGwJXXG+WiabzRyiU0jiQHMwVWC/hSJVm2r7N0BWzCHNRaTYJtogvARQN9QJfIeJdcTqpqJvMmGkMBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795976403; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FPKOC0KK/vbekEWnPjMa9JE69RBn48wBjECrgrjDlCw=; 
	b=g2kxBf7RI8lNiaQYr6gXDpG8zMU+3QS+E/qMuS1Hm7KToccd0bwQKF4YZo6UA/tr4B3rt0MGIhgNSqtB7fGYP/MeVyWdsnl0UXVih8QydGxjP0uJEFCFubSv2Qbp9d2NqUiAg9dJCyokW4vc9ULklG740TXmCCa12QKlJIlHTxw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=NCVITKbRmdjtLPv4dEGp+H5q/MXY2d7yA7J3zSIMc/TNZcnx/ITP88ydhiUn+eneiUzwoHwIZ0maRu2SPz89k6LPMWG0F+Ul4S4tnQNOcdb6r4LXgVT1ZpDiImZ5PvySOlBOPCVINJGEXO2nhE9ZWcxyh+haew+d1EanjOgyH1sPapsZ5xADY5kd1T1YFUfHXwk6/AssoKNFNDhWj0SuXOVqgExLEvFTLGAENcRjh5PtvzCfC3gY2+bn8nHW1xI9foCAdpqU33lcwal4fY1+KOqZ3/n2wFfFGumcXa3K/pTXC9GRHrkxOAfShxCsn3EVJUE4f2VHhXXNT/UNJToctQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=FPKOC0KK/vbekEWnPjMa9JE69RBn48wBjECrgrjDlCw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795976402234343.48049207350596;
	Sun, 29 Nov 2026 10:20:02 -0800 (PST)
Message-ID: <68da3f3e731d4c4d48ef4752836c90bf348e8844.camel@rong.moe>
Subject: Re: [PATCH v5 03/13] HID: haptic, multitouch: Check haptic
 prerequisite properly
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <6154c6be928a0af6c39cad363f933549dd6c15c0.camel@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
		 <20261130-hid-haptic-kmod-v5-3-4903f73d8cac@rong.moe>
		 <sashiko-outbox-239880@kernel.org>
	 <6154c6be928a0af6c39cad363f933549dd6c15c0.camel@rong.moe>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:19:45 +0800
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

On Mon, 2026-11-30 at 02:14 +0800, Rong Zhang wrote:
> Hi All,
>=20
> On Sun, 2026-11-29 at 18:10 +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] HID: multitouch: inverted guard in mt_input_configured() skips
> >   haptic init
> > --
> >=20
> > commit 9de6cdc8393811c21adee3b9cba77ef4b2490c87
> > Author: Rong Zhang <i@rong.moe>
> >=20
> > HID: haptic, multitouch: Check haptic prerequisite properly
> >=20
> > This commit tightens haptic touchpad prerequisite checks by validating =
that
> > all HID_DG_TIPPRESSURE usages share matching force units and annotation=
s on a
> > single HID_DG_TOUCHPAD input device, and gates runtime haptic calls on =
the
> > matched input device.
> >=20
> > > diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouc=
h.c
> > > index f63d6f6550bd8..e017eff9b784f 100644
> > > --- a/drivers/hid/hid-multitouch.c
> > > +++ b/drivers/hid/hid-multitouch.c
> > [ ... ]
> > > @@ -1954,14 +1954,8 @@ static int mt_input_configured(struct hid_devi=
ce *hdev, struct hid_input *hi)
> > >  =09struct hid_report *report;
> > >  =09int ret;
> > > =20
> > > -=09if (td->is_haptic_touchpad && (td->mtclass.name =3D=3D MT_CLS_WIN=
_8 ||
> > > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
> > > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) =
{
> > > -=09=09if (hid_haptic_input_configured(hdev, td->haptic, hi) =3D=3D 0=
)
> > > -=09=09=09td->is_haptic_touchpad =3D false;
> > > -=09} else {
> > > -=09=09td->is_haptic_touchpad =3D false;
> > > -=09}
> > > +=09if (!td->is_haptic_touchpad)
> > > +=09=09td->is_haptic_touchpad =3D !hid_haptic_input_configured(hdev, =
td->haptic, hi);
> >=20
> > [Severity: High]
> > Does the !td->is_haptic_touchpad check invert the condition and prevent
> > hid_haptic_input_configured() from initializing haptic touchpads?
>=20
> Whoops, missed this when I was restoring is_haptic_touchpad in the code
> path below. I will fix it in the next revision.

Err, I meant "above". I must be too tired...

Sorry for the confusion,
Rong

>=20
> Thanks,
> Rong
>=20
> >=20
> > During input mapping, mt_touch_input_mapping() already sets
> > td->is_haptic_touchpad from hid_haptic_check_pressure_unit():
> >=20
> > drivers/hid/hid-multitouch.c:mt_touch_input_mapping() {
> >     ...
> > =09=09case HID_DG_TIPPRESSURE:
> > =09=09=09set_abs(hi->input, ABS_MT_PRESSURE, field,
> > =09=09=09=09cls->sn_pressure);
> > =09=09=09td->is_haptic_touchpad =3D
> > =09=09=09=09hid_haptic_check_pressure_unit(td->haptic,
> > =09=09=09=09=09=09=09       hi, field);
> >     ...
> > }
> >=20
> > When hid_haptic_check_pressure_unit() succeeds and caches haptic->input=
_dev,
> > td->is_haptic_touchpad is already true on entry to mt_input_configured(=
), so
> > hid_haptic_input_configured() and hid_haptic_init() are skipped.  Conve=
rsely,
> > when td->is_haptic_touchpad is false on entry, haptic->input_dev is NUL=
L or
> > ERR_PTR(-EPROTO), so hid_haptic_check_prerequisites() fails and
> > hid_haptic_init() is unreachable.  In addition, non-haptic touchpads th=
at
> > report HID_DG_TIPPRESSURE in grams or newtons without haptic trigger re=
ports
> > are never cleared by hid_haptic_check_prerequisites(), leaving
> > td->is_haptic_touchpad true on an uninitialized haptic device.
> >=20
> > This call is later removed in commit "HID: haptic: Convert to a loadabl=
e
> > plugin module", but it breaks haptic initialization at this point in th=
e
> > series and in stable backports of this commit.
