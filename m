Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798668413;
	b=GAtQC2h95zqh3kMUzSQYNXTw0PCcVqNwE09rwlcy14DOl63xjzQviDlRZZfi4zBq252f
	 Ty82QiY3pN3dJbU7sFYcg71dQ6zKQmuPQjUxDZtRjOyVtsa1AecGgFIG/L1QXT3rj5uLA
	 P5x57Wl6URz3AO5ekEyLe01MzVIpFNqHiQK4aHpGd7hXZj7vNL+jwpVDyDeREL2If1tlj
	 w4c3DGz64DVMNaYYNC8H229jr2icdAKQSh4SshkK7DewbzLGNCDiTzzKYdcH/GtGW5b/i
	 skdPaCeXcoZKwNUuy0FFo5WGJvxZj+FqhrZpBgxG1E0/nh18wGFq6wG9Egh1LKavgXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
	b=0rLWbyEdwMxQ1+oU2l5cwCzVSGOvGDHyD0cHh47ExWjcdjRD/BBvSc9OTHXxr/dcoG2U
	 CVqchJvi9dFFq6G4hTs9Dx6wA3FgHdtp5IE45zfqRQ+1LZg3qwllngzAZsfYxlwrFuavc
	 u9akzPkfyy2teCBJPF2l35fXPWxBuYnkJqnGuifKl+NhRxXX7ATri21rwrLjS4yRvfXpt
	 QGAKNbeKYXI7nCrOqaT8Bt+zmPg4L6SMSDg/az2KY1ubBH2bj4azG1CmsUcnxCLz99MWQ
	 ksOSM5ZoXdfW5qOUzZQNlp9MiktXgaVfs/q2IvM9Yyhg9FXzT3qkhZ3SnSq7+jPuNkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8eIEO5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C5D606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 22:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8eIEO5R
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56ac34384bso1069679566b.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798668412; cv=none;
        d=google.com; s=arc-20260327;
        b=Rw7Sw++LY9hKu1WYpFsyzciIPXObAV+F0bHnvEXmsntQPPEI9LyxTymfJmEoq2gp/E
         BLHwcrUKvt4fElCLbMYacdDpDyRMoWFQNzjyXEMWKsD37cvddhEaXEGb6OJIBoo/QLSO
         va3wz/6sfzCnaRfiG9Y9YyOiQnpwMSYddJKnQN9/tVQnaznaqrot7aSllxCIZ/3mHb9u
         gHIn1qzCrqYvABK3Su6vGMzgF8K1XaQrLN54LRYK570pxoPSP39Ls+Zujh3KzuOgDmyV
         P77XdbGRn0NvNKgzHDgQ1e6EI/P+7gWTJwc5DAckL6XCGId97dLdD80RK4CFT7SpJcZh
         oB7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=qTD39XHweDgcpH8qHZ41y1rpmAwqTP7aaw8UHuQVB2iB8WrOHBPG4hIASHFs2oXYrv
         Y3uTG/FOQoiwcNW9etFp09szKlat8mpOZdv6HWMigeBLYxD1//GGjjYAa+L+7kAUf/Xa
         qeP15sK+8wPwbb8wn/B8kKaME8anMSgO8fhypYwWaNAqbQZ12gE3oqYYWQifSw2cxRDI
         F99wPlHJeTuXrBd08U7xdbeXgypk2xRvMrueUNSIzl+ZuI8I5BudvN7aUxd1EjsyIfEk
         /4TnFIxWsUdD1NlqJVLJ5adQJz9uxmsysP4LViSJDoora5B5r1gmXJ3m5q/zyZ89ihdQ
         vd6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668412; x=1799273212; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        b=a8eIEO5R19ymlWr7mNc1SnMlYxxr+SHD+euITp87lDR6IIqmhPPmUPJezQvfSXJEKW
         aON1M6sHpFHS1NMAIl2Iv+GB7k+HfOURktbns/AnOFF+wWUNpADDAnZSOswc8S5E5+FO
         PHX6Syw+ytPTHEewTeXK4bTVnJm/sHsoj18IT27vsP1y7vuH1KYO5xLMG47xZhQ73cym
         8lgm1XGgYpdrosNi/PwXNHm/K5nea/aj0/c3pn7UtIZ+OFaJtHRj+fG+2mI/4K1nNWYk
         Hhbc36yL3dtDyjKQSbmTMW4zhbuhlHiaX5w7uc0WbF1Ce8ZALA8d54kOMkEOnnTCwYSi
         ACjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668412; x=1799273212;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        b=XRja123PZFWyLfxlBo4sV6yhYjNovD9lXkhYs19mlcaRnNGhebwa7nl35OLy+KxkhA
         EwU7dzkQHKnbYCOL68SKTIpYdpOqvtBAJ7Bt0siH3zEDw/M8MvTBzIXg79mjioMU+Ntc
         lh8XOOZ/VKYIu9yRDL3AGYgnmVItpNAm9AHJP6WR0D8peA8nSl14OIpPz2Q2LjMdL/5d
         jljDT3FOQgWwo0rf2h/zIMNqa35lClniCSyFxa3VCwAo6tdcyFkaDbx9mrbldS9zhBYK
         ETAwBi1i8rm8jSPqTxc9IS+347R3KYlfy+bWckwJ+71a4HbxGImCQ0f549n/AXfUbeGu
         XEEQ==
X-Gm-Message-State: AB4q+uGWvl6ncz27rGiGSSZkXoAsXFHg1a8nCGeBn0b6419F2DhV3Msd
	DsAaYzaSrU3UMOWvqLMC5pJy+R8oejNW/qc4UQZQ/TaBqIl7ML47X/HqLtdE/t1hdRwFY19Qln4
	XthWXJmbAfWYBayw1aVzYWbHV7aZN9YvoXu01U30=
X-Gm-Gg: AZFdTZdGST7y2cWyYn9ux5rfkHnXzi95DnlM5l9LAEcDTo3jidSSoLJ9Sa4enAZ7/p/
	cVlygbawlKJ/mEexaUQWBKnry12Q90PKHyYBHkEZ1Oz+A1Di7G9iClawhg/8z66SBA66LLA2F9b
	KDPGv7bhaSqoRssy7ghzAkOTNKnMlIkgNZhRM3rkUHYUnpVQOvYbY92Qe8BjKmbLxsWKH+1fZm+
	YtrXtZQrTWDvrjex3xUPT91USt2Itja6U4Na9ggrJkDoOqxW1ODsPX5XLhBTZdgTOulBM3MnImw
	vr+ELK4W9XPT0VWcSyMi1ues6e21NI1mKPyYikgkT+HKEE058KGYHXHNR9v52PfeulLJXsqiKaz
	63zG5Ux9rMycsUYH5QA4NDGtOC6mv2P1tkbTJSuTAeuhGW+yRYVZ0750dhQ==
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id
 a640c23a62f3a-c59ea9393bamr1681411566b.46.1798668411455; Wed, 30 Dec 2026
 14:06:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
 <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com> <sashiko-outbox-293338@kernel.org>
In-Reply-To: <sashiko-outbox-293338@kernel.org>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 17:06:39 -0500
X-Gm-Features: Aa3M54rgpmkxGpHtfSiUjWDTS6dL7Tsf5bPLuceWtIlj89jGMXusKqDs08vBvGg
Message-ID: <CAJZwKkg8FzKY3Ha+49qc+b1gGpm-y_320MzogZB9x2L8ThCqyQ@mail.gmail.com>
Subject: Re: [PATCH bpf 3/3] selftests/bpf: Test that kfuncs writing to an skb
 dynptr unclone the skb
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can this bpf_unclone_prologue() __xlated() block be factored into a
> file-local macro?

Fair point. The block is copied from kfunc_packet_write() in the same
file. I can put it in a macro and use it for all five tests in the next
version, if one is needed.

Thanks,
Nicholas
