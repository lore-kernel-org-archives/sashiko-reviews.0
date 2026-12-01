Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113736;
	b=Igiz9RwHUm4Bf1HDcqKLEz9rTfj1z+OJddOGmkAK78Ty4muPTjaSQRCnXK3GoZZ6pnSN
	 VfohQJI9CpzgEAxMPdQoUKZSjqdUgzLD+coKc86rI8s7HYuyK5OJUn/VUeMQ/Ee1qu/X0
	 8cDZKmLh5vL2kMWziLExw+n06BZPL288uGrIiQKc+zinywBk8TeT7EHrrfBP5WuWNvf7D
	 PTIGs0cOivre8A6guQ5Bvx231t1Nk7lkqg/j/M9iAjXnlcphOt/E5TdIsgDeRhIMnodRL
	 wP10RXeWjY7bvxHPDk/QVYjeQ/ACUa15yOd+O9+Q/nMwn3UoU0JxZqjLrtr1H2y6AWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
	b=0uLTjMwJze0ehK8hsVSTGwXDrbAaSqGs7Jqoh/4ciofTtCOpdyHIC0NiTnljM03etB28
	 LkeESQN6riHeXlTKGbWyvtCtM4NAJfo0zlTXdsCdIWlb3OF8AGWQhHvIMUxZ+eeD6RByZ
	 mtsZLlO9I+Xr2LCa5Aj8RN7UUTbjq7wX4MYs1GqggT/EZdKwYD+3Wx4tysDNmdk0lfSAs
	 QpGh61JzpALkpV2m7Mzr2VuNMrZ6oTIQE2pzQG5bj8xyJLE0ogDk5IfBoBYExJifZ2BlX
	 zIcHsgalaAn6V5yazCRG5iWKO3EhaqGqTEPW3X/hox8sduOi3WaBQLmjpNU6ForvnSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AP3kpYOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901D9606A320
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 08:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AP3kpYOS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so1051271f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 00:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113734; cv=none;
        d=google.com; s=arc-20260327;
        b=M1Hl9ijAOk/V5P/v84pEa/Z2wyBBq5jSio2OuHahiONRJOhps/3BqgGwNde+pqqdwv
         vXvZA0Ooflu5sVq6uxH8CASyM6K+ASWCD7EFmqJDGoh3dQFv8ZFP26tbHWFdTCyezN9q
         EJexDgqv1hNmNzodPE5UCIaHoy34l9qypvoaknZ+xc41nXSEERF41m5c2L5VQT9OuDCO
         HRKzr3DhWv2c/Wb2oerEt0o6lNiCTHoIRPCW+LdY4FmD4mXqIHfpulayBBfnDni/Da/r
         KUe8PX3cjlnYZ4C0rJwdAa7m2wByA3Ve8Xga2ksMtr6werCq7/FJjF8JSCshsvIAgX4m
         Ds1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=TjrC4oMVLjtT7pMFcffxQB4eQhy0HQy6r1W254iDtpyu+rKtDaAXWsOrTtYsZ9/xFG
         Xh5qIk8N4DPtGPZqoIXnBTn210U1Bu6fd+GwlNWw7gM7d9QYyA23/tkNS9oYGujLYgZ1
         qV6n7eaiFrt1BrVp8mWWEZMwe1rzw+XFXSqHSYtvpauCbanhY0F68Q9YT3Bjc+A3oyEg
         hcFhdCRa5vb98HSaDPKwmcPEVC+LL15OvyGc3dCuZhJgzwGCHwHNMrJTcE4wLhcRsxNf
         clmQ3sXjNAblTpxYsxpk9yrpmbuF6JHvLsNT3tKGq/rZ801hjN6sNfAz1i6wDAl9vIc4
         wj7g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113734; x=1796718534; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        b=AP3kpYOS/44nrtInyM9yG0rGb3VPnZLpeQFokiyWcRrPYXVsIIioUjcrZ1mavFl82i
         SaW9YuCO8ywlJqzTAHUeR3eMpG4juyt1jDTgsWuNy58D4CzjnKAIivUeQbAhc08tgdhj
         eA91SgbpgJihaoLvfJeFz7F4md8CQXo9Wp51GjqKA7f2bD/NwXu0N8XsLagm6xXZFI9Y
         Ok2yfmppo0wA5u0bBVRxwtAyrD9S68rfVVp7Dr7phSvekDU3QqufKRoSgbwQlgFvRbth
         ehz4wRCdKma9Qv7T/qhnZn28lEUu+8nXq2pTyvhfHjnFj4ezWV/rnMe4hLGTQaPFXtLE
         LAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113734; x=1796718534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        b=rfvkncyEz+rYCxrRwnrXlcIRMXxonERiG4+Wa67ew3WA6QpRSYgeF6q9y/4tl5zL5W
         o8AefeJ3wJhC+M70rWgAFF7tnd84k8BdhYNqlZNCsM3C8X+J5vECFQSpFYI99e8c5KXW
         Fg8HunGA690Y0ROHJJJZE0Sv++GnIYzf8ABy4mRz7FrcciGkLH361010LoZoB3RrDbxC
         Lvb3l2NHEOOePpx/K1gSdxn+Fj7OjzqR/5YJstitd//wLoFnkGEPvZd1h3NRSKWx86jC
         fGAG9o24NREEwfO4NdqlS/GgCJeLiM+SWk3o/K4pKAIbFgazd4HySEQ4SbEzHxNPsBGh
         TDWA==
X-Gm-Message-State: APuU4Z+c/5hjijvCXKlzkRZRgNmAtTqnWibPE/JETixr4q2Ax4H5/IIk
	EHYA2iL57u6V9XhjR9I2pt619M6Phufp+BBKFQQluUS146y0woI8Xudrod5J0nFSwWDPbPTTKbF
	UVig9O/9WOfFEijKLgBnF4G8ginL6rGhhzN+RLXzneA==
X-Gm-Gg: AZFdTZeB2dho9i5MqShveI/EuOSRIdRowDgXH9iO3U8oxImGARqWellWE5fgzpX6OUI
	AaPC1yRJx7MmZ84w+SB7MRZdtf3k3DZ5KssA2jk3UirFWiIrs3/FF027bTM2YSZLO8B/vQ1sJay
	eMYTp9KtnJ20T/QzbP4L5mW+dn5RALfderg/mM3IRyreAyu9xAaKkGbirPXwmwovNuTG1fJrAUG
	JbmE8irnckkYJtpIoCC00e7ker9X02cpmFfTsjlGJPQkhj8pDNuX8wCI06ak3id7BsmhI3+VFDe
	gGDUpa5OE+EKE7ZajJ0uRQcqNxv0f9WvTXXF9Q4raltXI2pBXFSJ8GAaKgeXPLWRPXo+eR0EhBn
	zxNuegtnRFUVy9YXfC0YSXHd+qBaYyZkrcqLC
X-Received: by 2002:a5d:5d0a:0:b0:4a5:d259:4c57 with SMTP id
 ffacd0b85a97d-4abab7df50dmr82563107f8f.2.1796113733571; Tue, 01 Dec 2026
 00:28:53 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201072944.73205-1-ziyuzhang201@gmail.com> <sashiko-outbox-242778@kernel.org>
In-Reply-To: <sashiko-outbox-242778@kernel.org>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 1 Dec 2026 16:28:41 +0800
X-Gm-Features: Aa3M54oUlnYit8gQ_ze4toSS1z3VVLJSjDwuV2HcSySWztWPu7m8FarOyyvY7kk
Message-ID: <CACPoYJxjE8M9KB1beC6RvTAXpbGBNyz96sL1AtNtBe-Znz3uzA@mail.gmail.com>
Subject: Re: [PATCH] PM: core: Do not wait for a device's own completion
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 15:37, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PM: core: device_pm_wait_for_dev() papers over self-companion
>   DT bug
> - [Low] PM: core: missing Fixes trailer for device_pm_wait_for_dev()
>   deadlock fix
> --
>
> commit 5ff73b0e5039a3b4e0f21b35ef7f4e433f37c17b
> Author: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> > PM: core: Do not wait for a device's own completion
> >
> > device_pm_wait_for_dev() waits on the completion of @dev when the
> > subordinate has async suspend enabled.  That completion is signaled onl=
y
> > after the PM callback of @dev returns, and dpm_resume() reinitializes i=
t
> > when the phase starts, so passing the same device twice waits for a
> > callback that is still running:
> >
> >   resume of D                      device_pm_wait_for_dev(D, D)
> >   ----------                       -----------------------------
> >   device_resume(D)
> >     device_lock(D)
> >     resume callback
> >                                      dpm_wait(D, async =3D true)
> >                                        wait_for_completion(
> >                                          &D->power.completion)
> >     /* returns only here */
> >     device_unlock(D)
> >     complete_all(&D->power.completion)
> >
> > The wait has no timeout and device_resume() holds D->mutex across the
> > callback, so the resume never finishes and D stays locked for the rest
> > of the transition.
> >
> > ehci_platform is the only caller in the tree that can build this pair.
> > ehci_platform_resume() takes the companion of its controller from the
> > device tree and passes it to device_pm_wait_for_dev() together with the
> > controller.  A "companion" phandle that points back at its own node
> > makes both arguments the same device: of_parse_phandle() returns the
> > node and of_find_device_by_node() returns the platform device that is
> > being resumed.
> >
> > Return without waiting when both arguments are the same device.  A
> > device cannot depend on a completion that is signaled only after the
> > callback it is running returns, so there is nothing to wait for.  The
> > other two callers, in usb/core, always pass two different devices.
> >
> > If two EHCI controllers name each other as companions, their resume
> > callbacks can still wait for each other's completion because the device
> > pointers differ.  One option for ehci-platform would be to skip the
> > wait when the companion is another EHCI controller that points back to
> > the first.  This would preserve the existing resume ordering between
> > EHCI and OHCI companions.
> >
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> [Severity: Low]
> Since this fixes a deadlock in device_pm_wait_for_dev(), should it carry =
a
> Fixes tag such as:
>
>   Fixes: f8824cee405c ("PM: Allow device drivers to use dpm_wait()")
>
> or:
>
>   Fixes: d4d75128b8fd ("usb: host: ehci-platform: fix usb 1.1 device is n=
ot connected in system resume")
>

No in-tree DT describes a companion phandle pointing at its own node, and
the helper has never supported that case, so this is a guard rather than a
repair of a specific commit's change.  I'd rather not attach a Fixes tag.

> > diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
> > index 88a31e09e4f3f..16506c1fac8bc 100644
> > --- a/drivers/base/power/main.c
> > +++ b/drivers/base/power/main.c
> > @@ -2401,9 +2401,15 @@ EXPORT_SYMBOL_GPL(__suspend_report_result);
> >   * device_pm_wait_for_dev - Wait for suspend/resume of a device to com=
plete.
> >   * @subordinate: Device that needs to wait for @dev.
> >   * @dev: Device to wait for.
> > + *
> > + * A device that resolves to itself is not waited for: its completion =
is
> > + * only signaled after the PM callback that is running right now retur=
ns.
> >   */
> >  int device_pm_wait_for_dev(struct device *subordinate, struct device *=
dev)
> >  {
> > +     if (subordinate =3D=3D dev)
> > +             return async_error;
> > +
> >       dpm_wait(dev, subordinate->power.async_suspend);
> >       return async_error;
> >  }
>
> [Severity: Medium]
> Should a self-referential "companion" phandle be rejected in
> usb_of_get_companion_dev() instead of being silently ignored in
> device_pm_wait_for_dev()?
>
> A device cannot be its own companion, and leaving usb_of_get_companion_de=
v()
> to return the caller's own device when node =3D=3D dev->of_node leaves ot=
her
> consumers broken for the same malformed device tree.  For example, in
> ehci-platform.c, quirk_poll_rebind_companion() unbinds companion_dev from
> inside quirk_poll_work():
>
> drivers/usb/host/ehci-platform.c:quirk_poll_rebind_companion() {
>         ...
>         companion_dev =3D usb_of_get_companion_dev(hcd->self.controller);
>         if (!companion_dev)
>                 return;
>
>         device_release_driver(companion_dev);
>         if (device_attach(companion_dev) < 0)
>                 ehci_err(ehci, "%s: failed\n", __func__);
>         ...
> }
>
> When companion_dev is hcd->self.controller, device_release_driver() runs
> ehci_platform_remove() (which only does a non-synchronous
> cancel_delayed_work(&priv->poll_work)) and frees hcd and ehci while
> quirk_poll_rebind_companion() is still running, leading to a use-after-fr=
ee.
> Similarly, renesas_usb3_role_work() calls device_release_driver() on the
> companion stored in usb3->host_dev, which calls renesas_usb3_remove() on
> itself and deadlocks in cancel_work_sync(&usb3->role_work).
>

Agreed.  The value is produced there, and ehci-platform's rebind quirk and
renesas_usb3 hit the same phandle with a worse outcome (unbinding their own
driver).  I'll move the check into usb_of_get_companion_dev() and repost;
please drop this version.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201072944.73=
205-1-ziyuzhang201@gmail.com?part=3D1
