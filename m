Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786531;
	b=CV/iw3dLcWh8nmhIpV1BtPZQ3F7G0kWRyhEcMTCS2MfpmS67nGkZU6VdVGQXzFljnLX4
	 l3IwFfCsF9os5eJk6mtZEfplVPpSBYrSGv3qT6oe2BCnwjEe2F3jURdUNVdWjt5YGJyex
	 yc1xkvgxv+tao+9F830+piAfg+fdnxP0HXZCRHNveDiIKGULvfgRGjgYLm/csMGCaPDrq
	 dG7Z31++gNGRAR1BdVlJXuMtYZtrSWddj96rnBqFgiqJGoSP6O5fGwbefPNFKFtrJzCGa
	 uZxF7btfWMXKuDlKEZLxJ4wQIgmqBMIB0KmIWK9737tATMsu6jEGUeJIBrHcBzb6P8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
	b=skn//mKAKc52octbgTf6bfR6Q9oJAh2z0E8kprbGkLcu0LdQZOQoRIW5xsMlD18VhmQv
	 oHa2Q3e7R2J0yh2/aA8UMOraLeLyeqysRNXqh/WzPuo7UUe3qO9W4/f3HzJ0hlTPfvfZ0
	 SACZv9p74IoS/oe4QtwNex4aWODHs1MlmbUpG6hmCGEGrXIDEXvrL3aHOd3AU3uCpAfRu
	 uM5GQwRKSF3JIZ6GIHUXRUj1ExpClnsXfP39sDVR/pDgN94WsOyENTEQ/lW+jRLRosGNw
	 qfML0NILQ2gaHIkOt70gVwopqN/Rzg4EZPBgs+c5suTbuhDdTce1N1YSfsJ38s6RXYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX4uNAg3;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44563606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 06:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44563606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX4uNAg3
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f71ffb62ffso8449015ad.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 22:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786530; x=1799391330; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
        b=bX4uNAg3nI9dNRYmqPtgaxLHdogCgyFiqneevw3e0lGApwyQtEysMqkKhKkU8dzOmj
         pZeHqJgo4ivuoqQ08bZu4Dmy+nvXpaTyFOYAIZEDe4BpNBT2doOIjnwtF2wN2ims6j7j
         PmUQwawB6ufCO8e0G1CIoJk3jndGYJHzqCyr8I1FIcw+Oaphl/hrQnjtOYErJ7zV+xgP
         aRlO899oN8sB27OL34aCjnFUWk1ApvDqey/w5fIybKOjCATsOlJC6F4xU2rs0og/KxnG
         ELfckSQT6/xVkF/AR6aOL0H/ew8PaabTlXtZ2ZoO0T14C6O7BtnlSdc3wReg4BRom6j2
         M8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786530; x=1799391330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
        b=wERKPxXlGzy6VfTkTAafz0olfaD06PSJKc6ZMp46hFeG+S1r5ogHWF0hkiv6Hmw/NK
         wqF/QuS/dZaOlynUrfZHc2YAKMRubh7h+AsBoeuYNLFXAN+wPdROMbOTbk+rRr42Y9hO
         qM/iadcrmAWqDfmGbfwCaAHGOnMlhN0431plK0ij6E0tSwsnhlfJ/3LCRpJ4dHX0zRPK
         q5GVseg4d5GDQK+Nz6Lcy6YQ/ZXSwRF/yowRt2xq5rEStYSVJzth5VTWBaVp7bghxz5F
         vf9kgXe9CPXY2cyHVc8Qmi9n3HHWapNsPBjaaaRVyl/NVQQ/lnmsBcluOPy97/GN8r09
         3Dyw==
X-Gm-Message-State: AB4q+uE3oCfH3o1Mo5XtWSAAGyIWTfFc7vXnvEPBjiJ9I5yXHm8/4NNW
	VYWyaIYNqFYjVUf1GbehSSgAjnaIOvXYF3z3Wtzo+Rb2vSZAPaHINXW0LAXayrfs
X-Gm-Gg: AZFdTZcUi/MQ66CXxD2bwEmlVEum1BFcc0Q4sfAoiBDHR7ZCRdYHl/r304C6K8mFW2a
	p/HIUDXUO7AzOlozvyJR6fBLNAsi110ZNbcjeuH5Q/5qI9aF8bKbZo/hYTWXT/nhS3D48ggHu83
	3RyNH9ULWcGs0kiIjx/5J+rNjOPcG6Cmy+qEq6HZa1zXaH1bSrw7m8pzxUjUDOKt1jM3cnLzZ0p
	xaJ/Qtb8YuuT3HrDt7L4KZzvMYIc7XxhPTdBK/gD7pjgozVtRc2tvX9BoLdlka1dM5+xan1XP55
	eFAwfLni2Xy/IWD/2XjdXpilVLbMC4ukPDCdPq3ZvD269BsynaQtRYCd2NINvWaWCrgxG1SflPq
	gYuao1H3ULhNy3JwOJKVGGWMIIOD42KL7MW6CJlBMZmlC66Go5UzX3oeJwWG7oHdYaAf6k3Dd+L
	fJDzCBLP43mZGOldSJ21D/RguO339/8T4io0k48cLzjUbKbomWeszZWsGyE30aBdKXG/xygjicS
	qa/Z6lc6GdaItz800X0Wed9ERloPNJNPe3zjDTW+nprOCoE28W1KG+YCDsWaU5M8m1WR0pz4KFt
	IcGJWyOQTQo15ZppRweml0gMbO9poRNu4SkVnA6J5AoMzo2Gc/KZBvp7xaFKcrRd/OFVcqEjQ6K
	PqOFufxa8LDpWbsH5MGKkrg==
X-Received: by 2002:a17:902:ef4e:b0:2f7:2cbc:754e with SMTP id d9443c01a7336-2f77233b52fmr409274365ad.3.1798786530550;
        Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f8a62b0abcsm24598095ad.55.2026.12.31.22.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Message-ID: <79f3801f-cdde-4044-8209-095d953439e7@gmail.com>
Date: Fri, 1 Jan 2027 12:25:24 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sashiko-reviews@lists.linux.dev, nat@pixelcluster.dev, dev@lankhorst.se,
 mripard@kernel.org
Cc: dri-devel@lists.freedesktop.org, cgroups@vger.kernel.org, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
References: <sashiko-outbox-294534@kernel.org>
Subject: Re: [PATCH] cgroup/dmem: Respect protection if only the root cgroup
 is shared
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
In-Reply-To: <sashiko-outbox-294534@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Does removing this early return introduce a full root CSS tree walk per
> buffer object during TTM eviction?

It brings it back. Before 3d33e9c726d6, limit_pool was NULL if no limit
was hit, and the walk started at the root as well.

> Since page_counter_calculate_protection() only depends on counter and
> counter->parent, walking just the pool_parent() ancestor chain from
> limit_pool down to test_pool would avoid both the full tree scan and the
> unrelated cacheline writes.

Yes, I have a separate patch which does that and doesn't write emin and
elow. I'd keep this one small for stable.

I also tested this patch with dmem.low instead of dmem.min. On v7.4, 51M
and 60M of 307M are left in two runs, with the patch all 307M.

Rahul
