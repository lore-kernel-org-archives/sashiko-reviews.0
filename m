Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669769;
	b=BMc9V6nwJhZpG8gedJ3U5nUMxpq/7fi5qXg4I4ekCqXf62RCLiXduuV/uWNWPkkE5IL0
	 TRRcBGjsjISLNJtBtupS1VOe3aLifM6yTslhv/YMYR1xTQdb8SAaQ9I9256umWz2ASwY9
	 2Wr0BgkEjGaflOmz9E0fcYwKcvGR5YO054X2JrckXm6y+waOUSIDBVOo/jysC14uRBGhW
	 gop7gtwcI9sBTsDDT/gTi0yqPaepfDduW+ZHuJLol2CiByW8MmFyS5qlhUfBrjjXzq6pS
	 CiAn4cKGaL4ChwBj+/5b0flPKwK86KrCkfa9LXnk1YrqClkPduMvk33kxYyhKaAGu0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
	b=bLYQAUd66rYj/33V+5nX4h7PiwZuVEJZAFn5HNM5DPtnQVuXtRuMqzR+/b0VlVNX6qFX
	 vFbHdWITGyCgVuE5ljJc8xFh+PFQaP1sGXyn7Z04pCrqj/GYmqNax5RTquiaLObDYgqx0
	 SeOQr1nTmbwVyrI5orGMR38kJg72CzR3T8mv8bqv5eu4kbfOn38t1I6UhTr6HfRiF99hV
	 /AdKddq2LkMqzG4gXOSZ5HXONapFrPHa9/ChIkyOrOmqB5K6vfQlw8WBQUBJ9quTn7ZTC
	 3ldyqjllGFBbLOj5UAFWZKBQuN99UhPBrGqNFE/yyGbqpy5n3OB05xQHtAly3if+5Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfM7C3tk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8275E606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8275E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfM7C3tk
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db1f6f50eso3697548d50.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 10:56:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669767; cv=none;
        d=google.com; s=arc-20260327;
        b=ic1xvZp7H+Rv8U8LxS1GERgadGlzGrTVe77upa/ZvkVDIBKVY/5Y4Pnnj0xA7si0Vs
         yf5aFuRFJB70vwHiiHOUz6+T6Tat7mAz1u+Tmlmraap+Dgt7rMUl+vG0id8iMToyknv1
         fOsxnYPBwlc523UCMtPTF87KXAV5TO49LPOwwN+YVIz2sQ7zVYq0wkIIgH8xOPHyYL0X
         kNWa/w3G52tvpw4zlyCI4Vi4q522Q6hmTcxnFLDkXF7bdR5tRAYe62SkyB1Cqp8DsU/W
         WUJBzpx/M+Dc8Dp6BDhbQz8toGnL+ksC7eIoAIOXjWik5aWvG2uvSF0BCR8phE9dAydS
         f2MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        fh=E1YXp0bLIDiNa6DFFQ2xRDczkrgH84WZBRn+3vabJGs=;
        b=W3pjjq6oE3VX7z61uMENT/j9kvPY8is5U8nufMNtEePNoC6ZqVSZiMhqmyNCasKavK
         YmcoSmlstzXI+IRlLFxpkvglY0Ki0weMuoMJHyPZVECD0n3ZePSoNTC0vlF4dhwPeivK
         gyNqvtp6D21A+otabhjz15jvvoBSFCc5G9Jokr5whfsIM/GQpPIYO4ZCd0qVXS3L1njV
         6oGucoUYCkyJujvhMq0cK25/srG6/ew3jQlaTGa1bWVFDI5TGV7MHNrmwkJPjBreLwvS
         cUAz3goylalNqApWwQbowROKQd0r97/rQMSatrl96uQkGLZkL907cdbrb6+HVQ4aGIEP
         GdXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669767; x=1797274567; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=KfM7C3tkNVK1p5yYzmrv3gImYGSJWEWJ50RR27EQmGI84SIgXqeq3+4RKB3E04RE/v
         KZXyiY238WqoaDgOHOyfT9PMS34B25ANtrDyIbqezBNVR2qok7NsVBLKYKdrFtgB/w6R
         Yx+i+iLG8SSeJ3quPPlKSqn3JeTpfUvzEgh+n9GMD5xJR7yUVetmqmaI/6Odz7tpmG8C
         P2J6ZlWhfm6hUlDTRX8KrfrIsj39wQDcZ5nXkPYKHc+GAZq28b4AEOqN9Aol9amZU749
         vXrgt0m9yoZfnHBABvDb0VR9T6Ia1V0j+P0fHE2Ocrd7LUZJYo/EmEHAoKTHqnCZZMgo
         WSvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669767; x=1797274567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=1jztCR6zENNA/5KQuxaT/GVKjTkk/XWvmlWjGA/Ul+YXKA5PujyIi3Ly5O/IBoJtV7
         kkyUmAiDXcLEbxr3xIKYFXzy+4knKtb1qAwaK1o0nsCdCL/mP8wz7G35pH6eAJwcwLZA
         z+UPPRD3fHaXPW1yTPY/EXuovatRSoor7RUzl/SiRSHown/ZkT8rF4usbTB24o7JnoM1
         t4fL7s6BnOD4lTphT4KJK2jqNOZoFGcydZqHekvgdTqTOE3CN7IBO/ahUeVicjqlHokk
         cE6sgGPKFs2WTfdjg2N8veYsjIsYZM27TOA6H1UBtUWDPmnP61k4hl+cwLH5rnunnoeH
         bDAw==
X-Forwarded-Encrypted: i=1; AL+hErFhLTK/K9JOzfwm0ec0HgBxjJJNPWWx2ck2mc57LuuAN2VstkENCrv2vOYmU9Ahp6dYc233COgez4LkHZOnWdo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGKooPa19sAFt0viE8/uMAMn3fQ1AnluI8v+idvJGLjYGPbRbur
	qCr8VQrLXeFS+zTQDJEhEKCQsew3ZQi53e5iB/qVvtn8BW7KOjt1JNKPhZI4vYVzROiuyFz/qih
	AfGG4cpQZduatt+kkJcKXvpsYojpqxQQ=
X-Gm-Gg: AZFdTZeyZ5OYLqHQ4ofsd8/A2UenKe9JZ11SDeE4zpGc2KsB4xtGBatL3BBmbLrKAVV
	U3gzGJr8rWNAzxYlad0u2rQv1i1DGLKnaEClsnXSgbM3OsjXQVv7LZ76fnXoRkhmwWE7bEUdt18
	MtSwaOgFSnTw5ZwWlXY0rkZqxy6N/KZpPMbunmnicpTsCCbwRVIzdBFlJplxHR41bE8l49I+A2P
	6RfXLA6Cz5h85dK65o90jOr6xzp8ekRzlF3HMaEvhcqvUSVxSIFjCTPFW9HrSwqY55dzgnsffJ8
	Sb0kk+lA185SfycEB4zxowQU1eBJAWEGCWTSpspkGffk1r+g3B6H0Rz6SS9Mdb+rsW2VnSH6xLi
	h/gJODvLMYW1c6r9rBHe3v5eZmOpibCnpqzvHyL6n04quQvPbSlrVC5ZYSN8nQrQM8Mu+r2USbS
	cJzdt9NF9tu+HtdgtfwPg5QrbgAdWyFmzWui16ZEzLgneUpH7hdE9gMR1kle0MFaeGYTghuJkwZ
	BVWQBU=
X-Received: by 2002:a05:690e:1242:b0:67d:b898:4b38 with SMTP id
 956f58d0204a3-67f6a3a63bfmr5229229d50.9.1796669767457; Mon, 07 Dec 2026
 10:56:07 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179658091337.2387411.9246076824763501981@skku.edu>
In-Reply-To: <179658091337.2387411.9246076824763501981@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 13:55:55 -0500
X-Gm-Features: Aa3M54rijFyT0sq5ByKSwVdqmx20T-_9f1XZmoS9WA8C2BRtbj6iIkAoqhFuk4E
Message-ID: <CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com>
Subject: Re: [PATCH v6] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:34=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the typ=
e
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzallo=
c
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---

> diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policyd=
b.c
> index 1849505e97f8..66c0040059ad 100644
> --- a/security/selinux/ss/policydb.c
> +++ b/security/selinux/ss/policydb.c
> @@ -831,23 +831,27 @@ static int policydb_index(struct policydb *p)
>
>         symtab_hash_eval(p->symtab);
>
> -       p->class_val_to_struct =3D kzalloc_objs(*p->class_val_to_struct,
> -                                             p->p_classes.nprim);
> +       p->class_val_to_struct =3D kvzalloc_objs(*p->class_val_to_struct,
> +                                              p->p_classes.nprim,
> +                                              GFP_KERNEL | __GFP_NOWARN)=
;
>         if (!p->class_val_to_struct)
>                 return -ENOMEM;
>
>         p->role_val_to_struct =3D kzalloc_objs(*p->role_val_to_struct,
> -                                            p->p_roles.nprim);
> +                                            p->p_roles.nprim,
> +                                            GFP_KERNEL | __GFP_NOWARN);
>         if (!p->role_val_to_struct)
>                 return -ENOMEM;
>
> -       p->user_val_to_struct =3D kzalloc_objs(*p->user_val_to_struct,
> -                                            p->p_users.nprim);
> +       p->user_val_to_struct =3D kvzalloc_objs(*p->user_val_to_struct,
> +                                             p->p_users.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->user_val_to_struct)
>                 return -ENOMEM;
>
>         p->type_val_to_struct =3D kvzalloc_objs(*p->type_val_to_struct,
> -                                             p->p_types.nprim);
> +                                             p->p_types.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->type_val_to_struct)
>                 return -ENOMEM;
>

Is there a reason you didn't update the level_val_to_struct allocation
in the same manner?
