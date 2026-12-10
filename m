Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929138;
	b=OSq8B+qVoj1rm/YvdoYnacfrh7N+vaMbpzo/I4Y2NcpDMxsUhCL/nE2yDcYdgknaKyoB
	 3aZkXPYW1FDmMSJlV/UJKiW2fqeCdW8etmVWK/K+IsyfDdcyFU73E9TEbJ5PuwFY4h5RZ
	 p/Th6LK5lcWITFIAbpE51YiEfoCQSX+/MaYHoTzkcZwI1r/opN8skz7T1lj0yiE72Fs7B
	 87AEPCrEl4VHZwrcoAMOrGjHYcB58fIU8H2a4c299avlG9nWuV+IEHOONeE1FN6Jpt5kq
	 1H5QcVcVBfgtJEECONI1nuajVyia87Q+GT80BGDxVTBL+GtOlYR/pYUjE+g3zeBzDQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929138;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=TdC/jFCznBuzHbw5RoSTt3wINXjjgDvTDCIDvlOPFGs=;
	b=3aG+0nVQQZ7BaBhCt7yu1WoUG5SeSyaRJTEcTZj7qiuSQosU+CUTHQ8a1nx6bOuL2T2Z
	 nmcqC3dgTEAhaQmGD8p3MlPWlEK9FWFqLfLGp3BDXS/79wDf3f7V5f6/aa+08ezc8Vju7
	 acCwXiba/ZysiGxD2gYMQGI5OARuqvcpU7X9ZFQtUHxkYiFeTvvaz7xrzZc7qHTg6hkvB
	 ME1Py2oYw9bb0jRCYsgHL3BWjyl1yZw0QR4HuiGR3sQpldnJOxsDQ007AZ3gAwRJlm2iW
	 nVx7rl06msAOf6cBwRGWjitkVe2gj1r0WESKaqi9RJui8hMmHb8A+6QYBQLrPbUzyNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KKqvWsib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C4606A330
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 18:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259C4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KKqvWsib
ARC-Seal: i=1; a=rsa-sha256; t=1796929135; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=iSF85Kyu+XevPxB42RAHSSi485LDUY/1wBvC60+H2csrUeAa+dD7ipuKRsVK1aJnxEMPwArE6H25rz3iEad6iCRQFOOBnlesdIs1B2Y4lpil9vpJwPjXUViMnUI9VAgMsFDGoIBA3/ovsYefnfcItB6JETkpcvr4UCQ1zaEFdho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796929135; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TdC/jFCznBuzHbw5RoSTt3wINXjjgDvTDCIDvlOPFGs=; 
	b=Zyes1UKwQT3QYZ5ozH4ZuenHpa+P1IyFQ2bD6PjkGcMuB9bIgchZzM49hWbpL8KfnIZxPa47/VDwHAffAJTYWcyiWN1SfXGSsDm38BpkG0C5IBy4D80AeASvcXmdBTbPauWchfKKbjCeEWo1dqv9pfvLE4kM8ttnZNlLuPxBTis=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=KKqvWsibb1nnAAhu0/w06EiedxiDHVlaIpR61/fcf5r8EHBHbz8StY35R5Pg2pp0y2MqBAiUkmb1bFnFkyVtXA2e1mL1N+DU9mqFXwrlj5YoAorMmO9ulSpe0wc8GZQee11w/jLaFQsbwTL4bCpN+lnGUvSpQGuHes+76bjgmBQM9apBKyK8ehwAtEu2QKMBieQLIz5WlLTNYAVRNb2INMudTM/kXt2W+LuAKygZNJ6sYr8+9+n8HB3F2Vsg2HlVI36NHUCXHLwdZmmqAegF7uTD2+jcIX0JZhqlgJWqmF48aQZiVC/kfAj/vk0DaXUddetpasNWh7AB6Fr2WI0p+w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=TdC/jFCznBuzHbw5RoSTt3wINXjjgDvTDCIDvlOPFGs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796929133706702.5906937274847;
	Thu, 10 Dec 2026 10:58:53 -0800 (PST)
Message-ID: <bf36a135b77aee5b349ed188759e2a20cef23a47.camel@rong.moe>
Subject: Re: [PATCH v8 01/15] Input: Destroy force feedback device in
 input_free_device()
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-261816@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-1-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261816@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 02:53:28 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Thu, 2026-12-10 at 18:16 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] input: devm_input_device_release() omits synchronous
>   input_ff_destroy()
> --
>=20
> commit c4997aacfb20e469eaeac197df22fe925f933bdc
> Author: Rong Zhang <i@rong.moe>
>=20
> Input: Destroy force feedback device in input_free_device()
>=20
> This commit calls input_ff_destroy() in input_free_device() so that force
> feedback devices on unregistered input devices are torn down synchronousl=
y
> instead of waiting for input_dev_release().
>=20
> > diff --git a/drivers/input/input.c b/drivers/input/input.c
> > index 4e732519d0578..f1c4ad2370fc9 100644
> > --- a/drivers/input/input.c
> > +++ b/drivers/input/input.c
> > @@ -2079,6 +2079,8 @@ EXPORT_SYMBOL(devm_input_allocate_device);
> >  void input_free_device(struct input_dev *dev)
> >  {
> >  =09if (dev) {
> > +=09=09input_ff_destroy(dev);
> > +
> >  =09=09if (dev->devres_managed)
> >  =09=09=09WARN_ON(devres_destroy(dev->dev.parent,
> >  =09=09=09=09=09=09devm_input_device_release,
>=20
> [Severity: Medium]
> Does devm_input_device_release() also need to call input_ff_destroy()?
>=20
> Drivers using devm_input_allocate_device(), such as pwm_vibrator_probe(),
> do not call input_free_device() on probe failure.  If probe fails after
> input_ff_create_memless() and before input_register_device() succeeds,
> devm_input_device_release() calls input_put_device() directly.
>=20
> Under CONFIG_DEBUG_KOBJECT_RELEASE, input_dev_release() is deferred until
> after devres_release_all() frees earlier managed resources and the driver
> or modular ff-memless can be unloaded, letting ff->destroy() trigger a
> use-after-free or jump into unmapped module text.
>=20
> Calling input_ff_destroy(input) before input_put_device(input) in
> devm_input_device_release() makes teardown synchronous for managed
> unregistered devices too, while remaining a no-op when
> devm_input_device_unregister() already ran.

Well, this makes sense. I will fix it in the next revision.

Thanks,
Rong
