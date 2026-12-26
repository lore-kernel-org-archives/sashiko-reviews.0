Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274822;
	b=qkBZ5g98Acxb5ZzjDlsInL3f+rEPGywrQsTh91hoJAB53uMw2hcvFkGsopDZqWwTKrRU
	 7th/EaZee8NcYYjoVdqh0rR/s4+7iDeGwEpguf0rjZZPXENj4RpuOHFLI2n0xDjWUrv4W
	 zdCW1WFPuymVavU9aqgYGNsd+ZTaci41lUonGspZWxFwEHLnXY3cTeI7RYgZdNLQnZNDS
	 eS26qxOD2ZdZGVJ6Mt+5ETupPp1soBzOeTVjXAUGGnDaCxVv77IakbdAhkhU/Gczj9BF4
	 iEFDiqnK9ztt2stWnIAHDxxKmFBNEEmpzNodw9KscIEeqYoFknAATjLxxi6Jc49qTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
	b=zuj2nk42P+1nly/Jnfql4tGGg1LamMMZMNg6UkovvfzWMNdi7YzrSXDDWbsrO5oEGzLl
	 bFb8q/QanTPsix2+1YIb0vK0udmYoq1Xrkx4FklWgBJ15QbWXU4vqokZ0ZsHfXGgRvCVz
	 yFAAGx88EkDVDLtO58Upp7w2kRzqgjNiLGMl23gnvVSKWYzwZNNYeLvK7Uhi1RmMDGI4x
	 9f4czSWWQRhztPKzEu9bwNYfPxF5NP8aWPb+MeXuFGuArwuamWDsAKVGjU+fnhiN2MnEZ
	 iDs3zKDwoAMZl7ZcaZS0oskkMcmnTwGrt27PAfIXT6SIxUDlzwurnwoCrW0nroc2UtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZGwIYfYY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C573606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 08:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C573606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZGwIYfYY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1688163f8f.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798274820; x=1798879620; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
        b=ZGwIYfYY3kUrXwQLdmUcbOk8qVfU9hKdTCD6f3hvY8b1yI+G1VyOt7GV0erb0wZKqA
         QaEbP+ZAVTSHHyDeMKnVYjGxusUNRz4nTGKsdtPtq2eKXdUZUTgQ/fz9aRwC7ZVoWZN3
         3q93d+pGGqTYwzRR0YPW4Om6Pb8YTedDzpcgIwDP+P3dLpwwsRIgLGVVXAYQw2gsEk6l
         FN7usaas6x3onaIfGVxU39o3sTNgDqjU6ypH/nCN0GYty6Zw+zUGmuBTtGtpjwQEbkDQ
         z5TYG2/wx6xo/Kx6AWQdfaqIvIqUh07kZ+umlAIOsFuH0krVJJQrCHz+nHEbSdaNCGy9
         7OjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274820; x=1798879620;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
        b=e1gPuVcfJfahWeZ/A/dIemytkCUvsZ/l1rf6wN3Sw5NFcMNBYogsGskRWiAE3Gm+B8
         vnsp5SgS16jtSB9HOg6XlrvBiKTiMchqQ/dbyWV7MRnbhzGqcNxZMorHW98bM7FSxv1Y
         d4YjGma6tQQAGLmYyPND5uOJNIh32AKbD9PqKDWzkT/1wMn6JyWTe90MRxsBogGiCMEw
         jthLnNwTWgajveltBqBwZf+ajCASxwwFGglBEXe0/upT+wmPepg67j08uLUPDpMMwfdP
         nB77gJh0sZSrH4GVNegRXPFkr+aQ/HyjiZqgXaJ6O0hXHjbKFQW5/j5Y9BSZiyB1wdt1
         G7GA==
X-Gm-Message-State: AB4q+uGpOvOA2MjyGrMGAuAUZ+4KUqHELMyiJIWzlHhPG4ggTofDwxnh
	usgS2arzXrVkjHir/ObiJ8LoTlQHCftuFDvoiJekKHKOH/GW8kQ6spMppoyFc/1ZYRpsq2kpkYW
	+ADTDYWQ=
X-Gm-Gg: AZFdTZdvCVuuVZwS5tiNLKnhg5OhsIX9zuS6kL+lKHRONx9w5IyXFp3i/ZPWCIHLtir
	Q37798l6ycN8iODIPpllhQFPbzDNpHVLKn7MHkPXZ9ivbgBauBlGMEFXRGNKaG6vzKndUz954zh
	vp48q+A1GEknQuF9ycw+UUSIuRaqg+wuZwG13215e+b4nWYZffBNJHay67yXXBzpw9LZZ/w7CiJ
	v0K+HKf56JWRCL0RE37io5nAu/YZDm4zSeKxCFTdrqDsP5RPs/McVNdXN4BOOumq+HGwVGSZglh
	WKqx862dS+bXtM7Zzrhpm5BJk9tAjQnY1F3/+x0fBcmZtQcr9xlZt9ya1x01tPB+/XZxv2bbLSH
	wz7eSXiKcxE6D6VNBUsS7y6rq66+uOlwZeXub93AhiLHLVS8751PCN1WfrNQNaRlNrzb/NNFdW1
	wWuVa+Rk1Mps5oHz++KQLAStthb82ykFhlI6veDfFA+QFUqIh66cj5tbNC28aLy8U2vf5cQnW9v
	HHDBth6Bmb0KD1/uZDTBAIKZ0GsJwZfKywC0Mh/ZaDUYa3iSqvjM0L7S2CbvaKoUWOweXRYiNRi
	k0whwFXuoPPWIF6MldVd+rbtHkJKbEYbpbgD3s/k65Cys7cr1jd8SSw=
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr12917770f8f.32.1798274820535;
        Sat, 26 Dec 2026 00:47:00 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm39114859f8f.6.2026.12.26.00.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:47:00 -0800 (PST)
Message-ID: <020876d84f45709dd0a808040010dce59f80ce5d.camel@linaro.org>
Subject: Re: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 26 Dec 2026 08:47:50 +0000
In-Reply-To: <sashiko-outbox-288763@kernel.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
	 <sashiko-outbox-288763@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 08:39 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should EXYNOS_PM_DOMAINS also depend on HAS_IOMEM now that
> exynos_pd_init_regmap() calls devm_ioremap()?
>=20
> devm_ioremap() has no !CONFIG_HAS_IOMEM stub and is only built in
> lib/devres.c when CONFIG_HAS_IOMEM is enabled.=C2=A0 On architectures wit=
h
> NO_IOMEM=3Dy such as ARCH=3Dum, enabling EXYNOS_PM_DOMAINS under COMPILE_=
TEST
> fails to link with an undefined reference to devm_ioremap.

This is a false positive: EXYNOS_PM_DOMAINS can only be enabled via
ARCH_EXYNOS (arm/arm64, which never set NO_IOMEM) or via COMPILE_TEST,
and COMPILE_TEST itself already has depends on HAS_IOMEM.

On any non-ARCH_EXYNOS configuration (including ARCH=3Dum or randconfig),
EXYNOS_PM_DOMAINS cannot be selected when HAS_IOMEM=3Dn, so devm_ioremap()
is always available.


Cheers,
A.
