Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120754;
	b=y+IYFwQiVxYyAYG3VPUpvnBtdsmgX/zZSOCfThgmEi2pcevaBx5bGL/hiPaqlPd9Bnia
	 yu1hhmixljlNNOSgnN9IBQLi+NqeO1dPlLzu1dZBrmgWBGJG80eOxxgxmDd2320kliRRg
	 Cz+zj0Yf8tXaYnJUBneScBPVItWqjQcZCi60mBV7ouHUNmOvWnEpE1nYsJ7RjhLVu0FME
	 cLtJ0gSMYsJS6JYFQ8miOeiH5xDe6oLWenJRl07XOu9PJ+NrufmIWqdkG7EoOGxzH2J0g
	 lomrO+dfurgadMDH3Y6F/Kl7MFKTGaJF3v4DI6cll4Ht/9BHbmfZ/KYlv2/VAQ9y2tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
	b=4+2gEDDa4rJbSg8bw4PYar2D4LYl8oKUypSwyGV+mv6TQtkn2cg4xo0DHNWoZ20Yeuqk
	 QDZqYJK35RW+KpktcDeP2XA1KTpQLOcvUnMlGlkJ50646VFmnAJRU/Qi/7NoheQuGNRcb
	 U7v7CYjhK+yMsp4XVGYsEhGOuH32kPXh3ZW9H9rbezBTEnxiWIT9L95iobTZ2sMNWw2Z7
	 pd0Lh9Zm7RGaUZJ7Md4FyKljnqKgpP5WKarvAntAqMJThY+shm2XdOnDLlIfgP1kilCSF
	 /RmGxeKnTzOn7NA6sksT5qPZJjDeuNuC2MBz9rLKL0Vorag/3/ic1IfF1vz+pl8XbYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3zi2Ytp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041CC606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 00:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3zi2Ytp
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2293920a12.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120752; cv=none;
        d=google.com; s=arc-20260327;
        b=rr98WNyHk3qiEnS/N9bTZUG+W/A+x0ZY25Akx/Etqq/0xQYS7x7Mf8DIGt0EHnB27Q
         UL4Gm9WoTtvUClqxYMt2lSex4LUfBmLH+AHPf5HKbZ/swyXVWM0ex0nzaDRjiuFzgFZ3
         WkLhwUdL8W1QcwjQqzpCKXyM5Bj2jn5rhG2SVdnOL+T6IkNzbEQ+ks+WZgJ3B898CPct
         QjIQIreQPpuzTNywlytS5eiKdrOjwSq2keCiJBA0NmPDmDRPLSdKZCuu3iS/1avCMOSc
         bgAhaRBf4gEjoKWo3XLsoLV4dr6U6G97Hxm2j50uFkJL+uB/Wq3DbO0C1KMBeQe60OoE
         lmVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        fh=H+gwCkcjSbequB1Ok3qiGVepWvNJo9Y477mtJdrNMpU=;
        b=srdXqBJ6S2LQiV/nPX2X1uQyb634VqLWRP+eU723aAngCU7EVqHWBn5iwRC82Te2PD
         uUvPGRPw0COAMX8Oib1GBW1FRU13IozJMBGQCJXXAFs3GH0mKrNup+LA6lDEKdMWj4wk
         QWDqy8VJrY8P4fBhNWlI+66Lf+iE04VRhTbgjJbJjRfTC+WR1Hn52EFr8wlk0aVfy2X+
         79fhKFZVLa5HoeOW7fYK07fKwfdLquLSMJEM25hEtCtI8YMM4c7sDziMfcOM4WbffymV
         If1H235p+nh18V8Ow5PPho+kdoukem7AWX7Hl9SBMGHAr9Ph3UYXe+ekTq6ZT7IUpCdD
         8amA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120752; x=1797725552; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        b=s3zi2YtpOHiK5ydVQiXtxgo4OF5txWY6jXMIXQn/cdToYnE7lomDhiHraug/KfAoSu
         nOIxx8GSqB5ncKk+skFPQuKRdfa6p/85tk5JICQIvzIW4FS3LCnmvHbOSCbL+ylLyrFn
         jzGHevENWAoIf0EvrNvKaeRNJe0xoymXX40VPkDye/Nui2r0tjcPcpUZTyOaKuSJu1QX
         hHC4KbHJ/JtUk7R0Y0eEYyuqSS2idyYvxUwaSvFV3oDU/5S2VzjSx6d6endoza8mn38W
         54dfI3UexCdOj08UO259Mre5+ns/9L35w3Epy5lrbfhURk1uZqzknObT3xiH8bu9qy8e
         9iXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120752; x=1797725552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        b=DwkPILTW7n0/bP/kZRn0iz2upXib67tQ/56SJXwRJ/E5jbVH9Xz3r2D5dqu1lbxwV7
         4crLRy7u1S9Ge0CnkEzh+2Mj/vixew7g+5jCKDmrqbXvA1U4X+5PX0WeJiUvfMORreTF
         NxScN1i14bSz36DEPQ3h83wQn8DEezeqPRFLWQWUj5p0E/tZ5Y/VoRRCIP3FwaggLz6U
         i9LhHD9uuCdrVqyqTquoT17q4HSRcSRFmicOyCyH7vxUWBDyNaTciTYaGolNK6CsQB6q
         tjyqqJLOnWxc/Y9anXS7wnJZbt2ttswI9hIezarHc6OiPhksNvBtsivODgb1FiAVWt0p
         uvHA==
X-Gm-Message-State: AB4q+uGgiLCEWyKLbCvreGR28Zutt207zWR1/FpjVLM6DyfElSzDCJ3A
	RA8z6gdoSCA+cWEdRSHqgMYeSao6pWhtuc5sJBYeI+2a4XVbBjQ2UzB52zATHgZSQSvYLkHexPw
	mPjLfl5X7F8jtYIkwm12tUrb5GIZjrNZL8FBn
X-Gm-Gg: AZFdTZdNotKjCBZapdV1zpU9upvQmaZpxFiZMh0coJwqnLpetDJc3kXOyuiW8R+GHtW
	i4+6AguA9Hf7mxTGe7fUdCdTNXLJlrfBMmLX2rcRTDiXbibxKy8noqTKShJ+JPH56lRurh7MSj8
	ZTUvboLapAtUrqJQIhGBFV5Zha/4KITBk7Eto7BGYkKz1wip7QU14RXyai8/cvvGLx3M57KFWYS
	NUhgNbgGmvgqZy54H4/95AAaHpx69iZ+wwjot9OJX3F32uJY7PxdFo5cQZ1ApzuTu6PWL70soE4
	1TBRZFzF3pK4zePTOx6O4FaZfUigLXKxrz41dgqEp3i2GR5UEMgeDZHrUF9ndsidF4vmQlo4CJL
	9u2W9PDblpZsjkIXVLBKIo/JuJkZj84QpMa1BMZ/k2jIv72ksvWjpUYeiyfSBCI52bXFSsNPC/J
	89sBrOyBbgg0ziHa+uktQbuPF5QxhYRmvqbWt/VilcW5IDWQOmsDecXvJV+obZPH4HP7dTvnx05
	iA1Gzh2t+XnlH8aF/KzdlDjsUYGi2sEwrUmykDjR1Bp0hvJvyB3bAWIqOledWBw8587LpSrUeEF
	3t+c/NeWqqw7pjvYhEumIqOX6x8l784=
X-Received: by 2002:a05:6402:50d1:b0:6b4:2806:b057 with SMTP id
 4fb4d7f45d1cf-6c36d212873mr1628861a12.35.1797120752172; Sat, 12 Dec 2026
 16:12:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212233710.415874-1-rosenp@gmail.com> <20261212233710.415874-3-rosenp@gmail.com>
 <sashiko-outbox-266124@kernel.org> <d22a2bad-8d4d-4e1b-9d00-afe54931cdf4@roeck-us.net>
In-Reply-To: <d22a2bad-8d4d-4e1b-9d00-afe54931cdf4@roeck-us.net>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 16:12:20 -0800
X-Gm-Features: Aa3M54pVp6Ol-hyLFGjpeSqNeDlHPl5s0nG6kqWVpmTpk62-8qLWorioJycyWkg
Message-ID: <CAKxU2N8GS6a2xXygugTZdtVHboA8po-y1k9tE=YodE0fx2jdeQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the watchdog
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 4:10=E2=80=AFPM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 12/12/26 15:44, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] watchdog: booke_wdt: booke_wdt_init() misses offline or onlinin=
g
> >    CPUs
> > --
> >
> > commit 95c8a9fad048f86efb31cf57de5effc56507b9e8
> > Author: Rosen Penev <rosenp@gmail.com>
> >
> > watchdog: booke_wdt: report resets forced by the watchdog
> >
> > This commit reads and clears TSR[WRS] across all CPUs during
> > booke_wdt_init() on non-Book3E-64 systems so the driver can report
> > watchdog-induced resets via WDIOF_CARDRESET.
> >
> >> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt=
.c
> >> index 993e811ff9d25..e9f049b2a883d 100644
> >> --- a/drivers/watchdog/booke_wdt.c
> >> +++ b/drivers/watchdog/booke_wdt.c
> >
> > [ ... ]
> >
> >> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
> >>
> >>      pr_info("powerpc book-e watchdog driver loaded\n");
> >>      booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> >> +
> >> +    /*
> >> +     * 64-bit Book3E clears TSR, and with it TSR[WRS], early during b=
oot.
> >> +     * TSR is per CPU, so check all of them.
> >> +     */
> >> +    if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
> >> +            bool reset =3D false;
> >> +
> >> +            booke_wdt_info.options |=3D WDIOF_CARDRESET;
> >> +            on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
> >> +            if (reset)
> >> +                    booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
> >> +    }
> >
> > [Severity: Low]
> > Can on_each_cpu() here miss CPUs that are offline or coming online
> > concurrently?
> >
> > on_each_cpu() targets only currently online CPUs and does not serialize
> > against CPU hotplug, so a secondary CPU offline at boot (for example wi=
th
> > maxcpus=3D1) is skipped.  In arch/powerpc/kernel/time.c,
> > start_cpu_decrementer() leaves TSR[WRS] untouched on secondary bringup.
> >
> > If only that skipped CPU recorded the watchdog reset, bootstatus misses
> > WDIOF_CARDRESET on this boot.  Because TSR[WRS] persists across normal
> > reboots, leaving it uncleared can also report a stale WDIOF_CARDRESET
> > after a later clean reboot once that CPU comes online.
> >
> Nothing is perfect. Unless you have an idea how to resolve this, feel
> free to ignore.
Suggestion given was to implement cpuhp_setup_state which it did not
want to do to avoid growing the series.
>
> Thanks,
> Guenter
>
>
