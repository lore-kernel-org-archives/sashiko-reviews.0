Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091272;
	b=VzmGuFx7l4D3zjBnPRmuXSKpF/WCFKq+aOdgEflG1NTArnpsBHCLiwhUz22lI4opCsk1
	 hLUkWsS3YbTiDyP1olJ6518kPq9Zgssv6wbdRoq6QDi60sswcxCiuJkF8CrJlY4L2bO1w
	 C5gUolmIEadPcHPVDJBtaurxLxcdddPtI2Hy/UzZTA22xhWQKDPsQm44dXy8hs/7Qk75T
	 DYVYHFcGDOIfEE6TgJmxh92MNgUL5Pr1vr6YQa8fFlAIas4Cw8Yx+9a4v0qQuLbcZ1CSi
	 85ZtyklvOny3ds1dXQJUeQPyTX6WEI/7MOCBpJnQtumB5tlM0D4FP1XnD4x2WsjTG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
	b=RhAqqGyHdyfzsgcGycO7XT7azLc/u5z1Qx/wy2Dhc5U+hFOb0c0yMod51i7MPo2K4Sn3
	 mtqm6zkPk+yfGX8FlXdUI3zhQ0yXWX7vo4QKUElZ5CAEeYmX55eKjmYrWfuIEv+FAS7iK
	 TdNm4Ru7ru6GskylN4GvkUFf+ogA6II6KVcSpFy22CSwXb5olBsjrPQXV91Ij0yBG+OGR
	 Fpeis88P+AeTQEwaFPOGyPKQpr9EnEbhnJ6zyCEpoHqD5CQetPoP4CMG8BmjRX/GMNt1X
	 Jig+KfOONcQ0gnF0KbiY4gmJSOLtfX8UiwhD2GafySxX+pCVp1JaAq5azctUSe5orgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D3dNkM/x";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBC8606A685
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBC8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3dNkM/x
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so652413a91.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 08:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091270; x=1797696070; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=D3dNkM/xBDlrwSC+Ov+XuQ7Pgya7xSe171pZtIycRBaBT3sntU+uGMRExNfnRmDgkZ
         N4Elr9UhBEVr6uTScDHw86Bh2x59U/2hBuDuLKym9jqA7iQcohof2YVyDY+C1Jin0fnv
         EtaNl7OsRYvCcsNPa6XJeXJNwJ2gwJtx7bk/v2v/aOZx5H/XNdJyHdjR1lptFuL6Nzrv
         HoetXOeutRn8LvWoiqUb1pLPl3xBRENnftMHGLy904KwwRpB5/R/Z5/dhEopN2AEJC2a
         QEUtIAy2RDTEOcMZ9L8O2MR7AtCf9kGXdgisYazNyMFrmKzsyZvzCJFxS58XLYVFjQhr
         2sDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091270; x=1797696070;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=H38MoP9eLlBOUNBAB0gzxuUN/E+WKydTxE2iCcU/IY/ufJeQRfUZ4SZPegUzcSrWmC
         qm8Ji1yoxM0X2OWBMgVf/ztUbaPDXPPCfjl/daNoLCn05nA5zpd0hjxYWgRTbTs7fBuZ
         uIqfNpZmhC1JXWAr1fqCSb0jIe/TIILLEYZgt34q4z/VnGGUFhDRVC81n1wlqTkAAQA7
         DWdiq1Ny+uAHsYtB4HOmqzat1VF28bD8LV2zhtlTI7zpKRpq21Pd3phrQsE1AHi5InNc
         FE3XbWu82gLSGf2Rns0+x9JdCTYMLKI+SrWgraXUdE1DG3zIAGcuWMWqqrBysy8YviZg
         KJGQ==
X-Forwarded-Encrypted: i=1; AL+hErHMSycLn1Z892HsL5ADtO3y3LR3ldsCynR29imdiMnbcC6wvThJ6IHur6CJOTCZQAtl+7R/JXW7FBTZEm1p3js=@lists.linux.dev
X-Gm-Message-State: AB4q+uHSVr5YgYJ0scg4J59v0yYd/tyZYXqFmUsdoQh4vIFN6HKtoc19
	Bu0MOtgLfReRLpkhjRuDy7krtHmkxOtE8pjhx59U6YJFv09Uy5xAFN++
X-Gm-Gg: AZFdTZfbNPc9OgPRd8ALPpWp46y3BrKYhLnK4+c12lRwPPudSPitRJDU8KdpDGyJTnZ
	vYIOCNqaned2PHGo+MvjcHXr9iQyAyW6Wj6pba8F+rKr1ln/iqiE8cuFz906XUFVRPQzI7sF14j
	wHkQH+5NFNgnJSDeSiN1cQYR03w7SOI3v+hX/6BqwLs8RWCeVrlN0XxR9cipFX7xI4D1gTpFuH3
	LgsV0T9LRgYrKp4Sy92+L3yPzNvpiN9EWjTKGRvm6qhuV36MPqDldSjBlb59maKl8oVhlfDwtlE
	ZVsbWEd3pml9KV1CCyZtgKTMyxEvjWWOa+myc+8oLlU3jfJlMSw5/Y/zVRsZOURNpGIXuVKb+CG
	faIsele6Y6TSsxnZo5er9b/wD98kn7w8jt24KUEHLBEUDDH0u7r97pugq5EOnGZLSLa90olafTz
	VGHdASMoH11njCZLfVbhPulUk7rilztvyqUrC/94s9PkXaWEkI5gCmxrtz6LyxCrtwZHjPYkHt+
	U89JDSwfDsFUqaHg+JGW4gKA8VKqixVtfoRunRvqhc6lOTSdKI4Ve/88lz5aENQHlkyI1qLo3mE
	Gz2LsrmZ60G2uQaFO46jh4VcB5I2l27ncMDuTQNc8qRksPLnpcbYIE4dX7RGDBWPcPdrjyWQQXl
	etcmCcOSDj07N+D2wCJ79dKd7NFu1XBSTW1MtcWk5Ly6ys6zfXCNAnycTs0FD04I=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr906589a91.21.1797091270413;
        Sat, 12 Dec 2026 08:01:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8843626a91.5.2026.12.12.08.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:09 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns
 covered physical addresses for eligible_mem_bp
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114873.3.11840247103806270126.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:37 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
