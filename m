Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551104;
	b=x2AcOyaapEuNrte9vKHhHxhGC0aN+mAQUVxYcqRebPCojF/m+/Gi7s/DAnxJISeH8ilE
	 hMqgh/RcxA9Eh84goE6nucHEuqS0PWzvdecmy0dzqG4OQnM8ns/1ZUczrbsS+ee8TMNhr
	 zAdHDUhlgTRp9+AXmvoOvwXzhtUEyDswqyBnCnwfPnmnfKU5Nit+ue/IB156YGd2NQt6M
	 4BleeZhYGIjv0y5VY2i5IsNF86USPVG21hBzf9tQI+yTa88iPz4/1AjX8agAlqddRuE6E
	 F6D61a1bUyWipRBVMVaS6OcmcmNB8I3Jr+lmE+4kD6c7m3sXV/M4evkOeqqJnjj0JHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
	b=40DBbcNqGPKNBQDPZn+64xP6V1Xug5XkwCt1XP1qRZUso62O0TNHm3nMLfYq4yt9eOcl
	 8pCAdolSbZnLesuSTvIVSsGVE7yGUrafrRzxppTcklCO8VNDLFZ/DJLhZjZ3hjb/tSdyd
	 ljfPHlqXkhOsHrgw2kKU5Ay31VHEldASRedZRJRFaO8Xh0IxcKaUogXB+E6MaMcwg2h0p
	 4x8q9s750hwkBTDTaH1jIUqkvWbAToO9YPhW1dE0oVywExX+xpIZgN9C20CprJECTIC0E
	 JgIIi9/4AZ28EN9EGAKxwxy2Iv/VUqyHFo3BD9mat0psdYqoH04HUMGpgEx903aWtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I4IwmQ1W;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADD5606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 13:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADD5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I4IwmQ1W
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15e363f36so2585026f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 05:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798551102; x=1799155902; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=I4IwmQ1WuIFfyMZYsp7+qWdkdwfbH5YJkvyqD/tmMLupOmH+WgQK1dV3PyUVbtid3E
         lCmJ7OHT+2wdvlvsB64P3sbOJ6wOZeVSTUqyon9jXqySkQiyw8uhdIAgirJCDB2cRnoV
         U1Gz05u8KEHgAx1qt3jqKNB7JqEaxgOAlEIpT95zrhy9YAFZJkGkeMGVdlsvowAr2PXs
         z2H2jf0TfcPZDQ5xyOjGqtWTRG9ogp2eQMg5g3QEGuYFNTkeLsaf+1xMmZUEuM8/QxEI
         nONJFX7j6VKCZ051W6yag/tezabpQfcPUKsXj9EKzYvQ8XzTHampqnF9O+HZIGuiQi6i
         aiTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551102; x=1799155902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=M8G4hzQmgXJ/mUdLACasLFZEIE7ez5e6xcxG1npEiUSxJCFDl65/DXfamVysjmSwkm
         tTLgr/KvJMv90FdjT9QDxDH/lt/3gLLriuSYLqiGTxLmIwEeWPqHILg3fVUilMgq5BIr
         c0DoF85WjYEMtQxQeQ6bkcoUzYXgg6YlOgDrhwIUTVgr8/S5iodlvf35eBLhXQZm+ej4
         Rdei60vl+QFkZep7DinfkDXpuW7K2Hoa91cSBJvMSlXr6y5QrLOPvbzRscOUIKML7Aag
         xGDnmCxobyqXfk1ePYXp6Udo34wkZjBK8/lxPeQSOLv4UNhYe6PrgLPndPE531ocbKlr
         GlTQ==
X-Gm-Message-State: AB4q+uEEFCKQcb+1/GRrFItD6ekZ8QZm+4bbS9y72JRVLGx5XAjgd7m1
	GKS6taA3aE1J5B+qIHu1q6vNteFyaHCv4ptyGqI8m6SRtd8aH05W29kGTDhlMgaiAzvDGIV0F3Z
	ZhUKL7do=
X-Gm-Gg: AZFdTZd+zjbXqHqxJBxgcU3syDeIYp2pXlBF7uf4CHv6ZxnuRi9u/ksew1L4Fnb7F0l
	uJLJmEZ0Q2BPCEN4TtFzgtPI/kR/j9KGynfuny0wSuNKIHwqJpc2zTpYkflPJ3BzIbjLUb6oFlG
	Z6DJ9t6bHkZ5Hid+kZD6kbTap3FKfPMJuBuVr0Ub/h8N2Wk0EauKZLn88fGXRDBmnG4UxZUC+rS
	dqPFL1CBztAZ94UVUV3PM0Ig3DOFMypBMWqhMbSzpCacuDQC7UBereDYzP0imOIH90GVNt6BGdF
	S3pGpqd5x2Bu0oacaHyfK2BA5650MDvOlIhmgAWYMKSgR0YIWnZMJivOA1LrNjfqDA2lhf93TK4
	gggV/gU6SPFgj7cTJmvlBpLL1q0XAXBmTgHciTs3TjbXZDkuLc2c7VltEowrnqKxut9W3UC/z6i
	lHP6Wvcg6HmFgW7ecPA/SlAR9HT3Q8NQwV1C3zWym3RQCL15M4IMpXWIT+PEOH8+cB3oc8aoroQ
	SwgVKaumKGvoMSShnDpXRw9+u91/PwXH5tpBrq40salODzPhZTINwLLKou0MGA32X0KWrc/lz+M
	VSW2PHu7ZJi7f7nFO7bwHF6hohNNoai4c4+fLIQ3i6SV/X/FAtmdJw87EKN5uPmn3WiSgxy7zaf
	7OI4ZMs+ArmL8s/UcUCejVF8AWagTEnT7VG0dCUoKnGUENQ6Bu/mOoKPM2Q==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr348692855e9.29.1798551102042;
        Tue, 29 Dec 2026 05:31:42 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm840441995e9.13.2026.12.29.05.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 14:31:40 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291459@kernel.org>

On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:

...
> [Severity: Medium]
> Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?

Sashiko is right in a way here because the AXG settings can't drive the
S7 TODDR. I added it as a fallback because the AXG sound card uses it to
find the capture FIFOs (as it already does for G12A and SM1 though).

Unless someone objects in v2 I will make amlogic,s7-toddr standalone and
match it directly in axg-card.c.

Ciao,

--
Carlo Caione
