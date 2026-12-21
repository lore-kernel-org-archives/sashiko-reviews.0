Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835273;
	b=POuIY0ilGkZiF6jHhP/1bAmV9dgVnD5QofuRUngLLXkZgczCgksojujGDTWXLR3ShrlB
	 GGQy3pW51/9SpQ0iubUnILxjG+YzmAhdhU2+qaFoglSb2YJX3rc/6trNpEKmqHAJDrSgh
	 xqb75dkVUeZsr/LGStTpY9iHRascJl7aaunycNgG6GXmfq/0ag/6iD/30Ft/3C01a8PXr
	 YXgJ2Yqhn7Jk8kAX+4sFVAoWvZcJF+9CWT0q1AwxmquytzvyHBkCrHR5r93UHB/M+asDJ
	 2lGp/oeoyHysIQUSKs5hyUGlHlMrDslymu6OoTlEE5Ql/ET0Jx/U0cYCII+ZWYiEdUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
	b=M/w6Chfq4oICcfg6UjeMyd+L3My3NhB5RLe/2/lChZ8FFzlzC9twLU4zpQX8Y0FJMi9v
	 3vL3cFCcChx13k00l2/JMPbn4bg44RHk2RC9XL23auh66xnzaqCutZxsxHL886W/bLQtY
	 z67AElwc1RHUqVKDU487IUwYlN0oOi4zLzdz10JejDAdrZGhAc163uaZN3b6CGFW4Oglx
	 Gp428CbvihwtA9rPfQgFkcG1btT/Amo3C1I7Cof4zwjrbfE0OCyZm/DsxGcRNZyBmWCV7
	 z6UbGyW2k1RRv26ujDs0AAeD9NQaZD/Ck7QmjXQi8ODOa3V5mC7A5fdWzz1UumQ8tIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brmJPtH8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB28606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB28606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brmJPtH8
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bc37829faeso956181fa.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835271; cv=none;
        d=google.com; s=arc-20260327;
        b=lCGh9st7ZRy1HNkucUENvTw+kDbopIOeVMH4+jdkldYcr7B2oUT1D29dD2+g1Kck5J
         ToEIOtYPqkb6s25hKP2B3O+8SU9RLAI4r2h1uAhP9wFarFfEevtkCafMQeaZqfuhYLZk
         64lH9p3O1Uq0Zj7E3vHtNgukzNrMB/ILb9TNbh0Z261TOE4kM7i5wYfn7L48uxDwL3Ok
         vCdqF/IXOfBnPXurST+tR8nMf2tHjQ24cfBzQK1e75aNxH1/5XHalOXrApNzNl/+LYiH
         1dWQjBImJF/AHzKNdBf7II+PLkbk45OkgrqNiHiyom1ViZFtlNB2CiNPuJK71J8EOEN8
         da4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=rJbZmY8KzLVcTTXnXnVQilLoa0JK70/jY+gGxMfK1juPUDqoDycOl1Cxa+FbHFvYsS
         //1XyqBdFNoKAd5ZKIatMKClJ/vmnSdI10l4Vt1Qh2G/wjHBtWGdkfkNQdCOlAb6FJn+
         FYjCqs0yDej6adnjtgxpPAsPziRZkaGiJPMmBIHcSu1LF8cbIHAkmgMi1vgyfOCJUdu1
         teGtEwrEPTprI6wRhfPc7heSvOKlx88J22TFnno5GPHWQqvZ7zHnrTnHE6D5/MPsh77Q
         VcpC5yo+1DGBbXohIE2jXnnVPcoZKMgN+fbbgW5DcNhIf6vT68V5VaHUkz3iddZOh0WL
         kDlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835271; x=1798440071; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=brmJPtH8X7nVImsZJ1R3D4I5yFEcKrxxfDBIzFTnsEWVUIJHnqL7evz6FAO9bw/9A1
         i+CK3rV+OdUOvvBo6vsVNnXF2IWx0QVZfTg0o2netMwRjNkeAb7Shw2W/aHLVLY/GcoE
         6N+C9+oAUNy1U4vznzCVEMm55PUYWtYNMHO2eKcQK8N32EL6RNcODIElL1Rcp1ZWDAHS
         2QAJmyOW5fKCGZjXnMcygzroPPMGvyXswD4kALtfXzT9XM+qSEpRo6zbHPSGanVjcbrS
         OYSV8svTJYZzn6e/ulMuFW4NvpcItNpu809uZ3hM6YcrwMC408qGFi40f0Lfk6CpH7hc
         6GVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835271; x=1798440071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=pT/TN0eZfTu/C/KpOrouXWxjOC5JHaNuqd3pRDkpT8dtSP3579pmfDIzaYMCvZTaOi
         RycIJOcDpnsxKjU1UAMrCZwtU1sd3nwgCEGvo6giF4PhDBOiAuFHjAs0vTHXLF0kQ7pc
         H3nD1RjEWyQqT9eOWD7Kq6nFIZl99jiws8fesApUT8UQgEIswmIL6i/GMfDsp+FhVxat
         wiQPKKD7Kn3pLSpHEf/bHQo6dYzISy0XStS7KscCwy9k7JGV2qgwwQQNXSjwhvQS6YD4
         waZc0YarurgUAf424ZbYVpy1RVlQQMHRojXbgcy4hNH2jVq0MxdnV7UFJ+sdRiOKutZl
         wwEA==
X-Gm-Message-State: AB4q+uG3SAjFgvS3ZlwIQA9hKqD4sBrwCa4AzE6expSC4G1+Elr7dKfC
	Y2WGTj3+ytW1licCu7MIzX5N3OYcqCDtXcuAknF1/czpCaoToggr0sGTyGQY7zjHGGgSG1cfpZc
	Zp4ajo6QKVmG6hE+ka7IRodOa0o4+O7oA8w==
X-Gm-Gg: AZFdTZeFezpL0njlJ4idN38SFhUR2pKfM1gUiqHdeaAkl9zPnk1QjBLb9WewPoh008u
	xGRou5bp0r/33ebFi/0dFL39KGieOZA8Rd0du06kD6I9yMHcALZOUgUBa6Dlxg9hiIsMF3vMfe1
	HIjqOpPkharetDO5IyCVv1utjI5s1RiM2mXrvjL8MKUY7hbFoVoJq/e5r6wcEecdAYE2Zzb/Qz5
	uLc66Og4w7iLNnLDP8Jbbt7hkFA4ejVmYeXME6C7Usy1uiIXYzHYsN/AArbwMkA5PeyhLrNF9XV
	vMvk96fjVt2Ziui9VxCnvltsVzBMpC3hdQjTZI+gBNIFz6h1l+zqw1Y5GXwtHrmaCTuVxYP9GA9
	287fS2g0zyvjesMybDW9byYer6EnhRc3TsHU40N7TX79fQlQ059U1IjVlm/k=
X-Received: by 2002:a05:6512:3c8c:b0:5c3:a142:baac with SMTP id
 2adb3069b0e04-5c580a8179dmr1393449e87.55.1797835271003; Sun, 20 Dec 2026
 22:41:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272553@kernel.org>
In-Reply-To: <sashiko-outbox-272553@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:58 -0800
X-Gm-Features: Aa3M54rY9vnDFzOrMoWVCS6SGwbz5MvgL0xC9mEgZ_-QuicDbw_IhQ4637sQavg
Message-ID: <CACpmpoc_uBqyiZdLMP1wiOiEQT7G-8C-hwrr5RHdkvEx1QyWcw@mail.gmail.com>
Subject: Re: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> --
>
> commit 2b30fa9a0bdf87b494e6352d867b6ffb81e41e06
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment compression wrapper to crypto_acomp so
> existing algorithms can handle unit_size requests and return the compress=
ed
> length or error via req->dst->length, and marks the hot-path helpers
> __always_inline.
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..48826c4f7e182 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
>
> [ ... ]
>
> > +     if (unlikely(req->unit_size && acomp_request_isvirt(req)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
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
> Can the second req->slen > req->unit_size check ever be reached?

This cannot be definitively ruled out, hence, if Herbert is Ok with
it, I think it is a good idea to preserve this check so it acts as a
guard before the code falls through to tfm->compress() or
acomp_do_req_chain().

>
> acomp_request_issg() is the boolean complement of acomp_request_isvirt(),=
 so
> after the -EINVAL check passes, any non-zero req->unit_size always enters
> the preceding block and returns.  That makes the acomp_request_issg() che=
ck
> there redundant and the following -ENOSYS check dead code.
>
> [ ... ]
>
> > @@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt() and acomp_request_issg(=
)
> bypass the req->unit_size check?
>
> Segmented decompression uses scatterlists, so a multi-segment request
> (req->dlen > req->unit_size) on an algorithm without CRYPTO_ALG_REQ_SEG
> silently runs through tfm->decompress() as a single unsegmented stream
> instead of returning -ENOSYS.
>
> Virtual-buffer requests with non-zero req->unit_size also silently execut=
e
> on CRYPTO_ALG_REQ_VIRT algorithms instead of returning -EINVAL as
> crypto_acomp_compress() does.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE on asy=
nc
> decompression requests, so hoisting an unconditional -ENOSYS check would
> break async zswap; validate crypto_acomp_req_seg(), virtual buffers, and
> req->dlen > req->unit_size here, or leave decomp.req->unit_size at 0.

My understanding of Herbert's suggestion is to add an unconditional
check in crypto_acomp_decompress() if req->unit_size is set because we
don't support decompression batching as yet. zswap doesn't
special-case for decomp.req for the same reason.



>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D8
