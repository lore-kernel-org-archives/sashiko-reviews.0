Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355829;
	b=gReCSO94yNBdoKVEjJHsHrFBfmUyXnLgcfCLZyi66RhmBy18GtuxtfrI6FiU8uploukO
	 m8Aey75decyFeg1kxADF3J0S++e9qAwztWM2Efti+vPug8VtnC75K2d24E6bKYA2i6LPJ
	 /uGVEfp3BqSpt25JhaHkdJ6ETo+u4+C0+/iGKJLZasQIJx6YujovBa8PyXmKNc5p1Ef1F
	 +0Nz6AdMoCy/PJWTVxAGOGGm03mDWodk2Oj299p96hkDZsGddLbSJrUlHy2APplzOGFhI
	 4azQaO76yti4REUoX3r7Gmd7Kxnlw+dnGnsaHLTLTPPy+zNhml1KSMbTComRvtTxtXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
	b=xVjltlS1RBySXsNTQCM8TmMzZSs/80JME09rJK21ZpA1EnjOddXETZM5NxXNMXL42u8m
	 xJUnO57BHiPoCHL1m4FURbWEcfvefQrO3q4RbmswfPOpusihAufT3vronhDgaufSMPv15
	 UP0hVmsvoXq8F/CSn/eh+VBn7CABDvXhoW+jTRgSpH3dZ5xxj4tEyiCzzELhgKbWcWiAo
	 Uqht5YROiTc7vz4vWSWejgcyOPnn96vD+SbMt97mN2OFxVXziw9H86HHLDUmiV5iXUHkb
	 nLj9bRCQ6lAgCUIZFrhYpMmv9ftrcjDOP5hA49g7hdCSyogzeUXLw6bGsY9vjkKjqMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8jevwUE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858FC606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 03:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8jevwUE
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so577621a12.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 19:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355828; cv=none;
        d=google.com; s=arc-20260327;
        b=sNt1AhEnkU0fOX9rrinMMUxexyeTmOy4UN4L/n+yc6l9sMnq5zQLNpH/n6mE+opu4U
         EPzUn6RX+rdrBhZrwCM+83IuEsz5f7vUxlMll2tnvMWNiqskBL9zd/wiwvOVBNZpAljS
         JvHdNLKhqKrUGXIhxHSf0ygrCcSP0/Yd/wu2zwh7IM9CaT0T05kkmbpJXeSWpOPFflZZ
         53sWnEsAoqLWjTwH8xAH1U4XVrdz1qMR3Us0iCXOws6xwXxnp5JEEzWverneiO7te5hu
         Eq/SS+ufisujx3uY2dxmbiAb5mAZ/3gFFeJR9l7IjiwqutD6Ei8MUi6iarrk+oHMzGvN
         Y7/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=Jrh4X5+5aNVM86Tajai0xIa/YhhjbAU8B9M7Dt240U6fEwDMc7Anlo87jnb1V6nRjs
         sAFRJDlVcC0JJVi/qFSryLbqRsLzMamyUGzTcLFUiuem7f4QzbJKdvcNhbxGBt8XTH0l
         +EnHMWMOuR3TWc7K0qzsdbZ1OodHr2T5FcPhkMWWcExhar98+IJ/cwsZTOayPdJSJfrl
         6cIz+vFLvXPdKaM0gd4xha/WahHhwfQtZD0QiSc6e3iHJGsPMiCc08wTf/WbubjiPBi9
         V8JhYnNuEq7fQZcW7sAZxWhW6tki9gqiiVxqebjoTFALCFCrdk7YDpY5+4CbtAJncffo
         op9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355828; x=1796960628; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=q8jevwUEivYYWfN/mvYAsJtEduaQ4OYL+jMs7CEEebtQ8W+5Xumc1gqLE3KOKGirlY
         IkFbsIpg3Uk4xvJum9BPapClgw+DlnJ/49kYD8gNFW/E2DRBZhfHiH6mgjexdU7U2xYr
         osxz36lyq0E2QuZhKl193lxxufke2kHQcivAuPPjLJOJiLxyp2MPLTIlhxXY8QhO3StB
         a3W+RyYjrn6Fgxe4Rpanw4rNnL63pU4yOaxp6/u30KKXLXxXy/YgZA/HqyeF2EyaEMuS
         2a8zdMRkaG0BfA/I+KHuDNF8sqhBgNej1L8KKglHuTbKdbzyS43CEsbUI8qIFO2yn9g7
         pJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355828; x=1796960628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=2M0RbQsB7iychTYG5ASDs3fGM3vq6z//3y4EdPVW96EZUE1WL01e8UCtcgMyXYuQqz
         eQ9PFsC3Hlzwiu2beNINVsLCK4OiXWJ6zxE2hzXxLVK6WpcfRsbYuI6jY2wgjfHLGn+W
         nrHldnmDwqDpOD8KQBEi/b4c0vBMjIyLm093SJUjXFWfjrv8nA5AGKV8NICh1y9Zb94D
         oSgStetPuJSBOk4K8z1fzkX/N8cZgXIo1PAv0zhHfE3GEfzyO1RuChhKGsi/9G1DEzT0
         ljxa2zLRIXiSmv04Vqkj8O4VHbGt3ZndIujlTHCIdxmmYWkiFdyYqWOplhs2oV3+avn/
         7dOg==
X-Gm-Message-State: APuU4Z8P4mP0H6FEbmSrp+UOvRTSr/R5c4kvV8PKz2LxSsHcfOFj3dIy
	qK466KK648kxPY2xeqOAeWY+p9ZO6KDOMsAEIDqlsE2qKWR4T9plv/7bc+e/4I63kqrQ98n+NuC
	S5Kkn9BcTBvWtvq6LbVTksytDSuNJADLBAehpVfs=
X-Gm-Gg: AZFdTZdhb60bxPiethir4E5rsKEjdsQyedJjf4TmEY7rgBqHD6bBiSACEBqFOMOW2Gu
	JoxdgdckLcUSEK7XSjnK3zj3Yhcg5Y55k5gfgUplckyMcuuLVqnzbIi/2ioe9qJ0Rp+xP2p+RZO
	S3Yy09dJarjco25ertIsGmlfc5fTqkSmiKiQnlWabAMPVhoDT2Kj6n79wp3pxXD2pU0KOdkwu2L
	QruPSKPX5m/DKEokvjCrQJk5aVSEmmlUGNRBdk2BUjBFQTV5icu92LQqowgJLzrdQa7yrj4hvaj
	4LNJSgZdFERbd7DgZn8sztamWO33HRFSw89Mk5StPDWbZ93vWxD88QHKfryMBazXZW8J3hXvRc5
	Y0CAkK4cg1arUraoQ39np90OBYRnQcHVFJeU=
X-Received: by 2002:a05:6402:1cc9:b0:6b8:823:9b4f with SMTP id
 4fb4d7f45d1cf-6bcc2258628mr416391a12.38.1796355827839; Thu, 03 Dec 2026
 19:43:47 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-kbug-l986-v1-1-00584b0bc42a@gmail.com>
 <sashiko-outbox-249015@kernel.org> <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
In-Reply-To: <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Fri, 4 Dec 2026 10:43:36 +0700
X-Gm-Features: Aa3M54qMph_F5dGdqRCwKwzb1rAZjSrDAbGfF7yJnr4NU6N0rUMLqVfg2f7KAVg
Message-ID: <CABjBT5XRusiYPLOPy28KVhBWdv_Y-km_dJZZ=9tPze5rGWmaYw@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: configfs: Bound the output of target_dev_lba_map_show()
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> limit on kernels where PAGE_SIZE > 4096?

Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
fill_read_buffer() and the read returns -EIO, the same as without the
patch.

v2 limits the output to 4096 bytes:
https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.com/

Anh


V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:40 Anh Nguyen=
 Hoang
<anhnh.4work@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> > Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> > limit on kernels where PAGE_SIZE > 4096?
>
> Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
> fill_read_buffer() and the read returns -EIO, the same as without the
> patch.
>
> v2 limits the output to 4096 bytes:
> https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.co=
m/
>
> Anh
>
> V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:02 <sashiko=
-bot@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] scsi: target: target_dev_lba_map_show() exceeds 4KB configfs
>>   limit
>> --
>>
>> commit 3c3acef60382791667727ab0d330848e93b99d18
>> Author: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>>
>> scsi: target: configfs: Bound the output of target_dev_lba_map_show()
>>
>> This commit replaces sprintf() with scnprintf() bounded by PAGE_SIZE - b=
l
>> in target_dev_lba_map_show() so formatting the LBA map cannot write past
>> the configfs page buffer.
>>
>> > diff --git a/drivers/target/target_core_configfs.c b/drivers/target/ta=
rget_core_configfs.c
>> > index 2b19a956007b7..bb35d2dc48add 100644
>> > --- a/drivers/target/target_core_configfs.c
>> > +++ b/drivers/target/target_core_configfs.c
>> > @@ -2601,12 +2601,12 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >
>> >       spin_lock(&dev->t10_alua.lba_map_lock);
>> >       if (!list_empty(&dev->t10_alua.lba_map_list))
>> > -         bl +=3D sprintf(b + bl, "%u %u\n",
>> > -                       dev->t10_alua.lba_map_segment_size,
>> > -                       dev->t10_alua.lba_map_segment_multiplier);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%u %u\n",
>> > +                             dev->t10_alua.lba_map_segment_size,
>> > +                             dev->t10_alua.lba_map_segment_multiplier=
);
>> >       list_for_each_entry(map, &dev->t10_alua.lba_map_list, lba_map_li=
st) {
>> > -             bl +=3D sprintf(b + bl, "%llu %llu",
>> > -                           map->lba_map_first_lba, map->lba_map_last_=
lba);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%llu %llu",
>> > +                             map->lba_map_first_lba, map->lba_map_las=
t_lba);
>> >               list_for_each_entry(mem, &map->lba_map_mem_list,
>> >                                   lba_map_mem_list) {
>> >                       switch (mem->lba_map_mem_alua_state) {
>> > @@ -2626,10 +2626,10 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >                               state =3D '.';
>> >                               break;
>> >                       }
>> > -                     bl +=3D sprintf(b + bl, " %d:%c",
>> > -                                   mem->lba_map_mem_alua_pg_id, state=
);
>> > +                     bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, " %d:%=
c",
>> > +                                     mem->lba_map_mem_alua_pg_id, sta=
te);
>> >               }
>> > -             bl +=3D sprintf(b + bl, "\n");
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "\n");
>> >       }
>> >       spin_unlock(&dev->t10_alua.lba_map_lock);
>> >       return bl;
>>
>> [Severity: Medium]
>> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
>> limit on kernels where PAGE_SIZE > 4096?
>>
>> In fs/configfs/file.c, fill_read_buffer() caps simple attributes at
>> SIMPLE_ATTR_SIZE (4096) regardless of PAGE_SIZE.  On architectures with
>> larger pages such as 16KB or 64KB, an expanding LBA map can still format
>> past 4096 bytes, triggering WARN_ON_ONCE() and returning -EIO.
>>
>> Bounding the output to min_t(size_t, PAGE_SIZE, 4096) (or exposing
>> SIMPLE_ATTR_SIZE) would avoid that on non-4KB-page kernels.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kbug-l9=
86-v1-1-00584b0bc42a@gmail.com?part=3D1
