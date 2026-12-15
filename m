Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374404;
	b=4qvWVSIr3RzOz4Ryfz1DieOOioc87pq/pssVjGcqgT4odyNFwSqWjaZPnZpL7jNRSPof
	 9dItf81ba0agzKwKxC+OurX5dHSyhpjGJwgnqQe9eqkKRawkpa6Mr+w/mKsqYXZWAKyGX
	 kIxUGLoBhCTK9NvX7sPu/W/YrRoPM4IbYLifvGSzu+MRWNLB2zy7R+C+phyQozp7TPCIH
	 mC6p8P4VdMgVuo+gAdIO1N68x0I/Ppy959OK47TwNSjLGtrGP/t1DWlpTSTgjrd1MnAhO
	 Q6DA88VaztukArjJSNjWu9thWa3kRLOoAQG2VUrdWi4waxs2qK2YZDb3h9T70+4YOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
	b=0c7yGtlk6C4fQu7Ci+gyhkAUnNYDV/UpTya+BJ7Y0wp6PYfQluPjC9YU09rA5Gf/qcaw
	 /aBMIMtGkuslx+pk++RsmDelV4kSwS/TrFprgY2OEdf4XE5adzF3E8dnfJijSOU80/Ms6
	 ZwF1wpYGFkCyrCFI82qkMMDIZV4ytUPFAsFEhUwtl+yGSJgGBLhn93FVY/xqkV1TEttoJ
	 mzLPmo3yJj6u+ZBzQuch5GQbfjEjmrkbgQAWDpTjDv8p2+BjTnBS1nAcygF/S/XzgmvEP
	 mWPSyiN6GIQLosr1Mh8pqbQfLq45Pqp9ZsW5eKYed+WVfupJBbPvfn3wJS9HmTmTVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sg6gndEY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A592F606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A592F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sg6gndEY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso11967215e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374402; x=1797979202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
        b=Sg6gndEYIoWcuAuyxO6F8yTbw4MGJLPxt3FAnXwTv7upjDOxGzSWA3icoqHk5hcQvR
         Ji2yyOW9MKlIfr1EnEF9wLTTGu3yI7+1IXfAAsx/lkQOrbDb16jd3Dkwn32hR37paLqq
         RGtamMIP4Il7wpLKFeplsnCZ+sAAiBdBeaQ769KueSySOLp3T2utsS39vst3lSKSE5GO
         f4os1tvlnu1VuF7+kDX6zOPuAn/VIZZN0ki366W+Mja4WfIjhnxBOdd0Hi2fqGV16Yrc
         n6pfHLORWCp8p/8foKMTR+yFdvBwwfYilEeoTMk+J8pQi26KY+A3xe3zGxebunp/e47m
         lwzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374402; x=1797979202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
        b=NHaFbXX63P5GMHh94zH9Aoc/Kz5DRuWsKMrpFVq23YN1pcYA83r2H6r/sjO6xlRIsD
         zOHCFkWwTc7LH2SZ17JGJLVsF/zFb6lz3YSXsXjRHNixFM2/B/1QkvQJ2vJimR5XHC7C
         EK6X7ul68g5F3uEXBuDfQtuLY8Q4e5ZQzS+KvX3tHwK6l1AXV3eccXQFzG43ztjKwHPk
         GRIBhnTUUledhU24Mv1RkaGLKw52FD4XQ/6UdcEtBvM5O5T8dw3NdYX1KMmIizmwPPoI
         K5BaiEIaEvY5JzUKqogyvkzmmafu6LhXbdHogFvTlW5/irO7ZTkiYFBmm8oSgGkm3Uc8
         T0Nw==
X-Gm-Message-State: AB4q+uFVaI4OrHkxgj/puUjPK/ooZtv+VR7phzZGgWdOvOND7m4umqby
	OBgNbekbTc+josz1rWGL+IWPo1e9DKXWRUEv5+dp0kvVOVNtFJkNuhaAKT1BcEzN
X-Gm-Gg: AZFdTZfLpDJjrS0iy0QNOM1fYZ+6ZeT01WqSTAodRDnukf4v9tx6iF05q/w2YwQKUjL
	WQt+AWtTSe5/g8yn/BVqaHpd950LLytvo7rJz3V8ccPBD25WuZMZTGD/0tQykJfchiIjCnfxxiK
	Faze5OAaefMvKcu7M+3WKPsfRJn87GyQg97jUo6ygFVkv7MiRV+Wgjk6kjPN+q+Vf2t49xxqsKQ
	Gm4Guf7tajPHQXnHOo3LMVEEysxPXjOK7wud7uVV8mFU/q/BvYATn3yT/Uwn8kajaXDNY0pGOvh
	6sF0vuyv7gcA/jGoKea3+S/LwjDD10vaBmOkn18mfvXxQnNwRLAMVn4saU1lVW054+Wq8C9RDUg
	vs5iebSAMLQSKuqZOM8Ojn22t35eJaX3+Co3Js81V57HA1I/yCHSf3wcB/HBpFTaGtM8Rs69F5F
	GZUXUF9X8kB5FCzeCsiND7ucLJYTwZmwO7aPi5RcwHsEz8aL4LZjMrnlinE++q6w5pn2cBa9AIo
	37Xea7QXgZqZkvlZvxArcao7ALS1L8oU8yndDdnMx3rtbcLaJI4lPTdc5hVoQXt8fwCKQypZGkT
	23E0CKDLttTN638K9mpEi3Jz7Q16dLPkk4Dol7swmQ+xybMu
X-Received: by 2002:a05:600c:8b85:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd92d2d2c9mr11293315e9.8.1797374402155;
        Tue, 15 Dec 2026 14:40:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm16502395e9.1.2026.12.15.14.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Tue, 15 Dec 2026 23:39:58 +0100
Message-ID: <20261215223958.182184-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266735@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-12-wafgo01@gmail.com> <sashiko-outbox-266735@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- bcma_core_is_enabled() checks the second wrapper too, when it is
  mapped.

Not changed:

- Reset order: the vendor driver does the same. ai_core_reset() in
  aiutils.c does the full _ai_core_reset() on wrapper 2 first and then
  on wrapper 1, it does not hold both in reset together. It works on
  both slices, also with many unbind/bind cycles.

Wadim
