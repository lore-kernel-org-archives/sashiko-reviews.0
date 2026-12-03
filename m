Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796260331;
	b=XxeFAmiN0Si6fRlriaXGUHABVniCztrZ/EAG+JIyhbmrfSUypBRMN4SJoEuuA9I9KLoo
	 AfRat4o9xb+GYZwpMI6bZajnWhuBwQ3GBbs/r3F593E2kjMZNVlZ17qF5HiF80+VEM6sL
	 7NPrCF9xB9ETj2SqPhNrTJ4SlhO1GkbI0cTjvyQcOrov/fLBZIz2C2YuKY2jbz+7AofU7
	 PoRiMc1YjiknnsmwncXjCnVgM4dSRu+ZvtItI1rQVw5bIoT5taDfalzBOc/jnCLMz5Z+x
	 j3B1DtfLEn/h1i8WNhXBJLqsQE+Ys1OIrc4D0ST43WUldj+8KqqFHrY/HRb2zM0DI4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
	b=eYScQHX8qybZ00GNlfWg+/eY/V7j51p22NV1FGRWmMfo1H0Zky7eGwu9yulzTNC7bloj
	 wkf/4RfUfWlnfSzr7kqHnH7odoj/KtOAbdFhe2/adIvr2HUqxxjJLOenRuyoAjrqhzwJB
	 qUu+Mdu20PBkfBcQEFQWnFv0l0ig9kqMLYCg2+3qXoJ23MGF43q9AQ4eWa6ZS5n0Ddx4I
	 TbiQUW1BnPXn98Xem9foBXUmqqp5UmmOEa9KuO2bgFd1vAPbgSsN+PHhseOnB0fdojveJ
	 pmUssHDvsKqj1npSVWsoxhUQfrQKFF20ccvtP5kM9PQwI+5lbcE+QTHcPECHwRiGowA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pw8ER4j5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE68E606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE68E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pw8ER4j5
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7931274f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 17:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796260329; cv=none;
        d=google.com; s=arc-20260327;
        b=hiITnNGWkJTseCoAh/ONcTRFHruUpqfJEzA4GfwHMV0EL16cZNNLOGksTukb1bOuE6
         5enzgr6G0b9RgmFAFF/1opDbcE1H3Qx6hTemmyQA4Y3nzRLLGDisPoUcccnmw+NJWkSV
         v2ePKBeVZoDbHSSPcbR32/PBtS58L+Na8wA4O/9DYPl4Un1tCGgG/6zR/K5lqW29R6mc
         dHrgXisO0TYJmvl5Ym5/6/JxD5rvJE8lFFExiUa83PR1GLLkf3aP7wXa6JoDYkpi79lM
         zYMJUrUtT7727ZK8IM5ypC5qRwc0c1V4+Ja5yxOafA2wzSIpKVh/c4gaL/Fw920FFrBK
         HJLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=WIg8Gzl2hDTUGvpOZFDJ6pw7Zn7JWlOvfa2l9eEvRNN0JqPtCxzxE3FWQID7woJU0c
         LJuACArNtuuez6Ra32yzKckBlM6gZvvrCsJh5XCdMMg9xU15cJAU2+YVY4WLgbc9IIB7
         QtvYZbAnYyogqsU39VMSvZjg3/7Gh1WDgwGwpncgbrdlUn7lcB3eyM2das8BKMMGjWXG
         +ETengwAwfnSQvlwMCODtlg/I6ve4f8AU/OiYCGJuzEj+/UuMAa9R+fyDLnonmaG87wD
         gNZQ7O5Cq5LQecxH5YPd0DiJoEdtzg5hIQ7JaElVfBQj5RSCdyfv6chzaLGknUOX8Vgl
         M71A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796260329; x=1796865129; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        b=pw8ER4j511BCR6VP2RD7/7OwA5LmU9JKJ5qtRtsJ6ZADzYr7T3FfOfTXSKhxGjFeoS
         jdt0dKd6LvSXFKMdy187zecwzjbgBLSWZ6J8zeQszKVTZgJpVGlBkJu1ON1NqEk2de31
         jSUlzDYufNw/Wjoc+HAP+CDAxz4KJIYDAXfrv+yaAW8eMjAV5TRotPyk2Wfe0XsTv/9u
         QtuznWOM6bS9SBsEuJ30Mqkh6LHFntZFaaWSyIYzIh1ftPVZxy2GC+ptqWsqaHXbYh6V
         vO9CcZ+b+bZzCRbkBKCeFeeTmSE42/NEwuo1OUr+NX9B4qdHZTRqgTkoL16E5WtCGz4a
         4AfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260329; x=1796865129;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Il79FhVud1YkTMIedF483X3vr6tUcvHlXNQp3a/mNlw=;
        b=coxqogwdeuldw2tqflEEFHRlqtQQT2AkbZ14Dr0sr6zEcmE+TPWF+b4yI0LDyQMcYS
         4+zCMUdvjsfsQ2y80Ml3NueyL+FH1H8ZNEYw7gdp7fvw3Lh/u+GsUDcLlcFKqcyvBFss
         lFgm4aKEQuEPM1Fl+B/CUNZv4+Q10IGkt3uKh8xNSruaNHczLPHKbELq0vzbCsPo5u8C
         jvS/aXZOygaakaQ6mHxcOkiBYzX7x3DqYFpBLAfVb/57BlSTDCdSkgdaNW3IK0sRDM4v
         +lP5JvTk/3uOUoDmT8/RdXq+RY4cvBUKyYDj4n5sQRHUepnrVagKIkc0e/obidLmBr+q
         MeTw==
X-Gm-Message-State: APuU4Z/HKOMjFzVYO5qSpEdAzKXR8wBZje2sdLq7X3CjhCeOHSxQLRqM
	KxGJNkB0o7mLkJN+UZqWFOYJoFZAKfIawumfpaWsx392/fxS40HaxTIIm3T/gRVUOMd6dElfObN
	phSykg6ttyGPa1mIzGCLn3vaPFJu6Xps14Oowmc1V5yG22YqIOg381H6h
X-Gm-Gg: AZFdTZeKbg02BaRyT1saV5EM1xUKZDAZtiHYhHbzX7xoKyvW3DYQygJxK/EEBC1ZAjS
	9bE6Ld6pivQ5rYEVvts2XAaa/hcXY27XlKjvPuq9LUNgIFpd7Q740ExdXU77JzGSZWaYFZNXxAL
	jnxe1kMsQMBaLABImA2l9bYak8WDOembCo3MvXve2vjOP3KRM3hDilttoO6kr1Ny2i0etHVDyfV
	Ps1VPB0xkWoTl6WuJXX/3RvrFrB+DktMSX4w976YV85wAFC9FEtIcjmq/SZqsd+Ion+yGsuzLtr
	npzg8PBCzerrqB8EPB97SscO5ryqsv1nhvpjZp0HFyPnn7w/BgfHBaT257wypwVu9EFwf9NWfS0
	uxAVxCpKFDzidzbBZKhjT5aqvd0/B7jQePMINjTl6Nl8SrHyKBP9L/yelbCpmO9RgE10nmzML91
	nBhwszXWO7v3ng
X-Received: by 2002:a05:6000:4a03:b0:4ae:f6b2:9fa4 with SMTP id
 ffacd0b85a97d-4aef6b2a3b1mr69446461f8f.47.1796260328953; Wed, 02 Dec 2026
 17:12:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com> <sashiko-outbox-246687@kernel.org>
In-Reply-To: <sashiko-outbox-246687@kernel.org>
From: Jameson Thies <jthies@google.com>
Date: Wed, 2 Dec 2026 17:11:56 -0800
X-Gm-Features: Aa3M54qVnihwQExzzHZk3yyOXrJlravAgWvjNyPvGapH9XDt4ZG3domtY_Ymomk
Message-ID: <CAMFSARcBEKisH-HhHNuDNcuU_HEk5rxy0OANMye2jrQZ2suopw@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Should this bug fix include a Fixes: tag for the commit that introduced
> the ucsi_init() registration sequence:
>
>   Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")

I'll add a Fixes tag in v2.

> [Severity: Medium]
> Can ucsi_connector_change() observe ucsi->ntfy with
> UCSI_ENABLE_NTFY_CONNECTOR_CHANGE set while ucsi->connector is still
> NULL?

This is a good catch, I'll address this in v2.

- Jameson
