Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677651;
	b=fWAbHjF+ZV/yCU8PYBdCVTZkzvtzoVoVc1s9sXcCIiu/59LED8yJCTtF/VLZGyDGQXGJ
	 4VDbLZ+hUz9dVqhJT9fJCelF9uNSh0mcVAnF/+a8fu1c3eX83Oiy9vIuAst/PO2/fBn4i
	 9OL0OXSNJGLAEz3Tb7faXdxPNWDtrDY9c6k3gvlpPZgGutEzUAXjbqWbDUipMOCNrdzNI
	 g+gqdAoQ6dgpahnU5iiW3TJfJ/qM4uoqbyHZzFHGc7jmA8lTNitSNeL4GS5GyTb0n3rGM
	 oOHlNqqddz7xaLnEzLNURIdTxmEFIiobgov/vURk9TglK1qi/YDI4cwrR1Ugf1dmxrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
	b=f8u9O/PyXh1+vHIqYVUY5A69/onslsKUIgjIhgiJxF1zGypuJGKsCSzgCOq+4v6cb8tN
	 MD7D2njGl2WevsqaHZRpI+FU2hRM1wpvpg5FIsbDPibeDJ1Hb8Wm9YMOBwtANo+5BGkmR
	 X6cSaRYqwHWi5TZkGoX12EmMKELng/zUxV2SafLy7WSE6zrOe6lFCFZ1tvggPXI9DJClW
	 zWbd5BzdrmZhdL19b3k0RO8KFIti48xkjJxqcS1q7GyVNieVpfsZn/ny0TBTvsKOYwpat
	 uWjcrq5sSYwkJlxnYU8elgZ/RIxulD8kI+tOrYqAztBIfT7vUmWNqmteSwZOMNXKyqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpSb36wr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B986606A68C
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B986606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpSb36wr
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2041596a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 13:07:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677651; cv=none;
        d=google.com; s=arc-20260327;
        b=CcWiXuYw/G9wmF+bmWCw+qOczbl8bieohH1FxtPmpH+HCNsm5vslaBOGQnmEH0clXN
         JfUXGbjZtWFKBSmvj5OWRPNXm0P27jR0UtM8Kmgey/oW2statXdHIiEOSNXDlxDvt5Fg
         3ZsM//D79Blwp/SgfnA6qxbUG8V2iucXVEUQChEYvEN0us8vkDM/rd0Yi3KhV+n9sCFx
         0sReVs6MV9OJxbNhmCswto5H5suiwSpe7roXxvrIkU587mmjFSkVHjHs9ktVtyz2tGXW
         zsl4Kw6frvFC0P19Dsr7q8HUeFEnPg3Me1mfo5PoqikBVUzvjZ8zGfPvKCWyvK97xxtP
         eL3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=a7XfWGbrnkFLX2kMUE6jmjEwrDXcAJlgzbvYk+ac4K0A1SREVQnwsgzOgtLk2NvW2U
         zTP1hD8DEVKdysf0FZWrGu0GbtNCh6s10B+Pvsw52Uif2Z9aeKegFhT9iq/uG8uzuSiF
         WMky7/G1KBNFlGONdLmRpJCtQC3s4833Z+2fQS5nl6mWPeytpO3x96fqDUxUkWLnxSVi
         WDoFMNl7xMrcll0yLVoGqY33uGOM0YJ/Vjq2J0WCAdkaS3Y0ethSk2iiAPhvTturJoJV
         0jY/hw93/62uX+PGgouKWi9vzLWFsg6cDn2XHXvVgpCSeorTlhC3iFecxDgE6AVR7WLn
         3S6A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677651; x=1797282451; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        b=HpSb36wrO/lXSsN/WK/xu5uWEM74gxJBIseansLwEKd3H4EWUWxycQ4iZssf30nGec
         u8VDlIwVyKI8FIAUfww+N/0jtOyqjN9IAO3NIuTzbtHDtauydapkRlJ+ZDhxVaCh3QF9
         DkDwF3a6WIIsJESlPCJ1qFC/T/h1zHHY/LKEr0BFafYVawEgDvegFvHmhrVegl+E8pW7
         elxQz9FRyPzJqcUFGIQRLJZJSezMf5m2ZKIL4qSRCBCQy9XT+i2HoFMPM7BFY0DZSkgP
         789t7hum9Vs8GQGMxPiBObN3MGlLULi7ZaQiS8t27dffntV6LBrDuQgivTqX2U+sUxzQ
         aAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677651; x=1797282451;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        b=LhnguL/MkG6svkCB/zQgdZeOyuVwX4eqCNJEDIHJMxFG5U9kQgOp0B6nQ+6FGi0+g4
         G8NZB5ceRegczQ+a+/seASQY64hkMj8QxtW/ZVQkeWPDbW4KqUq4dEVz7XMRFBCdWqju
         MOFFGFFwc4va9xN44a0y01m451YD5B2VH5S4kqbH3d9rNCPP2GM4eDmfZ1FDjAiHxlEZ
         bTZef9sZX7zRTkFkcJNmwDDu0yy9uYeujNenh4+yp+kKsBQT7MjSHrJDYY2+kijDCfkc
         woHtBzvhc2QSWvlGehA8Dy/UQ3b++AV8UWsXM6xE3nvBa6Iz2Csg4DhOyhuAW9AXHALo
         8rog==
X-Gm-Message-State: APuU4Z+Hxr7/0Tc6tGWRytX5pKMkntKdoutRt4PPCryjm98FX7a+DUyh
	Ah9cskD/Nmkl48QGXNaZ1FNOTnd8mV5FWf9TEsMJjJGt/EDkAelqCZ1Z7krNBfUYmkYml3+Jxw3
	u5s2dlqd5ypBK/ZGMh+/kgOWGLjKtkhOnJVal
X-Gm-Gg: AZFdTZfHngtt110Ynk3qT98v6GHcXMHeccAbxzdcSOjUClIqrvwnFlcyv8NZLicGC7H
	iwBTuzpwEtXS9tScw7MiZ1+EBZh3g6xDDYKe+XucHyqQDB5P4d85F+v2IJGuIMFc5LNiMI9odFx
	pQPafQ/I8RZbm+wt1ymXYM3KIjNRlIZq69F7q1SZWmuvAjKFX5p788qsD85xYjxCidN7+UIxat0
	gpOd0p6mKSFD1RIZdRxgq3JpaA+dE3C4CmWVIPKlZ486yl5EwfaWjkYM2rPHTjd62DHIlkBg2LJ
	zqahCNSXZ3xBp0X3TrHt+G8Nwi7FJLCnMqyJ4pkj7FuNRIubVkyS9Xr5BG16lLRaekux/2kHYOh
	eFme0rVZfAtVkqx3Ox8LK1rFBmAUdD4bbCc8qFlfr+xSbzvGKODIXDqQUvJHKQwVVqJUO5q+Kiv
	3RjSHGslK4ck5HeLSOgZqugPf9oAF627ZvDYUYoyBe9FsRxxmCavNsRG/erhCkTQeDuhH8gVe01
	GSxxhMnag4=
X-Received: by 2002:a05:6300:2289:b0:3fa:3e8f:4b3e with SMTP id
 adf61e73a8af0-41561e2fa35mr12241887637.44.1796677649767; Mon, 07 Dec 2026
 13:07:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-2-phucduc.bui@gmail.com> <sashiko-outbox-253971@kernel.org>
In-Reply-To: <sashiko-outbox-253971@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:07:17 +0700
X-Gm-Features: Aa3M54pGPnczi3Wi2tPbQruFURZydUNGvK_lH1QS0kjny8y-1Pr1qdG0O5adecA
Message-ID: <CAABR9nGmZx58ZK0ZRDEkg5aZLDgbq_Fi+=rrasss=tYryyUSEA@mail.gmail.com>
Subject: Re: [PATCH 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode
 without runtime PM
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should the Fixes tag cite 367365051b06 ("ASoC: fsl_micfil: Add
> fsl_micfil_use_verid function") instead of b5cf28f7a890 ("ASoC: fsl_micfil:
> Don't use devm_regmap_init_mmio_clk")?
>
> Commit 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
> added the manual fsl_micfil_runtime_resume() call and the runtime PM
> get/put cycle in fsl_micfil_probe() that made regcache_cache_only() both
> redundant under CONFIG_PM=y and broken under CONFIG_PM=n.

You're right. I'll correct the Fixes tag in v2.
