Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796011356;
	b=o0wlQS4XxwPTH8PSvoYauiz3VN/v8KdGMH94JpoayvCZZHSrMB7hoNpXNSYRZecDab4a
	 xGwwwlJ5HB9KYIyBwcZzW0Diz25h2ZtLk+sz/R5tzdI7LGUijcEx1l+y4eaZooYwKneXo
	 5Gd+/ZL0GX82HdDfNknhBmZDyGtC8L4JuPep82C4dQbRMXFWWmY850kC7v0bgMtNGPHGZ
	 AX9ofzHhettbyNvUvdfCEBCe0MzVaiOaALhNXKTfdVJfc9sFF4UERTwnljDS30aLvl9OB
	 5a9qehleZH6K/+76FyN9v2kYP+z0K6HfwEX7z7PF3dFw+fvHuwLWk8cAc09TBTOm/4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
	b=tRJ/mPRSvKhXp0MIe4TJJmgQB9Wr2O/b6cjYUUKIHECj1uO7SKznw1z+wTmUZDkrGExs
	 iayLaB2sNZOHwF/mlG7q1uQLpRY0CAlwuy+/o4vvxNgL/0U1TWicgzdOMRh/8g27cJ9lK
	 n8oi5IjJ9IK9hGFCNgjDkMfTwyvS3vF2ium8V5O2a6MeXaM0q/qVWTESrQ+2Yy/LhD+fA
	 +FPCzHeTNhlqKGkIc+lmUyci/gHepskr5VYoDI0oVGtkg6GQQQBo4mjdWBcpdddP0u5RN
	 7iFzOkgra1Cuzkm3HTN79Rv3V6XMxDwU1woh95L+//YXW7vEVmpv49Gx20r2tY4Mx1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+Sr6B90;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB818606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 04:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB818606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+Sr6B90
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adfc004920so96396891fa.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 20:02:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796011353; cv=none;
        d=google.com; s=arc-20260327;
        b=RUvSEdLUaluCkn/2NIbJNVYHHsOJnyuiqynZilZJosmJ7nEG2BAOhFdPPRV4cpgq/r
         JurntAPS5vtuEUMb6GDhSCJLetGGmUQz6gf+FxCRnJmzDQHmgI5kCR6v1/xLgpeCggGb
         iwkbOyTppsKEaeWKhe+yRGRzi3DtnC/mqt1C+AS2zWznWNgH2kqR3zMWZ0FF7nMZAkr9
         xWQ6NnfJSDc6zFcVWiTmMXb6Jb+q9Bt2uFrNjZJKUCCeRxyowZSgo9aKLVbRPGzOtF2l
         13ow0aYoRj8tuOsNmaO6+njQd31IkFcOH1RVM4HK0OcbcDYTEpvG/pcE73rrO4vwrPZj
         ec4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        fh=INjNmmHA7ztbj5+a+SXdF/cS9e7eP5VrVRtcqQVr4pU=;
        b=oi7fW2rHykoJo6o5dzZ25oF3gr5wegcbDRFssAhPL4365j2vqJYfVWvPzvA5uyVIss
         G1hrcm+mjut2tf/2Nd8sOxlryqcyK+W/LBzHMaN6WcvnIIk9AK6Hn1iU650O55UlHaMx
         V5xa/H+79XW1vDA+E3llHs32fybRKcaRmtmsk6BFe/0gR8xiDnpHpv959FLthO9OxLEZ
         3cbspresmigXlQDhq/oiIPqi030ut3wfbB88nWKAi8dZXUvRw3EqxbwSEdsl1/H1e0Qk
         WDEApiCuGkwO7lr1vJLi5/WEspUQthkjpURcBKgZPgqyjVeYHluSgl891WFHd3GtcIFC
         2wGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011353; x=1796616153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=y+Sr6B903mjgfEGb17+HfQWlYqJqrM/tfi1TdhBQe3c6YnSwyWcSydt4UCs8IXMcB2
         P6zbhEcM3tHLAtnRAuWjDtEbgr1yZcVgEsj2r5MS9kPE6C9r0cNob0NZhhkZt9H6JBlb
         Yfucwc523DFhqSSVo8AjRZdBsVJ75s+Uh/OUjhDP6mEkAnF3ihPmdk+cOAfiRF8g3eVX
         yjfGGrBx9zau3AdP9gx9o75DsPRF4gY6WWto6uPmhhuKgaQVhvuSiXotnnH7+dDZmJOi
         C+Cywya0dLsIWGwGrUxUBoY8UZIXMQgkdf97Ry30hKle15wKCJ3Xioa1gvuV/G35Jckk
         KifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011353; x=1796616153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=sLr4zHtsflXrD0JanqeRNaIVBP1b82vbjjEJlSW+gjN5O6XiEZs2lwCfNmjR9Rwr1y
         8AcM1AUq+sPH5WOFuQelGqOxcKlMXiBLwj7bxNXftw/j8WgCRPdkbq6xr4g84WxtsqZE
         Z67HnUs3Y9Q5T5LWxb19JGwScnmMOGaZEXXzDEsTOcIq0WbkfptYG7opLcsCVhOGoQEn
         lfBbwjLao5jmWTWByaK4+EZ0wINKctJLcQL6yF0inEYvFjQ0q6d9NqXd25CFO3pskpDN
         UjGltVGqLoYdTLP+cqrmnw+L7UreMANMvMbZyehFlmgSCII/y5wdNaN3u8EY17nZYpbQ
         dd6A==
X-Gm-Message-State: APuU4Z/9Hq7m9o41e0yza2MeuckCHX5PSV0YvT3l7wiUlTHq/4bKEbAR
	iOvMKumvmzDg8kSxtOsXrXfHLQEwQWNR8PQJ3B/PSDI+k22nVIynKsdhq29Jz2ZbDOFlLTTtvG/
	Bqv55fqW4dxIDyJeMBB4TVcaFm6dUCTs=
X-Gm-Gg: AZFdTZdKnX/fnmDjk/VlDWD8b2Hp1ianYk0wZoZJ4nBLDh3XVBaFiednnhBUR4G3Blv
	J5cqHhBqsVndR7be0xZ5KzXxfMcSBabuOu6VUqSwIBS01hSj7HyxPsVHNSwDNqIMZe0NCF/cUZh
	ZCjUIOehlL/qfc9g38mCz8QXf4cNxb1E8X6FAwmXVn2/8iRn9m4O9MWLp41gkJti6yvFAT5+UFM
	ONPRNzhSTcJTAWtjUG7NVXoMSWvS0P24WZ/1QkwsdfGmpCnYH/LZhjT7FX1DLIMZNaZnsO2vw2X
	07Q179LTX1dvIlxPX9MO0gc2s3lCNfAzmQa73WnJdoqmK80ZhARJi3NGUMk1d4c/uWFx77uUbU7
	nHIRBhAyP+pUoKp8IGeQ+V0z4iBEAE6fNZDje0bzB0+bbh1sNtav5V/F+aA==
X-Received: by 2002:a05:6512:224a:b0:5bf:a287:dabd with SMTP id
 2adb3069b0e04-5c1bc801218mr9570308e87.36.1796011353178; Sun, 29 Nov 2026
 20:02:33 -0800 (PST)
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
 <awfGfqMK8FfrMNvz@gondor.apana.org.au> <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
 <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
In-Reply-To: <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 29 Nov 2026 20:02:20 -0800
X-Gm-Features: Aa3M54qHUGDMPm6fFnNy3-MFpd_yf9d8MemkPrO2GhjZbMxR_XMMrfD5heJLjqc
Message-ID: <CACpmpoe7MWgaJS1KVFqxAS_xOD+cY0XY6Dz8dEmZGCQ6kw6p6g@mail.gmail.com>
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, 
	linux-mm@kvack.org, davem@davemloft.net, linux-crypto@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:45=E2=80=AFPM Herbert Xu <herbert@gondor.apana.or=
g.au> wrote:
>
> On Sat, Nov 28, 2026 at 12:41:17PM -0800, Kanchana P. Sridhar wrote:
> >
> > > Also how about moving these API guards into the top-level compression
> > > and decompression functions instead of in the shared path.
> >
> > That is a good question. I think it is a matter of balancing between
> > code complexity of the top-level compress/decompress API, and
> > encapsulating some of that complexity in acomp_do_req_chain(). Would
> > it be Ok to address this after the patch-series is merged?
>
> I think we should do it in the patch rather than as a follow-on
> because the same problem will affect the driver-side too.
>
> Either the driver will have to do its own check or it will run
> into the same issue if someone decides to call it with an illegal
> combination like virtual dst + unit_size !=3D 0.

Sure, this makes sense. I will add this in v5.

Thanks,
Kanchana

>
> Thanks,
> --
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
