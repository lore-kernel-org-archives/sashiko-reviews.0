Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883355;
	b=k42QCmeX8+zpMFZnUs7ex8Yw7fXOzQARd9IjpUf8Lc3ziIWU9Tm/Pq7sTtpE7q0x4Muq
	 nmOLJHcS//6dBxTBfRiVo3K0ArwM8xjdwPZoxsjw7tPfB8O+mkG4JAJX9YxtYfK9Izwdz
	 kyRZ4ClmR3NoNgMT2VPj5giu91uNRpQPUUIVLqxY8sfm9YI4aQyGNzCz1+E6imKdXTIt4
	 CIwPo6S//GY6P+jikZwg+3lIUSNWOPk10uUsHw0kxcrOVYHDVfX0HTE8Wb9SUOnHGLCoX
	 J0WQG+fE0mzMmRLgq+Ops9RlxsNm8+qgxNC3TE3jIA019QCac+VVT2MtJN2AMylGjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
	b=oIGcxXRrwSRqOM/QkXvFBTHpEaSIdCIvyX2XMHT832gxHHn7hJ9+o0wfmw1mbsaLskGF
	 mpbtr2FdZtlRIRTLcEJiZ1HSblHfdwMexjWHu7lZlE6yF9KeLdx8FPB9db7/mKAsMJUaS
	 MnmYQjLFWeKfyI0D+oA/gASPfYSvXyqm8Kr6PU71kvkc2LRLENq97+qN+PQ/kE5OjalHp
	 0LO7pom+SB4e58CguZb2xjDxNUDl/paJVBrO69/CadwDUoZJrxrGdF3CA0fNHasBAI6fZ
	 FEDmMSjNb3ecFdjuwb5np7cdItFCSRwKRD+pZTqUiyfAKkg87Dn2sFhVvLvV9eYdzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9RGgMNi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE80E606A338
	for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 16:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE80E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9RGgMNi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so55599255e9.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 08:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883353; x=1796488153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=b9RGgMNi3OebcWRaz3BvyBvK7AIcv0NLn88n2QYICb4m8KrFa9WXHcMkKxWYKeRWcj
         VKi9URVhLvJIoGXEMIQvIhMqDEeq0FHIwiLmeAyiY7mw3ZUGBcPobhS+6pg65cQEXqbW
         j296IcsZO2Jyjq9s9raWDo4OTvuZST9Cw7PXpDQGguc4ynPIrH4y4YHc5vFHr+86GaIa
         y0RlxrcptMroVte2KhqXY5q5/bgMwGCn4dO2Ii79aFis7SdLIPEViX/c/acP/USSfn/T
         WGaxoIhuOXFYNcqqkuKSdsU1eJK+Thd2/62ii2zab1dGUMF5n6ZkLqNkZYyIHYOWNdLr
         /82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883353; x=1796488153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=HeOpgcj1CXN3rCunHWr11XLJY9JazamZSsXaB2V0jBW+inyTLzB08d8fR3877JuDuq
         A/WKke7gaQSC7fARztHgrPFd8Cey190ePuZPwFat4mG9dSMZjEWQOYKQ1yLcPnOC8RMX
         BtoRtGelSD6VVwHcou0rlCENHxvE1pp0tHiZ40dzpBvvLet2qf7vlgxPd1n2njiIWYOo
         pTEYOgUMrTSn0HvLBHbpUwcpxD5RjQpq5gPocaR+74rkMRJJE+InkMtz3/RwqrQZXmUw
         9Wqlq1Wo1YUZga/BFAMpIj646F26kwOvPj2ho0auGxPMhvHemLuTRVCu6TG7Ws3sMa2/
         pe+A==
X-Forwarded-Encrypted: i=1; AL+hErF56gGIZZJPppqExn3YgeB/4APnbgoN30WQlWHhELqYvQx4sDxzre2DwqzYdx32+x2UtTNKPLE2nb/5FCbWkw8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+YaHzQ+OVVoDTmThI4gBLDcm299S7A2oqQ2l3nFo0HbTKzXIQ+
	WtliSYF9r9HSmPQgBYWo8aHdKEjGVGef0Seam2y7elqchqSXuhO7lPG5
X-Gm-Gg: AZFdTZekqBbOVBwKvHbx+JM6N7gV+hCqCgp+/vcJGjZVH6tgtAEgrJjQNx9Zf2bhDw+
	Rq4ziGQXyn91r1l9121oybgBY3LFGewKwt9bhYGt4kTYFVvwKAiZ5j0nhJP/sn6Y03YvHV3xHuJ
	Cx7/08Dn3Bu2180oCqLBq90VHKhiY4+ubGFp4SKZ4LrZFOwVSEfh/1cegkdi95+S+IFtVXFnPGF
	ptSTG8uqj5GPs1o1IkXEMoQscLqZE+wKPHCKNWsLHOmyYTwB+BAvkUE10oKZLoqD4vkMPoLz6YS
	HTVLgD68dUz1ngPWRcGs+DXLWtdwYXhGRH1Vqbn7M7PTDWBUzEATcr76IJ5CVcZ+u6gwYP7x1Pw
	GPIAwv2hAQwgxyHuMPoic9rQtEJ9AIOdFiaOA7StkrZWKZfUWM6xUmVBAHHBu9cVYm+Yn7xpUWk
	WC9rubeuo9ITY2QAo7n4YUaOe4iZjWEDxepmPS95rZbTfL65nwKEIHGPc6bpqvuUkuVTl9sTtl8
	s1kEE/yQvbJYrcjJgA3ufK6LucX2XZLDHMvec8V+jW72ydMhbsSxy4Vn/1owzsXcbIoAtbQ0vtO
	UX6RZuB+XFOSSkQB0uTL7euQLNPXAf232BKsd3RS7ZEpSF1UAAA1Y4eaZ+0Z5AAMMwF+5uzwaf5
	Ngfd32Y0vdDBnclENUdJjI9EyuuGQY0BGlZ3+wDe80WDALg==
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr561273925e9.1.1795883353086;
        Sat, 28 Nov 2026 08:29:13 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm781525525e9.10.2026.11.28.08.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:12 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 4/4] iio: adc: Add the PocketGo S30 analog stick MCU
Date: Sat, 28 Nov 2026 17:29:11 +0100
Message-ID: <20261128162911.2534778-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128023333.5873929d@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <20261127012612.1589039-5-romain.tisserand@gmail.com> <20261128023333.5873929d@jic23-hlaptop>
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

Hi Jonathan,

> I'd guess this is swapping ends of the pot to detect shorts or broken
> connections? That has to be on consecutive samples.

Most likely a transfer check: the MCU sends each value followed by its
one's complement. They come from consecutive samples, as you say: they
differ by a count or two at rest and more while the stick moves fast.
The comment says so; I'll make it clearer in v2.

> Does this actually happen?   It is fairly unusual for a recv to fail.

I have not seen a short read in testing; the retry exists for the
complement mismatch. In v2 a short read will be a plain error, no
retry.

The rest (loop variables, state in iio_priv() instead of drvdata,
named initializer) will be in v2, whichever subsystem it ends up in
(see my answer on the cover letter).

Thanks,
Romain
