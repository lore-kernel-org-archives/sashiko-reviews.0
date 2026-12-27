Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798377082;
	b=aOGz9iZrzDyeqx/zVZSP8rZcHTlLORMn8RQ8Kyq1IUeZ5CbObk7Htbk2dVFf1WTp8DoV
	 XPfBUc4nnlzMMY9JmstKnRGXRb2uAW2a2OG5Rhi39ENnykHGnHbeI4kM9XiI8iAcVLOtL
	 +Wv+MtbgUlL7S4+ToQ64zw+BvzA+ujUiBzHWb0TRsxG2E446phy8e02QTho73mkM6cxLW
	 EzHw6R/Lt1d+xguHosy+JKIBjPS0XNq8d4IGTQsAv1yiiI/P7nwwbaCsMNNv9ul89uYrE
	 EIHGTAhCZYQs8F0vPqfQY96J5ZoVsNs1Ra/+hDIRddCTltUJPJOXhpYUZe47oQSvMqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
	b=eV0qz+/IyEv8HDew5N1aY9ucd2EmJnEt6MLDneubb1Hqj9UNL37sIFMRBHdpfOvT0R1r
	 23JmsUxoSRgLcu4Du0SssHRDy95e2C17Z01H3xGuD5ChngTmLZ/cepN7lfmJ8UPQO4u82
	 irNcjATvblH4PhhLKi/fqVKCe1gcGGADWh5KD5ILwKpGCn+qTzCboAg9GFbUJbdomoiho
	 +CvzL2gcew5Zv0pkQSjs5JNA4PzqYwxvK/WrBCX+Yq5mxlGl7R+k3MojnJqAAgEJuqFaQ
	 wNgCJiES3aORLPsDiyIMV2pbMq/bqSpEtM1f2V+LZdkjx+iZ2y7bzmcZKBhzqgbRxQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tW/gs+QJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFE7606A322
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 13:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW/gs+QJ
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92679414c12so6380476d6.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 05:11:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798377081; cv=none;
        d=google.com; s=arc-20260327;
        b=PShMTnUgzJsfyWKvOhOv8bMjIb2aXi5aDCRChEnOXolHlHErrw5uoOGK6R9Z/AZC8i
         XBNbfu7dJUl7cYMsUpwkE6BKIXbvgiMgOBtJDz04gHGv4vRfbCQrOw/u3rpT9uvN27Zr
         8DqliC00lv/4p4Ybb4xohXGBBFPtwuXJQmPqdOVEFuJ6x0QbRTK+SkwipnPV/041L7bt
         gQVcjJYBoSghzFxuiXeSQlKBCiV5kO68minhkjgtPw4IeOxz1hBewhqbg0AMI6VWk3bh
         uLMNJ0M/5D67v06CMhERZebzLltNNjgyspECcJNkXcHXIHI93blpmBZduSAdG20RwZUR
         Wj+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=OYCc6NW7wNo1MAZk2Xb60eZYsjsFE8SUpw+GbtTer5YYyFvSwRE3W1BGo72x++C1EP
         qkViI0gn4uMnLlDVHp1ILN8oM3A5gj3qJp760+xi0V4oDxjXa11z99Fa/YkbZn9BQLCu
         rzhde/VCZOp4h07zVX4cYPT+aHuD3p4i3YbLqTFWZp9rr4vIJe64Sqn5pd660MB8wiKp
         gh5SXOikSY3O3DgIeFRXxMHea5c1ZbfElvT4U5MyO4RMxMjAJW8Uag4sCZuZalDqjcZR
         sWuY9HAyc/kbpa84mr/h5QZ8Fo3yWZ7rN325TOZwzaPhxU4+M0bqsM1jY45l+QH/pyIF
         Skbg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377081; x=1798981881; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        b=tW/gs+QJ5yDaVNZaM2NkCpd9V7CRft+wQ82G8pwrfn0hCIndsCrjrV2k6ueRQJuDA2
         X30+WtgTODfbten+SDIWVWKBMH0ccIBREJhbkFuQ/WwIhaF3hDrkzMV1NnbUPCzk0qLC
         81DzeBOHEUvn+GV9wnB6+v082z4bZH+FGra9l51DLuaZKj9SfGGFqt5NFys5GjoGgAiM
         lfsmTxa8R+cBt8lYb83pKmJ7dCL/9lZbmey9Y/1o+rSY+AUVqRnUVrJ5LcHYACY+24Dy
         hj6u8qQwffCyNGhxpNowndA7C4SWfeIEg+F2b1K+Z2MRZTeis2yxSxeyjfKFAuHGxgE6
         YYvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377081; x=1798981881;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        b=NwmhZkrKxtMWju0sPgNqqEvDGj6QPfGrG/3hrA8rzOxVEECBTKUaoMK2ahY855Axs/
         lafWLw8UfAppQHYkVmBJ61Sp2xQy1wutw790xtZhqhV4c0wGXsjUswuF3/2UOJxzawHR
         J9+JJ/dOO1PDSdCaJ7LPwXzsoLe23fe66qyGozxX1K1rQh6wvKoNLxLK7LkyvCL0mXyT
         LVG3mmNdQgwJPCPRwNo4zkm6mSw39esTehqVYnkRX/z9BQ6JP9QSERDVokcwvLLPuET1
         CsKUuVR2v+c/ARybajvyW+m9NQw+RaKwmzhElJ9aU2twt7I3V6vusao6bJKRKzAipk3p
         0sBw==
X-Gm-Message-State: AB4q+uGmH8VNSHjCBK12LNL9+c3IPycfbOoLsgp8ELCPXNX2MazVYefs
	M0dZ1g2DCGcvPLYleMlaDDIjEFqyCVBG988Xk/3XPT6Dp58oY7ULh+wJ0CT8a0vppfopmLS2y5P
	hf7Pt1hWz43XCI/cRMBb3chl9735E/fLiQFbz3vU=
X-Gm-Gg: AZFdTZcU0J0spyECTwDt9AiYDnZKArbvRontWC7RFGWIydqsZtVw57HES5CHcSHDjM5
	/eaGJLvW12XmJAuJDCee+yUBGv7StL/Ve0R+10NE3PAX61XtefV9kRIBz+s4RZ2oUMtVhBddtmx
	gI9y71w654M/Npet1N2VkpRWKYR7fvHHnrWVoaXzbIhW1UrZYyhSk/OgzH2sj52RGGpEv3Y9dOc
	6McS1cb/uiRf5QYuW3DWHqdRMCoGZaEfn7/V8S50sfA94visTgcr5XMPnl2k9ufxxWRq3T627zE
	aU2o+fP2+z0T9ZCw9ABBmE2Wu6cKgW8mUChoMfPCSgBSsTu1CfswDZ2k/on2y7YhEt841QUQYqW
	wDRsYMlQT0dFyxyU9lZA2zbzda0KA4VMpW2Lqv6aSHSsVx97q7d0/IzOvoPC/w8jp2nfnm6nn96
	dJlxgGbBUChzWjZROj1h1pA48WHbCOoRkBbrSX061aAsYRiXaVCIisrWSe7OZv
X-Received: by 2002:a05:6214:3215:b0:924:6951:1013 with SMTP id
 6a1803df08f44-9249fc8309bmr302642116d6.26.1798377080795; Sun, 27 Dec 2026
 05:11:20 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <sashiko-outbox-289579@kernel.org>
In-Reply-To: <sashiko-outbox-289579@kernel.org>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 13:11:09 +0000
X-Gm-Features: Aa3M54q2tsp-NaGn5eRzVpi5AZruJTiZPNIW-yh-r5o2pojj3RURR7E-7JuVc64
Message-ID: <CACxOQYTS8sSxBqx9MaQpEsMGoDapH9e5FSVYUrW550o+KLBWFg@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 27 Dec 2026, sashiko-bot@kernel.org wrote:
> Can raising this global limit to 4 Mbaud trigger a division by zero and
> an unsigned underflow in s3c24xx_serial_getclk()?

Yes, I agree. I ran the function with a 24 MHz clock: without divslot,
3 Mbaud still works and 4 Mbaud divides by zero. With divslot the
underflow is already there today for clocks below 48 MHz.

I will send a v2 with a first patch that skips clocks which are too slow
for the requested rate, and the new limit after it.

Please do not apply this version.

The check and this reply were prepared with the help of an AI assistant
(Claude).

Mohammed
