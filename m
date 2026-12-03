Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315304;
	b=QPGwX+aNfzcpl3vbaEKufN7aHnMNw31geNRzUpFQGczTSieVqbfZeVUQavI3ydDDYNPQ
	 HS8V36/Y5wx6UEwXRZIsuYXkPpqIIJO8I65toX1hyqcDsWJ+9yK3fxvlBzlKBt17xIB/m
	 76kqZd3oI3sz5CAh8X4/IPqO6X81JGNL7QJA8bnYKerRsm6sznPDFasOSb0boKk1rp7Yr
	 XLwQiLn3hYaLKr6JDsiEH3SuaGCcX6xsd6MBtYEs50pHGBG/aBpyz/lISaT4yfKG3mFae
	 hR0Pr4s81Ax71YQK9RRq+0kTEnJr5+g/HNmIWFDir59K/YIgt916H2iTOO7jEx3eHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AMPdqz1FAollLlyyEDGS1ps/4A3MN/X82kY7VDW331s=;
	b=RgS49XIH4GaaTWfASihx/7sKBn1R/HGkKpMvb/E/GjdKNN/OEGrgAd/zsg3eWcpUFT9k
	 eKhjE988H1VXciZgQ/lMsPB/PHqC76tE1VOJJ0Hj1j0NzR0vDOu1Zr5OBN7zww5i1KiU+
	 JYW+DWL8lXNvl4dJewI2jE4Dea9nof/ygHF3RRSTe8Fo9N2uv8vjnMVkdOkgt0ROJH2mR
	 Ygw0Fx+fQ4qYuI8ql7NmVqqZxlhEMGgf9uSKhbOXPKHRphmtpxFrhA1AcvE7YzD/UGxPV
	 eTl3fe44hVppgzWZBE4bXTbdNje4Ddo0fhNLkEy0MJ5OxmyP2eFi2aTx/7dNQ0LfQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hlavki.eu;
	spf=pass smtp.mailfrom=hlavki.eu;
	dkim=pass header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=kyHMmVZc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E31606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=kyHMmVZc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso147633855e9.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 08:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hlavki.eu; s=google; t=1796315302; x=1796920102; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AMPdqz1FAollLlyyEDGS1ps/4A3MN/X82kY7VDW331s=;
        b=kyHMmVZcsCt2eXQJXgwP9MawvSKciik3agRFCg6CImucYt4ayqXwol3Ysp0EXVwVXc
         6LpjpSrfcej8tL5AcaaEHAoUfsTVHnWfIU0/SZS1Yj5xE04i8EHRJOHPhsazbsJtY79o
         WOgbVTNlFMlXnAvFFXLcLEIEKn+iLphwJpYd5hsw6GLyBlBnV2TBWupmNVQ1TgO4/XyH
         bJkXuzyRBymWmTkwViCShZGXGA84HbAh5TdxYjrv285PZxDyQ7aurCFhv9b4qmeN3Iy3
         uOmfdHKbayBReOGrxbtYf0u5sqaJuhpH6+h6+ldBZ97ZktUs3wqz78yJ1letDEBw7v31
         DgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315302; x=1796920102;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMPdqz1FAollLlyyEDGS1ps/4A3MN/X82kY7VDW331s=;
        b=xstDJ2wQH9LS7XEzyLwiwEzuGs+Sl49xvn8REDtPDE3yIFiOOA9awSIcyB6VkQvGGM
         Ov354tnTtv8p8zA+DYoYDGKsq48Lhym8H1QoKWzPCxyZc90DkECEM1X7elrav5cEQog2
         8M2w2zLf9z/HFQ3UkYXXVClz/B3COLLB85fV5SCUuoQ5vESlBRtc+RgQ5HOYTc0qd3x8
         tTaWinXTkq+zJKuldNf5IxUF+gEBZzGDdAKEJmiOwwECuvgTttikWfv/v+3E/vzY5ere
         o9gV76+7rLPsJDP+PzwjkWlxd+B/oPkRd4MzuB36+xQOtWAHkRcD/nieWfZBY/qYf1SZ
         8q9A==
X-Gm-Message-State: APuU4Z/j/wblBhsIfJcE7YeedIb5TfBVhm8rTF2BR4JVo8iPgvNefWwu
	P5W8g+f5hWsPKXU66y5RSkRamkx8Nj5Rp9zqbjh2tVuQ5LFfx01iuT/OVjYhtuDqMQxwcyAbo35
	dh/V7Acg=
X-Gm-Gg: AZFdTZdto5cIwA7zUb3CnlxcNMt/p3JNzkPtDTPWgGD9yZyPlX5n5FDh0Z4bgjp4WQR
	qlHuQ5s65FC/eW2+AGcAYcXKR9ztPAhk0HWom1teAB3Or6/o1+3HAvoRP2lu6B9QV5CpbKPDn1K
	1vqmGuTNABV+kZgAoeZW32+yH71O5BDS5VtcxfG/0XrsXQmL1wghmxJaKfSbygO78f/UvfJnxHW
	9wha+haZyd7O18XoXMK+bUeYCWI/Cj70huNJNB/Z9DIdbTryjktxcev/Pl/G2t9IAjJIQ18x2MU
	q2DCtB1CvMz/ZKZNinYnNlnqZBZJp7U5DSt6XvFEl7v1EVYF9Fd6PYDGmrBlZe9Q3XXbZwV3hE0
	GiCxEorI1nzbnIXCDbcsMuHOG91LupSdgJmiynmcKYonQZ5/CBxgctgLFu1Up/kbWukj+ltnIkY
	U9nymJNWtebHl/QHi9HPi8uFcgxpmQ5EKSnsqVGAepHtSG5fCM3Sh6CH92U4t6f/Xd7TLKeREmF
	fAZ+idMHYamGHkxZu3G8/dqUb+8t5vhrEsBVHsMItIfT5fffnhrML6ilsJmCUHzvvVOx8PGzAn4
	elS2cYs9QM45cB7vzxmAq5edJ18v30iOu+gzYx9zJs6wBa31/kh2x7S3kkFXhcdfOxEFWaT3efa
	e4l6ClMZFNcT7K0janElW3lZZncInq9teyFFSvKedWfnBd1KruBTwb0ixYox3p24w
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr886466875e9.16.1796315302451;
        Thu, 03 Dec 2026 08:28:22 -0800 (PST)
Received: from hlknb.localnet (2001-1aef-176-5258-e166-df08-8aee-de85.ip6.tmcz.cz. [2001:1aef:176:5258:e166:df08:8aee:de85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm69690f8f.24.2026.12.03.08.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:28:21 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
To: sashiko-reviews@lists.linux.dev
Cc: intel-xe@lists.freedesktop.org
Subject:
 Re: [PATCH RFC 2/2] drm/xe/pmu: Don't hold forcewake while events are open
Date: Thu, 03 Dec 2026 17:28:05 +0100
Message-ID: <KFibrOhyQ2uKB6d0AHAQHA@hlavki.eu>
In-Reply-To: <sashiko-outbox-247880@kernel.org>
References:
 <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
 <20261202-xe-pmu-forcewake-rfc-v1-2-d048943a313f@hlavki.eu>
 <sashiko-outbox-247880@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Thanks for the review.

Both points are about patch 2 only. Before going into them I would like to
ask the maintainers which of the two fixes they prefer:

 - patch 1 alone: keep the forcewake and release it across system suspend, or
 - patch 2: no forcewake in the PMU at all.

If it is patch 1, these two points don't apply. If it is patch 2, we can
discuss what needs to be fixed there and I will send a v2.

The series did not get a CI run because my address is not on the allowlist
(LGCI.VerificationFailed). Could someone trigger a retest on
https://patchwork.freedesktop.org/series/180417/ ?

Thanks,
Michal

  On Thu, 03 Dec 2026, sashiko-bot wrote:
  > Sashiko AI review found 2 potential issues to consider:



