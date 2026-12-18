Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600905;
	b=XJFw7/zvsLE7OCQ4XJbOSh33bcsIFsag1zK1EmlhcGh1WR0RBgpNDFXM05Qmlkli2V0Z
	 igdV1+C0KZBTjEOgcBC30RMAcAoC2a0UiaLE/3YYUcVOPgFCxQ46OZ8uOF+L4k76Z0ee1
	 jCUJiuKkEiLSqNsxEPX5NlYZc0q8mIszckMIe0gkklEGhHl/cQZXL/Dvl7zNUOTttsmAW
	 gOwethfafk+2tafH8KuNYnkMf0znUcNQxzPf7l5m14872iB7odH9NzaIlpn4dR9UoiLyU
	 ztF4L/j3E5NzOtX8JGy/fYgAfjUm3olpllb6owNDoGzdQbve91QKje+cDDNVt9kyM7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
	b=lg0Izn0gi1GcYwW8TUpA09VuAmYmcLLwbv3VbYtuwOCtsTYatgj+pcOiHLkn0ytBE4bC
	 aT3sYhxKKf2fIZaSPwx6+liM/Ww67WTlJHJoks/6vfX6SfHpP+9DuabcK7jZj5SHv6ag0
	 7tYLpiBuT2SQhhfd35CM6IrE5tenvqnbSCuEKIjl6NHyPKYYHDEQLa5YpaTghr/tKbriZ
	 iV3BrDkimfRtUHmVyGxTYGmyoMURNWcqYiQxYEAjDj9wfnebaa7NGTRjMJ6DmQ/Em+5V2
	 TBcCtOMDEol4dj9VMd0nzqZdv0W6nooeMUzAhwDAsYvinRJnpdIfSnIBi0uOtSDRC2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBTAgviP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30C606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C30C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBTAgviP
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-58041c193fcso859812b6e.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600904; cv=none;
        d=google.com; s=arc-20260327;
        b=i804RBzpl3GKScLSQcJxWVYr1tY6u6BZ3F62PJhRuGjLV16vf9gZ2ZZLJhTc4bWero
         xXRLHAP/h/J2AxUps2FukfbExSeUjS+tthqGuWxAuA/FKLsPt0FleTN+s4FUz+iWjT78
         ZlbNrOfXACV9XplQ4OK94ktnA0/u3uPIR0Yj8qpwcu8Ol3CQyseMdsBPKK3GJKkgA1Ix
         E8M/6AzylvI5wFAlM3KzU9ydITIaB6f3o5WfopAdwNTkKo464fuY+ih7FnlulMXVNk3A
         ERZePeM1oL0HG9W4nVsb5WtUqdur1Pg03WFGSewY1dyIddjNqJXZiPTZ8YhWNbGV0t4n
         mGbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        fh=LrM3G6RcmBZ425pLRY8E44TM1XcCb9gU9D3viVl1X8E=;
        b=k3dIrDNP/JFmNI4jHZXKWZ5BCWt/WfWHnBph5+ppO/5S1t7TYStwCOdlR2h3ZSjnGf
         FC/cdfzlOnDSxPNrJLz0cW724eVJQzbDseGCpGve43MiGDvjdeEvQ1/RJAJ8aMReacjf
         JyCdN8gA7xHFunNingvUvdkXxwptRh3P/5svFEqDRC1Z7jrbtqpqF92yKv5HSTl0Q+xP
         4AeaIMwk0iREPp8q4zC83231Y2VB4x9axee8XNtzA9YO5Tt6yuEVYZFusd68HRoLUfAi
         0OhtDoBfJhloGLb2CjZOD6mgNZMxYSdVeiiHrv/99ShT2KS4GeVSelDcEk77UXYo1XEp
         ybvA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600904; x=1798205704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        b=xBTAgviPgv3N3W0uJKGqq5Lsv7mh2UOaT8yzdhl9gkpx/8AbhxM+vDcfF63S60Bsce
         I3zUZHz2qZesFcj0VBRzjyDE+DfVhKl6YkHk4ACkvU6MGyR6AC8AlBJJ/X4UXk4kEXcM
         wxEF1rOnoD83WKqjrOwPy2eg3nnhEcBMJPZGHP8uDAi8KXo+XvSbeD7mZgdEaoQzDfHg
         245jBfeo84jhf/glwdX6uFce6xRQhWSPKVlGOU9OG8w53Vja8zCyzPnhvf88Zmaw6vbA
         gOpJBU3iFBnodBovRoS0I1CGAwJuQeLQwMsKrpnE26YVgm7kwtNtnw4KSVXFxOuyjqY7
         iXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600904; x=1798205704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        b=eXiBPy3ts4Z/gfcHvT+7SRfH70yiFr7NnpGVl198l59Ka0nDFvfNrKCiSgtUv2Po1U
         cz/8moGUnWPmnP+Gv7KM/05MbY+uRaLtEuoSTds7i6oOccPy8rCzBhyR2uv7txGo11uJ
         FD30L/EUAfCda/I9jd6R1rVPor3xg8vZ9f0uH62vtHEWAuBMPnvjNzvfnqiWINm19GMA
         4EUhbSlPetC3WEvvOIi36g2gVYImyEgo+L97eMX/xHJ5i0UVssxCykSi7jTGKfwJ3mku
         ej3xnyatfzeSTfQX1sjGwPxX9crrH2o4tJHIV3TE/tL2b6/jZIh4WI7YgfEnEjnWXPHn
         sedg==
X-Gm-Message-State: AB4q+uHECTU7CvEa0RY7b3NFhn5frR4I0zIIniu/jeB/jaPTLM7kNrWw
	+JzKD38V3oH+rIowJwBcHOaUHyaxvFyCqOCAOCHEPsTs9Fg+sSw9asLi9xPuK1TYbD22BRiLrmY
	2PWJHBOQ1a31Wer3WNVVr84fLjFJuvMRDv9YtWIg=
X-Gm-Gg: AZFdTZekrRUCD/5wSe7JZaIQQ8JgwAZsFIbVXkVjwhTcopalnaO+lwpS0mDuQICi13d
	wttrgIeVHQAdI60v7ObQITxkOrSHgwAfTKC84JR9RdqutDrTITm3nq8b/w138JVu4N/0K9jmDC1
	oEmnPpRHQ2H2LjrtnSX9M9Bgi621fcGtD8AK9HqrfsTOklkzHqDiLKpESB/3UTGo+gbvTRs4ZRI
	4y7FItlR549rnj6E27rQBmFJ9oGVft+zroLgS3mmFQMFSDYibXOJxd/C/QnjwdrqchfQNOvHD9I
	ecyG9HSmrui2g6ZFTId28myACMkNodipXYpQrQDzzqdfpbmvLkQS1SkXjA6IGPZALV4VtXly89m
	mLLxMkQNc9eHfcatlWQ0uEUxJHtfX2zVR3glr1fpGQug/nT9w9oDIcqy/Lu28rGRVOJT30tRwsP
	rdSVrM54OgptwuaZAmeCcziuw=
X-Received: by 2002:a05:6808:5086:b0:571:76cb:b4d2 with SMTP id
 5614622812f47-58272131890mr3742274b6e.38.1797600904558; Fri, 18 Dec 2026
 05:35:04 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com> <sashiko-outbox-277727@kernel.org>
In-Reply-To: <sashiko-outbox-277727@kernel.org>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Fri, 18 Dec 2026 21:34:53 +0800
X-Gm-Features: Aa3M54qLnL51Blvl3uRV-22w01vUtuxtTe3RCS5rbQDky2mxXAB7hZJL9ProOGA
Message-ID: <CAJsYDV+OMVYi+=E4PNwbbx8NkRgHQQene4yO_27s8ERMBWRn7Q@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: dw-axi-dmac: drop messages about missing
 APB registers
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for commit
>   32286e279385
> --
>
> commit 4b28aa32806fb20b24efee463b026246b4c3fbce
> Author: Chuanhong Guo <gch981213@gmail.com>
>
> > dmaengine: dw-axi-dmac: drop messages about missing APB registers
> >
> > Only platforms with AXI_DMA_FLAG_HAS_APB_REGS have APB handshake
> > registers. On platforms without them, such as Sophgo CV1800B and
> > SG2002, dw_axi_dma_set_hw_channel() logs "apb_regs not initialized"
> > on every peripheral DMA transfer. With debug logging enabled,
> > dw_axi_dma_set_byte_halfword() also prints the same message.
> >
> > Return silently in both helpers. The absence of these registers is
> > expected, and probe already fails if the driver cannot map them on
> > platforms that require them.
> >
> > Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
>
> [Severity: Low]
> This fixes the error-level log spam introduced when
> dw_axi_dma_set_hw_channel() switched from dev_dbg() to dev_err().
> Should this include a Fixes tag?
>
>   Fixes: 32286e279385 ("dmaengine: dw-axi-dmac: Remove free slot check al=
gorithm in dw_axi_dma_set_hw_channel")
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-d=
mac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com?part=3D1

Argh. I forgot about this one when preparing v2.
I'll add it if v3 is needed.

--=20
Regards,
Chuanhong Guo
