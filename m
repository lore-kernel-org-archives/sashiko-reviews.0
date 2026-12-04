Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408379;
	b=m6o6L1FtCLNcQrzavema0wtDVHSjAnpiC3fYwFB4fg+Kd7p/zNZJDZ9wOv0coaa6f3uy
	 rYwRiiLXUVxWTJhU3239Q8zTNPfITLm+n8K4A6uG7Q2g5/u/+vVZMvRrWfT8oEwpKoSAx
	 rvZ60LDen78/B0Y1RjmLiJwH7DZx5EjKVJPwuUi7HXc84HJJcO5u8hIwWZYW8pFAmJg9I
	 ZbLp6RveuxbtXivN9uo1PCy9gfN0tAjx+3k2EzURpMVBOfd+bxMhIzziswRohNRUOc9cK
	 E9MC9hjoRCAJwKn549ARgmIwmIk/wpO2cuEUJ89S9UCgRaXoe114kMD9JZmTtKosQjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
	b=4K2YrboddGsClWL5LEkcHcLNBTYgeeIpv1sFzz+Re9PgfjYWq0ePzCmUplccaJ39mhka
	 CEMP2pLAF6vhrcdHRv0Sj6Tnk6hRwnivnrHIao3g4IFtQag8TB5ggi1FkmrYI/wLmxXen
	 Aeg218fG7Zb9QcJTqQvXhCKzzozwiIHLpywYiJDGlasgEvpyWmqGKsWB3gX7AhWEpBLEz
	 by5qUUuI+4aquDu9vdUtIVcC21JfhAQ7e4nou5A0VvtHADUPbEmionD1TUnp4gCJpm8n6
	 qfu3OsDx9Lq+f+DvYYXEJ2kEaEolIZ5UXDomzEAJTRH0c0lXHWJbbNfmla7887O/Z6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzuwKLaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058AA606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 18:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzuwKLaB
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b2d14968c9so12350617b3.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 10:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408377; cv=none;
        d=google.com; s=arc-20260327;
        b=eBjY0CAiOY6WgKkyzORt51sOC8QbvJsajfM6CTVGOAcQwGLkY1K953wpSsFl66ueLa
         k4sivAe5PbiN6iWdzEyBXEKIfEq+Y7Lgmgtv79t4xioFDaJ7KOzdBez+L1XDLi2lmehD
         iLrCR//2GVJBS2h6PLhLRooTUOLJrmRDySXkJfETwkM1aLUO/MoF2m7f2g+AGjbZMRfx
         WLxNDeKUtmkYnWEQYJNsb4YhQy5PouNrQwCz2GTYXNBliUCDFIJsNjyrjNxcn7kh7R6T
         OWc7CYucrOCUQj5FIolhjk9tN2ZRaygrv/eEX8+GSTpqYfAfY8615fiwQNn6EONIS+NJ
         xZtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        fh=hw+qwrtXBWsN0kbKII6W9JmvMf4g1dtRrbuNf5y4LtA=;
        b=d02xm0aoJhjmUniwkUFCj799Y6D3JJMADq0nU+JEiOzLb6lSHBOZtA5443aAP8GeAt
         PnI6of6HoYvTdqV1rpQ2fBPIdvVcec7CxEwh4ZrRxT+6AEFQF+celkNTP2A29moQqBPQ
         P/36Ixf83EueKaZAAF2AoHz5RTFP7/ZSCkleipBk7u8JuzS4KY92y3gLLD1TgOIp+4rx
         nUz5n5ywuqdz3AyG8c0gfdhTm1s3lcWS6agnbwTH6oFULMkKeZeNm0uewBiazc9AYMA4
         fRmGmjaHtuS/uN4lqlJb5hW4osATyNnbqK6SZjsuslc+2+k0gzmrPgU8jiFdHWO+Ujvz
         fMHA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408377; x=1797013177; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        b=kzuwKLaBWz8aPkqYxq/NGxY0AhIyzWtCIlk68TO7Xk6mGzpEP4CHblOilqRJI2Wadp
         kxt4UR91LLH5838qbynP4wee/q5I6lIH1+gEDliwUWnmKzKVjQoYoFAhxy5jAk67YXR/
         +Tma9ni+bafPUGlIrYYY2YMJ9ugx0hEGoPXospI2iLwNk9bXC8tjTLsgKwnQufq+/18b
         sbAubNHjXjOcaCk1KaRJ+eBCHlMrux/xaf2D9TnYPbeuVpvlzv6rxAWY+Dqv1EQQNlVn
         HoY5OCd/JmDnCQmV5Npo5AatcuPsizszpFgEuFR+H7jWiCzbXssUvNgestUkwgcc4C1w
         DaLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408377; x=1797013177;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        b=ax2RiohCpg48FpJzU+z2rh1WWaJfmZ6Z+93XiK1xuR5IXYjr24UtGyVoccUeoNiDuD
         p1UIsRic9d82QtDv4uaGZ2fNeHvKkKgRpxZngJ7nbIjpbi9du5T/dI+Zwz549goLqvfY
         fQobn5N9STXfUoiEbvk0GKeLvsU6vvZ2bn/zGWs8tCQQroJ/Cghx3NgoDUH1sz1PFdvi
         OCRMJyzTWGkF3aQOzSV0bdNwX13RBz3wzEDEbKvnJ8MQ4wYm3Ge2Y/SMb7u2MJn35WvS
         rLb4z1FRZDGO5nRz68H8rw0+15Xh3MSCBY1kWK/f8LPMDDdu+nqA6Q0osOErzLS8otj9
         OM8g==
X-Forwarded-Encrypted: i=1; AL+hErHmtxRLK5TxIFPnS7X1+K0xFO6tVDaqFh0AlI4vJ8YCRRCXLkzKrrRfvJWqOQPTA++PwLEfppOKDoZz0DxT9GQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHE+2Ixc3jc9Q3LktROOQlW5sGcWyhS50eusRgO8D7wQn4mIJEV
	G3GpqHwwPqLHRHVC+YJjMqL7Pd7rv4cPzzPp81UiE8ZvyYV5RHc2O93ODRA7tkzSehIS0+bnCnA
	QpTd9jP7dYjqdrblG8aiV1VM89sfEKNg=
X-Gm-Gg: AZFdTZdDvYIR9iQIaQrF8uvXVhyeiW3qHOJZZulwaLokStrbNWIV+6ST6LDBKv+yQsR
	mohYHeNjGJsFuBShzSlazAezxdNDiKhJbUNAjYH/mkYJZwROAvbEn+iN9VPeJKEnbv3haKwNK2K
	hhfFKi7sfZqED9RdOo5KI48Ms+lRHidoBydopueANs1R8Z87xzd4ARPBu79uGjbxbf78vcJcBZK
	SrBzKGIpjzFxGIrMM/YeKTy/XHg6T60L/w0Tctc+5iDBSxhTIgfPiXcNODZ9jRagAeiSZoLB12m
	vhr0vapwgRKgDCCG08kO2+8EtrlW0ItJMVD6TQKo1/Qe3ZskF8ysd5ef5ARXqK5StiX8MQOdmCe
	uLIv3Ib86o8kogtqAFRzpQlLPfzmq5531XUAcGqLUoVE4JuHmOvebAOF+LP8t7UB0e5u1sWfm6e
	VAkY7d0EHOFMt9WVQn2xuHS+7cGCBstagazjxDeKkRUPCtfBwet5vVIpppoQ==
X-Received: by 2002:a05:690e:43c3:b0:67d:c045:d0cb with SMTP id
 956f58d0204a3-67f7248e187mr758711d50.153.1796408376963; Fri, 04 Dec 2026
 10:19:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179633283854.20472.2166041983398323812@skku.edu> <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
In-Reply-To: <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 13:19:24 -0500
X-Gm-Features: Aa3M54oPmt6z92AixD77qAOEotRu2Ukk0-cqVST5undCZCKESiRwcui5IZA8-CA
Message-ID: <CAEjxPJ7m4bFz3rFzixntHU2ZXMLApU3rYrUbPebFu9jQc5sR7w@mail.gmail.com>
Subject: Re: [PATCH v3] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 12:06=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> =
wrote:
> >
> > policydb_read() trusts each symbol table's primary count independently
> > of its serialized entries.  A malformed policy can therefore request
> > oversized policy index arrays and trigger allocator warnings.
> >
> > Bound each count by the remaining policy size where every primary value
> > requires serialized data.  Exclude the type table on policy versions
> > before AVTAB because type attributes contribute to its primary count bu=
t
> > are not serialized in those versions.
> >
> > The input-size bound still permits large arrays when the policy contain=
s
> > padding.  Allocate all policy index arrays with kvzalloc and
> > __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> > requiring physically contiguous memory.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
>
> > diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/polic=
ydb.c
> > index fe0c0792583f..54d2a227aa7a 100644
> > --- a/security/selinux/ss/policydb.c
> > +++ b/security/selinux/ss/policydb.c
> > @@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct pol=
icy_file *fp)
> >                         goto bad;
> >                 nprim =3D le32_to_cpu(buf[0]);
> >                 nel =3D le32_to_cpu(buf[1]);
> > +               if (i !=3D SYM_TYPES || p->policyvers >=3D POLICYDB_VER=
SION_AVTAB) {
>
> This is gated on the wrong policyvers; kernel policy formats do not
> include attributes in the type table until POLICYDB_VERSION_BOUNDARY
> (24).
> Please fix here and in the commit message.
> Also note that role attributes are counted in nprim but never
> serialized in kernel policies at any version; the check nonetheless
> passes because the bound is deliberately loose.

Correction to my earlier reply: please keep POLICYDB_VERSION_AVTAB as
is; my error.
Also, for roles, you need to modify the check: consider a small v35
policy with two concrete roles and 1024 attribute_role declarations as
a test case.
