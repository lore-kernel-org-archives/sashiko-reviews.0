Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877100;
	b=vgFeyyhDxeXb/NmmWi44OO4WpvxkuG3sc8djg/EYKFbo/UyijmpVqrUAeQd23yt515DV
	 jYWrIQUJ7klYYOG4uKgGbXkrHXCNaEffrJFvrfpMfWXbxmcMas2alBChQipHcbLXyh3ef
	 N7e9aS0OppZ58NTQvTxXHfz8yK+ha5ZrZIcUAN/n+wFwM6RLXuf13dhP/Gdc4KjqTEcOt
	 NxJWSNCAD7ErPeRWgtTrD0siz9J2IWQ7fw21Pw5G95anPN7KwuTv/pYyonDtSrbEKPJQx
	 PkN1xD/YgqUgT9+wrd2PafWoLcjOsDDd0SM5XDYYjJUM2dLROP8Mv5LZLxkxWm35hNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
	b=wR9AIDFBMc6qw7wgLN4B1PYLdOov+X5AW86DSQgAVK3sEdBANrwyEWwQHn0LC03Qeueh
	 PefRAYy8nbmzGlrVzAZnLR5mULANeYfTGpEMx75FAHzCxHTvTsXSbi1pFBgmwlsft+Ukw
	 2YSXwpqM4KYfw3XCddOjDF0jqkV0nhXTl4crThSsL2go7otwqhiiu8VsW1Le1ePVEghtr
	 Qb8RE0lS+V1JXcxOUFNOePCaWMC9VF64zvRdd2mopCqJzh6BKg/3UKmm345HgbH9s34+w
	 pKhrXydbZh5LYcO+WXlWirvSqE241iBJ9HVk+0DyEgSIA0n6SZhogUv/OwMiNji8Veg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiUavxHB;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA37606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA37606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiUavxHB
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so9199075ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 20:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877099; x=1797481899; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=UiUavxHBfRR1wK+bXct+AR6B8dV23iCuOXV6iUj2fBo9Xz5nFPLdaZd76t46MTmuL2
         QuN7/GF3o7iuqV3CIE1j+zR264Zhj5p6v5JC4i9hqRzEjLzju3puaWb+Lr+JNJ7uoxAC
         hdHVTZWFSu5l++bcs6j1BAXKpeflaXNvdBiR8x1E2mKOv7VSE2j78/aNnKgbEjHA06ZB
         Q8Omkb2RNdD21nKTP9P0JIV4W+Unnjyx3G84f3D0kInJZyN2X//KJGcP60Q2Qzn6LnUZ
         NinwPnbtRyU0nMbsCskLWSCF7zgaw6ZTvX7wtRUadMBp8ZrjnyxvtTMAeZnxSR/OuXF4
         XONQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877099; x=1797481899;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=ZjESpPfjoFiglcdkCZXJt576lhAiwSJqyPGdlhQ2sArohvTmrtalndWeVDDRUEkSvt
         4x+aOo+RpNqzHJUaoAiaxwV/GbIUftkn9YsF29gqaxJ2ClFu4BJGMM8d9cImHqeBWwOk
         /TvyrpuiOvrP+fdUDIYsfIuA1lSMXluGB4vKWzzTcVkWsrrHUliohQ5zR4Pf8Pp1vPBi
         +jlwBDy9bf9+p52EhuiO3yCH0EJyVrK4qgQS4qX3SQQDwGqCG9Ds0pt2AtCXtljd5F1D
         EelZbRIKExWbxOjkdPigEVcX8LPikIPOYOxlZiW3F95LwcoXsPnNHwSg8D4uaN3SM+xw
         O+9w==
X-Forwarded-Encrypted: i=1; AL+hErFfeENe9bV4InEjVBwzeiu5yiEUj6B7Ut8DH01rHWoAPkq+yMwqKMPAqyv62a3OS1C7cBOHQuu+ydaVtAfwsrs=@lists.linux.dev
X-Gm-Message-State: APuU4Z9MPi1lKi3QXjOIX9bYFOa5V9KNxp5Xt0tKSOSPdHrS2fVgLxlC
	hAZINYfjJQpFz6gJC+jC21ZrNaMmQhS5mYS6lwPEPXLdd3rQAuNxBPYT
X-Gm-Gg: AZFdTZe4byrT8dKKD/DteVnoBvCVeh53kyApAl/z3J3gsJ2fJbQpdT9ttGbn1T3VSAt
	3zRcbGOQwGBajYwjKR3FLUjrKxEG8prOCwLcaBSI4jjNdjKtMtKcSIa0ZzFe5CvXTj4rCwO6lwk
	kC9asH9XD7zxBOVGuvQmLJzoBX8oFM1+R70jcJpSg9oMoxOcoKeIBhZ52CAHjCGYLKbLH3zwf3A
	4Wr55AOXMAePG/cjU8tdX7ukPdeAeiHXZkCraSYuUeo/BzsHw2S2gShQTG7rhiKjzZO01zSbUe9
	eSQr8l2KcdnIINOEb7AaKNV1+SpMBEC3iLPIHzv5CK5r2C18lDQEe9/MIS94VWQ2BGrS7O/QAz0
	hhTsIenHk1mfh5Y1Y7ODEl6KHeajSMLcKkZxvwqE7FSWF8rmlatCKjmg8WSZiKP18Wbhb5slo0S
	1kjwceIwgynpC4W9QYEdGa1UtMaqbnZwbz987hylgOGPMwjQPkqbVHjvghjKFI0KN8t2S/c2QsF
	5UhjVmoQbtZXmJLiAy7P9YWE+wEZT9xcfeq+j2zmLQP/neKn7zHc1gv4yHSVxzZNY4bRVGIao6Z
	bJWu3cpQFWiPesBAPvM1wnu85j6uFGI5GevZQ5xM44IBR9qubE8MbcfOmnYtltdFrfLnSSH6bjT
	c6L9N5vmh+kItKV1f1LZ8mriHW2gdYrE6G5CMj6I5WQnrLs6CLHTwVgb0/dnnNfw=
X-Received: by 2002:a05:6a21:3511:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-41c5bfcd6c6mr5855674637.52.1796877099321;
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2614645a12.13.2026.12.09.20.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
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
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:18:18 +1100
Message-Id: <179687629864.60754.6217964265399275104.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Kairui Song <kasong@tencent.com>, Enze Li <lienze@kylinos.cn>, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261210023410.94530-1-sj@kernel.org>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
 <20261210023410.94530-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 18:34:09 -0800 SJ Park wrote:

> I feel like this is bit too much open-code of MGLRU internal.  I'm not
> sure if this is the best and recommended way, because I'm not familiar
> to MGLRU.  I'd like to hear what MGLRU maintainers think.

Makes sense. Sashiko also suggested moving the check into mm_inline.h
as a common helper, so I'll wait for Kairui and Yu before sending v2.

> Any reason to not using the simple and useful folio_test_active()
> helper for non-MGLRU case?  If there is no reason, can we check if
> MGLRU is not being used first, and just return folio_test_anon()
> output in the case?

Not a strong one. Reading flags once keeps LRU membership, generation
and refs in one snapshot, so a runtime LRU switch can't mix the two
representations (and isolated folios get skipped). Probably overkill
for a filter though, so happy to just return folio_test_active() when
MGLRU isn't in use :)

Thanks,
Aveline Noir
