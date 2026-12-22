Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797967372;
	b=AqMra41m9QkABMzZLLUZIl3iBxPxDZnXWMuJwmyF9zsQpZ8LJfadheQNKNwvQx31uOtG
	 k5rbVIh/9sEgo1xEh9ucleA6xJjftpq1K20kT+5FiqoFu6VKIifYqcHoaVTsyUr3Lv+Az
	 84yZPhICMhzul9EWNxHPWNzEmJWPthwLyC4EjweStHeNWnrFV31KucKzRIJEO4WY0yY56
	 2nVGLXgvEPVQeukEY830jI4BOHPXuwLHOXPHBjNzJjp8a0Q1O8gHNy3mlRzz6QdxcyRPO
	 7rQLQeMZU0+YjJG85kdnRglnTXt0p9nQql3Vpj+XIMdVB8APC4XUSMQtqAZ6sCwkFFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
	b=FnubW3T/mOdFSmXuE25UzJSoo/vn8lc/1eWY0QNdFqWUyutRDlmWJmx0+OrJx4ma9som
	 Q5nPMmf7T7b3H41iSI9OvzXzFXyX3gR7bRb+On/hzUcEtZSqDOtLCX7e+TqhE5THSYNPA
	 kaNYLzOf5WHJxOjYzjshjI8Qcr4mozdl3LXcAWP9lMmxwSOCHIQeP/2pvrZAL9d4i4VM6
	 yYhm9HvuAT7p7Tozrp3qiFLeBKU3v8HKCOgK6PTDm0JI0F4Kls9Dl0a1/L57lUqr66S+0
	 GXXSuV/ANFNNJKoqkIti5ypdkgvpFUGM1rpG+qhlSH1NxtBzgJ2EMRO+Lha1+4FeR6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXlSKA0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A79F606A689
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 19:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A79F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXlSKA0r
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681e52d248bso895648d50.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 11:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797967371; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3P/mALlhEVb/SYRETTBqBZo+HOqsR7I3X6iv90xs2SE6Ugbe2gsYJxLFhzRkrqXyf
         UjZ/eJZVNaruBsXlx+W6pxkgQ0XcIUDI9WKBEMC5N9BadiPT14lPc2xQCEmSeJsdmBiw
         MH6ZuCtu7nkz22urjctsZODSCzCtcJ5ngxYujxTcjI8YGzPGrcBfbJWVh9x/q3zSR0a9
         oMPIyAbbAU+G0SLXayHXxbVvgcjsXok7lrrHnTGGy5Jax4ut5J4tPkbuv2nVzAlHsgrQ
         qDLOkGdmbZTILx7Ugq8AYCyFgDCQaoNgfibc9NPAQLEzZ6r9DMivhMpLAvPLg4gUukfb
         dmvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=s+1fdCvD0Td9Q4KztACNl7b/Aaed8Z4uJf9hgzM5Xo0Nca5p3UweUS2q1FNVP2tRO8
         4bHVpyggnyUxzB/vhi4k15qZZTwG8BZFzmPOc3PzmzzBfnVfx1ls5WliXwbNnaQ0CsSo
         6PYY5zwVPZjPaP2CyPHIv1c0FIZ7ybdznigOLtp7ZjE48A/0QQI1YnUuRSuoRkdEPQw6
         gWxyT3LrGC0mBG2EDhta0jPCTPPERbEhtJp9YDfLNC1m+z/Ll0Rk1cTKmN0Vx8y61tIh
         28wc4uie3Sa658WSMnVRCJbfsfKvzU9oItSlQmSKeJyQrdNt9Gt7hCPkn3OQDqdyAOJ1
         VzjQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967371; x=1798572171; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        b=sXlSKA0re6hT0QH8486iAVYdDU4uAl69aTSYfrTSMPCGjxR3kgmr/H+99JgxDLyLr6
         5lar01b1sNWFBybLgiO/fjdxLSxKMBvRbROKjwlv2yUYb0C22ErxRz7nx7fDvzmf1iXs
         HXwCatFY9whv5AXyCuD6O+Wqdov1VbJxGYco/0JV6Uialo+VrHNbA+Ll1mwPGQDljrMo
         /EZO8dXYvgGmPuuQuJY7EpK6HwqqH81XuQmLIFGsvoBfGdjSASy5Y0T+Flvn+8i9uWft
         F8mS+Dtkwqa5aXPhIhOesG2WBW2cIihVmL0/Zof7Gdr8o6kyjBazRByM8qR2/oqJZLco
         fYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967371; x=1798572171;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        b=mtWaFzZ5DXEjl6O+7qFMYtfRfdR1ChTgEP8jn9tfXzZjdbnaBFMpW1LOuzyBABaiAw
         6Pqs339nm2JeqYHSZ5TAXd82U59ENEz2i0FcaoDcaA4N5LwrducLV3kKjbV3cdeQ7hHh
         YUMlEKuOuSjUkikLfPJD8+BM3Qbxl/RgIiNotF04mgy9NEic+1J0VfKHListLGf5KC8D
         n6EayjbTgaXN56HwiFZbVj3r4IGQ8TuM9tqivC0olC61zxGrWNB0Osd2KXPao4V/diJY
         EyppzHs9bLCPfyrKTp+ceqBZCmAgjiGTSa0mBqXTDh7EjsV1TesPV34nE4+7DDCUv+Li
         NUCQ==
X-Gm-Message-State: AB4q+uGwrTKV17Nt08t/fNT08OIW23iNo0X6wk9v6Y+Xtlv0lLdhMAzA
	2hm8mmgToZydRR7ARj6bwFG4HrNHPSwRgvpUTK1GCXHaobJuy7iA30elFWs9+s6H4tD8rrvUmJ5
	+zVBhXm1AIUeCYVx4baVkQPRilBlHZOigLSSgdm4=
X-Gm-Gg: AZFdTZeRKTqympgfSZhTnnPM9xmxig6rfmmHNTKftj5VfizLbro/KmFT4+WkBAo+G7z
	0+ytLC+/M/55x78uwEZXrd6/G0adF4Gabz5CyBP7SLQZp1S+IYaej0a0S+Ja/fA3YAdlfq+H9If
	rrESRbZGVvAlORsho0xUlG/fE9LEt6sAh5jd3qWd6MO/3fhXVUBsihB86pa5DbUiVs2Pj0k0Fpf
	qZuSnC60A1Y7plctspOu18qVYK8wT//8VjGEHGB7HeyNfVeW9Um/GC/ZOJY/XvXEn3bCpTle4mF
	7Ybde2ZMGC9Zeo8WgFkS30qSeQiqXIVZBHLYivlT7VyjHTm7+KdMFQpF02tzxF4td/PqUwip82W
	cfoQB1LxBOEyocSWJVjKaf5g5QTaNmWk4+dSmUVEGqO8So2OZjcfUUzLd/P9j5viZ/Xj3YarB1a
	kelsDokY7rPt/BTkIBNbkIQKFW80axY1f43qOUjMKlNQw=
X-Received: by 2002:a05:690e:4010:b0:682:165f:ce09 with SMTP id
 956f58d0204a3-682165fd18cmr575331d50.24.1797967371225; Tue, 22 Dec 2026
 11:22:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <sashiko-outbox-284865@kernel.org>
In-Reply-To: <sashiko-outbox-284865@kernel.org>
From: Vegard Hagen <veghag@gmail.com>
Date: Tue, 22 Dec 2026 20:22:39 +0100
X-Gm-Features: Aa3M54rvqnP1bHeSfHIsWs214ffUMfXIXCwYtp8QMR5ubldosGsvD3ZE9_yHakg
Message-ID: <CAP-OWdrLACFF+7C_JeWbb-QF1diuU-7S2-eWt-rOH-dwLuoUMA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Since this patch carries Fixes: and Cc: stable@vger.kernel.org, it cannot
> rely on an unmerged series to close this gap.  Bracketing get_temp_type()
> in it87_temp_is_visible() with it87_lock() and it87_unlock() (or caching
> the initial sensor types before it87_end_access()) would handle both.

You are right, a fix for stable should not depend on another series.
I will send a v2 that takes the lock in it87_temp_is_visible() in a
separate patch before this one.

Vegard
