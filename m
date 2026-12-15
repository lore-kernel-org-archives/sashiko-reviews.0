Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378018;
	b=1lLAYOD6zHc2LsgYQis99x/7mQm666aEpKklwm7jmj9+eaY9yh+bPM0BWk7a5V9BuLAA
	 7oOVnIc8g/hv7MfHZ9PtkGZjLWkoysr1oDEmdCgU0Q/AWCm2DJxLdtfIJBOuul/AlxwVq
	 FmvJxsQDSHx79xx9FvaQ3N6zc+PidpNzI+7ExuKVDl5PbJJEIFxLrVROxCSXE10PTz+ub
	 59KaV2C6pbwA+Z6BeZwZfBgZ3JvaNlvfApQLg1dX2MsWnploc+qrP7xpLArKSGnrld0Fr
	 FVEkVIrPYD2zu7bi4rUBapukRrbMKOpwZEnYa1idWyo8korumCI15fnDKqJQZmV16Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
	b=tLXs3PDtYlhdTc1ibkpekZgyn0IKuVBiH7QISt08Tf7suR2I9+b5iVJUq3YD22TmI6jI
	 u5tmKomSWhZD+fca1k3/c7/G9VT8FNiywUfS6eWcLGX1VVmX42Dt4ZAV8V104V6mB48vQ
	 hOuez6Hkl7b1PpxYMAP7n+153J5AjogBV3mSO5HSzuodVHE+mUERinKrk3u5F7o82gPoC
	 79McbGMhG3fUmNbi8N+FmczeUDifYEIzIZ7LhjcyRST3MhTDUszQC0UgW0SaGL7m28JZ4
	 6q4IpPmMNi9rR31mmS1vHFEATytv58pILrKBip5t29r2gaPQY9G61gcdYtCxFieNouA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh8G9sPY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85184606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85184606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh8G9sPY
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso912468e87.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:40:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378016; cv=none;
        d=google.com; s=arc-20260327;
        b=VFlyGPVShSpbkzCh6kmJ30PoUMQK1yT3wtab+9aIoQYYtLjObop5N1ArW9PU/cX9Gw
         FzijHR5MoaiPMqtgikNUgcX4Za4pP+/yUGAQsVhvGLWgssrF+Dt6AxkMGErQ6rxHBsGJ
         L22C+fXF2lLjqhMZGMI2selYcZ2tm3RIQX30J+NBoxMNmxO3wWQIz6GK8x6PDw/WcleB
         m98M9MMqYl407mSHDF2xHqmszP0sZSsXbQ2CKOpibJJX6LGH+7nW8dsf/HAWnXrGeSGE
         0asUzqCDdzi8DfVGbMUNkl56FaHROIOVC9N13kAtH4xYVUwnuWHB1Yfa4FnIUrn6qpuI
         Whhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=KusfnrQRQPJnpQuH92ofZOO4NSSJrUa3vxcXX0z5ZAEN3FYGi1qKBVwb+wFY7ITrXc
         C108LkokbZ3US9GrmO58DM7Zn0mKDJ6zIXuAiCpRCdZ6SUkpEATbkXJL5CCT5gMgWORa
         cx5w+rW3WujkKVZIfHGj6+luOmzjY4iNRaA0WdkiuwCg9g6kXOb0XNz4pTiBVcTkHsvK
         gy1nH5hnwWG1h3Hg2EKq4ZMbZ69aniwdEZelwhlatJKqfJbZUM7I4Aok51IEtVRg/wP2
         NcIuLRWiCIuZwBCdqeeiUEoMdKby5UDEeGJX+uxxd/kuVP5FbxNWvX7nlhWrme5QE1Um
         gMQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378016; x=1797982816; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        b=lh8G9sPY6SAdqy736pjI8kKKRYZN5YlNNe/SJlLfVHlPOAXI29oPSeatMPCI5qCr2B
         vDPab4ElRe5iS4/ppoK/+2r9ByyJ62A2TUGoZiVFajcBzgDIh+nBLQL6k715LlKK7BWy
         L2vJOxkHxmEKGTdNovbKJrQpk1zPFyWPz9+BL6Myq0/BDQ/lIJ/aReY0XKv1oQ34lNF3
         dWjE/Qb2T3qv6BOdePBf+hLEglHzq/K08qQukV5ZGuFnjFQOmluvzue/qgGZG1AnOu2R
         BM4HODR90rueHL3KU4diGur4pw3RtnWpSe59opv2LzEcY/KXK0+oRnhzB6FR17IPUHZU
         nOHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378016; x=1797982816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        b=gWXgol4rtkllkMWXDXrijybO5yzrmRl6YDU1zHVuKi4Fx/ivSmUgxJ8jX+2r/dc5S+
         NoHRbj8TJnp20v6cVKUfb5dwYT1xeLPYGHKDXuHF6i3kc3dwL0XHxkL0qm1u6x/oK5qx
         5SGXeK7/M9CGtaSko8R4cBh6rekpFjkLt/PfiBRaTKivmelEruuYUosEKzldYU9ojodj
         Im7oOraYH+7UhpL7OWmCiv/iUcVO979HKLAbRboJjTskJSMCO/LiAOHrMaWUpDGdum4e
         c+rkJZEBxtcbsxjowIlg7sqj+KSOwt7l008d4nReIt2utrpP2DSfTiQlBzEVpZxNdnba
         arvA==
X-Gm-Message-State: AB4q+uEnm1EOY3LjlAkOUW5Asu505bl0EB5x7Yrm2Rf2r9OdWEETkRzy
	2VBYnpywXQ+WqrGKlraWu7CU1dFXlgIMVeqnluajkZ7kG5cN0kgKdn2iPO/kBXYMebjBVTckDpY
	zn718W4/0nAxRWRfQ+TilL4gYLAJJS04mIphMZmg=
X-Gm-Gg: AZFdTZeJsmxp4Wh9F11MIap/df3NkeR89rjQf5MrmQgfqjvVSEUs1GRLzGvJgrqSPHv
	Nzi2OH7MOLt8Z+sZJNVd0QSUkLepzDdtV8cobTryOJ51k/19rpCARQdivBiFwgsLLND11b5aGbz
	q/xCUKWWotKEr0LmKXQG6v7hyDRNIEk83g2rawydzSFbJpJZQKJjXWTsjUZpkxJsHJ1C59ecqeB
	LEF9NGLo2YQKncLQtVFIltxn57xCUP+43u3MqT35yuUm8WV9IudmQhIpl5AzFyJBKUFcjS3ZZqF
	wgy+3v3bNtS60qYJDgFwxE8xB7bkSYhIzSJqgKmyyH/wBzOEyV0MMyc5Hg0nED+LWgVI3kKUocJ
	+f6p2CkXTBJVycOUMWFNmKH1LueSui8mpWkrNRXdAsIAzawiosm8Qw1t2cB7N4FcPpnG/2HoIan
	8oncIJ3/u6LlIueYSbsj6zqxl79+XHlxb/jvdCQUt+Ba9RcIxHK5o2s5NCtrXd
X-Received: by 2002:a05:6512:234f:b0:5c3:3e23:35ef with SMTP id
 2adb3069b0e04-5c54dd22894mr88270e87.19.1797378016053; Tue, 15 Dec 2026
 15:40:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-2-christophm30@gmail.com> <sashiko-outbox-271591@kernel.org>
In-Reply-To: <sashiko-outbox-271591@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:40:02 +0100
X-Gm-Features: Aa3M54rHBe1rbNrcv7oQOEYWT-meFAgKwPZeax4O98xqBm_8F7vZaDWQpTrblCY
Message-ID: <CAHB2gtSmZgKwMX8RG82se1FrxKYd2K4me3qvha2rXVrZpGAnUA@mail.gmail.com>
Subject: Re: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge thresholds
 on MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:31=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] platform/x86: huawei-wmi: unlocked WMI pair in
>   huawei_wmi_battery_set()
> --
>
> commit 11c8d95b5d99cd007bfa9808f8c4e684f62fa156
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
>
> This commit adds a battery_off_stale quirk for the Huawei MateBook 16s
> (CREF-XX) so that disabling battery protection first writes 0-99 before
> sending 0-100, and reports 0-99 or 0-0 back to user space as 0-100.
>
> > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/h=
uawei-wmi.c
> > index 96ee9a97c9b8f..8cf99cc4dfb4e 100644
> > --- a/drivers/platform/x86/huawei-wmi.c
> > +++ b/drivers/platform/x86/huawei-wmi.c
>
> [ ... ]
>
> > @@ -370,6 +391,21 @@ static int huawei_wmi_battery_set(int start, int e=
nd)
> >               msleep(1000);
> >       }
> >
> > +     /*
> > +      * Other models silently ignore 0-0, but store 0-99. So set 0-99 =
before
> > +      * turning battery protection off; huawei_wmi_battery_get() repor=
ts it
> > +      * as 0-100. This means that 0-99 can't be used as a limit, so it=
 turns
> > +      * battery protection off, too.
> > +      */
> > +     if (quirks && quirks->battery_off_stale && start =3D=3D 0 && end =
>=3D 99) {
> > +             arg.args[3] =3D 99;
> > +             err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> > +             if (err)
> > +                     return err;
> > +
> > +             arg.args[3] =3D 100;
> > +     }
> > +
> >       err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> >
> >       return err;
>
> [Severity: Medium]
> Can a concurrent threshold write interleave between these two
> huawei_wmi_cmd() calls and leave stale thresholds stored in firmware?

Yes, this can happen, and I have measured it on the machine. With
"60 80" and "0 100" written to charge_control_thresholds at the same
time, 200 times, the commands reached the EC in the order
  0-99, 60-80, 0-100
in 2 cases. The result is as described: battery protection is off, but
60-80 is read back. In the other 198 cases the result was correct.

So with two writers at the same time, the state that this patch fixes
can still occur. A single writer is not affected, and the next write of
"0 100" corrects it.

The existing battery_reset quirk has the same pattern, with a larger
window: it sends 0-0, sleeps for a second and then sends 0-100, without
a lock. The store functions for the start and end thresholds also read
the other value before they write, unlocked. That is why I did not add
a lock for the new quirk alone.

I can add a mutex around huawei_wmi_battery_set() in v2, which would
cover both quirks. I'll wait for feedback from the maintainers on that.

Thanks,
Christoph


>
> huawei_wmi_call() only holds huawei->wmi_lock around a single
> wmi_evaluate_method() call, and the sysfs store handlers do not serialize
> calls to huawei_wmi_battery_set().
>
> CPU0                                 CPU1
> huawei_wmi_battery_set(0, 100)
>   huawei_wmi_cmd(0, 99)
>                                      huawei_wmi_battery_set(40, 80)
>                                        huawei_wmi_cmd(40, 80)
>   huawei_wmi_cmd(0, 100)  <-- disables protection, 40-80 stays stale
>
> CPU1 stores 40-80 after CPU0 writes 0-99, and CPU0's trailing 0-100 then
> turns battery protection off without overwriting 40-80.  Subsequent
> BATTERY_THRESH_GET calls report stale 40-80 thresholds even though
> protection is off.
>
> Serializing battery threshold operations with a mutex would keep the
> two-step update atomic.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.24=
20890-1-christophm30@gmail.com?part=3D1
