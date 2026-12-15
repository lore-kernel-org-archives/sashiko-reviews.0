Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335560;
	b=j5X0JWwaeoghYO0hsss5ct/zpba7u1kewn6bGfpxAJH0uuNXsBj23P3VpkTedkyV/q7k
	 oW6aGb0JKk5So4Ztp8f8I5SsHJByUj9oSacbVluY7VCgHfP4fzBe5xhCrbJ7AYzzv/F1o
	 40eDNCg6bR6HSLP4ipQPrB8sXTr5IUZkM7bCeg7tOJjI+yN6cRZ8vHZZVkmkdPLDYhlTx
	 cZ8z/Eb6B9X76aPCYgZ2EfnTbLMfxwc7QojR9MqoF3nBrNftaO+iyOe0Rzz0BaZ5cRnqF
	 ohJ2Mt8Bkk+GEqltC9NZSf1tiuG3U6eXYdcaSViFsW4n9+nqNEWSL5amNQC3SCLoHlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
	b=PNJfRu3cx5BzxumJkK5JSdhyi/gjbsePdnepub8IeM7jdQlRhrnKCr122mFlIa00wGOq
	 IM6YcwdDchi70zTfNWCE8vgkHJByyHYv+45VS0fAUOtrDbFXTuHbOCrABLVZszLWvSlMZ
	 57yJLWHo+AHVkxEvSO26jTF3OeF+5nG0F2vs7Rqya6pfHBfQGTy0cSPAuADBTcFLSu37Y
	 /bMqF/iGA25oonPquowi7cC1zuN3PcEiehIgIO65LNd5rbAcIBrWwS8jUqBe9quA44azF
	 5444BAIECgMAQaTZeWGK0VuXqdWqP/C8kwt5lu80R7lMqYEOVJxkGKE/z1T9i+PdEKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mL+Yx7Oc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7D4606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 11:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mL+Yx7Oc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so339050b3a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 03:52:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335559; cv=none;
        d=google.com; s=arc-20260327;
        b=c3s8mrxFYpX6s835HZQ6hZ3fxpe3Dyx+KRfsd+jVC8Q+YI3eTTjARan+Q1emTcXpQC
         N4B+Jl23Ohfw6uBjD9/JIzlToKsM442sfb8dWGcxk+VfMCskj1fuFEbRF2HoUqnhJ0zn
         mauykTs5h6jzTVZyfTG4AAb96O9IkFPuZNhGoNdbvAy6ZKb9aU87Im5qvfexzv8Uzqum
         O7U2QbUf3XtkrNCXm+3hH5vZCXBswY6xr7v+9DOwwLGdY7gGiiNI5Hhy5VW17Iw2rTx3
         cwOLqc0iCsqaUeOFMFwklOjFcuCW6AKntcSqQZ4xGHW6p6bb+YmVRCh4Gi1ThcQndPZ+
         jV5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=VKu2MlOs8VNurxrKuUg2L4o5RgqQRbJT2N/OV5r4ceJ00ajqNXIYfg3kBaIA6U6j9S
         h7IuAawlLv/+d32U2Imv4eOVC0t4xXZs56IblZlY831lIZerxDFXZg9RebXLJKFSBdBc
         IqTyhGkWuiKXI9qRanNSU5Rtpk8zrMkJjqE9umSVrkV5dYjq+rX5qHLzD+vW/RGsblF3
         CjpLCF8UxEzChUZ2fj9Q93rPga9FF2cl/o1G8Wc4K6WfRo93ZHSFUmEiybKVa6XTKE5B
         rNBqBgP4h4K5qo4BfTk1BYTA9opWtiP8nMOnJCDR7OFvO4+bu6mQo8j0OcDGErQ35Ibb
         YRAg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335559; x=1797940359; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        b=mL+Yx7OcYUYRvC/awrVn8oNX2MKO8Hqiwr6Z0yn0TDfMlO6HQ5u69ETApt0QiH9eST
         KQLA36/TsrQP4xgsHunRNPTr0Qgjya0wtD52lvMvdO92F8ntVGpO95ne7Tbsw7nH/gnC
         cwyiWzbATjnFmTySWSPUntdfsqluQDOy3CcyNR3XYNdR6MMFstqhslcBStxfM3jXNgSw
         l3uiouk+WBx/FYgJKhH7P9UpIXXb6kmMCQZit9ergOIVfeEm8EwilMNsDP72ORmvdqJ9
         pKEA0sKbUoGuMKa+LFwb3cpyVVkuyDSzSFUXyzghOkRHpWY++bmWMg8L0R563oDtAQC7
         wYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335559; x=1797940359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        b=zYNxZs7qvxeHR45uYRgV1XkTDeElTCgxXfuAn6eVhd3J7MQLin+AJi24eo7Vn4BMS6
         5bvoQ8MFGFF2OgMctC+cda4TOpA5Vpw2L4heW2V25XgrAkxzMYRoS+vHEpXv1d3/NZdl
         OMK5C8Iunn8xqm3ujkbnf3mX+YRPaJbqENCOjIl1mpTAKxIYGWf6tYHAbgpojHEUMVma
         GfIyslfw4DUILwRwmGerVyigiQLqGdhO3mRm/tKyr+2qhS279fE3xZ7gcMt7td3KPu7V
         jGvoez9AQy3M+P9V4BsokAJKH/2AVHw2Nqab1IpZnCNvnEVSLO7GG424vVdjCVhAefaD
         KsCw==
X-Gm-Message-State: AB4q+uFqgDA+dHmAGsml2vMOt3Pa2hZ0xPcArIzNk5k8STuzWR2f63s4
	tEUdMkLosSRIOlaxaIIECy0WxcIDYDu8AMMGOX7EkQQ3jhordOPutDS9c1oDgTm3mczt3WaKa0s
	mt/nIF+J10m5Ie/gUhCnUno5xh7g00Wr79AhE
X-Gm-Gg: AZFdTZeb9YIUSDmuFt6jpb1I0Li4+zL/dDtysSf3NpfElu2BIqNcUQE5UeG0XBTJOUZ
	QEV/mTjxB13l0snqXijdUBgwfJq79zgmeGSFlQC5R+mYpm/UjuSxa3nFlf3Tvo46PB1nmqYth7h
	MzvV4X3XWQw0F4rU2rGowWExi59DPAuC7A2FB0f5U8dkZDdPc3LTvv61sqBTqIq/5miWWLfVRAe
	/qCAMKkWnXVxgvcJVYflGDXPoi7Je/8Slekm8YQ5BpLQAuVWYO9Mg4bTZW0/lJUH4ciV1INrT71
	w9ByVFzmO/PPmgrfNk53EAwFhjOOYbywtwhYmC8N5foe9nQOfpYABzIpjZCp0tbeKaoJeXsazCD
	4GpYBzyUnaybH2X/u+yC62Aptd/zGBbLHxJOCfTixP3AIQ0ZNGZQkWXZp7zIfkHH5y7YjjbWRx4
	lsHBSGfSeDnYKw7OMFolsFOK6sZxg+rWTomNjzXoMuUIuW+VBj1dG3qmJwN9r3idsXZDpjug==
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b8ea00f5c0mr6643501a91.10.1797335559187; Tue, 15 Dec 2026
 03:52:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-2-phucduc.bui@gmail.com> <sashiko-outbox-268456@kernel.org>
In-Reply-To: <sashiko-outbox-268456@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 18:52:28 +0700
X-Gm-Features: Aa3M54q5KPbydAWWa6GbORi4gFjtkbDuxZ7mgdSRSVuQJ48D0MExECpITWWbmbk
Message-ID: <CAABR9nHyDzVqFiSaxjDSvt_0OV-5mAWTGmY0f4ouYLRQnA8Kug@mail.gmail.com>
Subject: Re: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> This fixes a bug where the shared IRQ handler accesses registers while
> the device is runtime suspended.  Should this include:
>
>   Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
>

Agreed, I'll add it in v2.

>
> [Severity: Medium]
> Can this cause a level-triggered IRQ storm during runtime suspend in
> slave mode?
>

RK3576 is currently the only SoC supported by this driver, and its SAI
(version 2307) has no fsync lost/err detection, so it is not affected.

To be safe for newer IP versions, v2 will also disarm the detection in
shutdown().
