Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455424;
	b=OQaGXCqq4yU8rKeNDvD1TCTEcyfsstFts3Kcc3wSawbtSDD2Q7zBN3y0N8/HWjKFcXT7
	 crtAgYr1G+e/uqrIcgGoLxxNMISbhrmezLJ47F4AWFeqbB0PFidnic3024/a7YQ9lIIlh
	 w+T0tgogMgnAGB6DWwNWUinxwJM0Dlwwi2KAL7z5k6JvT1mJFgVNS8MtW9hLfZvLzoivH
	 o39R12PbbHaCDxkDk/LToRspFxieH8APfr48YM4+LAu4Rk0sw74Z5J3dzASJ7NNkEyXJd
	 MpfnC53CiY3/Z+vBfQDnsYPIE8mzXbyc/DdckqLL8qpJdNl3uhV1mgVUxNEnSxlPc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
	b=FgQpZVL2WgdIcz4Yl5t1chiADd3bK4Dp8GI7RngEI2LFLbMxMlGiIeQn6shM+xIcUTfy
	 6TlRtPKBIjucuEwJowBVtd4h7Q3o0cVCk9T/5Em/0fpPz1QypY9G1Pwp+WjU5HmkVG318
	 FQGoKfGqu9pXRnj7Sew0jYOlgz6XCgLTiVgw6eH6EClb+uuDyn48TRURdQb1X2CvQt6mW
	 BAG37r3R/m7WZOdGNIArzlMdj4HFCd4VtdVtt+EceLE8ZXR7ovGK6OndcySilO2W/z7Kb
	 YlU+g08zRV06EOb76Hd10e8+W0bKLV3M1jbEbgfb1KtZZXWR8TnyV8n6M7zNao1gSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y+intdLR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F360D606A6B9
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 10:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F360D606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y+intdLR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so311997f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455422; x=1799060222; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=Y+intdLR9CSGoTTVcw8K4qeVjtWWtEeArZvys1Py6eqYbCw97gU0g2azS/RAWUdJDG
         mZhLJo12aYsWziqNpXamy0jTyaEmRsW2Cg4Fo1jx7J/z+DXYztg4YUrTX87gvgZ1FJod
         7E/epbYGCNIfsJ5asKeadG1C06AQ2eQApDmoJV2EVyX6TD+TL5jjJOqYNaLJohD22xGe
         ZuJRE8oG1R4Ai48JyYHQs5X0xzAr/zKy3h+XsBgbxNNB8lFQ43F5gs5E0uLREy1HpNmp
         2LW5ZVmF9RMeu3aTANG8WE3+vagvmFPmgDCCEWOizBC6oeAaD16VS7dXqdx72kqD92La
         zJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455422; x=1799060222;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=bwaviWRP3aOCDYGYSs7A16ISm0HQ/UWjo7xfOa0OiUV49pErI3e1DheGjAmqHVx3NU
         UnG0Yy9rhLcOg4lRLjiCxHs4BT7c9yUrplEQxiOut0DYtX9xxNrG2d9Kc7jw2ljpuyWF
         Gf2zK0oKJz7BjXDuw+H1Va7M+2CLOXwLzT2c7h7zFtYAeYMnUup+kxnJcyuvEWqP2/H1
         Dib+3874MNyVaf/zxW8GRNtQOwIn85pOCyCRQlHvAOQ68wMTvrM8T/Oc7FhVAhRKEnZO
         n0JtCxuOOLsINdwSw+nQ2xEdj7D3ZGwuoxatiyjy+cG+NAj9j4pZZHYNwpv1gNPN19Ih
         VeiA==
X-Gm-Message-State: AB4q+uF7iwY+2OQ80NtYvgHaOfMq0yYipWxCojdueE1b/GhsvLoR210B
	rT3lNiPouMnmT2+yeCEheFr4baSqiSKaIoyiUkOTFlgWAo5wLjM5WTPVgSaXAY1UDP5ZczjZ4Xg
	qXr9NKzs=
X-Gm-Gg: AZFdTZcVhffEtmzHkUROaAg/YC+khsFQ0YQWeCfPl9Y6VuCEdg/N1fBFmkbSLnerGWc
	PiFRJYYUJ+XdJ1/QmZh7CEZlNkaeQui+bx7oOGdjZhQpG4ElFdg+54VDPagT4+sybMrPjRwnJ+g
	p2m36ltvoAGE365Yu9VpH7AJzf2v4sE2NQR3uy2VCiypTe/zyim16j2hXTGCE2FNIg546dRBsOy
	wvfsarw6qfpWv//1jZ2nknkJ02c9SFpk7VRqOjtndYqa1ZwXJL7oBoJdYmwc6XhDLsljWq0CaHo
	oX9qF9gpdjI62ejMEd9QmgThbbquGdlYIUIBERm75ta5dseNt/I7CgQSolulEasQrh9cOtxyfDx
	3JW6umm7COc2xxvPOi49SDctYLjmH0ERozGzPCUNGvbpXhrVDcHmudzWVaVdclgbmuM7GcHlb8L
	10VDn/4xDNm1H+sKrqjbbrjwNqJ/6TinxfvavVIy2mhIInGxbZq/Vcu6fVjkfgF5wZSSIP11yhW
	7pVB81l4fY0iXPLtJVo6BLOQujTG/KvDk1JiG1t/NfW0Lmbk86z3OADt8Vyq/HbhzBLPFDOwxzn
	oadNf6dldmmvKAbq2z0AiiKbncVB0/I1tNdv6BvrCnPg5YpDua8heSCHvlU=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr323122885e9.29.1798455422321;
        Mon, 28 Dec 2026 02:57:02 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm492887875e9.4.2026.12.28.02.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:57:01 -0800 (PST)
Date: Mon, 28 Dec 2026 11:57:00 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin
 range twice
Message-ID: <azJAfGCg-X44qDF0@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
 <sashiko-outbox-290220@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290220@kernel.org>

On Mon, Dec 28, 2026 at 10:28:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: qcom: missing Fixes trailer in pmic_mpp_probe() bug fix
> --
> 
> commit 8feb255c4b7792fbce91ebdbddafe480aecf631c
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> > pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice
> >
> > For device trees with "gpio-ranges" (required by the binding nowadays), the
> > gpio core already adds the pin range while registering the GPIO chip. The
> > driver adds the same range again, so it shows up twice.
> >
> > Only call gpiochip_add_pin_range() if the property is missing, to stay
> > compatible with older device trees. The SPMI GPIO driver does the same
> > since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
> > related boot issues").
> >
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> [Severity: Low]
> This fixes the duplicate pin range registration from the unconditional
> gpiochip_add_pin_range() call in pmic_mpp_probe().  Should this include:
> 
> Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=9

Maybe, but the change is mostly cosmetic AFAICT. Also, the original
driver was fine, it started duplicaing the pin ranges later when
"gpio-ranges" was added to the DTs. I think this is good as-is.

Thanks,
Stephan
