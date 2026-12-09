Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840425;
	b=CrCx71G/M+v/8ysZPmlKifEcvBbj+vlWLH4gGWaJpXIAKRvxZ7JK0BsucJ7a6Q7S0oe/
	 SmQDFwqrwYk538xEDN5i/fSJDbse3ytLgRB1Z0G2yS1TYkXf4dgczuHfwk3Dy7P9bSElm
	 /Ke5H/mBHt7scHycEof36xgW9PiRP9yMmaX/jVvDJ+yZuX4sUGqXwzpHUaH2OVd2wkEyQ
	 hNSmOIr9XRlLRS28SB5/1WXfYwQxJuVjgy6i0f+fOdon+FBrOfhcXKGWANa+Js2Fkc1cN
	 +AM+B0pegEG0uLAye4+wWHy2v72qcgz5YrJgjSmo3qjI9i9YHiCw2usCNk/qE/wHGoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
	b=dl5ai8/x65ooOeehONTxKyDwt+RT8IL97PGFbeISCpB4PmmIlFywDjjLOZ5V6LdqjHNM
	 /p38TTFWZFtdBvgQSCtrCI2uA6BFaWhRqQRdeJR7FiF+8ppYDwGBiintpCSWbjfufBVM7
	 xOaMPPhwrUlCaHLxTieopd5zBV5MpmY+itJX3GKtwSNoudKfSrfK3+HiRBngOlXlDIfTV
	 Vi4KE3JpZn8yFY6mNn0WE6sacMg2OEiF/TS8pyci4+Fd0OVggmmfpBDH88cw+cWpFS1vb
	 G1Ts4+S1EYYVzIvxxWmrnJHjs+zhk+rTPYTFpt9ZG0xxxNi9FCczItAouzAEoKpcQxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7U485cf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C5A606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 18:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7U485cf
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67ea52372f7so133918d50.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 10:20:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840424; cv=none;
        d=google.com; s=arc-20260327;
        b=C3sZEP+NAbdMFyYM3zDdD7Br5qeyrR9G7fhmtSmzWFuxUmdRpjAvKuGyf2XUVD7QI8
         uZCDhaOu1+RMYvc7iT4BqWGJXWg3UKW4hQnF43A/hdRLvQlhYzRS5T7Rsb4wpepJ2XNN
         XuViPxoOwQlOSBqpRMb5WGBDgj/7JO6gtJ7vJhJRI03uQgm0N1qkAwUaMhPjtOQlV+Bg
         bCo98uUlCO1XPJuUIRJgbAGFoSTleSK7CpZgqSyU6fj5+Eph9Ln5NwYDg7B6tfeW4C81
         0shXg2I1UDgmzZ9z3GKMtQHOhitHk6+zxLt7T+UxLrsvt5wEqbsjyYz7MT67IrpNPln/
         rkHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        fh=ANUUZ29jJwC3/jqbyPu1XpxfoU796Ln+rNy54NtWt+g=;
        b=bcjMcXmed99YVZ8ZBc44KBQty8XinWwnX2R06HxBMC+ok9W9Q3gbd2of5Z703frjZB
         jy5JIjjCl59EjNji6UoDANlyWV5EBwg/JV1AM5zsAvzkvxPbm0Q3luV6nLFPAn9pH9I8
         QIcCi3wx+PrSGNfsbWf4sZvBtWBmpYwJwAfl5UalFjYWal2CDOhfVzgBTEFY1sCfE6LD
         UBDAvvQCrdxPg3yo+OC6lj1VKgam0vNKdqofrNtHwQd9OMXKS0n41uGonZ+YqF7opb8B
         PweLl17ZWQLZxwl5pACb1ji0QwE/6H3kpaPjVOVDouJXOcD7mEKVmIzYRLF7ukLNa0CX
         W3TA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840424; x=1797445224; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        b=n7U485cfovczEX+u7OplQdGnOPO9QOTeboQnPFecsqqAuOibs/9KddMR+og9/NwqrE
         8U+DabuOiguX8qMisnHdHjyh2rj89H8HbeE1RJjWxTemfkx6bD5t46DGnt65L7w8dDtV
         lWYgJ8XKf0TDeRHcCk75XAs3Vhd7/MBFm3JcIFt7YlX2fDUMSyrTRvU5fRDat0Vg0TyN
         c1yGRHj3xFXKGvjQtFvvYGUi7jLrDn6VkzIGRXOFYbFnYHSIDcXMqVGpnHO45XKaVhVp
         ubAOo2rXq9F1LSNsDq53LpFgONvoHJ9eZRAAh8Z1ku/ygZYroel6iYhYHQTjLUo8+zve
         ZmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840424; x=1797445224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        b=Z54xjcgf2+D6JyyG/oh4sPe7vXTsZGFAw24OUIjHPLf7Bv76uNRm7TLuqJJLIACV72
         3tbA8aJI07vRp8mJvyIM6KJrkBE62LBbmBrX23HmIpPEl26nuL+tc8RXOGgI2jc4Sdzy
         3igaJ7S9RCrHbzqAl+h/dYx3r6AD95h7KjSHo8vph/hBmExFU4vByNjCoZf4r09a5ElT
         ZOEXzem/nrOisFEWPoI0PihiZzqtMdFAtG6sxZkA6V6z2y283CQ8OQd1f7XTzqgoLB86
         Drd/rcTpNLWHBCjxEznidJV6YSX+tQ33pGWVNHGdVdT7Wb1OKxuSrgWcQbE4ILnU77gX
         qSFQ==
X-Gm-Message-State: APuU4Z9sj+j3c4A3/LoRIU6lggjeXbh+owrh1djAeplnMNObM4s8CjVC
	njV6PCLPhvM08+GN5fj3IWIaNaFCXDAJ9QwtYxuyFhRlWMxDNikBftWvaKzsc8pcrSKjd2hPzIq
	Epj+D47XXwei7yZ+M5SRLhsQict3bnf6WaHPI
X-Gm-Gg: AZFdTZcw3znnU7qx2aEalxItmm2pPZK0QYqsz14xeOyAIMfUhLjTxsoLEJQX/We6v7J
	K/rOiIkPw8oxXw8qDn0KfY+53dUlHZySiXfw7EhyCTqWa0h7lqq3NgDUnBghZDnyrRSo9+QFfMJ
	YtlzdZWn95CQiGagp/CKXkvqiZqk+16H0yruZjGyDw872BxYy1wQE3OwNdsXhbFxb+21P7H27tm
	9dH7y0arPQmIPL0HpRlUVHLrpc3H0wtLTfpbfJL0WCMOQFwfEe90onO4h9Gf5qHEk9Vonc1zcem
	j8Ww7BcOqvqZMZLSexFqjNk50hsy3ozgsL1reWur+/6eR3IzIxa1xyNrX4JmFYjZENEFLAPkqja
	20MJc/xeS6y+h9BiDuAleKAlG/cBGVTCXrqNqHNFVwwaurL+MSnoKL47XuXbKe7Dh/Q==
X-Received: by 2002:a05:690e:1189:b0:675:3507:46f7 with SMTP id
 956f58d0204a3-6803cb2fcfemr145125d50.30.1796840424099; Wed, 09 Dec 2026
 10:20:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com> <sashiko-outbox-259224@kernel.org>
In-Reply-To: <sashiko-outbox-259224@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 10 Dec 2026 03:20:12 +0900
X-Gm-Features: Aa3M54qTVAEXyqTGwJUanrzKNGyPWNeAmwGP_UJep81VJQl4cAh5SjBWYV4quNI
Message-ID: <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 2:02, =
<sashiko-bot@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
>   kasan_check_byte() guard
> --
>
> commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> Author: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> mm/slub: copy only the requested size in kvrealloc()
>
> This commit factors out realloc_orig_size() from __do_krealloc() and
> uses it in kvrealloc_node_align_noprof() so the fallback path copies
> only the requested size rather than ksize(p).
>
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 8e6e900fc39ba..187d43372d0c8 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
>
> [ ... ]
>
> > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p=
, DECL_TOKEN_PARAMS(size, token),
> >               if (!n)
> >                       return NULL;
> >
> > -             if (p) {
> > +             if (!ZERO_OR_NULL_PTR(p)) {
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, realloc_o=
rig_size(p, NULL)));
> >                       kasan_enable_current();
> >
> >                       kfree(p);
>
> [Severity: Medium]
> Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> kasan_check_byte(p) guard on this fallback path?
>
> When a caller passes a freed or invalid non-vmalloc pointer,
> __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> kvrealloc_node_align_noprof() treats that as an allocation failure and
> falls back to __kvmalloc_node_noprof(), which can reach this memcpy().

Right. I'd prefer kvrealloc() to return NULL in that case.
26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
why krealloc() returns NULL, and I don't see why kvrealloc() behaves
differently. If so, should I make that change into a separate patch?

> Previously, ksize(p) checked !kasan_check_byte(p) and returned 0 even
> under kasan_disable_current().  realloc_orig_size() omits that check,
> so it now reads page and slab metadata and lets memcpy() copy freed or
> out-of-bounds memory into n while KASAN checks are suppressed.
>
> Checking !ZERO_OR_NULL_PTR(p) && !kasan_check_byte(p) before falling
> back to __kvmalloc_node_noprof() would avoid both the unguarded copy
> and the fallback allocation and kfree(p).
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-slub-cal=
culate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com?part=3D3

Best regards,
Sang-Heon Jeon
