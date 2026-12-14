Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270001;
	b=Cmve9FZGnnRiB+J528eFcE7AkVydDiaaTCeH3JSS57bsnyW2cMlzkxv3nBP8eD3eEAuw
	 lYBZ9WNPdF4+eQlwymKA71fC0ohglku7tHTaR+jgq0rAqpnBHXYcI3aDMzZE9LTQYxkEN
	 bvFTxw/yXVxMRK2caiBcgdf1jfPrkoAvO8WSTZ3B4V503td2aghEOUioqqidgyGuA8zVF
	 THH1YvKX9oLaeLmDmnIiLGnGKm8U6wKHm5wEu6ehYnIznqjhCsQ33SrmzIK2TQyxlfzA1
	 LO5jlPlBF9tnVS4i/+tBGH0/PdEvHfdVnokfLmvO7DZMDTE+Lv/GQvdsItT85/0awRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
	b=lOAq08x22ierwf86OVkg+EGFLgXZi53LlZUHU7V8jDbWgKP6ZXSSya/7UrjcVsas6hWW
	 M8Z6/4G3qD0zj8AAGJFquIjJvp2H75/FgXOGQJ1ZoBx4leYLcCJMPH6lsdjMm0VXg/6Tb
	 5L8qhMhjoHd6ovBAAufsEdnXqtYhInsFuGJx366OsoUUrF4KyeedoFnIRa3DaJ9nC9PPG
	 tuMUjrRQbgRxBOFqmfZL8Jfp/U9YgN2/ChrlbnYKECoL7c1T6b0UTgBZBHABTGcjyoSHP
	 u/d/YkISioVlsk6jcOX0wyFTWDcIyMPh/ia8MUcmlz3MnahWbeegJE4UM8Z8Zc+WSqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTUouyq7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975A2606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 17:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTUouyq7
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ba0a93dc4so76044eaf.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269999; cv=none;
        d=google.com; s=arc-20260327;
        b=KSri+MjW9AZRetezrGlkPBMh5/dZIezMrsRadCKS1YrukF1TUO5aJQEDZklVX9kli2
         X1baVO038w5Jcq6SBXGN0e+5oliKFN3Q0nBcOfMrkkVGmvwY+7Hp0gbuMvoh/VmGX4n+
         X3ZiqznyQn3sdm40oaLNNhZ0vac1l+9jxI9qZdaNNKbMMhGIN/YKICRnBS/7N7dXO1Em
         F+Z7ASPgxzaCcBpv5bbUUOmcD4+/BfGOcuoqON4fVsSxT2B+5OcCBhZG0CqqXA9LPUOX
         1mwfHcFeB4Qun77NPncEmDGpy8J4Di5kbTO7HuUNPTJBRU8yKRvtwDhyXTWGqZ3bSh7a
         ptKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
        fh=AoerlRDiTmlZYbLNNRMt8tl7d45/h4ixtrIZ5GdDFGg=;
        b=P5a1T1yho1zISLejODxAFgeZHILC2MnUVGEEUwDqugjHBdnTUA9lGUvejAaP2qHRBj
         g41J7ZEwZS2anLAfwHmDzQpEW9UUeM5R6M8RqPeFru2ClZ29XaVOICyaXqxrNbxZVIpW
         vVCtX5muhct051mr3CVjgYa409eh3ZApIdnTERUB7AsMnJtJ4krikKdYa4SECIJFBEI/
         DgrCoNenlUdbw36IfIh7Rt1gp4Ilzk4//CRHWLl6snFxnVfcju3Ei02/01dpadljK0n5
         oe5jrzx6xbG3rVEKIo6CZ8LuzR1AwnuO6PhSFluTvhS5B4QvpRW6PBC6ZEITzmQ49wu5
         02ag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269999; x=1797874799; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
        b=KTUouyq7Q7wc4Mmkl3cTxIgX8mAh0wjptikmlfYch5G0bJL7xVarzitcjg21n7KNSC
         /YPQdvvRHeG11TAkg5s2qyGD/GKtQ2bDQApTXyURd1DDIOFwv/aloMmPJph3ZAnJNSGJ
         hLyMaWiux0Rmhn+8s7b868vM/cmd+raTUfgt9ZhCzVmHhquPWM1pol7Y0NGVt/0rmbar
         pJqUKtZ83Ys4Z+TgJuVQrkToJimhjQ5PqPNAvSp8FhV3KVNygkCmEbYWgxzAjj+hjCSK
         +PoaGhACx0tfJMsYsqheAhTnUNu0Sr8ydQK4ntECFvvebCd6/VaRGpSvcsK56LXG6oDl
         P/zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269999; x=1797874799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
        b=YsNvAmhFEBYCbWcwbDoXLx11OCrwiuVIxjKmfE6JsQcVdBWuhkV0uVNOn2y0mpa+Lh
         twCkPOIiVzctVGSruEIlpFPzss99oA2TbLklpcP+eprNGJKbXmwUMkuv5haEwWXUJBxn
         g8YWWdFS0rDuyAoJo6wmIiHdoEg6LNKRghEAz9eorASgheSBSkxDg1CtIMmWhEIP49tl
         iqXCy4SBWMEHCkagsMPjwHxQxURfAgP/y9FEDMfRT4n3ESzs6OVM1WjVUaeRtH1CnOX7
         h3Eu3tiaDSwcwro223w3vNhdylIL2mr1bHJ5VjMkREMCfKKModY08uAuLChy55NvvuR6
         W5jw==
X-Gm-Message-State: APuU4Z8j0trcmPF+vYFjssdWx5THi8spZ5W+ArT7WKhwNti7tMtPaAJ6
	Co71oyNoYjQAkk1AVxOYy4UZV+4eg+0UFmKJprSpeWWDKsayD2lOVL1pTAUg9MVF62Cut/fWr6Q
	EGk0o1dVYOqaZx236FV0tFfcP2CknUAfhAA==
X-Gm-Gg: AZFdTZdix5HCdYN++a2QC2gH4Lc5K+qv0yPi/7hRjEk8fnQP9uYCijbH+ToefZ2MOK9
	JTOGB8Id5B28nH3J7SLM6ZoLyaiCI3hvUw3qauI5/btmWApEhyBue66xVG4nVzmbY1iMk+Vzo/z
	EEamTX/bOo6Gg3H+K+jTpAf0GenfpgIYEgDdjEfLqE3V7LKC4mb3GGdkWKOzmwBMklOvObubYUU
	HQdm4oz/idYZEYR+oHF92SdvGHPg5ZHMvM6BDqouVRQztq2AGkhFzum4AJzLvYaVpw5J6EolXyd
	ntoRu6JKLY8ak2mOX0Hp3sdm5ZW0mUXgepYWs95tCfPQdqOp+t5YqVCdCD13WtkU4Mi7lAvY6F6
	uIvuBqQnfHhYiHxjTXW+mWtaz8nPcuzSmlyA9OFdjs5bmb/9KwN6En1aCJcw+FaNCIG7dndmXAX
	gAC5DrYm+QSZJHDOjwfNYJ2BjLNcQhlU82+T2QHN8Ko8xpTcDmcJPRQK0CvHA=
X-Received: by 2002:a05:6820:c7d3:b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71c5b4ba555mr10323606eaf.2.1797269999502; Mon, 14 Dec 2026
 09:39:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-2-alexander.deucher@amd.com> <sashiko-outbox-268982@kernel.org>
In-Reply-To: <sashiko-outbox-268982@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 12:39:45 -0500
X-Gm-Features: Aa3M54pYOqfXd6D3F7_HH6H_FZR2noeqKjYIHzro_kll-r-cfTCCSw0VPKpkfyY
Message-ID: <CADnq5_MD-2UYAtM_REsDxRfnYAk_ZcFwR1hj=hdCuWa8vZYVdw@mail.gmail.com>
Subject: Re: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
To: sashiko-reviews@lists.linux.dev
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: sdma_v5_0_mqd_init() passes 0 to REG_SET_FIELD(),
>   wiping tmp
> - [Low] drm/amdgpu: sdma_v5_0_mqd_init() drops IB_SWAP_ENABLE on
>   big-endian builds
> --
>
> commit f73d29d91f28dfd786c158f20b59b7b58eb0324a
> Author: Alex Deucher <alexander.deucher@amd.com>
>
> drm/amdgpu/sdma5: don't access registers in MQD setup
>
> This commit replaces hardware register reads in sdma_v5_0_mqd_init() with
> explicit field initialization for sdmax_rlcx_rb_wptr_poll_cntl and
> sdmax_rlcx_ib_cntl.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/a=
md/amdgpu/sdma_v5_0.c
> > index b5b347b7b17ec..4693e32d6c02c 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
>
> [ ... ]
>
> > @@ -946,8 +947,10 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device=
 *adev, void *mqd,
> >       m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >=
> 8);
> >       m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_add=
r >> 8);
> >
> > -     m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_0_get_reg_offs=
et(adev, 0,
> > -                                               mmSDMA0_GFX_RB_WPTR_POL=
L_CNTL));
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY,=
 0x300);
> > +     tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POL=
L_COUNT, 0x40);
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, F32_POLL_E=
NABLE, 1);
> > +     m->sdmax_rlcx_rb_wptr_poll_cntl =3D tmp;
>
> [Severity: Medium]
> Should the third REG_SET_FIELD() call pass tmp instead of 0?  Passing 0
> wipes out the FREQUENCY and IDLE_POLL_COUNT fields just set in tmp,
> leaving both cleared to 0 in m->sdmax_rlcx_rb_wptr_poll_cntl and
> misconfiguring SDMA WPTR polling cadence and idle poll thresholds.
>

This and sdma 5.2 are fixed locally.

Alex


> [ ... ]
>
> > @@ -957,8 +960,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device =
*adev, void *mqd,
> >       m->sdmax_rlcx_rb_rptr_addr_lo =3D lower_32_bits(wb_gpu_addr);
> >       m->sdmax_rlcx_rb_rptr_addr_hi =3D upper_32_bits(wb_gpu_addr);
> >
> > -     m->sdmax_rlcx_ib_cntl =3D RREG32(sdma_v5_0_get_reg_offset(adev, 0=
,
> > -                                                     mmSDMA0_GFX_IB_CN=
TL));
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
> > +     tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, =
1);
> > +     m->sdmax_rlcx_ib_cntl =3D tmp;
>
> [Severity: Low]
> Does this drop IB_SWAP_ENABLE on big-endian builds?  Previously
> sdma_v5_0_mqd_init() read mmSDMA0_GFX_IB_CNTL, which
> sdma_v5_0_gfx_resume_instance() configures with IB_SWAP_ENABLE under
> #ifdef __BIG_ENDIAN.
>
> Without setting IB_SWAP_ENABLE here, indirect buffer dwords fetched for
> SDMA v5.0 MQD queues will not be byte-swapped on big-endian kernels.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.11=
959-1-alexander.deucher@amd.com?part=3D2
