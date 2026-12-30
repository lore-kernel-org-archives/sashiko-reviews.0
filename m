Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798651312;
	b=R5X61NSgmQ4QmT1Yf/A5dqk+ZSkNVLRtyxzelhRsIubqtRRbUsFcvV1mnlNjorVqLz59
	 SiBW7qDx9lY6UlE5eSQIqiX0apu7uNK9cLKLXexGV0gD/Xx5d5RVR+Y9KHZXeN3NPszTJ
	 hnh3WLfzy1hhKnajPHKh37NWny4MLWWYoCCDOyXnlT5OiKLT3kD9oRTdGsVqNwg8+hkHn
	 Yv/T42hxFS74kYgs1nC76Wisn+wV3Vme8ZqVK/XNqcQ+WRV4QKIWWySE8oL8/zkz0rNYx
	 0r8mbE1gGv4Q0OVj3jJRI8nr1vzLl2tWapLMVUVSWy379aIqhym7s708gG50178T26w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
	b=IIF/5H3T9Y3A1/BxnGYAGz3cQl9AouMdQq1Kg/dp6puh+PR1eBLk5tJy55KU0qwo624K
	 2ThDTNuJiZFSDYaLkw823VWi34gVJwcES2nbjSO2z1HW4pTMX45cqTTax7ZQYyDsId9fe
	 rnCD5LtFXWpG6uRzoCmXpavIHMsa082BZxBvbaNH6Ub2z/QQW12pk2efhuTUv071DbvfY
	 sLj3SFGNZVdaMWPDj/5MaUkkaEmDodHb9O7B3pHQGMmlutz2/d+mmSXX9Edyn9pAXGfNj
	 tS4AgZOR4VlFgTkeqOCrPYu2SgzQDFCp/qD3VFM3UdPft6t98SGob/u6xoHi0NMwYPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3+0N2Mv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC72606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 17:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3+0N2Mv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3132482f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651310; cv=none;
        d=google.com; s=arc-20260327;
        b=RgDhgcGzeZnKW3DHgVq4OkEYGHbc5iOXoRFJb0csbveAL3txcDzZ7RJcM42yzCIAwe
         /auQ2jJ8xX3ZwPr+pE8qHm9RpH5v4k/Zv2Bquogoxopqu36RvTs9eEObhHuZRDZtlqa/
         PvaKCLiewyGpoESq8k1o7byDj3oPQyt2IDzr/BDaomNoFzKr65CnD4YJZaD1M/4WamnM
         PX/pX1lo460GaLZxnmOvJL85emTRT8rUpe1iEggQWAmp9dXGEqJt394xGBkrX6T+5czE
         un4siuWWV6k537BHeNSYoaqjOM2IEb9ee/1YbQDVFYrZf/0wDV3hrae6w0o3SOAizw8w
         vgzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
        fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
        b=gBP/ecgu/0tbd/h7yHQg4iH9lh8PoweR7rDGP28ID87T2aEkve8FjMEhIxc2r43vcF
         HUBQD6X68nuQa82bm/SiJTJOs1BV1hC2LMClrXZ6kSE77CtO3ANt8XYr0DOCAKaFl4Ga
         eUYFX86xXYNmECaMX9cjKyojFZkp9NROU68Hj6iF1Mpg5AT/WLsz3T4hNOFKKO4QT5vp
         SjMgS0nAFUK2DRHpsXtMlqq/5xGA4L/x3CARe5DKU/s99K0hl9J3pdFVZTxBaqvgK0Uj
         jSnwaUL1EDbb6M8zmGEw1w7WC5ryFIXQN4FykoRj1iWkOTHAkV5yQyl4hXqUaykr+Z9c
         J3wQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651310; x=1799256110; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
        b=e3+0N2Mvw2OtmNyV1Il97c4GeU//pPa3R5yuU1QUuMuYidE5J67YjfidssYelgmBNX
         0plzJIf/zzrCfUYsk7qbRsJm0ObM+6XQOAXh8fKo1EsF0gyyb9yT4jRL7Y6PwbnfQ/0d
         WxlqUG0R3s8PDzIWMbnAYR2Z5UhFEZnnWQ/enJ8F6shFP279ep6XBlG6GV2Jx4ZKHY9H
         TvUdTXY0wytsHKQeu+Txc5ecRfJNLnHMGnmi0RisCb4V6UBFgR6fNxAhCKrGH0Ho/3k9
         EYxf6KZLdfglqfPkGzMjq+PaONt1GFlVRBex1t1nWR1+lIAHmnSEEJXAs1nJ8TyNRfeR
         R4SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651310; x=1799256110;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
        b=HHQU6yZLfVICs6dgCp5f5b9g8PtRpueRVN97VSTs6AFmx5OYS/6BYrFogd1wJdJnfB
         eYkPVDQ22cCRHALgMnRjTCfUx8UZ+YvjIiAh6VKqWkJ8bXGwh2NBXFq4Owb4CvXzLOyu
         gMylVd7NHZvM0xs1XoJxYUkDDE5fijr32+g/y1yf74i6ULmLWIXA+m8i1iaXKztsWNlB
         EEEtiQNgS3ZGzwf66e4wjTQfh+V0Uevdr2uvUDdwSixMKzarRQfwAete1nMGRNwbDVp1
         x4K/cHSz9mJlLaVoo4fYOLt3rEgpYD/pXsYNy3C9IqYznJjfHeEAfkHtliafs1OVdv+X
         y26g==
X-Gm-Message-State: AB4q+uEwQeo/bysABoAojmL83D0TOvDAqo/TB/CKPCOIPWGxBbJBODVI
	eMTKm4pFXbojDcMRlM3zJpei6bIP22/o3OXQ+V0mUHO+z+gX22MaGZR4APoz8e5RQs5PzOp422T
	AiPTUS60EJYFFTXXybUYg9IXPiUap5veR0cQ7ZTY=
X-Gm-Gg: AZFdTZcc/rfHcgzVM9oKnXk/6X0fEC0PWkK3I85d5APFOfOnVPvUoWHcO7/PK2hmCsE
	iUjBNxaudOElWRkAbySLU9rWKeeugu/nYFUU8CiY27XiGmRXiBMkMmUjipMJwckmuwwIZoL5k6r
	Hh6o6CSbLV3HWvObR70OoidQ6U5Wcj0p7OAbQqbC7QPKXDWHr6fX/TUMekepY5nXk32JxPsGvvo
	lXGaVdkD2TtQnSvX75pdLqt/5olTLblPFys1Y5MtTwNaEx5vzp2hLBH01hLDLt0Q3bjasUToR6l
	/MEr/rRzv5xnweJZuQcX476y7PUBt+xOeSfq1G0YDC86j6z/EFdx4NOhEzZKoxuDfwpLLBdy9gW
	w/av+vDYGtr1EO9rDFw4/9Z0RMLTFU7r6Bq1gzcqKjv480jwU6CXFX+McbMIRyJfxpK0iTKPGOu
	2TcIK1FAgCmj/cdFNP
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id
 ffacd0b85a97d-4effe8b9780mr45427975f8f.5.1798651309680; Wed, 30 Dec 2026
 09:21:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230152754.8294-1-gyula.sbk@gmail.com> <20261230152754.8294-3-gyula.sbk@gmail.com>
 <sashiko-outbox-292991@kernel.org>
In-Reply-To: <sashiko-outbox-292991@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 18:21:38 +0100
X-Gm-Features: Aa3M54r8IlstPHwjnnK6aySpxgaOtcKaEQZmX-zCQ1WDgGYBCs6Q0eWX4v565qg
Message-ID: <CADpv5=1-YDmqqL6OLnMurbszsSNJHpZMvuHFJPg2PymcZ+JBHw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the BO locked
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

> - [Critical] drm/amdgpu: unvalidated HMM range overwrites valid userptr
>   pages
> - [Low] drm/amdgpu: Fixes tag cites wrong introducing commit

Both are right, I missed that the pages can change again while we wait for
the BO lock. I'll check for that in v3 and correct the Fixes tag too.
