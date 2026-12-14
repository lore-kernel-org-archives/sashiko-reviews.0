Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272751;
	b=wfT5n6tL3zKCdKO3VLNKf6da/X+9hnKBpc58ZbLxtv855NEcFbW9pW0XBrXWbeEdTf7z
	 SAXD2BKodzn412Id5ICT3P1QmMLxVTfz1rDQQQOoQqvXlzE2n8xxFgRYkzJk2oOaUxJDa
	 DzxOu9cbSdyGzHFwdAqYkxUosRsauOD6Yo5QL/g9riJrmNKNm34mAZfVDnyttaD4UlBw0
	 +PvlzjU9GIarJSOCotGgLeuHUkG/pwydnHPkwQi264Bfrh3jIfpKEmlM6tp2GfULSRsJ/
	 GJPJpAiP4JUuvnmI7vQ1aIsGymdEfMHAStIPk/rR0uThGTo1VVnVsTp22Wtkn3NHsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
	b=LBrCFqstilSm/LSvWSaEOE9dodW0WJTMVfjk2rhmCuPQSBwfb5hnkNKU9SHKyDvtH2Hn
	 1/pAcy8e5IrPYeWnR9q3c/sXLOMe3FgoJ0jSWE7w0MqOt03rcFl5DcaLxpHVDgntqTBqA
	 nhjFdSYKl3vaCZGZDx9WPZ32LnglG2gl+rOwBaAY7EFx1gKmPfEN5MLL7wL/ZS/W5PGdW
	 0WF4ZptskJ15vnDTpUbcVf1K25PUHhImdH/UeFHOUJTgaOcZTWAlHn51djdFIS8VC70m6
	 m7H/L9JiFETXgZ5ye1jZjK2E9Fum5lSh4PWmsJshqY3JfbIn0e0PLfzAFCUjf8UX32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/C/2epv";
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25850606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/C/2epv
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso625084a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272751; x=1797877551; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=f/C/2epvPASQmMXx1Z2bdEVQJOQu9RjtYPvJiQ++jfTP4n/dLFvm8NJkchg9FhL//G
         UmEnOaSNA7URaXu8Gt6IO28ApJTChDsEcim+jeXf/YSNFnP0xiKlJ4OvOQVt59JIhlvg
         lKmS2XOKxU7crZIBj77SP0ipRwo4vrZCA8b4Pc3cl1r/o8GtULSyJRNApghDPYQ02YR0
         1zmUFfkqedZNmmrORCZierC8Yf8QPnNfg7YUNGNP5q1i/CILM1fF2QeLgoP1V/5G1BaC
         utADrToXnYyczG6Vo6/mDl5edksob63PfGBAzaHdFS7w4Vzf7p3TkH/HLYQ3OloLOoQD
         CCYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272751; x=1797877551;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=dQhf76fd6sybDqwYSLATKZua3xykegtJmb+XjiGzhS4o8I7nYgIgpmEWRT6oC3WM7X
         a3gl1K5h5IUhqeydDZh58CnXfHfY4RkvgsRmemCBN6p7IVlFTYFfmfZOjceU9diJoMsN
         X21AldJKk6Vcf6tVtUlsTFEdDw4ZOvlKqKj3YcopMQIGMHJXDMzELJo77qz/YOqx1fAG
         iqBEPMRWdEOOA52rL19ZiQ3Qrl8UX8rwEVxL3Je4x2pAT3ECLMa0cyFCURFdl6MFmP6T
         xVSwU3FUgArF5Q9bIZyTRxeBj7L7gGwKlPx1EDteI5kh66t1WTWlwxKuDbZzloTBuZrN
         iIgg==
X-Forwarded-Encrypted: i=1; AL+hErFq77yPJytq25944atIJFvlKOLS9vyDz5rCk7qd2fdM6fIhHkWLv9wVScFPNhaTeHAH24IX6T0m4+irtdg/orA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+0deRYEKyI5U5sR+nR5qj7PRNkxr/sFLAo4CtNGd7iL/D1BPqV
	3sviqA69pNGV43rSnl8Mx2UJUZL1QZhfu/lObBT/Xi7rCftBYn0Sn1l9
X-Gm-Gg: AZFdTZc4Fi8PjYuGYWuuEUf3pYypjHzeDnQV0tiX+McrbenokRELuJPr9i/u9fsM/Rz
	W0PAaF5bjimv93wPZ8zfMC08GIm94/QHUkVYtbHgbLwtf+u+cRB8xh7Pk2F3BaOI8NbJpnyAb8/
	Wgd9KHNifKtO5qV6FPDzUctIlXIDoINTKlN78r59IoAdSyLRBSjC0zKmTCZR30z1GcEh+sBDdIF
	N1oAx89HKSlJKamoRfafvhhqrtxe0MvroGnf3h7AbUnrskE9mXkR0NlpecpL7OCRm1bL2qD15Gs
	TJl0RBRnK3Q2RHefwsGQ7wxXknmDlFuia+0FE8lepiBp2mCB0g4R79J2XZnTlqdRTWcF3tP9v+C
	m7aRdPq7YA9UmiOaoSpogh3PSva3ruCoAEtUMbm/X4znN+VXlEWYlCPLOHqGm1YkLYL46iWcqBH
	z1ERi1HrskpJb0BbXR8TbIM6uFSxTAtVvVmDiY64Lngq7L4SfMoi/WbsXkBfSanTWO39fLlPH9F
	e7AXyvGv9nMlih7xkNAiI0RCDeAwAQrGy7PGn4oFn0RB306L1YFwtIR7KUHhoXSXl6NgVNXMU/I
	7QnPPyIkOSLsHiFOXlxwscGkc+8hP/HjyuHH8m9qyhH3xXanH2S5/D4eWUB76r4ASNMTAqRFFdY
	ivnIfGzdabgXYfhqKPPpczJCk2sZIZqyjDlNpE1s0KgLp0p4GI4AKCT3Kem7QkA==
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7297866637.12.1797272750511;
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:34 +1100
Message-Id: <179727249415.23.11479759941981637929.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-3-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-3-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:40 +0800 liujinlong176@163.com wrote:

> Accumulate in u64.  Calculate the target access events and the score in
> the way mult_frac() does, by splitting the division into the quotient
> and the remainder.

Looks good to me and willing to take the follow up :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
