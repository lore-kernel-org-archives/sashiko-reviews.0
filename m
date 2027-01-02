Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893479;
	b=XLnUnrH+LwLPN3aHW3bakYwivpdMpQN41qrzrZl6677g51fB4q8mCmmhkXNwgCS7X6xW
	 GyOZSHuDaUkyoyYy0rJMly5w1yMMH8mhx5t0gBP2vI2MgOIY9RzZ2U+SK/0ydTjOHSzkM
	 LpH6wsNl/dU5U9xB7JQkFgHVwiPEdQbDAkKeySWjwqJP/cCSYVvddd1sfS+Xn9qieycZZ
	 GPtEsRA/8uNT8809XE1sqwTPDooR4526NvmrBsbrh8aRmy9Gg7qrW0P96CkjHcT5w7UoI
	 alfSL8BaVRnlrzM1R8axAIhfdp+4+jUDepiSYJzfEtfqLdsjrn0AAWnY5EwXEdOtA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
	b=NKMSlUvyxIzzk8GjJaef6zkBVQwE3b118e/54Y7JPMzK5DwXJFU921HsC8D3+lnBClYQ
	 8X9dXkPt/mw8r16/dN3db35FGh823/MsEWqfMIRnrmBgGFGhR009smaMIfKfPCp+tsagV
	 IXmWdjlG8gAC9qUe4ENeAwGGGj21le91zGD1sdLXwLZPVOxgV6NFxov0PArD0uIqCdsfl
	 KzPVSKDCGfGNBRTTn1cCY+j/dQTZhY+EUpDveouWAFC3HSv8vfuUoJRVvBS6RGW94cCdK
	 xC7w5disloXoYw6pINIOvK60yp+bpgXeTgbACK9u+oShWhfhoubOxSz0HOyZjvastQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXeYCPjx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DAA606A685
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 12:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DAA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXeYCPjx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so6311485e9.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 04:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893478; x=1799498278; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=vXeYCPjx5WcrRpvUBNk6Vrb6DeFNZWz864USzGFA6NuWtL4lIDsH8E9B3/u9MUfFYL
         Im9D6OZgSxgcRWOsEO/OCjxviXRnOxM9zpsJ9ei+nJpmHVG45CZnstHOblxlbnBZbiL3
         iTyL+QiF+wfdHK6jc0O9kvouYGkaYQM1/EWk9uDFU5515qeqr21DyoEbK+3DBxoBLPp/
         3KxU8e+ep+9rZpw30ajyXxto1WHbNCwu6RYo2P1ZWrp0wYs1skXibohtVqAd9Iu8wWt/
         4iXqn2hM1u08YX3WLGANR1V3Voo9G2sUVp7mt0scYP9bwh9a1OoyAv5w6a3dhfCNj4JL
         CXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893478; x=1799498278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=tSEKqVv80fud7g9Lm+EPShOv68WtwgtRpt4F1ReIX543EmMwyKsY0XEfNLLTVMxWZA
         GV1CqwlKawkcFses9dMz/cbHTa2TATvddpS1N0kiAdiK4lbW5mrlLHxUBXhbylE6/MvK
         Pf/EdN0u50+XvjY9udT+4ZF0iO9QbbAYEGuCKuAIZ34K17DhGhbfursNJSNpKS8H4wU6
         GPigDRWFjcSkbZFzCBsSTtzm8Rx641DXc5cT0S/pv7YIrmmWq38Kf2PEjn4X3DwbztG7
         N0F28XfXP2ZzRaTyBpncPYppknnH7Dw3DHU36I/aKMQYQcQeQid8zfMbbn77vW/TuEyt
         CXRA==
X-Gm-Message-State: AB4q+uHipOflYni/GKCzsQHzTJYkDmnUsPvXYAtMu53KWgsyNfIbnLjj
	YIYrcBecR/YIh9KXXvFwDxBUM3b0Xwxw868hLx+MT/E0yICNaKdGYuqU
X-Gm-Gg: AZFdTZeT/6VURtkbVTpeBDd1eWZhFXxZREOGpakmzx6zMVObedB5HiyY83P1RZAiq8K
	W+Kn3c2jkRaDxl8Dzn5ubmxSJCdsAuaDWuDqzxNLT1UWznxMcZe5Nxg7CwT5HwwtxFAzjehws1o
	box8V9t2hLPKgN7LmedNDHsr7X8j66yBVwbS3SxRJDr/x/BeywLD/YDKdjXwRM/4Dd2zHSz6rKV
	rG7LaKWNVUVtjBArHGS0zcSBTbAq38wtKrgVBq+JCx3vHxczBKCodo3/DPTRi4DS0nm/1AGbV0I
	2ulLE2LIlvrrLJxSdOhfEzP/FEmuVlyIlCRaiQDCfjr91QJHZGSFkZ40m/guW2EnkgNCsq4IHEj
	NJOAf66Fh0fQFNrejQsIF1YxW1ShNUIOgwbtZIa7XepVCq+P+d7k+hKsa8ieKrj4CWHmnd967wj
	jEpAegIzQTVTxwz3jonet/8TK4gVsdF9HqBUwm2g9UqJaWUIjobN6Ki+YOw4rqmhJ8ctYUEcCWQ
	MidSqmzrvHxTWdI1IDYA6bCCb3sDdxUqqU/9xtVQ4sh7WABzKsprrOMIChQYI4t4V7KZJCOepFc
	DE7Ij123MBT0ZbWk6P4nTTapjHMhMwYUFTgffxZgtKZpZeDlA0oPtLcin2lenmBAen6pnlG+fNM
	TeJlOpHtJpE83zSc+eRtQxDIZocktlqxuZXH8o51sNmatnfGjc+nEvyyVn9OtNq1+kg==
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr380114345e9.26.1798893477747;
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
Received: from [127.0.1.1] ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm174181825e9.3.2027.01.02.04.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: sashiko-reviews@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Daniel Micay <danielmicay@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Sat, 02 Jan 2027 12:37:57 -0000
Message-ID: <179889347702.3847910.17073204027531256879@gmail.com>
In-Reply-To: <sashiko-outbox-295342@kernel.org>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com> <sashiko-outbox-295342@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thanks. Both points are correct.

v2 will read the sysctl with READ_ONCE().

The double read is the case described under "Not addressed" in the patch.
Only root can write this sysctl. If it is raised during an exec, the stack
of that one program can start below the gap reserved for it, so it may have
less room to grow. It does not overlap another mapping.

Catalin, Will: is READ_ONCE() plus a comment enough for v2, or do you
prefer that arm64 saves the value once per exec in mm_context_t? That is a
small change inside arch/arm64.

An AI assistant (Claude) helped to write this reply.
