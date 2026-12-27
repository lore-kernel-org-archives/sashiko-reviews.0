Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370420;
	b=4w38dSZ7KjLbIPfQpbXXHmAL/3EO2nUQeaafQD6kjtmuQtpShv98qJCQCENv51PTVPaB
	 /7ArSNOD9hJCLlerIAXajL9fjtEsgrgfWSdBZ9pcrMSVmHUIy0Rb8Fg1T9BhBKMnoP7lK
	 jQ+dRQMHvps/YkT7D2+kcsO4qpH54/L/TtJ/y0JxTZyD4cO3BqwKmMB0s7dAaQf7CrrBc
	 X+/vgY++Dx/q6zyvuRg+ksWZpCrJXQNeSdonJdtOyhHpwyNxQgCexET7w70mReSim1iDE
	 fCqFrWk/MRZ/2hjf6mOv6iM3sy620GJUXkkZm4dprotz7HAVTfHmk4SosULyL2Fzlqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
	b=1se0J5IHGS2+AJ89V4Kt8wxVB0zKa8ej5UACU5TL3qN0iSyjMjeuUdLzfw8FzR9R7tIG
	 YNZISpW8VfSrToL5kdyAw0uD7gSn7cLl/SoYcaEUWJj+EpDvq7Av3IwQb49r0U2Jxf1LU
	 cIYRG0fSFYeky+hlva6g7Dr67yA2RuM+1e0O2ni4IlCSkIU9pLT73Hf+JF90GWTHrl7FJ
	 Ne2GasC5ilQzG/h6AwL7Edl2PG6c2CFk849mqtyrYj5q/E/qvwv7vsaX1ER/6NMwRoKrL
	 yeF+d4wGvsrGb9GY2gIzWQsxyX/Nh9lECz8yPDkd1igKgtMCt+5fOz2SNjmKSrTXlyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+4XUeVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A66606A320
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+4XUeVQ
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c0260906so2922809e87.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:20:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370418; cv=none;
        d=google.com; s=arc-20260327;
        b=R97uvb31r4tqFFVqPCUFMl4KyjpmInhKCf/M4Rt6BtM5Gl1lMJvaWkBleymMLit9Lt
         XHatru7Q31F/BCTvB7SL17XML1z1CdgJTo0H6SO1GIbU6XlutsND3e0PUtlNSk60Jdhs
         4cdyfT9GcitvI9VrgrcmAlVXUJ1aOVQPvvZ0geHt5NwIg/6hCQy06nozaEJM4OpFezFs
         3fAEZOP7QvTO4R0p4fg5efkBK9hUNkkxxu3HJpIvhl757zjlBRtsOG9/GmGTd+Q0Wt3w
         vmxrY5RNUn0OHDmfkehK7Ct+f/AuW92b21UpTM8CowyGGn+k6FUciE2soTqODnFU9dnr
         91OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        fh=BlPML3uaBKdsqQxAmXnrqLTSAIzQXe5WryXnoYQRL40=;
        b=Qpy4gH4W6AFOG96u1hOGSLHBOgl9wCNnnnkW/T6gv36ada0o0DjdYmBz90B2AF+uZ8
         dh6Z9MeJ07I+zn/jviInwgACoRDWSq14qUkH/eE1RIXB916OEJyoXPKdIczBUkoytNPh
         2TDY8z79u7fRNWiqaUb0CCFFX8BkTScLCH58YYAXPLfMJJhVSCDu2CK9/eZBxKJm+roZ
         K6/pLyqaWGadvPvEhsikuRvR/5AXKeW9iCrnFin7n+6t0wj7c6Wwu/iJlF29HVWLoC1b
         7SWH6oLBIsmHGySv6Z++i7pBFAi5eoSYFQ5UStaOHadRNOkfNCYZ6EiHR1NwUPNSECQ3
         aHZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370418; x=1798975218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=y+4XUeVQjUIk8v6r+/zLg/xE5kTeocTui9GMNHFnscO+AI+1Y1CCNxklXRAmsbje8U
         VemWfJk9jyzh5Dq8EnYhrwt0+svCDazI7U3ILkXKiZI+CFXOkrF9QJX2nYRY+KSpIRYB
         fIfxJF+7+BiBrcKJeD4QsfjS5E6lEgZIPVpIlN50LuH14NqS5tsq4xgKCXTVqm5FA98g
         AFlY/eKd6X7vyVtqzt4uzFyV7WGjjKe4uBnARFCoooheCknCTTYrLykWn1bX3DwbFdm3
         dbsbFgQAhDGKGFgo4tbYFYzLCDXWEh6A1NPz4P+EEIjVeqrWI0ggNIYBD/aMNgZ/EqfS
         xYtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370418; x=1798975218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=Y7QxcMILj7elQ+3JJVjsj/WUBV0tZwxb254unB2jHYqhWiQmPym+i/Yw4utBDgUHku
         pUT/HINZ8dM8LZzoveQ2BhJfuTwcH14w5V8+io3eR8Wqlop1C5UED70ft4BC2iqYyMqo
         ynwf/MNIk34ttdNY7uqPVqGeYlA3WMKuObaFR9P2fTUhZ3IOP5d2vB5GxA4Vl3E2rRh9
         EuazmGAqLgLtOtvyMLTry2zxRKtvK4EiBKOkfvMYIWW1/d8lHB7X6teXU3leUhhehj4c
         1dGhsl0fq+fcLNOHi2NDT1celB1vtesjlRE2G/NkgGMPFdoQcTeoccRvuBUTXTxDiKHa
         TMmw==
X-Gm-Message-State: AB4q+uF+FjecFemz/1jFSJp7w6ZDgFbd/sLlexTrFZlpI1iOhq2CDLoa
	QFUrXOkHeuSgkyktKyQXFGS1MBvMWiQtj5rZ57lVV6Ukgy3ba8EKh/nYO+GQflHEz5suJX7UVRT
	0WUi++w022a1XAP7uGaAzTM7xWvLBMV0HEA==
X-Gm-Gg: AZFdTZcW+H0j29qVE47HGqPjFXN/GY3vC1x51kg5eHCDlA+DxBPLf1QinT64z4XGMmH
	9HipUwuvbbqi+Z4b4j6HJkgPUE5udNimwURDXcOSfxX7RyuU9QbfAw4FxrKdxZ03lnni31D1FWN
	JrCUeHJfPzgosgmASvyO1IxMCHuPoWSVgR4Hc3G80O7hjLUZbNZS6f4AoTSfjfJanVTle6rITbG
	OI8voONw9TZqbKHKRDjb8vTA4x5NLpKbEuIw/rrRzE9t3IPKe0JkLmOI+1CfuYPwUWLB/cy5uKt
	XWDtxR57xdTpPsLC73IOlqIj2FQjJjcteYH8Qzj18tOXqAP4by512rzVIe9yUS+LkzK7E0weJNM
	3gCfzbfaV6sT7/XzHbyfOK5e3bxOM8Ls9JXS20c3vn/fUPTQECGBjwjBtkSUtbaeaWa+DxXcAvT
	AQpF0=
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr3812194e87.23.1798370417487; Sun, 27 Dec 2026
 03:20:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283880@kernel.org>
In-Reply-To: <sashiko-outbox-283880@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:05 -0800
X-Gm-Features: Aa3M54o5hsR58fKfEQeYtbYs-CrLBGa4rzASo0ujPZRqqItDKDX5cCcytnQsV1s
Message-ID: <CACpmpofyE+B1zE6EXx7eBieiwV=s1AYS=zb_gaLLE3vxsdnJsw@mail.gmail.com>
Subject: Re: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> - [Low] crypto: acomp: missing header docs for unit_size dst sg->length
>   contract
> --
>
> commit 390048f460d23ec1d6fa681163e19fabad09e563
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment wrapper in crypto_acomp_compress() so
> existing compression algorithms without native segmentation support can
> accept a single-unit req->unit_size request and report the output length
> or errno via req->dst->length.  It also marks the fast-path helpers
> __always_inline and adds a unit_size check in crypto_acomp_decompress().
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..738e7fcdc955e 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *r=
eq, bool comp)
>
> [ ... ]
>
> > +static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
> > +{
> > +     struct scatterlist *sg =3D req->dst;
> > +     unsigned int rem =3D req->slen;
> > +
> > +     while (sg && rem) {
> > +             sg->length =3D req->unit_size;
> > +             rem -=3D min(rem, req->unit_size);
> > +             sg =3D sg_next(sg);
> > +     }
> > +
> > +     return unlikely(rem) ? -EINVAL : 0;
> > +}
> > +
> >  int crypto_acomp_compress(struct acomp_req *req)
> >  {
> >       struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> >
> > +     if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> > +                acomp_request_issg(req) && req->dst &&
> > +                !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> > +             int err;
> > +
> > +             req->dst->length =3D req->unit_size;
> > +             err =3D tfm->compress(req);
> > +             req->dst->length =3D unlikely(err) ? err : req->dlen;
> > +             return err;
> > +     }
>
> [Severity: Low]
> Should the req->unit_size contract for req->dst be documented in the
> kernel-doc for acomp_request_set_unit_size() and crypto_acomp_compress()
> in include/crypto/acompress.h?
>
> Unlike normal scatterlist APIs where sg->length is caller-owned,
> crypto_acomp_compress() overwrites each destination sg->length with
> req->unit_size on entry, writes req->dlen or a negative errno back on
> completion, and rejects virtual or NULL destinations with -EINVAL.
>
> The commit message notes these requirements, but callers reading only
> include/crypto/acompress.h could pass undersized destination buffers or
> misinterpret req->dst->length.

Thanks for this suggestion. I have documented this in acompress.h.

>
> > +     if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req=
->dst)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
> > +             int err =3D crypto_acomp_init_dst_lengths(req);
> > +
> > +             if (unlikely(err))
> > +                     return err;
> > +
> > +             if (crypto_acomp_req_seg(tfm))
> > +                     return tfm->compress(req);
> > +
> > +             if (unlikely(req->slen > req->unit_size))
> > +                     return -ENOSYS;
> > +
> > +             return acomp_do_req_chain(req, true);
> > +     }
> > +
> > +     if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> > +             return -ENOSYS;
>
> [Severity: Low]
> Is the second req->unit_size check here unreachable?
>
> The earlier check returns -EINVAL when req->unit_size is non-zero and
> acomp_request_isvirt(req) is true, which is the exact negation of
> acomp_request_issg(req).  That makes && acomp_request_issg(req) redundant=
,
> and every path in that block returns, so req->unit_size is always zero he=
re.
>

I would like to keep the second req->unit_size check as a guard before
the code falls through to crypto_acomp_req_virt(tfm) or
acomp_do_req_chain(). In case this procedure is modified in future, it
helps to directly codify the intent here that the next two lines do
not handle this case.

> [ ... ]
>
> > @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> >
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> >       if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> > -             return crypto_acomp_reqtfm(req)->decompress(req);
> > +             return tfm->decompress(req);
> > +
> > +     if (unlikely(req->unit_size))
> > +             return -ENOSYS;
> > +
> >       return acomp_do_req_chain(req, false);
> >  }
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt(tfm) ||
> acomp_request_issg(req) bypass the req->unit_size check below?
>
> Segmented batch decompression uses scatterlists, so acomp_request_issg()
> is true and multi-segment requests with req->dlen > req->unit_size on
> algorithms without CRYPTO_ALG_REQ_SEG go straight to tfm->decompress() as
> a single unsegmented stream instead of returning -ENOSYS.
>
> Virtual-address requests with non-zero req->unit_size also behave
> inconsistently, running on CRYPTO_ALG_REQ_VIRT algorithms while returning
> -ENOSYS on others instead of -EINVAL.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE for as=
ync
> decompression, so moving an unconditional check above the early return
> would break zswap; either leave decomp.req->unit_size at 0 in zswap or
> validate virtual buffers, crypto_acomp_req_seg(tfm), and req->dlen first.

crypto_acomp doesn't handle decompression batching yet. I also do not
want to add latency to the existing decompression path. I have set the
req->unit_size to 0 for the async decomp req in zswap.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D8
