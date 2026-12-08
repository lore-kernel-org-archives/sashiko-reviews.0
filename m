Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774010;
	b=mcItuCqTHhrqRg/vrHA4cKIVXWuasfS6HCd7kkYUjVc3I4kjPUDycrAtY6Cv3rMNqasY
	 6HZL8XYKO3FzJY8QevY3LCE6wm/8HhTj32YBHptSD6bT2nnAuyePsD+Vdq6SdIhkUu9Th
	 KrpwhrtCVeQeNzVGlaF8igKO5LmgUuGwEgFkYFW+PYzfGU1drUyL/MNnD72IepkcwDvm2
	 QXO46ozqvxZdF4FuXEiR6NCNRVpVRAnqiY0Vb3oRlZYxvWd1HcdklAcFuowGCpCLg+7wc
	 GPPSHtwyR43jZSHPpePgViaOx/4FAzkmZQ5g5RBwa3JRg+bA0zD4e7xJrYmSt4E4r8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
	b=4SkejtOIF2jk0V28HwNG123ePUNhj8e4tp/bxfML9qdkk7QzY2mzS6RzPh3kO+HCMo7n
	 oQeaagSbpY2T9Dz2Ter1BaWGl4+m/EXAaWiD6FfvP6U6dVnCqhbys33ujex7xuqzQ4kJN
	 /T4mIyM/6LFDIqh2m0PVF4JzlhUIHGnTEAOFxMU69R/Up6FJb6FrsWrysh5SiZ0ehgdzx
	 on+Kq4aIwyH9x2oYlYwB43aqOgbLeu10QKjE+2cigoyGvEeteZ6bv9v8cFbjljtngfpRt
	 lRa8LQK/n5g27SaRDRWTCCBwdraJbJRLgXpANoTQkY9OIpd/dlO8/yrhilLiA9Ij2FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+7e7ydG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00D2606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 23:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+7e7ydG
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so469864a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 15:53:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774008; cv=none;
        d=google.com; s=arc-20260327;
        b=QSCsJ53Rtt/TYw11fsM0Xj2NfS0R+VdoqBGK656hUylBns1yxUb4vd7gq3qZsPQdO0
         2ez8ApfHVgFxFiBCkn7bef2rke23y2a14J73mH+i2QossAk690vYy6NxkjpF9+/DfNWU
         NmQHqAucdLcCAGZ35b9NNCS0DUNXYM89uvCLRD+wZS6dOUsOmOcpiII0MPH3S9W2qHOH
         Isezg53dNvKXeNmRw9dqbzNgVuDN+7sFXnxedNFQbjCfbfMetrFn8b4M10YfJIQJiiyU
         jVVq6/K1Gp12WDPpCA7NMPO4XKhB5lxAOIduoAEzNrPSg7NwAtEimyvQ6yIsyQP46oPv
         FOwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=PIlxXA/kLhC6F+GnoOBTjGTN06x8au6ZzoxlXwOFXdpty/UJ4Uun57aqcrPRltnEDE
         eOChUgQigV8a7+qDRmaLxmlSecKxrc4BVQ9+d2r0oCfHixF3UkXTpE0nXnPETHbYsTVT
         A0S+nyW0Ss5BneHYLjq22whU20z8hQgci4GXFhOEJegWC3NWCpawHXi1fSbTQCZXiE4Y
         SFj8pnTKKywGE56D50Yq2GtedQapBY+EB48WvxxLxcpKT5KbBNyxX3mdHN41nXYNbWXy
         9bsmMozaPDcICo4HmvzNeeqk3cJaL6dTjdjjeULL4/lAgfcA3lYV77BKnw8Px8rif6Iq
         2vMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774008; x=1797378808; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        b=t+7e7ydGbUAyhzYDGeFDLuc8VLqpJDLoo/QX7WNEAJWdMYd4lT1PLrLCUJCcH8OSkX
         ZZKAhbKg8grv4OG+pK/gor7OUfWcVbhvTlAbhoGBjq/RwwtPSr9gLHvD7a1htdFrKpcC
         98en8VQaaSjOw/TJpVo+zywht7c7taoBYxP0NT7PmiV2Jbh3azXlUPPp8O58yr2i1X/H
         S00+rX77vet8Ci2asha9XT+H1faQwRMjXFCThKNxsrUjszSZ4zP0zfeUqOPzhHl8VI4B
         MfLcw5iyX0iCib0zSQ3v6meXPZWvsTYdAYDUyxOjTNObXFJQ3cPR2DFg7bkuIUm4KmJW
         v0ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774008; x=1797378808;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        b=NhTLSdvhG2l4CLaqg2F1uedTONHgmVIby4hpzaipSRfmqmr0Wm6LKz6xuhUW4paKyM
         gck9hPb/hmyCCOOn6zjjpFmlL7kRWoLHqppdaq3D0gLhJr+9vsETdK7F4zQtlSGxA+1a
         6Y5agwG2DBwRxw2LDhNUFddXcwkoBNDac5BsM3BaeYyAqVigrZDvQbJSOcAkHdYRXgEH
         cPbd+PVblAovbIKyjbpnIoYeev5Fj6inxZft8mc++0XKcbzvgnbhWGxxu0brIthMNDDe
         dyzrPkw7QuYyNnIF21YXW3PDrPoYvW9EdZbF0re3TrlG/DD8dZNwRgVaLMRZFKIlyH4s
         5ejA==
X-Gm-Message-State: AB4q+uHNNduUpf7Zaw3HCSRdeBQVb3fclvU9b2qJSTwBcLkWF9FFkJfq
	ZFC1R6Mk/JrB7BnW5YKOBaEvcA3XKw/P2YJqHlW5R2h+a5YZj/7Mr+kv4jNujp5ZdKiKRB43b67
	eV4znXs1HMb5MqEeB4dQYxAWBHwN7yQ+2IzCm
X-Gm-Gg: AZFdTZfbj9X2hLmwcCLRUWJVHEyZ5wPRnk/zifoJim+DRbLTr+6BXDKbQDjXDxurwqY
	QOr0sO0jNaBuBbGTLNVkLpCYBnsk9XFdi7iz7CZOUzKyncpUgVc3+0f5BID0kAYA9O+G1ilYDUL
	SdIUj+SA6xDTLwfxbzYK8YVxJsElrLMzJed/JnksFW3R/tKyap/sFOLoferQux5bLfYRZinUila
	3+5Vvnc0QPdXj/KOqpjh/M2ikJkj1Yp/sA41KDw6pGSW9mq48T+0SsXB1UMczssOU0/t7MCkdxT
	zqsCg8k49JZzV4no1z+1inbpT3M+6sqOshOewuX1ceWSt7ekKciTHU3nGYUAD9VjS9Az117XNkJ
	DgQHSxgz+9N0PSFkt+/9iY+W/Ux7Trxhex8eCfdjCYniindqYZZC4Wc29clDV/Y6iLX4VDAzbec
	KABuKEq8vnxymN110FKzhP2m7X2t9gNzTOD+2wChSvmR+5j/LEW9e4y9tER3+wnS7GM9wwgkEFW
	wTmgv9uegarfrf8epwgQOeBtul8rLr2yHW0IXrkOnQFH+fGYw==
X-Received: by 2002:a05:6402:1589:b0:6b4:583b:daf5 with SMTP id
 4fb4d7f45d1cf-6be65f7f08bmr469870a12.43.1796774007879; Tue, 08 Dec 2026
 15:53:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208233906.194386-1-rosenp@gmail.com> <sashiko-outbox-257692@kernel.org>
In-Reply-To: <sashiko-outbox-257692@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Tue, 8 Dec 2026 15:53:15 -0800
X-Gm-Features: Aa3M54rU-XJNnNjvf8ON4J-pbi2vXyadgVTP7QmGLKx9gRjAP2jBZGv73ir8rnE
Message-ID: <CAKxU2N-YQUpGJEwyxuQrFS7p-rnD9BJn4hAeGKxi-xZX=-_oUg@mail.gmail.com>
Subject: Re: [PATCH] watchdog: ath79_wdt: don't leave a stale wdt_base after a
 failed probe
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] watchdog: ath79_wdt: ath79_wdt_remove() causes NULL deref on
>   open fd
> --
>
> commit dd531167b5d1c5e64855dddf6ffd89a5745dc7ac
> Author: Rosen Penev <rosenp@gmail.com>
>
> watchdog: ath79_wdt: don't leave a stale wdt_base after a failed probe
>
> This commit maps the watchdog registers into a local variable in
> ath79_wdt_probe(), assigns wdt_base only after earlier fallible steps
> succeed, and clears wdt_base on misc_register() failure and in
> ath79_wdt_remove().
>
> > diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.=
c
> > index 02783c1ec5264..f1ba76e4645cb 100644
> > --- a/drivers/watchdog/ath79_wdt.c
> > +++ b/drivers/watchdog/ath79_wdt.c
>
> [ ... ]
>
> > @@ -289,6 +292,7 @@ static int ath79_wdt_probe(struct platform_device *=
pdev)
> >  static void ath79_wdt_remove(struct platform_device *pdev)
> >  {
> >       misc_deregister(&ath79_wdt_miscdev);
> > +     wdt_base =3D NULL;
> >  }
>
> [Severity: High]
> Can clearing wdt_base here cause a NULL pointer dereference if /dev/watch=
dog
> is still open during a sysfs unbind?
I've been told to ignore suppress_bind_attrs commits for Fixes: .
Having said that, this driver does need to move away from the
miscdriver stuff.
>
> ath79_wdt_driver does not set suppress_bind_attrs, and misc_deregister()
> only blocks new opens while existing file descriptors stay open.  The fil=
e
> operations never synchronize with ath79_wdt_remove() or check wdt_base fo=
r
> NULL before calling ath79_wdt_wr() and ath79_wdt_rr():
>
> CPU0 (sysfs unbind)               CPU1 (watchdog daemon)
>                                   open("/dev/watchdog")
> ath79_wdt_remove()
>   misc_deregister(...)
>   wdt_base =3D NULL
>                                   close(fd)
>                                     ath79_wdt_release()
>                                       ath79_wdt_disable()
>                                         ath79_wdt_wr(...)  <-- NULL deref
>
> On 32-bit MIPS ATH79 hardware, the watchdog registers live in KSEG1 where
> iounmap() is a no-op, so setting wdt_base to NULL turns unbind-while-open
> into a deterministic kernel oops on the next keepalive or close.
>
> Rebinding while the old fd is open also leaves WDT_FLAGS_BUSY set, making
> new opens fail with -EBUSY while the stale fd can still ping or disable t=
he
> rebound hardware.  Setting suppress_bind_attrs =3D true on ath79_wdt_driv=
er
> would prevent unbinding while the watchdog device is in use.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208233906.19=
4386-1-rosenp@gmail.com?part=3D1
