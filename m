Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392096;
	b=xExSCYjt5j54GVxk7ZpzRYafRi7fIIGiqIMiRWufaX3T/BBmxbdssg9IPDwr1Vb59LP6
	 Aa0GMM5QwHaVY1x+t2MBWEGrTyJ3QhpDoPZ4MpSk8+b7TlMwtwc7kAR0SW2q9aAg6CTjn
	 sY9vzHC0qEjs2vyUVRWeVmWbF7KOyZxfZKGehKtYosh0EnYT/pwa6mXKOED2TMIMbbtPp
	 0opAccOqm4O1hLA5p0dHv0atUJIarBNOrdnIYUoulH8g18sPx3UM+EKigMXQ4pmokVEKE
	 7hCc3GAQznqLbP9qfd++oANYtZ4L8bwRIiHdCYWgXyXwBL0r+FOnC35Lk7ziFOsOO+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
	b=Orqu/aq6HiJjOWthqV8PufgNQNFnrs+MsoyV+B1xajXo0eCAIrl1U9SDROeGIEXn8/kI
	 xhxxqplUywiF5kp8Y8PTolx5158O+Pg0mwTuJWyNKWpRkFXkbGyutH3F0DlGMckQsRJxV
	 +PUFP0dmTnmCXos16hfuOQNFiXTZHHvUQx2uuoIynoRpNs9BXZQvFCs201frUM6Ber1JN
	 Y6PZs7eUXBuTRseE+9adZwHven2uVsJLHDq9VjivwbAdoZa8/DMfYdg3+6uKkav7JThyY
	 LL297IxHPvO5E36bqShVq+Ka3jnB1FeUzafX06BmBduDIy5cdW4AqAopuO0QdFbFBtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuPHzpvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD80606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuPHzpvZ
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da69e7c31so1018839d50.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 05:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392095; cv=none;
        d=google.com; s=arc-20260327;
        b=Cbmh5L2bC8CK8xZ3gZXfvwb3AYBOgXqwFzVy7DU2xKRK3lOTxPuqiqrYf6BJL33f6O
         xgT3FcYclzvOSBqrsHWLuZuEVqRe0O1gbQSj+iAMFgDzk2BalDbejmTFFS1FvZnAvdVJ
         0moqQI9+AQATcELZ0WFnWbDLhUpv6yc2zYoEP3E4zZrvto3ZWU3iAu3yn7zcemXKZOsr
         uQ8AxpnZdwUel6WM/aJGPRegJCD5aridx7giHMjS7z2BaTPgHqjezx8NqlSvBPoCjtzq
         edyDZiOTy9l3v9rHX33Cu/riEzJdfY69347dZ0J5l8qvKAdRKJID/RAHInnEAw7WxwA2
         Ey1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        fh=s0rR4Is6DsNM7eFalxzhKXWi7rQkXFWkEd8kSx2GEzI=;
        b=lJS/dmuhX+lEzjPcgWpRLtn3Spl45u9z56unQwuaDseKDlmSKcJEGRh0220ut7xnqF
         s5k0vUR7C3u40uSfEcA6821IjGR2ppHwisH+AcekuJBvZn7yJwcRw2HJEOR7qrt5Nygf
         dGEt7IZg7CU881rTC37KQckeF7axgaPwABDdd/BJCJFJ6Ev4ZSiMd3uJMhEgzrNO6FPu
         FKcIOspcv/slFV7xbw1o5qwaF2D7Nku82+eaf/6BnJ/6eTcgx5IwleoERmNINFAPFwk6
         4Z3SaF1+uVDrddYM7ecTep44ntwYq9a6MIvMVbIgwrTxDQqeDL3j4sJQ+kWL+YUIsYdx
         Wgiw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392095; x=1796996895; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        b=UuPHzpvZcGYFW6ReHpUqEEQuw1TZfdeXMKE4YctpDDNV5HAYuToDrOS/GPmDC1vn1q
         rQ2zWO3rFnGzaKlXv09tKFZMVjYVDFhFyQTDKtmqOqK9ADnDBaXPD6R1Hd2li80QofAy
         otecq4q53/feVpHpw7iQ4gNVM0U6zyc0dkFe6SDkvtTc+D0lVkB9+JckmOoRfbdl14PE
         9Ef3phoEiRiURR5FSVZzptnp76i5N47efXY7ykEKzhvI3ynEULbGUTgAujHm+z7BFkXH
         Qb/3j4/MzgU/3dgyejZHLe5faq6a2c4Ukhc+wGFZGoEP/c2Aq7TzwSv2c5Lops5mf2j4
         Ywlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392095; x=1796996895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        b=qYUMJQvNUGhYmuoIh6QlT/wqfWvRduJIj5ZPMm9SS1HCWs0DM0o9XusJcb6GU4Xa2N
         +JJS8RdFWPwh3Y2dQ7e91hfGOUmKhFyfmwcilnLeamZPxFgKqCI5VdfTENtFdpQihm9F
         pTXnH8fDL0ryG8Rsmt7SP7L8lQAjX+FMLCcRodGDm/wNxXE0xqvOBhQQ4wHicdPsVK4Y
         135zFHhLWbXUDUANjDR25n3tPMw4cokK9BDi7LgOciE8mVa1QT1cM7fgaONGar8mvAh3
         o+yeL2VsJJxla+NfEpmtQPP3n7nLaKSGFaHKZiX38PJRBfT02DVAl5UlqFp1oAC5z39m
         kfnw==
X-Forwarded-Encrypted: i=1; AL+hErH1HySm5fgnPHrf17TDu4JUOtxQqU3JXBv/tIxBSE6XSCDGA9X1FHj7RmPthhe/6Fm3jlOK/lDWzldezzmm8vQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqSIFJF1ROzBdlHWTVXk4IfnkJInV70q+MPmj5AyHRPPiieQWu
	fNpq8FzQ9pNTWUeLOMXHFGu1IvaCRE8GJlrE+zqJaSCq8OU99HzBTQX5ecBb0A1a9ydATu9mTCx
	rnKQIF5kNFmyPfcYDckXV0Qio0vEw1ts=
X-Gm-Gg: AZFdTZcTaKCpi2ip3WxWT4YNRVbacdSqmnWKDko8clQM++wUBoyyiNeJtWqZFv/NeL/
	HQeKybLjDo2EjevR+7tQk8SHmDB/N37wYo8ce46Ym8/wEiub9Hn9UYN2FGEc/hfDMyg7sOE9i8j
	A924DRQvYTEQtH/L4COmV95jamjeCiXq6WmJ4IOIFDNL31kWuwtKzD4s5ludBCBwW2qQ//xLwIZ
	qI2UxCqRhM9XIGEcIriV0B94DJkHHUeGiXdiLsn8Z2eQVsHwHkLuIyjKEt50FzHYKAN2oWd0n/m
	X+5F0qu7XvKSx+EEHm0NxfdxFLU9StP0dy8L2qUg71RDAMumpWyGaU6kx1craorgun1ONW68ZVE
	yfQ3FkQIAP96S2vNlzTGg90X+p30hu+Z8C7s1GYY0V2phTyEesiGfZTX9wAjWzTKNXfqwPzoXHy
	/66UZ3wXEx0fJ5vBPnZP/iuw9uTPvUvvPX5nVEwZoOdv7WrYIconABjg1KWCsMbXc6kfdXJwW3z
	c2dPZc=
X-Received: by 2002:a05:690e:118f:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-67f7242ce80mr1061651d50.16.1796392094998; Fri, 04 Dec 2026
 05:48:14 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179633283854.20472.2166041983398323812@skku.edu>
In-Reply-To: <179633283854.20472.2166041983398323812@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:48:04 -0500
X-Gm-Features: Aa3M54rb7RSiz5zmEfoL0EkavI7neUoebpZx58BOPIBLoD0mlFr1Piu-M3gCTTQ
Message-ID: <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
Subject: Re: [PATCH v3] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:06=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries.  A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where every primary value
> requires serialized data.  Exclude the type table on policy versions
> before AVTAB because type attributes contribute to its primary count but
> are not serialized in those versions.
>
> The input-size bound still permits large arrays when the policy contains
> padding.  Allocate all policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---

> diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policyd=
b.c
> index fe0c0792583f..54d2a227aa7a 100644
> --- a/security/selinux/ss/policydb.c
> +++ b/security/selinux/ss/policydb.c
> @@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct polic=
y_file *fp)
>                         goto bad;
>                 nprim =3D le32_to_cpu(buf[0]);
>                 nel =3D le32_to_cpu(buf[1]);
> +               if (i !=3D SYM_TYPES || p->policyvers >=3D POLICYDB_VERSI=
ON_AVTAB) {

This is gated on the wrong policyvers; kernel policy formats do not
include attributes in the type table until POLICYDB_VERSION_BOUNDARY
(24).
Please fix here and in the commit message.
Also note that role attributes are counted in nprim but never
serialized in kernel policies at any version; the check nonetheless
passes because the bound is deliberately loose.
