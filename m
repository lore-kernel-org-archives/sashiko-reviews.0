Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260803;
	b=bMXIJyDn5x1PfIed9Yx79pwHun/Wm3qv4VZ+UnYqg1G+uk+bv+Cx//6SFiI97oxnRSy8
	 JgcudqfP+RLT7fq8k5vD1Gk8WA1vABe1fdL80x730LrC5LDOWj2CjWXiG/RTzakP2sgXW
	 pZVoV+Qm3h7j7HocNRqFZ53LacFSx/cunP+7IThOuaVE9PEoN2sk9tJroANbU0vSmL5Ty
	 VGDKkNYtyjgSViu3lL5fsropVlidfV84IVSYqMMb7qRXSkyxjyEkke/bGcRqxPKxg5NZ1
	 leQxvptUxu7tTHsMlJ5fY8LNYpPGkT4Ize1o1iv8E+aGQxHjgFaCR8ttOUsgazyydoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
	b=AIiDJleM84WW6cPPFdPtnDT9pmLk2gncKQUFMfCGKP9eQrqe7HAoHmtpwg/OuzJMJ9X5
	 1d9tmbWE4n+ofU1CO273g6slc4zg8wMeM6PP5uzVyMk/6bAXnamm/9ibuj80BP9X+ufxX
	 R1AnAzmozZfEkCYB8EhPw6ooRQdAVWbEn0LpFWBLlgfv7By4yQ4b8szAJ7l3+6xFkO8um
	 Hr7sKOnbsqu7mBcjjsq5Jwqo1NeTlikpPvMb3iZWbRrCc5ofnKIRrfKgSjWltw/MB2uNU
	 DW3zSapwE3Eu2cvY1tLfeXPd2KZJIvrkBIzDFDY4lBkrBVtumrHFblCEiHvgYQXdSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4C5bPzP;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC76E606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 15:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC76E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4C5bPzP
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2844126e87.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260801; x=1797865601; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=g4C5bPzP0UX1y5c/0Rl6D0b1U58C6axEf6wFnFcaVXJ2WY4y+rRRTLj/H7Nu6PUisf
         lvtQZTg4g01u7IP36Y34CXoppJGHnr0XpPR8OkUySTKCt97MGTWrSv4Y7qOqIjh8utxd
         iWli5+wHxWXV6FIqfh2UyyG/c50YXDbKtIts/Pcouobrj2rIQJYMwUxr+LmgMdr/13i5
         kJWGw5RO5WazY+geu1WicDYyg+0cBAIlH6COKzw3INYdNmXgrk8uJpKD1a7Aim/Y0oag
         qyZuXShhWSoDg8E6iDxeMsHzvXMi6QFMgIiVU/bOPypFulRY6lhkEQELlgEZKwjaEj7O
         /r2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260801; x=1797865601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=amAyLNNVCHucKgBtgCHAgEbNaw9/noULe6LTZQarbZQPQKsb5f8aen6ps0sWxKYyi2
         L6BnqomspWGarO9zmrrtM4XbVWKfzgacGKodHs65iuucEhkaP7DGXYWjcGHMe0/dJqAU
         oBJ9FDNqMe2VtwgvEs1IN8/RAbYilgq+1UDXjkf9KRfEhtJbE0R4+hAcZGY55b/YmoTH
         vTDzZyngVr+SEDMwcXTL4wX2NGVsdkRswpekCOuhlgAOCbMFDoebhC9QAeHRxk98ARNc
         0d8u78A20Rbk/+sOGhUSa0nVtKxm555bCiVK6ca1RCl/loHRkCOR/R3QWeYmtlSgr8fH
         bGtw==
X-Gm-Message-State: AB4q+uGpX5KGSaIq8y3kUexYQkBtTw+DiieZ/6iUMONqOoMQ878Q/02C
	8ZdhgSATV/Noni3mN1z6q9ewfRJYdoA+N/H+waqZO7Ea/PmV+yZES7pk/rhduXgN
X-Gm-Gg: AZFdTZdbk5ufeA6RbfSK9Rp6E1Afbc0kA/1FBJcBWDJWkdYScmJN3GtqcN0EKdDAAG6
	eA3NhN5IkYgD4WLc1UE3ZRHm7tSzLDKbA87depfNf96uiZ7FPbLkCmNgXez6i5WgAOffvsYHEAW
	kFV4boeD+txLISoOfxhXUdlkJ34572Rs318Nbh2N2WIOpZJdLSz65HDQ2Cac1eJ2AqX28yqos+R
	FAWNjPivl44pEWz2G1dim4+rQEWGqp8qPUZCtR+tQ6XkLJBxUOPBnco29KU1vIMiKx4HlAc3O4S
	p/PGfBdmrelYE1kbF7n1GJ12zMuOxr54Z2NvZS5o4A+kr+FFeDVWvrdPZVviSkqkqnzFCwQmCOP
	if0t8KFD5NL5Gj5lfpIzIQc491qyqmaFpfUx5NUzd/q7rZE674K63eW5jyRn4kMkTyFRI8qfNWr
	Ny/rsaZ0HVr0S+A7cl8A2vhE93XeRs74Fa8OhvEG0P/P+VZirh4nenRCCoKLQLXHCIAlpHVMUQ1
	CcD5j47gNB+ym3tDkRJ4AClgQ2xGTXvPdpROeJMKchrOz7Y1cGPEsTivRPgf2DmMf4GH1EdnOcA
	ShITFWUiKrh7icM3i8ttu6x9txZTlJqiVTPIlNpZtaSJFd32Lgr1mJa3vC/k6Jlp83vkIxNlRQg
	OctjVX9ZKb7dnjY3aoDSbMT+kYvtSe2glr01ycumXtz5h2HeGfgQQ3cmEWl+RryQWu5xB/TrU4D
	3EoxZg/fkR0ldb7eF722ZbQf3P8B2wzzbbj/KuV/f/TqvunnIDwadO
X-Received: by 2002:ac2:5691:0:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c5160fbc05mr1736980e87.62.1797260800693;
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a2efsm1429174e87.20.2026.12.14.07.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro
Date: Mon, 14 Dec 2026 17:06:20 +0200
Message-ID: <20261214150620.107790-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268735@kernel.org>
References: <20261214143351.94173-1-gabin278@gmail.com> <20261214143351.94173-3-gabin278@gmail.com> <sashiko-outbox-268735@kernel.org>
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

On Mon, 14 Dec 2026 14:42:02 +0000, sashiko-bot@kernel.org wrote:
> Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
> before mipi_dsi_dcs_set_display_on_multi()?

No, this order is the vendor's. The stock on-command for this panel
(qcom,mdss_dsi_nt36672a_tianma_fhd_video) ends with display on (0x29,
no delay) and then exit sleep (0x11, 70 ms), and the driver sends the
same. The panel works with it: it comes up on every boot, and the
picture was right after three screen off/on cycles.
panel-jdi-fhd-r63452.c uses the same order.

If there is a v2, I will add a comment saying the order comes from the
vendor sequence.
