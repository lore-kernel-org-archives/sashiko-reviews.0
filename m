Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506316;
	b=Y3f/YsMcFKAkwg6lNMeGnGjNfA+byLYfs1mleDnxYRJs8+iPMJ3AXwecssnBs9SGgwMy
	 DPTqTL5KMIOz9i7xx2ZtMThQefIB4seiDqTxVW9fQqk2iS7ah5pOoyplwkw4g48dmPXfO
	 ViG6WCgCKQQS8r7qpg4r6MktmEOAJysFKP/gr59kZQnNBmyiIeoZO/gCGJ9z02M//a4Ee
	 fq67JiEHtsKYMZS4kNNEcFxfP7FbQzpAybVybghuIT17Rl2SfyfiIHTg2Rl2WbDvi7uiG
	 2wnG21APfr20CqbfFPS4k8ncsWKWZTZhsUJufvj1o6KulqqG1Ph71QkyDBHF5dz8OQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
	b=CTbeCOSpGcCgeWYqALs5bcabG6EVtZZXgoI3MQ+4OpmfmxMeUuSwzy8MVz5mN458Zxuk
	 pnUiAmH4d8/bfC0pkoKT0q7R7JrGILJpLKT/onmRtEsdiuUYJSN1z3j/G2yMayxcmsuZ8
	 9rf8bQ2F7CJH27Kpj7w9oBNN9jgpR9mQMlMZUnAvmHlYR2TGWdA+SxsJb3xwUGYVHfvBR
	 xFxkZQcDCG1eXglsjjMBflBXkU5CiL/wvTbkPOS4lADMX/PkptwQq5YuV7Z6oPHPCmsTD
	 pt7iZqokHy6CmZ35Se1KylVhK2m7wX+nBnHleKK1ZZDE2uA05M4A76pkzjMJzI16P6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7DJ8iev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8B0606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7DJ8iev
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5184255e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 03:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506314; cv=none;
        d=google.com; s=arc-20260327;
        b=YbFTKLeU2jE4GbTRFr4sXxvTi0H88tEn4sOPkR9JHs787JR3ewQmH4p2h+q44zAzuY
         BreOkLIgJuSRmfKEnTCUt5ei18Qxka1I+eK59eEkVhiNsqLf2NA8sX6XP9a+OcLJIXIb
         Bi4aAPaA2MDBhb9XKMvXZKaFGXxJj4RBs5nR6G/Aquef+MUKnrIhB8Al76lTevCFsXBN
         AEo66sZE0wQJO35QVNU6ytdWbn8jZJ+ma5dU88jIUV+bqwIkKyifcl5SFIzOjUn5cTcj
         jt09XBpQYFqqnPSUL5nltB0pi9KFDv5U9zGWp8VQkEWvGKKIR8lcUhMSONU6SBlC72HP
         F1bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        fh=INx2dNxBo7ixNAiojWSipSnqppqJHFXM0uYiJQh/zcA=;
        b=HsN8tX5Do3F3K+hYVu5Z80+Y4+e3t2f6/RkYsK0smrFTgLoiOwwucjLHcjVjRqxdk8
         vLI5YkEdGIbM1OoliCpGrQlHS5QgmXCaUJOJHhR136BF9jJZfPsRpAmQC/kepYsmdcNI
         +eU01d8AFW/RjGQz8ag+VEmciDwb3Jwm20vEQAOs1N8m0jaoJkBw0CvoJAGPRadOkllq
         /ko/ogJ9UhVS8yx/gHa2MLtWDtn7kqnhEb5ss3p/imgDU1/3NaS33lBLr93vyFZAezgM
         38V0+EKQVJ578HhrL2Ed9YcHjJ929whELyxpoPji5OZqk+Kz4TvFnnE6/7jaUP0UvvgO
         dFRg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506314; x=1798111114; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        b=h7DJ8ievEPpgmD/NSKyM/2xuVmKyvtnq114nT2BVBVmgxLQ2yQlAUpoOEYpkOQsRyK
         4Kr5RuONWy5YjRgP5t3X6zmv415hxreS2ezSmTDq69nKuAdbfk1PBWb4zTRDSl//6y7f
         Ewlysta5WS7rW3RahYssdXOWd9gGXERIVIJ/avh95eNtkzFezN8qviRDaZPQGdNLxW5j
         kv5rsEaMKHSzFs/ur8lg3v0BSVIImskGtDwzp6FjFLN2dLcASlzJuXeRfbAy4uLfb/jV
         jPQ10K9wX8OzMnnVjORhJZMlR8qcdKyLOWp6fMn7Q55M0WfIuBCwxwaWHGKIu8gJvlTg
         DcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506314; x=1798111114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        b=F1n9rI3ENqmCvbAdMXt8M+vjx0Kgk7/y+59iWNYIhOLjA6OPVchOoBLW8I7DxTkZSb
         ndADBkVmZuD7ajxzvq3sMNtfxofXtiFdCEx23r36LwliJLEaIyu3aw373WvZ+gmQ2Cgp
         2Td9I6wUpvfXGQjh8S5UKd7Q4UaUJbXdda3mQtkK+8c3GSfYhTK7TNymTcUHDVXSdPlP
         32yrdi/IZ0ekNk3vDOAMmuRKeYq9vP+1uEKG2z+BqYgSUsF1OZtDViAETOZu/Ty6rtSh
         8tyIl11LCK880z6WTZ32oQ08NfDAyydHbdzHGIySPmjnMVPMPZRVkO3elZbI7K1z/XSg
         Sb4A==
X-Gm-Message-State: AB4q+uGhsa8lNoneJtAa2OFQTjBJWu+qfwXBh2Y7gxWTxyyZ3p/HIV5l
	Xzep2sqJn1Q+H4fLi2fofmOw/ZyuEkhTU4h987lC5l6FyiCPRqp0tgFBYDF5/jvYqWctU2CN/nV
	hHhkws5xOkb1ZbhCAeTRwItm2wF3gEk8u8PmgDjF5cedZcBQ=
X-Gm-Gg: AZFdTZc4LwBGPmBpGt0/wzdoy5sVzE8TyUGtyK+TksqwvGvGGtLIO99DakF9ZGa6pmR
	ha8mNycxR/FHszhyHEii9EN5Z+pdH7AsOnlUhDLTwRa41s9LRM0u1doShItZFq55Uw4J/u19uZB
	RvoWlAAPWh0BOkyGV6y6OHU6bqSj9gacNTlILUWwrKmSW3FYUVxKu9Y9n5loE9iUZyLJdwzgEAg
	RunnN2AyrSfhd5nvLt4p9/CQLpIIrDu7zEE0Nz7yD9z2wq3HgcTzhWJJK3fFZjPVuZTEnMDJ9+R
	+7F+QcE5uq0yV9D+j9s8HfvXIaOx+sabNdjD+sWnwn2z5ya+KRzTi4ovPIbxxvL8AN0JzgFLCfE
	Boq/as7qYOFPIZoDv9gVqGLE7wtL0izxC4F0hqBH+vUUTURtAQR8XDZ94UzPKyB39+yPv6mkf/3
	a2eQKekENNv0uMvNSN4yWU4fZLxatoejoZL66o
X-Received: by 2002:a05:600c:34cb:b0:4bd:8f9e:f225 with SMTP id
 5b1f17b1804b1-4bd9df4bd02mr28411885e9.2.1797506314366; Thu, 17 Dec 2026
 03:18:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
 <20261217-batch4-work-v2-2-41a94471a302@gmail.com> <sashiko-outbox-274911@kernel.org>
In-Reply-To: <sashiko-outbox-274911@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:18:15 +0800
X-Gm-Features: Aa3M54rGnLgcjKliodz7XZpCJ2WfFItomRi4aCJ9z4EA9tv7makWKwQ17rqP-9c
Message-ID: <CAGdLfDf_a5GRTJphB_QhP+u+7WH8OZJt62hwB3yoEH_E9uk4JA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:42:23AM +0000, sashiko-bot@kernel.org wrote:
> Does round_waveform_tohw() actually report success for this case on top o=
f
> commit "pwm: th1520: preserve latched polarity when rounding waveforms"?

I'll update the commit message to reflect the behavior after patch
1/2 and incorporate any further review feedback before posting v3.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:42=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pwm: th1520: commit message misstates round_waveform_tohw()
>   status
> --
>
> commit 2f49b12809e57c7ed2793855af0dd7c345d64c31
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> pwm: th1520: choose polarity from rounded cycle counts
>
> This commit updates round_waveform_tohw() to select the initial polarity =
of
> an unstarted channel using rounded cycle counts instead of requested
> nanosecond values, requiring the rounded duty cycles to be strictly less
> than the period cycles.
>
> > For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecti=
ng
> > inverted polarity from requested nanoseconds produces a 2000 ns offset
> > after rounding. The callback reports success even though the offset gre=
w.
>
> [Severity: Low]
> Does round_waveform_tohw() actually report success for this case on top o=
f
> commit "pwm: th1520: preserve latched polarity when rounding waveforms"?
>
> That earlier patch already sets status =3D 1 when the inverted offset exc=
eeds
> wf.duty_offset_ns (2000 ns > 1500 ns here), so the callback returns 1
> (rounded up) rather than 0 (success).  Relative to its parent, this patch
> avoids unnecessary inversion when normal polarity succeeds with status 0.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-41a94471a302@gmail.com?part=3D2
