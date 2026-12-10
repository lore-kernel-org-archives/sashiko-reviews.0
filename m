Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796930167;
	b=SAMks4M4F6uFrC43n4+xnrkd0ckgzuyUW+gpEUwOWklkyM3kW08d8DYZYwHroCCsZ9qU
	 zVTMIFb/cIVgrtajYBPCfijdTO7SvpcdttORTQnNPGzUv4yhukBhJKL9vH40X4CUuXpT9
	 gdfF4Uxd0JzbyZGicb3AQNW8jsyBW3Cxon2diFInqP9SzLE6dvrQ3F4pD637hnGIOoOSB
	 gjs6koI+s8iGJekSRHOL6vwtEMKGomC7bV2o85O2qUM1w7oq5FYkgnbRb9YFZW8mTb24t
	 InLAvQJGFOeMlPGO2k6nQewD7sgFfn93kBnahoNkCth4kYK/BbIstmDeFPKWKOY7jVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930167;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=WtlwWSPuEzbFFGyIWasS+bzbKOrYWbOs4BPfWZ8/axo=;
	b=sBJsXHJs2hpYZscSIy3Ux8B0p2YuRLvxqStZp/46JSInS+0y15U9AOakO4S328rHuo1Z
	 R67nOTLXFDrxtPxDuwj88Ezy68ucUkCeb4KyX0gG5Wy0D+aZ/f3femVbbAwTrgSMU7DKX
	 I/fRzVzglNPv+oQkrkyO4yggE2UNYnFkCYK3O2v17jKywb4J/67MNDkSJy6Q77V+EzchU
	 ECMFDQNGLa8VBIHmFDWzWwQnssf7dEllL/Iv4ILxlTbTPKw1sq5rxxRS0FzMGvNyvKbzk
	 5HTMzTEM1alZ2gmlo7eN4lmrs24owJoT+pfrBQEfVOv86UhhIVr5TsSZsUtCGgpUO8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PLUY3OdD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C059606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C059606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PLUY3OdD
ARC-Seal: i=1; a=rsa-sha256; t=1796930165; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mgDBdeeL5xZg1mSXPE6mV7KvNz9xDVopNzFAma5bWQTePN7mwdiw9IzfgnQLH4G23KLk8tD+qiMil2SFmW1bBWHpgpNXKSGJY5n5GyWz/me8Ou9R+ObLUXCPURwbM7IKS9L0m32UmajpRnUAIF6+evyCnYfPKu5M9iFY020+sFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796930165; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WtlwWSPuEzbFFGyIWasS+bzbKOrYWbOs4BPfWZ8/axo=; 
	b=iSfug8LS8Zyd5H6NY/qZut1t+rG9P63sd0ztiN4tQ6/DggcF83Kkd6eC/NR5ahnCwzi6gjiiCeGrNx6ZxTPzXnmy8K+XK8FKQrcjQSEtPTzH6xrsTHsTYgD1Wm17vGEZhz1vf1bv7EXu9U15qYyFY0HSn2nAb2VaZjnlOFA8Aog=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PLUY3OdDd4gidOh6cHlefhiVeTqnflR9QwQN50JoN2YJxlptqnKJGthlg2DgkqlFw9F/VjbEiTxNmNMi4mr3tO4PFv5Hl1I+/LW4qEvQoUzz22xPQOiI5W0j1ajxfevNiyaqOa5EBMqor5oAyG5Ko/ZMwRIcOBwU6Xr1+wlH9nTC4Lc06zPATBDww5HzjtDiT1W5Fv/FkwOh1sjSIvdI2u/sjdJvtzqUrbmMrm7NEnK4e3jYmaFuTSdnbZVTiRJq9yLGeAPs76GPSf+NLmKIZW7ybuzFtSYhrSMTfEfp/NRuXviZykkfiIv1qlmoix446J22ILN3axHB4dG9qprLKw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=WtlwWSPuEzbFFGyIWasS+bzbKOrYWbOs4BPfWZ8/axo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796930162699682.590774119549;
	Thu, 10 Dec 2026 11:16:02 -0800 (PST)
Message-ID: <5d816370df9436f9ca6ef67d908676392a1c6bfe.camel@rong.moe>
Subject: Re: [PATCH v8 06/15] HID: Add hid-plugin framework for loadable
 plugin modules
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-261873@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-6-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261873@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 03:10:59 +0800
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

On Thu, 2026-12-10 at 18:45 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] HID: hid_plugin_to_priv() doc omits hid_plugin_prune()
>   concurrency limits
> - [Low] HID: hid_plugin_register()/hid_plugin_unregister() docs omit
>   lifetime rules
> --
>=20
> commit 0095965eae4ebd870cc343777e0ac63c8c8f4218
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: Add hid-plugin framework for loadable plugin modules
>=20
> This commit introduces the hid-plugin framework so HID drivers can
> optionally connect to loadable or built-in plugin modules, request
> missing plugin modules asynchronously, and reprobe waiting devices once
> a plugin registers.
>=20
> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc=
35inqda3exwzs3tk3ff@oagat6g46zto/
>=20
> > diff --git a/drivers/hid/hid-plugin.h b/drivers/hid/hid-plugin.h
> > new file mode 100644
> > index 0000000000000..e3066e1a2a33e
> > --- /dev/null
> > +++ b/drivers/hid/hid-plugin.h
>=20
> [ ... ]
>=20
> > +/**
> > + * hid_plugin_to_priv() - Retrieve a plugin's private data
> > + * @hdev: HID device
> > + * @id: Unique ID of the HID plugin
> > + *
> > + * Retrieve the private data of a connected HID plugin.
> > + *
> > + * Context: Any context. Concurrent calls to hid_plugin_connect() or
> > + * hid_plugin_disconnect() are forbidden, see also the said methods' c=
ontext.
> > + *
> > + * Return: Pointer to the private data of the HID plugin. NULL if the =
plugin has
> > + * not been connected. ERR_PTR() if the plugin is disabled, disconnect=
ed early,
> > + * failed to connect, or is just requested.
> > + */
> > +static __always_inline void *hid_plugin_to_priv(struct hid_device *hde=
v, enum hid_plugin_id id)
> > +{
> > +=09if (!hid_plugin_is_enabled(id))
> > +=09=09return ERR_PTR(-EOPNOTSUPP);
> > +
> > +=09return hdev->plugins[id];
> > +}
>=20
> [Severity: Low]
> Should the Context documentation for hid_plugin_to_priv() also forbid
> concurrent calls with hid_plugin_prune() and hid_plugin_cleanup()?

I'd rather write something like:

   Context: Any context. During driver probe or removal, call sites
   outside the probe or removal context are forbidden, see also other
   methods that may be called in the same duration.

>=20
> __hid_device_probe() calls hid_plugin_prune() after hdrv->probe() returns=
,
> when non-report callbacks such as on_hid_hw_open() or workqueues may
> already be active.  __hid_plugin_prune() only holds device_lock and drain=
s
> driver_input_lock before freeing private data via plugin->disconnect().
>=20
> A caller outside probe, remove, or HID input report handling that relies
> on "Any context" could race with hid_plugin_prune() or
> hid_plugin_cleanup() and hit a use-after-free on the plugin private data.
>=20
> [ ... ]
>=20
> > +/**
> > + * hid_plugin_register() - Register a plugin
> > + * @id: Unique ID of @plugin
> > + * @plugin: Pointer to the HID plugin
> > + *
> > + * This also reprobes all HID devices that have requested the plugin, =
so that
> > + * they can connect to it.
> > + *
> > + * Context: Any context.
> > + *
> > + * Return: 0 on success, or an error.
> > + */
> > +static __always_inline int hid_plugin_register(enum hid_plugin_id id,
> > +=09=09=09=09=09       const struct hid_plugin *plugin)
> > +{
> > +=09BUILD_BUG_ON(!hid_plugin_is_enabled(id));
> > +
> > +=09return __hid_plugin_register(id, plugin);
> > +}
> > +
> > +/**
> > + * hid_plugin_unregister() - Unregister a plugin
> > + * @id: Unique ID of @plugin
> > + * @plugin: Pointer to the HID plugin
> > + *
> > + * Context: Process context.
> > + */
> > +static __always_inline void hid_plugin_unregister(enum hid_plugin_id i=
d,
> > +=09=09=09=09=09=09  const struct hid_plugin *plugin)
>=20
> [Severity: Low]
> Do the kernel-doc comments for hid_plugin_register() and
> hid_plugin_unregister() omit required lifetime and initcall constraints?
>=20
> hid_plugin_disconnect_with_err() and hid_plugin_reprobe_worker()
> dereference hid_plugins[id] without a NULL check, relying on the module
> refcount.  Calling hid_plugin_unregister() outside module_exit(), such as
> on a module_init() error rollback, can cause a NULL pointer dereference.
>=20
> In addition, hid_plugin_register() unconditionally promises to reprobe
> waiting devices from any context, whereas __hid_plugin_register() skips
> reprobing when plugin->owner is NULL and relies on built-in plugins
> registering before HID driver probe via subsys_initcall().

Why on earth does Sashiko become so wordy?

Thanks,
Rong
