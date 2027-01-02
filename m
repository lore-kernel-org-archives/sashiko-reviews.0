Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896879;
	b=W/Mgd3d2CWXVuH6TU+opvUvK6qOC11gzMpBi4cRor3D1udEj8wRkIrq6S6ro3tX2rH7S
	 83pt5DINgQ1LQMwNGQataZocMaK/LLW+Shl0StqXaUUvMGVgUFZv+Iux7LaZfqQIKJtcs
	 sFyu4IzuyphN6lMO8PQRJRJWli0kEPIhZkZerUgEXTWM0m5UrGxqxQOWJ6jufbzPfwz6S
	 8pPQVnYor6bsqTYdF7qheWLsuJ/4t3X8tpoMhl7UTuFhk5BsTgzkwvU8yubFSph9Pc+fs
	 7yeCFPYpbjQBhx/ag70uvego/woTwGlLnYm0IMIyduRM3RNjUIgW1ex2MdHvggymCzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
	b=TTv8BkfN0gshqItixFQ5NFcU59i5yQYPDr32WARuKPGU4nZpekAkRPkZM+oC25t5HVkO
	 cOUIKLSOIedMcBZ6mNghP59LAIYD0yc3fe13LOl9n4RsMvFbIym2d+eBH+0xjfhssRal4
	 68zoa2jMTTrQeAfkCTXFleDuGL32WMs6k8uSY44LG9WyYBuJf75KNkU0EKaOdv9SvG+UK
	 Pe+K7fECkMpV+JSpFeW600ULsUSOvljmzAOtPrjv2AL5K+Wa8w/reqe1kZeOdPRt6rewA
	 cQ/0sz08+Izz0a7AydQ+0a03FA454Y1g25mfV3Hqd7N+Z3Zw+yseaS2dSRa1GKYwc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/sxBml4";
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7147606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/sxBml4
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-7325c543f66so1114187eaf.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896878; x=1799501678; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
        b=L/sxBml4t3UAk9yDhOIeagMZmuY9kdxYcIOhrDI32PVUt4H4G9Spko+l1v39dIbMTp
         T1kDlzLReOt6d6bxAv038kkzvlIWPBoxoqFX2DMTYayohToIFgaPM9r2hC3m6s5R5B2a
         sZrxpRgT1CuY0+ZclMvFNrS2mr9J/+BgoHDd2NXtmDDcCBpEKVrsx7sxC8muK95gkdPt
         mT7sfOjuT5NzZuYF32ruMYuppQc0W/K+27+l0JeKCVD090H7AYSJEFD+MaX+7fbQA1pU
         xbgHbWKv/Vy/1wHMUM0CjiALb1mckwJhaP9ODtoxIon/BdTy3/IrLOrG0qgoyBaXY37U
         DJyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896878; x=1799501678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4JdUfXfH0LJqXgo5elA96j2Qi2kKXRz5ZPQpRCkU5k=;
        b=hN3ExEpbXJZsUJRfvSG1FmiXT892Eq9FbCOXvwYLvp0xgdeH7s8Oy66QbkkfG/RY82
         jrcMGOPrApWHPu0xW2G+1wvtk67vGL0o1P3nGdF4R12qVmmvKa1NSoeIcj8hbofe1JeT
         X/dz4u+/D3n+eGRihW6N+UK7unGIpOetfZ83xuAwX4NgGpxDdlSIPiX3IN3wt1S53pvS
         vW0+GN8m11HiD9bhNESu7xwo8Y7VDfwzeM86hDw0rnp2VL43KX+6mLG2nCqweibtPcIM
         FIrL7GXMrO/Sg9CU/15nOhT131D3TPPsg4v5QlbLt4cN2mSKobKGEbOuYLlrzV1ECfFS
         Ir5g==
X-Gm-Message-State: AB4q+uEN+kOvwRppedwBtftTsSxqkm8TzizfGhutz5Z+x6FCip5E6MAr
	r95e1Fetpxu/pt6SUWTwYMdDa/PzZ2nPiTc5BsdMkeQyJfIfiKeTNFwFXS4YIEBhD+s=
X-Gm-Gg: AZFdTZeHFlLEYK6u9kFFXbA9Bx7Ce6T2Nqb9nk+P91Shg7qRpNakjiIhrBBID+xmvoz
	ax7Juo8PbAWBkvS7vIKmwCMivi4px+ef/VZKzo8qdwun14/SgLR8I4lT5rHLCVnscEvAfqtx3rn
	EPtwaPjD9lyLS5bAIEKdHNEEpr9aF33M+sZ0hgXU3o3S/VzxMJANE7LYq3ozGEZHn+v2TiwfjDm
	zKrvFlx6nSxaH1uTgKlS7oKvtoKPB95HEc7utbzVbUxlvo+b5UUM2e5Fw/zZIIZ/2mMpHqteWOt
	DwZovrnlTmp89Dn+ZoIawNNw2NvaeL6PY8wscILTAW2H7gMJ/gPtE2MqW5VhiNe2U4kM2IoRCwv
	ObFbtgc8BdpAIs1O11zxEYbvQojZsWEeii4zC+cVaFVanv1/G+Mi4csO1DC90+D4sKBNiCh8/QE
	GhXisRiGDuXlcvc82WKujFOpfxZ8tryaBrmH9v6DUmUC4veGYgZApwuNzGT/0kCOnpcGHt/rLcw
	Fod6pew2LwMS3zqV7DTgFdWkJud6gHLSHZAbo8aJjZ2GzV5iV5hLjcdQPJtzyt4DklD4X7xlNpH
	p74snavZqfWtBiL9ikXUYcBOgNNnenysB4eVAvOUQMvZtfX6QKa3KXv8iCKAEUetXPLIQe+7OUU
	qxDrUUwBCydZKxTN6JSpzy/I3iIpLzuqrA800vfPP8OCnOtDrQGsAhFscpw0=
X-Received: by 2002:a05:6820:1347:b0:71b:3f6d:610e with SMTP id 006d021491bc7-73ac61a8205mr26296229eaf.33.1798896877888;
        Sat, 02 Jan 2027 05:34:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm32546024eaf.12.2027.01.02.05.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:36 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 10/10] selftests/bpf: Add tests for the ring buffer record API
Date: Sat,  2 Jan 2027 14:34:34 +0100
Message-ID: <20270102133434.801732-27-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293051@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <044ec57dcd3ac281bbee35a4a9ae6c6731180e6d.1798645332.git.memxor@gmail.com> <sashiko-outbox-293051@kernel.org>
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

On Wed Dec 30, 2026 at 5:15 PM CET, sashiko-bot wrote:
> [...]
> Should test_ringbuf_rec() skip on 32-bit userspace builds?

Yes, it should, thanks for catching it. v4 skips the test on a 32-bit
build.

> [...]
