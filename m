Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795898493;
	b=pkwpJ0WVJ259A5tORD41eVFon9eG+lSYGbL3Rx2IJQ5quZGS90IbD3FtJ7hBa7ORP+qC
	 G7Lap3NwVPEmkR84eXW40RdrYtcL6S6+gmTlxYsQtzxHsG2QfikvhXSnVPjY58C1V38p/
	 it+6KW4gOOBtMDGlkxjCs6OrQf6+/9TtFnxLGtCiLpH2yz+AsMa2mnSeOzG6Gv9t+levK
	 p2FQUL1sWGtmx0yz5M+ii/R+e8lpZbe/Qsk+WWGnFn6N2EHyKobH1TVf5zQ/J6cv5pmmZ
	 t4CjqlfN+QxqemXKlAstwbrUuzEL6TKdFoWFlOO5NSs9YegJ/1iFOOaVqz/NFOR73rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
	b=V7ZB1rSbqOJjuBNRpBGATw25kHhaqHtEjleLzGDVIkeaDZqXLGScVDtXwgUQSJ87OSA7
	 ESCSAs78BRJpezXAq6BJGBCWFWhpFEeC4CfNJjlifNaz9/lryWjasyii4KwtCwtthI4/S
	 KQxLPdZNRgX3n6hS9fdvjqjtJNaCaXzuMSLHGBGWt5lrF46duQwrEakaOx0jSIZvR3Ho4
	 lSiR3pTvgxlFwTOTlMLiuACE29TwWkjK41YpD8HURzuqMaCX/QtAyIfU+uv2/SfNo189T
	 GK5kkMM5GEzHakcEdGIQ58mEJc4iEXTj9ykP0URaJGJHDTipfMn3U1a56kgZrjqeoDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ss1jR8uf;
	arc=fail smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B44606A31C
	for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 20:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B44606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ss1jR8uf
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c1b8120565so5845431e87.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 12:41:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795898491; cv=none;
        d=google.com; s=arc-20260327;
        b=d6F9eQU+QV61xo77J678AefVWXEyD+/quBI/YA4LPcrnHemsnRdbFnf4rzvjGV8PlF
         yYnkddSXG3ReoUoiHtguXauyZi3ZlUZQmUX5kUqnlTn6GPFya/6Kqx7qkg5bBrIF1Rqp
         OVvFE4d2ax7ldM2POOAvnp0PTbKXu+8otVcsAqW6x0/SOVAD4cLloOZr0pViH14/1UX2
         CQr59GMYtZA4U02yR6u/beof9LiIVFLhiIZUPCM+SOeA4lMa6VUNMPRQ8xgFS0DU6QOH
         1SspCNOOuMvPfe/4vI3PorjAjyT1OJmBx6pintzJj5iC67Q4Z7+GuXyvasZJoXnHgxXL
         fD8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        fh=INjNmmHA7ztbj5+a+SXdF/cS9e7eP5VrVRtcqQVr4pU=;
        b=ObLTjf//8WZ70qag+6S2yl3FCBsWo9H/52svQOZDmvDQ+wIS2/uieKl0Z9kTf3D5Z+
         7u3n/OT6zIkTdQhnJsZfF7HT3AIUgnc6S7FICiym1sqF4dwRCM7KfeKo4DkzHj5+zeWR
         9pKY5TeL/QCMJdmum0klgwTMJc2FHL0thyDk64+foYCSTYYFvtS6RpLQ4nJQJiYhIgI3
         ou3K7rNEgdJDh1IoOWfjV7TEBPV9EyxrHE7zetVCTRTDQffyeIv+lcLdsbO+PR08SyUl
         4pzbVf3FH+3uUmpxTAOcYnW7/X3JyxzZYBYkgHyj023uz4wwZ93WhFWxZVhaWD+yzCnq
         kZ3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898491; x=1796503291; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        b=Ss1jR8ufBuSqp4srsesebL3PZjVQgrpjJBLwQOzj+9OaZQMiDnyQtjicJtp32FDEdr
         wbJ6Dl3yOG6/NJ11HYd7V7lRtqx/Oq7/Zd//pyvDtrwrsNaEixHk6tkBZ3Tgy1xih8te
         C9ojkA9yzuoAPhwso0PyYYprJlk646BfyLeDcsHOHYJZZOVHKjbUwTAxz9bUyRoydaNG
         cZTf+36anLF+AG17VKGhgBbQTRPjjhXhXueHOOUIueMvMi6la3lnAgidkMHiB24bI0oC
         1e2ieowPJfegfqSasgaOz8K+mBK/wviGreLt2WQEjv9/M7pHiqiAs6zXa62IkpXmRgBE
         rggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898491; x=1796503291;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        b=URdIXchVwNFN0BrVxf5N9+WuzNJ0x4r0bUmL6zhKQaPUQmmV0PdrcvgeYgV13oRYUf
         ldOSiwDV+DUnadvUVNwA0h0Q/1Fv7NF+hvZZl6DY2wBFyqrwB9PZH9T/TfTtXpZYRZ8R
         LnWdcmcR9guDj8hsyWysLgrMoQZv5+7I4FgtMZIs8JVk1V+Rjfcf7PZAaOmnTmuc6NGd
         5wkoSjA0li3XD2x4Cfh7D+2ki/F/GxaNmwmfTqUjZ/vzQgEMRQoSjrsR2xZaVr7oNyMD
         L6oNLoovCWQJUQWaqLfi4Phg9xjiLhXRi+YyuFDJT+aie2bt9JxCbbRD+Kh/52AT3uvT
         bCRg==
X-Gm-Message-State: APuU4Z9W3aaYfXy8m4Yky96xod+pqoPv21x7TONKsx26OKTwM/UpHrru
	PxQ0+ahFyTk0nDcuRzyXBWfWp2wGoYhdz3XjA0W/0IMxKuyA2ik+8QcZwSxNJGXfn/Z7n6PSzfl
	PVrMNcczyxDyLy0FX7gcyu19ZHoNC0Q4=
X-Gm-Gg: AZFdTZeHtY9eEElVUgcYagCNKyd8dqy3JPu9uZkb+fywTkztdi3YBnHqk7Rz72vcV79
	6cg+Yyb18bFXwgFfWGH3J+9jGgLUdVW7kVzNYIsNi+/0YYtg8MEQ87bJRI1LcZSo4fkSwN6d2ef
	OSDXHcDVcWE5gRWCzi2JCwKcbjwmTvftnBxSzT3SzDWl+m/4Fgj6t96zoff/fiMP6fPO6qC/Smb
	9wqJj8ByYuYFT96LraiWUajS96R8yd2vozqxlia2Vr/i0tCPzEF6RSyuxYr+IvNxrN8v72lQcqM
	5KwMnX11NMFTixkKiSKt9tq0mt+G18kc6WbSAHD5MdwKc8LF6WCYB7lFqKsWCWrIqbNqHTobfQT
	TLxdXxrzatkEGV/lVNt1yC/YEC93zF+ytfn1P
X-Received: by 2002:a05:6512:118d:b0:5b8:f0d9:98cc with SMTP id
 2adb3069b0e04-5c1bc89f8c4mr8823227e87.61.1795898490709; Sat, 28 Nov 2026
 12:41:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au> <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au> <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au>
In-Reply-To: <awfGfqMK8FfrMNvz@gondor.apana.org.au>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sat, 28 Nov 2026 12:41:17 -0800
X-Gm-Features: Aa3M54rfvpKZ1iXY5H7PkX-tex-X1QEjTsDEgPTNOAO6bTrgL0ONAnYpnjSJHdk
Message-ID: <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, 
	linux-mm@kvack.org, davem@davemloft.net, linux-crypto@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:41=E2=80=AFPM Herbert Xu <herbert@gondor.apana.or=
g.au> wrote:
>
> On Wed, Nov 25, 2026 at 11:08:20AM -0800, Kanchana P. Sridhar wrote:
> >
> > -       if (unlikely(req->unit_size && req->slen > req->unit_size))
> > +       if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
> > +               return -EINVAL;
>
> This looks good.

Thanks!

>
> > +       if (unlikely(req->unit_size &&
> > +                       ((comp && req->slen > req->unit_size) ||
> > +                        (!comp && req->dlen > req->unit_size))))
>
> For decompression, shouldn't it just fail unconditionally since
> we do not support batching for it?

Sure. I can modify the decompression check accordingly.

>
> Also how about moving these API guards into the top-level compression
> and decompression functions instead of in the shared path.

That is a good question. I think it is a matter of balancing between
code complexity of the top-level compress/decompress API, and
encapsulating some of that complexity in acomp_do_req_chain(). Would
it be Ok to address this after the patch-series is merged?

Thanks,
Kanchana


>
> Thanks,
> --
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
