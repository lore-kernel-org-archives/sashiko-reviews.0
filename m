Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798427587;
	b=AfdhM/E+9ALoYvfQi3KZyxpoXlWR8N+/ud5lafZbfGzzj/DCsFcFffrYPCUTU7cXuQYh
	 VDWZbxUI9L4eRQ0hYr7VUnvZ6SUm+h8Uf1mvaYV7mOsMxa58VgzdbGkVyORo6U3m3DSW7
	 COcpLento4rLL75WXORhEYPk504sCBQ7AUZ5U0cwC6LyYAeL4qXUsT+AD6JDqL3rC/e4n
	 byPvtqvoVNPBlcB08y7Fig3AqFZD6hCLAC8Lq3FP4oh4+rqrhn8bgaUL+eCy7N86lI6Fn
	 2n98dcvnTjwrf/+e+djR8ox9soTnaBfLQ9Yv6ih5DeuzBc1Z7xYnvFrtGASSfhUozcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
	b=bOuSl17tUHoacgXWDjFjfeZfItvZQ/1Xnh03KLlLazgJlY5p3MiREoSdjAlfk+kKPW66
	 IHuFuT+Rgz+Dfco7DDWd380O1qPYGshp1X2hFhSK+GKYUrZN4EbYZQPpbkM6Yer3M2417
	 PI1+7ohACnvLAvYe2nlUFzHIagEfPktka3hszO9xboEK3dNY2q+lHCG3FfJ30otdTtOap
	 B67zfwmIjCTjXx4NVgiSOCJ6LyHhFZklJQkM1p40o5xz32G3twpwIdgpiVY0O1mGZSdWU
	 QaXVS4vTTPNMJcsCrrqyQYnuZsWyLiQrgG2EVCyZ4B/Dxyop2oYaSbIRumsRmYoILMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a51j/inm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC65606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC65606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a51j/inm
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5af9ba17bso3349512e87.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 19:13:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798427585; cv=none;
        d=google.com; s=arc-20260327;
        b=Wv9dmaEL9nR2MniXJDSGX3GVwBKaJesA52x9W4qcrNaeZp9Bd3bPGOcs7tAmh5lsXf
         dbd17T8sFQx+GUFm2b/kH6N4HjX1egSSfVURcmjUwiquih3hs/VPS/nRoZar7Ff+Azx/
         s4SfWufKEqt9D4ma5T/vDR/fWCjvLUow9JyCsOeOKCe3ecL5seH1HJFJb7ntKQeJY8wK
         PFZbwrsMLQGcvv3cc6FdHOIKSyodHQy4vQrSr+RV6haWW1JZ0FwDTfUvUs2ksQe1e7KT
         6kK3XALQQD6F22nqvOz5reFZVF4x0pjoSOgAmRNaTGCGyr7UARiW5gxcyV84JC/T8XQQ
         g+1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=lOhYM0jH+SX49kI136ozUSwhJ6WcT/EpF4zV9p3PN3MCBmAIJ4xDEmW7ehesQf9vUc
         qa+XlzuJ8ZSYerkrseh03vxNt9LmmreydUUsD6UzvRmgUbhgeuhS4EAY15LUfm5r3I+s
         KyE0ywP/1bA8M1j7u4Js129HNWN8eYPpLtzDUkX46XAVdvFw5s8RlZhUw1YVLoZbLt2f
         E7Q7hebiDTDC4HlGL+pdDFJ4Cuy7zsvK+MVZVGbwKLLRk075fa8D7tQQIAYKqzx4TKkP
         VvWduSD/eGQuV+wWmqpixmMOIuxxrhNuPadeWPe4g05zvKOFGGZggp2mQkhF3cHPIFt/
         fGTQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427585; x=1799032385; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        b=a51j/inm1h0sKf08u8ISPsDhEEo79o8JeW32xWT9IJNj/YEzR9Yvc8DZVuEg+HtjxJ
         +iPZHXlAlHse81mh9AoKx+j+mMEvtkRwwJ6xFTJ3qbso/uWlSpsvGuSjmJMBpVISuOPv
         oFwQ7rwWZPPeKXeHAZNWOw4qNhrSa0b7AU06zm2EbRJEiXSt3G+TjJSerQbVXsSWcWFE
         Q3Xl0ss6FqsxVBISb/d0Jw1+lUiDz9Ent22sbtno8lkSpz0sXet+BOaOb8I3mthEj89D
         pwNmkE+OY+qGuDypmwonH8E9oQsXQpbXGYvzKwBqBwosQfyLgPrV53evlnRtQTpwm2y4
         JbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427585; x=1799032385;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        b=kuJFDHmT7BtOQYWWAvioeCx/i+CtRcs89T9yhl9Tw+ctDNK3SgNDRJn7r/eVoetQfK
         /id75qEAuF9M8kLgXEjOV8889iqE2UAKRbgIhHw5ZiZi1mD0r0WHxc0IqixxuNmvacZB
         FNLBLjOb6wL0CZYyAo613GyYROZksf897ddsvcZ+8qNk+GBOtl6PeFLiwtsvo+Nlfl2R
         WAMMUwzID12jScxK6zfc7xut82AeBedXLqy1iBaE6ajBfndQ0z98b8uY7xETSv6t+IYx
         OP4Yah3JmGdT73Xr+Fcg8/nKoDLEjag8VJJTL5jYt59D9DU5T1q1uwnQ5ZIj2ulrHawh
         Bjgw==
X-Gm-Message-State: AB4q+uHlcNPHAfZhnZ64aYbVzBCNXHVpvIrQ0bcHbZoqHus8P985i2Aj
	hnx+ej6sr5+qZLV0S/rGKH9fJGjnBRyiB5Qb+J75X7SU3wusCpdgJawS0o7yNsaCTL2djdxvMuQ
	T4iV967sOjhcnUnxR3rVuNt/H/9C4/i9NYcFVPbdf5w==
X-Gm-Gg: AZFdTZfs7dqX6hr4UgHJdUu2sLFib1N0nkcq61nMzE/uA6RZAEr0oQCJ1oxkYoRp7f5
	9+aPMgFxaGr55y/VrZFk2r1BpXENMr/rKedWEL/Z0I3zKdyOi1Vu0x+kQ1JmL0wBNDYyd8qEH5G
	AWvycfY2CwOnGx9I8SkGciMe8pPH/8yCyLarJM4anI6rs/5+HzQG82KsHR6t4ddqjj7ZEbRbY7G
	nH7naQRx9XVDZkm1xwzn1CKLEXn5xhkSM8kDzLRCSYQCs38UJrA+g58N9X1wjc6PjMUJ+gtTuLp
	2AELVflCxJdXf4ZOTBuRPXz7/4P8xbiboPZfwLVK+giYhsoqDWRs9u4O3s95KOdzyVXQnWASrTm
	J2iuRd/oATcgWtuW1VlOgaiCXcHkMyOsXfoYXHfQtFxOckQSIhsYiuAELwYkCZ85PoF0yNgfZsF
	6zek0=
X-Received: by 2002:ac2:4e0f:0:b0:5c3:97ad:e9c7 with SMTP id
 2adb3069b0e04-5c5a3d009camr4069287e87.37.1798427584726; Sun, 27 Dec 2026
 19:13:04 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225122054.64442-1-zichun.zhang.dev@gmail.com> <sashiko-outbox-288224@kernel.org>
In-Reply-To: <sashiko-outbox-288224@kernel.org>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Mon, 28 Dec 2026 11:12:53 +0800
X-Gm-Features: Aa3M54rbXKVKbsUqyo884EfUAUztpWJ0eFrCu1QY3w5fjTCdxsVb8PIQQPq2Ae0
Message-ID: <CAHp7He7COKbh=jye_DSF2ENyMGLV_HXLzmZU+KuqqqQpaNHtbg@mail.gmail.com>
Subject: Re: [PATCH 2/2] iio: imu: Add initial support for Bosch BMI423
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should bmi423_get_data() sign-extend the 24-bit sample before checking
> for BMI423_INVALID_SAMPLE?

According to sections 5.6.1 and 5.6.2 of the BMI423 datasheet,
both accelerometer and gyroscope samples are provided as
sign-extended 32-bit two's complement values. The datasheet
explicitly specifies 0xff800000 as the value returned when
no valid sample is available.

Therefore, the current check should be sufficient.

> Does bmi423_core_probe() need to enable the vdd and vddio regulators
> before calling bmi423_init()?

Agreed. I originally had a separate Devicetree binding for the
BMI423. After reading the mailing list discussion about the BMM350
binding, I decided to extend the existing BMI323 binding shortly
before submitting v1. However, I left the driver unchanged at the
time.

I will enable both regulators before calling bmi423_init() in v2

Thanks,
Zhang
