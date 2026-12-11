Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988895;
	b=fF2pp7IY7tYa7kcQxxqfpdHHadqQnfxzrR73PBYN6JL6Nbdcwj/02IcgADi0oWZg+Jiz
	 L8vo06ONf86WCl6Gfff+IiOHnQ6hC3FGq75SFRTuZcZSceBNFI+rIdgAFX/eiN3SNgqrP
	 JiUGSm/UcVOIFVdcUrc4Yo4Lukpb2/+X5+hjRknjLk2wnzhpG6nFd18UF5JXYV2zP1exm
	 QWBVCMfbUYu0JerVBibHc04KpU+Ds25aL0dM5rzzrunw5pYL6F7o/zqbvaorYY03KG4nf
	 r4wbeG6At8Sin73xvwpZfa++gDuTtmuU91t+pqeRyjZgE4FydSdoRAT2H1cLZhYqIQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
	b=fwYF7uAHkMiu7zu39xjGmE6G5vrO3kHzNonmMzVYAkkNZqyEXF9bcsdmhWVdrBslwPmu
	 RYBoYfgtbcR9KantddHBdObcMdcwvDQkEA+FqmuaWMBJiyBUmGKp6T1Orv4BmrqfJ3KsE
	 BUhhb2h+Qo7eXnLS4lEb0Fnn7tMX2RBLZ98Q7SJ07sKTXC8zWAVesJt5pDHeXxQTZdzIt
	 WRf4Eq7O2O1BowgQuSbo9EwIVJUVdvy/ngXrbXfuga8wPerKuOqpOGcGat9XNNEQxvYWe
	 5ARi+GulnO6NOZ/GVSXvB28DIHlgKXgqzuwJwW+rU4TDkcFhKSv7gZP8c22C3kqEowA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzqMa1WN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31988606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31988606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzqMa1WN
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-677bc4704cbso924632d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:34:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988894; cv=none;
        d=google.com; s=arc-20260327;
        b=QadvxZ8JMu5F4RlMEmZ9oJR8vuAbK9AnJdFi7dQ1pOqS9+ebQNcH/VdmsbULFR3AG6
         E5HVubdjC60V825k8CQatIN8grBkgms8NdJ5vqKNHwzY3AOa3M90w/4yky9HckMY9FZf
         f8+MHWYvKJ571uC0H9bae512PyHRwRu+VwmBmkreYOloPpxcNh+J8r26wiqYAVOQA0j3
         jD95LKiYH0HTDw6Et977njCjUWKZuwdOKCxp3aTaAtkgeIwQQrj8/HP4DSpPF2tVqgoH
         mrkGrQH8Fe+JukZdDw159/JqJnPAEbxZN6vvPtHpuvXqvzfIker0jHnXJWCgUIzY96/R
         d11g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        fh=Ybuq+5MYn/yJiVqTTOamN0CS0RJbLBdePWXDCJ4J+Eg=;
        b=nDDUdlna7xdscGUM4Vw0i6alPe2A/MGJRdl/RVrkVDAY1y4HOwfr417MaeuzjVMHlB
         t7upgompq9gxEwkfIr66Pgff/op0KCS+gB55DXIMBVk8uFFJBghLKGvucUdHUOmjQQoF
         ljdvRLTB3FCzQg4rNWi7ldI2woTXNxOWvjFE12QKjHCt2Gs16HwozzQHvB8vRg+MWQUS
         i37LOUZdcBBRjQHZGGdv6jWAUlmaZN4bZ2fwUb7FSe00+LfQbML6xuJh7wpc7t0Kuh2k
         emLJID14Pa2dvegENOLXCPVVl9rfz07vCwgvNskFUMrdCceWQUlZGxE1nEwnDvFrtksi
         V6zw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988894; x=1797593694; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        b=DzqMa1WNZcDsiDcrFXOIm1IyE8pidyf+xxYG5aFV82eSwHeZ7X+CBAol7nzB+nv40W
         8WskJE1vlCcx4R8UwgnUjsD+NNllWT3Xc5nlT7YvAsBKyWCHMKQsg2VYuSJgR7wsFzsB
         B4IOiosGrk98wF9soX5Z7eDbbLHHoYiShlvT6TZTfxU6qTlEDh7/Dq5WZ/kVvivRA6S1
         OcpFu5iFrdVoT9Q7+FO7O2s9zRvSrhv4sdj76aOToDuemzZHebqbvJ3kzs6lhrnuJ0mW
         wSvjADwYNEP/j3eLogKLYFgK2GXHgpIo6HuXzV27NVsBeZxLY4vS988b6kMRFM6/YqkY
         /TtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988894; x=1797593694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        b=VpPcbQm+u/vHNpZV2B2BNc+7zXk8LTjnBpbc5JkAKRD14k1I9XU7E4M8Ll81bUpxZT
         aFR31alLTfutLLceUq2mWw/AtTqVwhKDD6Aw6FTgPtrsNwHU7aKHA13VounaTb4LZrGl
         6JCNN+M5UJlcymKtp0FP/1gHI8aHpMEaClG1rod/iIeFMrhksgB+ih/xFTITiZPty6bk
         s8i86womb0ueE8LUUvECn9p9GAdQlgtgHTB48h/QcohafE2tLY6MU4ywpzJJ56zQsmkP
         xtAkuIgmMJAt5ul7xU/o36tDPC4bW14J4CPx8yDiGv5V3yDmisf6IhmGZ0k5uSPAVpnH
         8/kg==
X-Gm-Message-State: AB4q+uE0riw4+7hxy2mzZ5C95nEzSMgId9X+Az+VOukwQLYyL7bhng8a
	Q8PXepVCIgVUQp0cwCo3Kdfkf/IxtWq8eNpKbiVqyBebqAKq1nMwJGEvN1UsI5tpyd9GV+g8+hX
	ndzoXpfv6X6/clbF8dUf1JRj0Fj04b54=
X-Gm-Gg: AZFdTZdHxcx8SkTvnOKjH9hwIm1cQlJLa+F61MgyfQ56ymFcP79qXjw797z+W8TeK5J
	5uIxqH2mAvGu3ClitxwR45/FiNQ73ZaPUq9K0aEkFO/5MOE+gZOUTZiuA9w6SHZ1FVKgPZ08+2v
	JXVffm0ymNpKq84elZ+7UjpiIR9WXsYaq53Ft4cQBzG1NEb3GmVjCJQp2QMvt/oM6gplrOwWHGA
	tdIvnp5I/mHIUxUE54XlUv674e5J28cuFTHCUwvZkaK0u11fVFKnZdivpK3y2rGK9wwUkz3M/d5
	mvndPGyAC0u7wSsbbwU/P13IQmDPdOrs+YC/GMTSn0DHA9iB/hfNV2UxTXKdPZ0HgQCVtYeyODK
	tvvO2fhEJlDY/3EBojvP+rcbAdaFKNiXbCdZjrrJ240gH6D2eqoXJpm2sqloOwvpMS8KWBeNBD2
	aXLeOwLh3vCoLGyFkVp0GBLr2Tv0EEk1iUFgJ3idtNnzkR8/E=
X-Received: by 2002:a05:690e:12cb:b0:67d:b2e3:e584 with SMTP id
 956f58d0204a3-680501053e9mr1205191d50.90.1796988894200; Fri, 11 Dec 2026
 03:34:54 -0800 (PST)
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
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
 <sashiko-outbox-259224@kernel.org> <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
 <axvcXeRfd-nc5L5U@minisforum>
In-Reply-To: <axvcXeRfd-nc5L5U@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 20:34:42 +0900
X-Gm-Features: Aa3M54rOJoRYe3Q1aliWY_Lzjne41YIU_vtDLKsib4vkKTDeqKlcKXolc2r-yew
Message-ID: <CABFDxMHfzBhYVDBv5gtoMaN-EjN5qVNm7aoMoX=iTj8uXo0F7Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 8:24, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Thu, Dec 10, 2026 at 03:20:12AM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 2:=
02, <sashiko-bot@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
> > >   kasan_check_byte() guard
> > > --
> > >
> > > commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> > > Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> > >
> > > mm/slub: copy only the requested size in kvrealloc()
> > >
> > > This commit factors out realloc_orig_size() from __do_krealloc() and
> > > uses it in kvrealloc_node_align_noprof() so the fallback path copies
> > > only the requested size rather than ksize(p).
> > >
> > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > index 8e6e900fc39ba..187d43372d0c8 100644
> > > > --- a/mm/slub.c
> > > > +++ b/mm/slub.c
> > >
> > > [ ... ]
> > >
> > > > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const voi=
d *p, DECL_TOKEN_PARAMS(size, token),
> > > >               if (!n)
> > > >                       return NULL;
> > > >
> > > > -             if (p) {
> > > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > > >                       /* We already know that `p` is not a vmalloc =
address. */
> > > >                       kasan_disable_current();
> > > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize=
(p)));
> > > > +                     memcpy(n, kasan_reset_tag(p), min(size, reall=
oc_orig_size(p, NULL)));
> > > >                       kasan_enable_current();
> > > >
> > > >                       kfree(p);
> > >
> > > [Severity: Medium]
> > > Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> > > kasan_check_byte(p) guard on this fallback path?
> > >
> > > When a caller passes a freed or invalid non-vmalloc pointer,
> > > __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> > > kvrealloc_node_align_noprof() treats that as an allocation failure an=
d
> > > falls back to __kvmalloc_node_noprof(), which can reach this memcpy()=
.
> >
> > Right. I'd prefer kvrealloc() to return NULL in that case.
> > 26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
> > why krealloc() returns NULL, and I don't see why kvrealloc() behaves
> > differently. If so, should I make that change into a separate patch?
>
> Yes as a separate patch please.
> The change itself makes sense, but not as part of the fix.
>
> As I replied elsewhere I'll take v1 of this.
>
> Let's separate 'factoring out duplicated code' part into a follow-up
> as well.

Sure, I'll wait for v1 to land in 7.5-rc1 and work on top of it.

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
