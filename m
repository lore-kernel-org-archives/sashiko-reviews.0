Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941066;
	b=p0S1oVcm9liY+tiT8nguG8xntejoIlOZ6otWZwZdtFhqfT4JwFbw9SZTvhrYkCiULPmI
	 8kz/LoFUydB1hPPpKcra65hr9GsVgDTqBPukIKi4h5j3+ZTKUioWf+0tilp1O/ENhUB3P
	 Kgstx1tJfmLOIogC0dKrhtBsHkVp3xw03T/k+ib+e/GYZt98tI7IFWv/6/dds7Hj2rVlu
	 KQY5gr+q040xe8YDV5VboMwAiQwkQfUnK84NACteMTzt8BKvUJUrDnFG9ZQj1pvxrU99u
	 ++nN38CT7WfVbAXrXm5leU5h/FQzOQHbhXMXY10HgNitdriGpq9+5l6dyiSUz7G9isQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
	b=fkMPeGld7Gw0fRh3dg5a1/9dIFaiyqi6w8CtLjdMX4jstH0ip+0xA4Nt4h3oJL/6GIDX
	 AhOw2TAXi73hW4QGWKA2quaBp5SPp8paPXbsYEoZsUyiOT0Pvf5riCnTrqKRu0y6nA+Q2
	 hWwqTzfj2Rr/J3tzmVBdJiuFfAPaqu7X5Tz7I9CEcKyqSUXU3ifXojqEZp1vTdutTXKwr
	 I7+M/CMtNFkEAUhGsvqJ0aHS4AMxP5V5U3kvAFQrFzIYx8QXWOrstIGe3wOQVML1yhU6X
	 6Y1FUd8KDQ7Oxya3z7xfqHoYokRxdAcBcjJgqgrlo1gaZ+Q9aYuMxcOHwrISoiE+gIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPKpuxXM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F74E606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F74E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPKpuxXM
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-980c4258105so292055241.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 04:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941065; cv=none;
        d=google.com; s=arc-20260327;
        b=qO0QzJLVQDTvXgxNWa8X5G7k75D4JkcXOeL4E7WnKYC+8wcEkBPYsHLWTfj7qVdbGV
         rxylQkQl/8FV3+0RNb/+1XFcIEXgp0x9qIMeunUWas8yld8nkRys1zajVVcL0cI9EJAL
         nC8VkHgQJMayvYLD3moX0ID7iksszxWihleM8hfaNt6k1yajt3JjG7R2FrUvFPsVfcqM
         hLGvlG1dYuilpJCZeVFOhc/W6dW/OlZ2BLtSqp/2Sl+dKAQrFpUM6n9HBIUvrnv7OsDR
         u2T5tsApMa6MI6iySO5XtNFVGBcntpejMBoLqrMhmrKQzTzB0pohHh+eDW6AD3+Yw+Zy
         LTYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=ppofrdoT9Uwkk1YFXtGXqxdjBy940KGTZ1ioxfDcdRDQZQ64c+amHKMpAWqRJnmjFv
         5ZIF3yELUldRmzmcqE9x2NsuV8Q/UTnItOVzBsl+K62jbb+s3IhL5lNhI1KKVcjqzwtq
         Gnt23/pAcZNl8zLFVtMKf560eb05usBsPzDLrdIO9s5JCwA506zD1FsDxDUo/b689BEA
         BZJPdhOSdivyEiacYava0B9cLrceIw0EMbl4zQbm1KcSAriZAS6TXQEvUaMe1K1LfFh6
         wb779WdZAebGyHjiaFEXyLcBXKwHgzWTQhkHzl2HKzjQDV9t1vKr5hWmOcMNG9LDTHTV
         9Zqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941065; x=1798545865; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        b=oPKpuxXMBIv9VRx9sTvFXkrdJ5MNB2ocKUZc0hff0jMHd6SoaSbb0T6Prep4oNzmfj
         62D+PpIU5+KMBctjTvok0g6S04uZ6ivWa+HJ7A7m5oEin9kmMkjhUJdd2ANqKKDRrq4B
         rBAdDNSCVEyvjZoD3LXujQoBBmEnuwD+sBjoW5NFiAgjmYRwAAiGCDsjmPVxluoFHuYX
         Qs/S1DndJ6ktjGripi1nk9qdVZJVdM4ObbhVuMDZcpNw6mLx8dUslu5OcaYyOX+W6s5h
         K+HDcsMZXJoSz2mjzTxgS3j/nmumq//I7lj0JsEUPiyJpd/OfGIl6RdQBmQ5TmHln9Vy
         X4cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941065; x=1798545865;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        b=yE0KhKxiJ1psORFyJ6YvrSeiym0sriGINmXYaD2qmPnPyKVKoPwo+IQpxkr//3dfR3
         JeaOxOXcqeRYc6LbZoOHg3RKR+EEehw0kadWPuKafLliH1dTNRFrQXgmKNXoewpgu3s+
         Iq/uZPmGPnq4yr7mzTFxPrY4DY08/5WhvxccvsvH+8mO//v829DHhBjVcbcAHdxRT5Yb
         MNPaZICJpXYx56XKdTrPDtsojfFKg2hblmxi6humAdYrpQlaruqnlMvAZSk181o2d8tB
         GnGwrK8kd/pNrdexbqhtSSNEgxktNMpTMWmQyMj68RAkoStyPYnBNg9ams5XoRZhP8Sq
         kO9Q==
X-Gm-Message-State: AB4q+uHupl4KBVqNdz3QbDOOUCVX0J8hHJn9EDMhRUtwVKWO9ZrI+4iU
	vsHtC/Pf3Evei0tR778bZOiRtSyzBM+lmKmiC4GJdhKco5B4zmHz0TC7CDRwM0wTyFj2B2OagRD
	jxuuc/ee/Bc5GpEKymG/ZsqyL6W0J9PLaBI8YNDJJmg==
X-Gm-Gg: AZFdTZfJOR16Fo6cYE55IqRIGN8b4rqw7ifr2GyQ4WCqHypEmTV1ZUrp1Ek6CFbrRN+
	R4Xcrze1OkaWYAQgqH4/gOwXL1b5ap4lr6iFqm0sHlm2Jan5Xy1tXncddd02JYRxWI3SoXOvJZL
	Lr/hdvj66UUAGL+5meTRxsP3L74XQfV/i6SN/Kwq+v1PP35RqVkW4N0YVOGtGZJFeshPyRVvQTh
	AJX7ko/AekRQPELlk0VUlVV3xTZ1HwPAF18JVdUsFUrbqtUUQAN4FbsI64oTJA1yDlGHKhvfGir
	5iPiHvTg0Ioclv0K16az3UnJUTjWw8w9mFb618QaRB+x7VLCBI90jK7PivLr3/IPpwiyG6alKmc
	wpV8Pvi+1CLqdqlwEWxhP9lYeVdT1F99JC2aLAMmNk7yzT1DkjRKJB69U43B/Apr8BQlsYu1lIk
	rLqNFqVfYuovqPVowIMW+kwLb6ow==
X-Received: by 2002:a05:6122:ec5:b0:5f0:4b0b:d836 with SMTP id
 71dfb90a1353d-5f1f4b3559fmr453947e0c.3.1797941065103; Tue, 22 Dec 2026
 04:04:25 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
 <20261222-overo-fixes-v2-2-8543c7e5609c@gmail.com> <sashiko-outbox-284232@kernel.org>
In-Reply-To: <sashiko-outbox-284232@kernel.org>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Tue, 22 Dec 2026 05:04:13 -0700
X-Gm-Features: Aa3M54pCzWQCZ4-vk9R-evGICAXABs_nsFFN4di0SMzCr2AALm3Nr2Es0qHqqek
Message-ID: <CAKs2nDfasBc+KLtfY_PrtovjN_0DAHO5+=AvVtiV1yF4SPTMxA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ARM: dts: ti: omap: overo: add the CPU supply for
 voltage scaling
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ARM: dts: omap: missing Fixes trailer for Overo CPU voltage
>   scaling fix
> --
>
> commit dc9934082a5b6db8bfb26cd35cc7cdfbff5dcdfa
> Author: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
>
> > ARM: dts: ti: omap: overo: add the CPU supply for voltage scaling
> >
> > The Overo device tree gives cpu@0 no cpu0-supply, so cpufreq switches
> > the MPU between the operating points of omap34xx.dtsi (125 to 600 MHz)
> > without changing VDD1, which stays at the 1.2 V the TWL4030 starts
> > with. That is the 500 MHz operating point: 550 and 600 MHz need 1.27 V
> > and 1.35 V, so under load the CPU runs below its rated voltage.
> >
> > Link the CPU to the TWL4030 VDD1 regulator, as other OMAP3 boards with
> > a TWL4030 do (omap3-beagle, for example), so the voltages of the
> > operating points are applied.
> >
> > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > Linux 6.18.67. VDD1_VSEL (TWL4030 0x4b, register 0xb9) read 0x30
> > (1.2 V) at 600 MHz before this change; after it, it reads 0x3c
> > (1.35 V) at 600 MHz and 0x36 (1.275 V) at 550 MHz, and the regulator
> > summary lists cpu0 as a consumer of VDD1.
> >
> > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
>
> [Severity: Low]
> This fixes CPU undervolting on Overo introduced when omap3-overo.dtsi
> switched to omap34xx.dtsi without a cpu0-supply, and adding a Fixes tag
> would let stable trees track and backport it.  Should this include:
>
>   Fixes: 1e633d713b64 ("ARM: dts: OMAP34xx/35xx: Add CPU OPP table")
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-overo-fi=
xes-v2-0-8543c7e5609c@gmail.com?part=3D2
>
Good point. 1e633d713b64 is where the Overo started including
omap34xx.dtsi with the 550 and 600 MHz operating points, without a
cpu0-supply, so:

Fixes: 1e633d713b64 ("ARM: dts: OMAP34xx/35xx: Add CPU OPP table")

Andrey
