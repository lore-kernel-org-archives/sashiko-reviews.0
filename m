Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286690;
	b=GlJPZQ3C2zhLFlI4ZDNkPNmv54Ov+BIjsJxxzZ3INBX64SKuoKyLU3XkmrfC1Zki/CXo
	 2EgR968pVJ2HvXQHRnZDqehic2JZYZDufMmQBKQ44PPI8MIVnUIUc/9p80TR1GLMCIN8T
	 m9/OPNIfDsm4wOSqvuHH7d9xweyiXW+F1h+dk+LQ9dl5wmZRhshyejy4bosLDxh2WWuTd
	 X0UYh3UIEK6Ny8BL+t1eNaH3rNu0El6EaWE6r4nM85BzWC8GZBApUSkgGUPrjuhnkKuSp
	 d+fExAmhG+XT+91+44OdI3+XTOi3DYrn5OJO6jfZLQ1Mg/wmmu7t4z2Y/Rq7zbhEsqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
	b=0Hq+MhHvGl626sVMxpZM0rLwmCl10cm1G2jDpkbCexk9nco/y2Phg70T1chgbkiXPbfO
	 Q4pnqJw07FLgWnAAr8MFq0862s0M3wtTtVdNFjOSxEeEFiWKLaQ5oepydvGk9HQLFchOd
	 HWU+OL2FZGYXFhFgmIHGcj2+fAVg7QWC4SgS6nVIciqciVSyFRyCLXm2S1RK+a7hgN17T
	 nwZaQQsqsu9hk/6L37zGAiS1p9BkhpglQfeIuARkoactm8LcwJJOTqO9HRreKPz7ZECOu
	 1QZg2ezsSP8v0X50p1QH14aIKRYTaJ3lHtjTnMC99eub8zETdc2PZPPcv9oC0UyoTXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lVxbCb/0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AC9606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 08:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AC9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVxbCb/0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so2327560eec.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 00:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286689; cv=none;
        d=google.com; s=arc-20260327;
        b=IPaN0AtdzoiGSBQEFrk3PHCKjqzlDugTHreCkq7kR+iw4DMDDDxojz2k7RjKDi646a
         MFpS9ivZXl+mwHdJTuuqGIpW7QzjcgqeCF0C8Fn8r7juuBA9YCcFlyG9dXzpkPZJMDZA
         b9mK4mIXyyR4fIUWjPUnYLMcRqHGYSDfgNEMugEgcLLgP8GDBmunemBQgEuMVWsSJv+J
         dj9iaMr+8LhQHlbzTdnQ96yEu+73bLwDq2wN3Wq4ZPVNPbY0orB7dKCcykNHVpS481g0
         Roj4uvDSFq3Xni8taxuyTohhm4rXS5oDb6TdGk6ba42qA02jbaOhdQGhtNcDFS+kV47Q
         YaHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        fh=EtSRKTdzBJlCJWD/dsrLRrD1Ar7bBWD8vS87NoUxsRc=;
        b=q+o2utEKDk9BbpKWzecKrcTwnARn7+rM4Or6CX60DxuakfFnaakyQqEXrF04zsGPeI
         kHhSNOTL59IzmOV+hDDLo1dfhZlM6X9eBFfptmoGGcnEbwLH6T9E13pjABHPbrYfVHS2
         Xc5PCejWjJUnkraFIt2gNKGkt1H7qImVZalClBQ1hZfTk/THQhQuLh07go3/tnIewoMP
         0z/cqmATi/sH2gluGyUkTHVQ0guZgrSARj+ASD1dJgVytNDWiuFx0DMX1uXRNywe70BW
         eHPpV7M+5euEJG6E44B6UDjPf4febygyx8MSu1cKLtWaW3dD+BGGqkG2DG/bQK9eZ8dO
         DepA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286689; x=1796891489; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=lVxbCb/089g0yFYW3PjxEJygq6HTXsWvw9uA4i40sFM7deXLyrLlPR9QbSBDtuFsaN
         +IqJQrmvsaoAA80XxfcuKJi7ArrNf5oJPe/wmoQo92pntTjO8kcviP1nMHkJyO1Q6Y5r
         l4ftWE5x08CcBNu07c46v9MHaEidZjk8nZd+osx415qoWu958/ISHTf9vzqBkTU0kVtJ
         V8QFGPNOu6csgFmhIoyq8VLypUEPXHkFIT6lcjsH5yYi9avjcwufQkpTgUkifJ7RBwa+
         MrNcQ+hcXBfyzFEgZdkpmIt+EHeTOwLXP/tHYoKcmXMSkvZQiDFEd2Fzhq7unY12ZmTE
         3SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286689; x=1796891489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=iwin54dab7VniO5i8iFyPhincy22i3JYtD2fCOStzTBag2Re4/qUkAQPG0WVNeADdh
         KJTxSz5Wwd37g5qGWN5mAGUXhmz/Wr46F8waXUzPGLO79JVSI+NgeM7k5X0axZ8XaOPP
         hd885d05uWLhgU7SH2jVH09gJY2vsHB2WksaZtOXfRS0KiMdcMmmYebygDI5JOc4wARW
         RzkBEerKGQqihOQ9VZVdICkALVM+d+WfQWUVtyXQO8APL5mj6Bpdi+0+1o0jAeaA0l1Q
         7ljmFVdyHzMk9MpF9FEpvg2nILWJTghTaOe1s8jP2Qu5S0/HVHcdVXYN2VcgXftEtybR
         qi1g==
X-Gm-Message-State: APuU4Z89e9uhxXetzS43qvZya7rl1Ut+JS3qwAFvkpNugop3pQvD14nK
	YADZd67iwTdQbV1+ENa+sj7sCkSRBHHD7pqZKL0ScNput9rksZlvOqEububzZnUja1bV9Fyt3nI
	mifY2dmeFxri7oScvwbBk54jZ1MX33qAzg7OZ
X-Gm-Gg: AZFdTZdbT8cQ5Je9DhH11bKSay0DuKBPkANoyhbVrQrkIoQ7Tl4XqNdUDEZL6M/il4d
	ljIRqENbmmNH33WviZjxg+OmVIhoK4YLBj/q4Lur7byYwwdLLsb1Fl/ritaNVBzZwxGX6sFpRCX
	ejb/9Byv6B2R4+Zmm3UyadK0wrbyb/GjQU4tkEvxlzs6QQGFTXWZAg+s0wKU1jRR3uekxg+iQjq
	kHhuYzPEzm+BbB310Qi5OzpsQ6jzYkviG7t5aET7xf71LAkwOb89/+lFxmORmvLpogE1UglD6jc
	yTYDdjxMR+Lxr51vbaX1KMoKD472FnFFuQK5sdEvr9UKqnrbWv74ihuaKEFqtoOoWeyZ2s+DiJu
	c3NTtzzpyqmnu/mfr0B4TSNt3LBbOLVLar0LIDkcDZyO9CcE7RdcngktOEUivD0wENxrfQ43hmf
	xOT0LUwQAN5UusB2VKKvFbK0+3xECTow==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id
 5a478bee46e88-386b4a1daa3mr32888656eec.1.1796286688623; Thu, 03 Dec 2026
 00:31:28 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-5-clamor95@gmail.com>
 <sashiko-outbox-229503@kernel.org> <20261202164246.GN43081@kernel.org>
 <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com> <20261202201427.GG98551@kernel.org>
In-Reply-To: <20261202201427.GG98551@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Thu, 3 Dec 2026 10:31:16 +0200
X-Gm-Features: Aa3M54pyjCnjgqTtHQXCWYUQYw2AJrOnNZ75URj9tC5AVEVRTW1snRlu-vzl2m8
Message-ID: <CAPVz0n3wKOYJXT08LxTtr-8+hXEzwZJss_NPUie5m279+95_Rg@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 22:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, 02 Dec 2026, Svyatoslav Ryhel wrote:
>
> > =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 1=
8:42 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
> > >
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue to consider:
> > > > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> > > >   maxim,system-power-controller check
> > > > --
> > > >
> > > > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > > > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> > > >
> > > > mfd: max8907: Convert to use device managed poweroff handler
> > > >
> > > > This commit replaces devm_register_sys_off_handler() with
> > > > devm_register_power_off_handler() and switches the DT check from
> > > > maxim,system-power-controller to of_device_is_system_power_controll=
er().
> > > >
> > > > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > > > --- a/drivers/mfd/max8907.c
> > > > > +++ b/drivers/mfd/max8907.c
> > > > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_clien=
t *i2c)
> > > > >     struct device *dev =3D &i2c->dev;
> > > > >     struct max8907 *max8907;
> > > > >     int ret;
> > > > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > > > -                                   "maxim,system-power-controlle=
r");
> > > > >
> > > > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > > > >     if (!max8907)
> > > > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_cli=
ent *i2c)
> > > > >     if (ret)
> > > > >             return dev_err_probe(dev, ret, "Failed to add MFD dev=
ices\n");
> > > > >
> > > > > -   if (pm_off) {
> > > > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MO=
DE_POWER_OFF,
> > > > > -                                               SYS_OFF_PRIO_DEFA=
ULT,
> > > > > -                                               max8907_power_off=
, max8907);
> > > > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > > > +           ret =3D devm_register_power_off_handler(dev, max8907_=
power_off, max8907);
> > > > >             if (ret)
> > > > > -                   return dev_err_probe(dev, ret, "failed to reg=
ister sys-off handler\n");
> > > > > +                   return dev_err_probe(dev, ret, "failed to reg=
ister power-off handler\n");
> > > > >     }
> > > > >
> > > > >     return 0;
> > > >
> > > > [Severity: Medium]
> > > > Should max8907_i2c_probe() continue checking the legacy
> > > > maxim,system-power-controller property as a fallback alongside
> > > > of_device_is_system_power_controller()?
> > > >
> > > > of_device_is_system_power_controller() only checks the standard
> > > > system-power-controller property.  In commit "regulator: dt-binding=
s:
> > > > maxim,max8907: Convert to DT schema" earlier in this series,
> > > > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keep=
s
> > > > maxim,system-power-controller as a deprecated property rather than
> > > > removing it, and commit "mfd: max8907: Remove platform_data based p=
robing"
> > > > notes that external DTBs may exist.  On a board booting with an exi=
sting
> > > > DTB that uses maxim,system-power-controller, max8907_i2c_probe() wi=
ll now
> > > > skip registering the power-off handler, leaving the system unable t=
o power
> > > > off via the PMIC.
> > >
> > > Do I assume that your silence means that you do not agree?
> > >
> > > I usually like submitters to at least acknowledge the warning.
> > >
> >
> > Literally in the commit message:
> >
> > "There are no in-kernel users of maxim,system-power-controller property=
 and
> > all new users will use generic system-power-controller so check for the
> > legacy property can be removed."
>
> Interesting that Sashiko didn't pick that up.
>

"Based on manual sampling of Linux kernel reviews, the false-positive
rate is under 20% (mostly gray-area concerns). As with any LLM-based
tool, Sashiko's output is probabilistic and may vary across runs on
the same input."

Even being quite useful, everyone using Sashiko still should take its
reviews with a grain of dubiety.

> --
> Lee Jones
