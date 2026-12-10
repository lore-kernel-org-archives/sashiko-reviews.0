Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877000;
	b=KzzQ8KSV52QiRrZDpOz6LJmeiL11WnuflCRWtywTJ8OgcAfArRGXDeEzL+ksU0NO5ytM
	 ++8CcgqXERiAQ6j9NjDfGIS8q2+FgIXJZbeNKH6MYA8KISP8wgh1L2teveUXkwuQa0p87
	 Rfk+IcLFT6MmGmQQ8v4ovq5euhZMOXua2GaoAhVYqnSFsDlJTivs2WDJpQVv7y3J/vpvX
	 +zqJ/CgnbuELPNVesIpiPAWl8F/oppw9uULWPi9majbpqdQWA+eeajoY9uTie01O9s2W5
	 2vIg1AMRJR1KIIoLngVsltM+LC2mvHg9HfqjCZ4Z4epVwXd4fVCwwiaYt1RVq1R84yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
	b=Xrnz4gwk0YlX/nkac8GXTDsVVkB8gZRk8EusDN6AY5Noj+ztPlWaiV02I+4GUb8prwOJ
	 PMayBRnYEBoSSTuHVmqiNDdhmLvr12niinr5XT8MFcB5o13/Aiwww4mG8WA1ohrA83i1w
	 Dnfpu2qgBPWH1yp3Ce/Ri4mpw0Eb/5rcLpH0WWLC0AM6wardwPmZkYE3ybLm6ra1qZT4z
	 2y32LcBzQMyk4s8oko1WOZ8I8AIOMNE9ItbwYKFWSibaeGC8zW41QXsuyGuI4Kcpwifwg
	 v6NkK5hqENoUIfeYg8dcXfCXtkK1CVQEEXGyY0VmtGinEODkcF0wRqjL6HP9ieIdQ/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaE6Pqfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173A0606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaE6Pqfp
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so923487a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 20:29:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796876998; cv=none;
        d=google.com; s=arc-20260327;
        b=UTD4ZsT32J0TTshC4YpFKCJei/0vfUJSBVHNYzPKiwsHHf9hZ1zsotcAc4r28QDQnH
         EQR/I0Vfw6RIIyAR99qhpFHGrWG5E3R97kSj+QbVe2nUb8B65PBiPYoq8wasyRyvrj3T
         X1Ab/l/HWwvvVmJF88l/Oa+ouxZ+u07+3Xh0Z0X5Cn5JqERpcoxGhmEN7QfiBhjRkc9D
         b4WfXjE4NH4MUtBC2XwXYgAGs1XOhnN08p1qh0zDRPQkK2cQJy5Brlf9KujITWDhcVRe
         1RMvLUiCSCSvkr019SlUb4NnH5zTRikiIBQTSD9YCF91Rh7Npv6Oy5IfvgDhDcC6z66e
         hC8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        fh=H+gwCkcjSbequB1Ok3qiGVepWvNJo9Y477mtJdrNMpU=;
        b=iI7exEV2oMlx3xkYlcpScnieXYXDP2pe22/efbwjc8h+i14n7zELWrpJjFv15jw2Cx
         vu04DEFdENrGGkx/GnpixBayfr0ajswurWEuUfbh4XE7ViXUkETZs0g7AYagSAcmCNpS
         xpA9jPyE3yRveCoAbuWTIuS2hMPZUiPhd+9N/cMj+jM5G+D25Vhlt81DyFJX2LF+CUfV
         58tzz/8HLv+bILvqSDrsWmyLavEmJ8PacNhZbgbqtA/okgwgXGChJkD/ta8ZFpziTjKE
         jfZMDq+Oa87+g1tHCiFzt7WulUMjCXdfY8FFl030ukq9dwZccUfI+K6nt4s2lx6OV1oz
         Oo4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876998; x=1797481798; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        b=FaE6PqfpHNB0CQJF/PPYKa1Ic41FjDIyfzTa3lPvmX14lZoiI3BT2/v8fnJsBkOxPK
         mTgdlHFU+/kEFRgptjBnhtGdnwzSqXdZn2k9w7t69WdzWuxSytWJoUs0tKmASisCo/L7
         BLfvV8xbwRkqskfES6RaSq64s3wElDw1JziJ0chw7h3QLCTdAFiu/quiKLpwjFzJ2bM2
         pGF7a+nM479bqoedKkSb59T6wvbH/G/e3d2E6J22uH4Gcu6zfVFnsO2aYkkLeWb4jBjc
         dN5o0foGVY7+TZqpqWnrTQJV1tk5Dxgr35/uf1YL3HaKIlv1RJOexJ/OGCdvo2z7XRoM
         +eqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876998; x=1797481798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        b=phu1z6peVFbzCbYas1kaEEywBQibiHH+To78BPk/uuKqhpS9e7XsAPKsOyLgFNIELj
         QmXyTATknn4KVyje6eW10zWjrw3Df1lJMKfozWd+g9sERbybhb9smzVnY3zNmlBe0CCU
         8CD1FYLRBr6GznsX/7HxbNFk41jXXMPUt9xw5EST+0dnaYXs5vP68ZMZ7ZYR+CUuLqKb
         DnMob+oWNmiPNlvp+sh0+8tK0spMw2MKAR+mWPETCZPLa+jcNRQtzfn9sgUu5vdyJWTW
         eXh3A3fm2zSwaHrIpnCrP7wHgDEjnUi8mKtFe3QlzMxZ5c+Xduy2t0MrX+WIN8O40329
         BP8A==
X-Gm-Message-State: AB4q+uH2PLyxBfPujV0kON7HFXAu/g3eqFsLyywsFx9LN/xmqFKWj2f2
	2V7X88fAwhrjyEw3FtW4bqLM9LR9K4sYBlcTEiRd0TEBSK5HbwnMJz5ok8gmHAibHwm8K2iyR+7
	yDw0IjUJ+B1ru6vACkjjXtNDLtdWd8RIpFw==
X-Gm-Gg: AZFdTZc9ML4b+0xUjMGbAR/jgin3e+Su1fQXL7881BCOFqyz7NR2/Gr28D7UG5wIi6+
	uX0AzB8TaNPsM/VeqVuA5kGgC4HtMfPAuhrq172tPZ1H7Xh5BU5iVBi7RKYM9hc93n1PiC8saez
	ibl0LAkPhjcsMq7w2NTO3oCoGQjjlq9QhzfqPbp2oIz4SbH5J3KiUYky/kIVr62JeYFyIq+jfs+
	BvVj91BbLiVzsOxsEMKgsEy6THcN5GdyV9TfrgoAwU+KLmzFznhwFWziT58s4xsr4qglZEu4IH7
	u7XxLY2FKktvipv0EiCNINSGxZkHletz4o/U5VTJBd475NW8XTMraZp4BDsd9c1aZgL9OCzwJs+
	TowCUavPj/Lvqf23PbAgaBfm0uLJSlDNbD/ldrSIVhIQD0GiUfpoDS9RpScy4TCTalW9EGSa0F+
	XOeVIEbgQY5KE3jsxyocISnPCALCbT3pXwAFoXsVChm2gD0Zk8UBCdJ3/0QQdE4qhJt2RHf50Y0
	JsdHutqSt3UKTBGd6Z6n0HR+HEs9z9OnKMljswUoExpe+xa6w==
X-Received: by 2002:a05:6402:c6c9:10b0:6b7:aca7:2264 with SMTP id
 4fb4d7f45d1cf-6bfd569b462mr543509a12.9.1796876998083; Wed, 09 Dec 2026
 20:29:58 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210032653.175241-1-rosenp@gmail.com> <20261210032653.175241-3-rosenp@gmail.com>
 <sashiko-outbox-260113@kernel.org> <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
In-Reply-To: <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 20:29:46 -0800
X-Gm-Features: Aa3M54qnnSiFPvUaVL9IJWsBqELjLhxm1FTY-unG6hsDdR6s94S9JCX3-juQn_Y
Message-ID: <CAKxU2N8wMGQxKo+KBU1MBpHhga9+t9wr5u6ab1y_5CO4tfRKUw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog core
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:26=E2=80=AFPM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/9/26 19:52, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] watchdog: ath79_wdt_probe() unconditionally pings
> >    boot-enabled watchdog
> > - [Low] watchdog: redundant ath79_wdt_set_timeout() skips pretimeout
> >    invalidation
> > --
> >
> > commit c8ead65afb6cff991d31de86d5d70924e415be0b
> > Author: Rosen Penev <rosenp@gmail.com>
> >
> > watchdog: ath79_wdt: convert to the watchdog core
> >
> > This commit converts the ath79_wdt driver from a standalone miscdevice =
with
> > global state to the watchdog core framework with per-device state.
> >
> >> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt=
.c
> >> index 3c04fcd96beb8..4c73d32bf3b3e 100644
> >> --- a/drivers/watchdog/ath79_wdt.c
> >> +++ b/drivers/watchdog/ath79_wdt.c
> >
> > [ ... ]
> >
> >> +static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
> >> +                             unsigned int new_timeout)
> >>   {
> >> -    if (len) {
> >> -            if (!nowayout) {
> >> -                    size_t i;
> >> -
> >> -                    clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
> >> -
> >> -                    for (i =3D 0; i !=3D len; i++) {
> >> -                            char c;
> >> -
> >> -                            if (get_user(c, data + i))
> >> -                                    return -EFAULT;
> >> +    wdd->timeout =3D new_timeout;
> >>
> >> -                            if (c =3D=3D 'V')
> >> -                                    set_bit(WDT_FLAGS_EXPECT_CLOSE,
> >> -                                            &wdt_flags);
> >> -                    }
> >> -            }
> >> -
> >> -            ath79_wdt_keepalive();
> >> -    }
> >> -
> >> -    return len;
> >> +    return ath79_wdt_ping(wdd);
> >>   }
> >
> > [ ... ]
> >
> >> +static const struct watchdog_ops ath79_wdt_ops =3D {
> >>      .owner          =3D THIS_MODULE,
> >> -    .write          =3D ath79_wdt_write,
> >> -    .unlocked_ioctl =3D ath79_wdt_ioctl,
> >> -    .compat_ioctl   =3D compat_ptr_ioctl,
> >> -    .open           =3D ath79_wdt_open,
> >> -    .release        =3D ath79_wdt_release,
> >> -};
> >> -
> >> -static struct miscdevice ath79_wdt_miscdev =3D {
> >> -    .minor =3D WATCHDOG_MINOR,
> >> -    .name =3D "watchdog",
> >> -    .fops =3D &ath79_wdt_fops,
> >> +    .start          =3D ath79_wdt_start,
> >> +    .stop           =3D ath79_wdt_stop,
> >> +    .ping           =3D ath79_wdt_ping,
> >> +    .set_timeout    =3D ath79_wdt_set_timeout,
> >>   };
> >
> > [Severity: Low]
> > Does ath79_wdt_ops need a .set_timeout callback?
> >
> > When wdd->ops->set_timeout is set, watchdog_set_timeout() skips clearin=
g
> > wdd->pretimeout when wdd->pretimeout >=3D wdd->timeout.  Under
> > CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, lowering the timeout leaves a stale
> > pretimeout in UAPI reads and silently re-arms it if timeout is raised.
> >
> > WDIOC_SETTIMEOUT also calls watchdog_ping() immediately afterward, so
> > this duplicates the WDOG_REG_TIMER write.  Omitting .set_timeout while
> > keeping WDIOF_SETTIMEOUT lets the core update wdd->timeout, clear
> > out-of-range pretimeouts, and ping once.
> >
>
> Correct.
Removed.
>
> > [ ... ]
> >
> >> +    if ((ctrl & WDOG_CTRL_ACTION_MASK) =3D=3D WDOG_CTRL_ACTION_FCR) {
> >> +            /* reload the timer with our timeout and let the core pin=
g it */
> >> +            ath79_wdt_ping(&wdt->wdd);
> >> +            set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
> >>      }
> >
> > [Severity: Medium]
> > Should ath79_wdt_probe() skip calling ath79_wdt_ping() here?
> >
> > With CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=3Dn or
> > watchdog.handle_boot_enabled=3D0, this overwrites the bootloader's
> > WDOG_REG_TIMER countdown with the 15 s default.  If the bootloader arme=
d
> > a longer countdown for userspace startup, this can trigger an early res=
et.
> >
> > WDOG_REG_TIMER is also modified even if devm_watchdog_register_device()
> > later fails.  watchdog_cdev_register() already schedules an immediate
> > ping when handle_boot_enabled is set and leaves the timer alone
> > otherwise, so setting WDOG_HW_RUNNING without pinging should be enough.
> >
>
> Also correct (unless there is a special reason to keep that, which should
> be documented).
Removed.

Will resend in 24 hours (I think that's the policy).
>
> Thanks,
> Guenter
>
