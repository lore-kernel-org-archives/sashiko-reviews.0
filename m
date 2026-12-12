Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091787;
	b=SS8psyF7kg0s1EDeQbcnsbTm9Sk5Kdl5evln5/m1yeWfysDWqqlQsyjyUDqqCJeiBhj9
	 3Kjz2PLMFenXkZY14RmVroUmhBG0jBMJAxBlerwQqwenTw3BGrvxsYZg5Sj/Xw8mz4mFd
	 dJSAXe50eWr6Z4Ez6UcZIKnLsADBy+vtimm104Xu5YV0W5c5uBCKL1zHxnEtATLCnVlW4
	 jrdWvoPZqhbVxDX52uUwMVVfOlb2UvjoPfQh1gcD9y5FWu97/cRTELNhu9/GdAULHTbsx
	 BmJ/U22eZmh9A849IzfDx3MOXNXtfl3L3F9nlQWPiULsTTydWPIumnW/FcGUAD4lOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
	b=GnUG2MJKixdxEzVBRfE1dA7P28CgHQLResiYwjPSsFY9Qt5Y+3FUXHX4mUcqngMy7d7r
	 k+KIOY3uSQ9UQuflQaknSw7rsGj2x2CvzCjJfEOtbeE3tldLaFs4xUEnnswJTHQ6zDnBS
	 r9QKo/MIPQ5pns/J0QvklbZHMHIwqgwHqw0cnD3pnX/0eb09xqsuiIJ2dNqhLYba/kZyz
	 0QAJhojirGFrivuwHE476xz7ExaZbmKOaAXXaL0qJOuQtu9eXDF2TasbEuyqYp3g+yIaD
	 8WT3RvG2PYo1EwRH5vMmujMiJSknyL3s53Vim1GlfZ3xMhNngndhUIhC5rzXUoDMMZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lREiImy4;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFA6606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lREiImy4
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso1193535f8f.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 08:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091785; x=1797696585; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=lREiImy4Eyz2MN6t1/dzrWZR1Y0mxzy16ABS9hZRJu1hF1hvUoyM4hg6B0eFjDJ63D
         bGCQFZsDYB3dzw7nB20T159VYVqG9ceq8IGuC2C9weIYsjz8p2d10E0avNpDSOrUUccQ
         9QxKeEhHohLlOL3sL5QK6e2H7grbR4Nc4De5Pp2G3ScNvK9KBQgugzPwszVvRokAR92k
         EPIXt4Pj/qQNKFVIlzJq3XqpgXu8Fx1q50g0RTPWTN1gx8jOcU1/FlIMNpHsghinL42Y
         M+uKYfGQuto9dJC0UeXLq0OL05AfKuOXA9jkiIhXoNirr1o3mVdJBf498PL0CvkIEG5s
         4HLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091785; x=1797696585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=2FJxAJMimWUUA9TxaERkCSut85XsI539lpqok9czOjR1TqI0caDHxX+zx0x2GsCHzn
         0bwyf3mYz326DqvCoCw7Iy7GAX+LyyGXgOlgItg1bTfbHNHPp2KH2PH1AokE0hlvmCv4
         bwLINJE0TVjtraByZQerfW0cZulgjyDJxYoMfFBj8XCHIexs4/cHKomX8/7KI3EruCUe
         X/GUW+AiclQz5kanGBTYoof8mBuv/7S3vHPcaHwgoriYWG2/FLeySJyNzhITbfz9qjVl
         Q/wKwlDasiMTVMC+WTXFS/dKGlva/s+3fgG7izrZJF+LX0Uh5kk//wjiNfM3RJdB9qc4
         0NNw==
X-Forwarded-Encrypted: i=1; AL+hErEW/V0qljWXK6yXTKDSRvMXkszh7u53wgvY0+DZCMF316MYJ+Df/SOPbIA8/ErbE0jx8eVflNhXgL5SHRNiwMA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLfQH41AirHuq14BDcQwSvUNqEDPZGJuw2GqwSmQPzJ28awglB
	UdLWwA+n3egSuk205GRMhCjzHhbEYI87mSZjN1guUJXaolEhxd9QofID
X-Gm-Gg: AZFdTZfuyyXW+/vkl24yIfRGvbSlEys6wj4hiIb7/PZYx9UScvzj7RaisX3q4bET4w8
	9nzknrIW2sRLPDlcJtdIGOu8IQeHe4+VXptUayIs7oN5bsdVhBqoIVDtKkT2K6OxcFVsg79luym
	rrQPq5PbxuxktqMGeavVJjlgztEQvS+HY4gzSjiu3cmgwap69hNXiGy1q5JmNNiAhyV1FuOdzpB
	DmSet5HrBkCmIgtcJ8RVB/loNvrKmKJCQD3YA2E1gfpXtsarJ+RPQlvMLlBv6haucXFF+cbSkKy
	In7Y9iM8ICUpmf0LldfDz2RmuZQasGvja3nFndVqOll6/Az99l7adRTwtv1LYCLF35lB/wkpers
	So03Ac/wDHJIbYsuDghMJzY3sul5DPGF241pM4As+74ONnvhyDYf38OzKNDGD+G+uW+fjLDsU2d
	Me1lbw7wapPDcy0Cv+jGGO6Jz3EfoPbR835RSYw516FnPiSMKKyBxlWmxUmRqFpw5/JorL60Tvj
	CLxJbs/kyspwIGnSoEAkcxRfgrYorxOkD9/EjyCuXKCMhaZNtftqd470YnEAtYFcFRVBpMF3+uZ
	qOtFsdZqWm0tFrOxtG0Xw2bRvfzTTpQe5FP1CPtTsRfRZcUi7Sbgnw==
X-Received: by 2002:adf:e001:0:10b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4e4e5a5217bmr2668176f8f.22.1797091785304;
        Sat, 12 Dec 2026 08:09:45 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7ceasm13173310f8f.58.2026.12.12.08.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:09:43 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] jffs2: check the data CRC of a node in RAM, not through point()
Date: Sat, 12 Dec 2026 16:09:41 +0000
Message-ID: <20261212160942.141693-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-263333@kernel.org>
References: <20261211114851.3803152-1-orgads@gmail.com> <sashiko-outbox-263333@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Neither physmap-core nor Octeon's flash_setup sets map->cached, so an
> uncached AMD NOR no longer takes the mtd_point() path.

Octeon's flash_setup sets it in mips-next: b28fa14015b4 ("MIPS: Octeon:
flash: use the simple map accessors without a shared eMMC") sets
map->cached to map->virt. With both trees the board takes the point()
path again. The numbers were taken when cfi_amdstd_point() returned
map->virt; it now returns map->cached, the same address, so the reads
are the same. v3 says the board needs the mips-next patch.

> The list of pointable MTDs also omits mtdram, phram (when cached),
> slram, pmc551, and uclinux.

Right, I listed only the flash ones. Those are RAM-backed, where a
buffer costs a copy that point() saves. v3 lists them:
https://lore.kernel.org/all/20261212160922.141565-1-orgads@gmail.com/

Orgad
