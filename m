Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091288;
	b=x/cFV3cw6/UtTuQsQ5DH7//vy44GwAcRl+5LV3+4nUKzHEQ61oKLrdYP1A6wGdRpBve/
	 OuPV+zalww7jBzd4KC6zqw9oKpmxk0vIqI4cdhtJEnB4iKLy9ULsAoAejKhSixknIqe0V
	 smGrF0btM5nd7CzeA4oHSWARMh6rIriRYnG9Pajh2GKOwFQeTCBh+GaHlUhpm/qc2LPFr
	 bs8Ke/mS4AmcqK1x0yoqw7kUQx9iSfrVEVlVIb4ZFp/3unhETn1BSM/ibiHIncBve0UV7
	 LbBjd9cXi3P2nadAQX/F4qPf0QfpW83OYMr0h1qgCSZF7d42047MF7f5D4r7+X43LsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
	b=2F1m6KT/Cin4ep310q+/2ap8ZfwP9xQ1YdkHOfrSA6GJigPy8OJIU/ThYrgQokb0aeuu
	 aqVFogsaeRlCzSrPWjYDj9HPugK6kpEhzR/JsHbd4S2TRc/nzAcTKQHRfnCjfzSSUpfBT
	 +CLzzEAFh05ltaeTe5gHq8ifXguEbkZ/RXKb55l7+fXVXviRyJXPv1fizgecbqpn1JDpo
	 YnWenvJloIffXedZYtc95RtQqtoU7MCCO8D/wGunJIA6U5D2MF5ORSRvoukb2yUrrMtAi
	 ZrxF6mC5vUoC5zUC+dvqZYJ5j+QpR2b7XcTgEqPMyNoFCln4Gd4Htf553XPDTVMArRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWjn0IzI;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9DE606A331
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9DE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWjn0IzI
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so22563495ad.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 08:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091287; x=1797696087; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=oWjn0IzI18ac21MHmNcfjZ17dEpy05JlGBKKRAIxgzRlfq7Vzw+pTpPES10pRXWr3Y
         lUdpVG6Yo4VEBhUbOfryHLUesmX7Wun/tvhSJaOTvwC5XMMoMSFgPBmdpXRlJuq3/e16
         f0c/SbCA8ARC3kE2qmPVnjaQvBt+I5AH0O1Pr6nX+4Ecy7v2PUzfBOxdFXKamLHBNAwb
         m55/UpYpOl6hq28hY2oeIebanWPg3HvpmArBRxB38vzIcq7SkvSHR2xGNUs2gKYuKhdt
         8TkVtP0jh4UHcqSvdjBssBnOvGPCMNRev/E+GIr2mNeX6OTKGwGt89K7nRGiBXXSB9pH
         C3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091287; x=1797696087;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=UPE7Jc9nhnaav75kb42Msu4KluodQ1dV3CSBX9ib+F1tIJBtG4F5yYWvlWwQJAIGH9
         1kYVntE+Abw8iMBonbyzDlxi3etVQ55rFp0OX9Mb+tLApfWtMrVQM3VYNpRRHqoigz8o
         IqCf/SGhvDJVvZScgjz7GYX5FjvIUK74pErKjAJ/Bb1ETW7746fWwhFLv9b4LadV1pAK
         mXtPeiS5+YMIb8AkUjIr5LVnGN3MOEqBAXwcmiMRsF6t3mTTPsw82D0q4Z8PEnJFrSPD
         oD4K5LDIOl3z0DvgrZ1B4sAGz7BfZsxhJZLHhQ6HNWVu2wkO1T5B2udcf+nnq56jM/ad
         t9lw==
X-Forwarded-Encrypted: i=1; AL+hErHMfeOjBO8PzU8p3vEmre7vLGlGtshL45xHAgy/TcqFMDcorXWEygAeEU887IbM96AMXF+jHQcD3bC02/Wk4DE=@lists.linux.dev
X-Gm-Message-State: APuU4Z9m9GAN8X0ht3hsWGhDZIoCKSZFMaXvI793ElJQE1N8Dfh+kw24
	Xrlyf5dzA3Pm7/8f1/nCyGAXQD/nDx/GGnZDZbeO0rhT/ssXo30bqVdO
X-Gm-Gg: AZFdTZdXNHOaRzzvV1wSZeegDa0wwW8v+XD2kH+l0A440aWriK8fwHRHl0zPoaNkX4s
	xQ7//Y3fBhsg9a2ZfxNUj/5ypkHTFm/HfJI8OWOEG5eLL0+kt+EggtKQQlA3VezceL1kGz5LNEm
	1A9CTfEYikan3EDsUj6vrxUJCQ7y9W2HqNz6FbB6xAlqgQuoV4e1ojz6jbl8sJDHDbNf7tghssz
	RagiAOeqiS2FJi0H7bxcff/hSS6OZfz+4+by08uAzGzjpL4RIads7lYbJcj0K488mOwM4YAlnP8
	IZeab44Us5eRW/Q7jS3YhN157up2BM4grUmkmaULmp6pQwrLDfvuKww5vscBJyUsWnmf3V9X6Ba
	Q/r+8e/C4DtLC2B1IsCeT+8a7L5Ckcu+XOUliP1keQRxWco8fgSgSQcSwdy2o5lv94GPfJHy4Pg
	xfvlrnatwcW7e9SPayKsC8ZRmVULk8imDFYexOvvkdg+JPKvWwmVDaxJqMH9kERpsvyQiC33VuJ
	ILRlBoaoVsoERxFkBN8I7I/lZEW8vzwLqfWf3JzDGaO3vtfRXJTJi5cGkQQxvLe8sk6QK16g4aG
	v2Z8DxiNcBUPIQdn+hVaBF1WHYoPc8skz6DmVEIFky5svpLMcaNXynUGOeqZ7pDMUfBJxI8M01J
	4R/OydOrIh0sZRaxOZqA7V7eY1x9jdGMSQPXYWBkd2yFw1P9dqRJTe0O1d/hklA==
X-Received: by 2002:a17:902:d50b:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f4a93e8745mr11312985ad.14.1797091286949;
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm5119075ad.24.2026.12.12.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114890.5.10327300832805629412.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:38 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
