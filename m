Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679611;
	b=tz44+VN73SZ1x8MVi44dvckVbmvwouhHwOumXV2Jw1/nv4uc+11IaP7dr5g7/uerSM8K
	 KAYG3kt344r0XCiiZAvuvTD5EWPt2v29YklB7/WjQ+i7sAs4eKu+fFe1wAgIFSk7SqY4m
	 jqZbJfiKsHmCyjI3wd6rTFopnJNjrTEoTAYE3qQi36wRjiqoOJf/zncKZjTexE28xaEVz
	 Ndlv4h2GcmL17jmSGwPII7xxMZs4sMxfjP7CeCRUIXIBbZKYDrINEFV+5/MJcjHFZ5zf2
	 0H34p8UOWMAu/YBY6Nrp/nGL1ngDYfNSSVsTfcb4sFRofdw/4BsLhikJvuxnsmzyK9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
	b=4h/3iz8FN6ls37Ne1ELP0CzfkXG52cn4bt7UhXr1W/qacFa/LUaDbpwA/ehmFNOEFn3C
	 kGOjbJOKiuYurb6l+gz/HwG/NbpPq156iWfB6PclQr7s379ZnXhX7fJIL0WRr9K6Zflrp
	 OL9rfuldC6KIW1JPW3WwnhTB3VoOtQsHU8Gyfi2hEEXWQ7RjvA3aKIGUpCS/G7VLVwPzU
	 6n+CzUNnZlQKJb/V4XV5b2TZWxtTe1wNDowyqSRM53mCnFQPn7HkXeg8zbC/TtwPE6njO
	 LQ7dIVouhhgZY9MiZ7ImW+5P1SjGYDzfYWNQEEE1LCKpc4YWRKSH6EZqzGueGLKoOyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saDCsN3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63719606A6A8
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63719606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saDCsN3Y
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1538371b3a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 13:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679611; cv=none;
        d=google.com; s=arc-20260327;
        b=AUjDngL0QXMITL4uPr9wuAWekuakmNQc33t4W8Wg8E3oCFeXWXinfHmR9HYkiX43BO
         QojZbJYUWK3Kifjo00/uGj7bykC6PBXznh/4ojRZsHY9vypXq/rnEdYvJiGawraP1LvV
         rThc+1Tk19pDiwtYwgMKMeCadXHl7fqyUMSSIP6An3NCOUNsk7BdIBkXG3zMxhGFQHXq
         BMG01wacfTjoi0KZCTHTSZgGNpEthP7/4rkoL+ATMmy5uEStFZfdF2sz1iSQGmWp81+E
         wmU6ZY2rkXsxna+SizX8QELCChmEX6mihtAB4BMFaPBa7tk1Gm4cDXzdR0XzUyXxalFu
         ztMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=IfmHurKXZMF+d7L0VZYrtkKjHaZcDGNqbvQ+DHpfTwBOgCToEeZjdsXHVKeYwh5A6v
         L4mkJ2ZacCDlkrP559JRfFQ4g5gmTVt+MR08J/jbrZqaJL07AEjzStLFmWQzzwfnzpta
         VkPku3wdtmRdSGkclgB8L2tNCMU6c7sA78iCDDToDsgh1RYoQA8bdc/2YN+0h4pCGcx9
         /tzeMQ1TcAwO7VSSwqhSaspChvqobYwDQDX5n8+6viMMytmB5kcDW1geKLMapaob+1wh
         rzy/LXez9/rHYOss5x/cNmNN0u5OELYS7O+27YUg8tOggJmyzjBKrbBo6PSlOzvkhTKE
         JlCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679611; x=1797284411; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        b=saDCsN3Y6KmaVupiMLSoGsJriXRst2z1YHxUlG4Wd86Sodwvl+GiCXVQxqm2AZPzGh
         LnOGExM+FYKEKZ29KIwlj/vUP8bNAAlPgZbUr2T2wC4Xm8Ikd6tXz1RxFIFAYqiHkNRE
         Zq1E1otKjR+sqk+XhEagcvavJ4Cvlc/6cUcSoFD5nsCN/xWA09MyuZ5kyusnBTG97dWw
         V9B/vl5WcNt+5XYHHefthtKMgGe37b4CdWzZIcRh4N8ArkfWDTMJokrHnvouF9ztX495
         birQSW1+yJdEJlSu+xZ/rc3h3wAiZNv5XedByg8WnswaomZWCvYiRhjUayFriKW5Hn3G
         Yw+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679611; x=1797284411;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        b=OMNL+VVxOZdTb7y2XBXs2mdWx34eq/uRGw4nh3pIMrIBVJMmne+S42e674pxuvaQZ1
         dnV3A8xh/qwNrAH+9ZIbwyf1Z56behtl2MO2jmSJaSKtPN8pClhd+axOF77D8WuTvUdm
         0cVV6JkcWYK+yJ29LtQiM6bBx9YzTxD7XsbMlg64J1GhU5cDT/F9mk05kFCY4GSvMoJv
         7YQnU3Reqn9nZOA8aAjMdWqCnccdQTEb6puCqlcsdO0WA9IAnY0cET2dgWfXkjlOWP3+
         H5z/DWTUp5JGRFpGjFI4volwryrcfp0XcpP25V6Ba863pB+J6r9k49KGBCGSJwWYoMIA
         GaQg==
X-Gm-Message-State: AB4q+uG8RwvimegdFifgq7a019tOZSVvOpFEM9LWfJzhIliP1y0zOQJQ
	ILl6sixyyGZVu7GI+stZ/f4bVaGm4exFjt8oM2NZ8Ykm/NmrOzqVC7gposPJHOqMTadPMSJBwic
	KMAOgnlGbdMC1nV8WnkITiSslnIUzUETUhEin
X-Gm-Gg: AZFdTZemu06Rnn4VPOgPfmXLlKkVNbIK1YNIkmN1auU/qjZVfN7xlWFyCamr7ADDABI
	MVh3nPPWgUp2eeIZgiW0SzGL4gbFXra6VuBR/+SfwflSZYoYwor7W9hPrKwis+AxzGcd8bhDFZI
	YqBuv7lP0WF/HfJl0vTICNAgPUGZ+XrdJD2Ep2OXZpMB9tbPaZNFJ4ync7qOmmNqaVFNvfYOKK9
	LFOEbtU14Ex0EAJxxL6vDX6kYDnz8HXaQPE53qIhGv+CsSGbrDMACumBVKCTqpY4xi3/YOu9uI5
	txxkj0IkWv2Zl+QGVsIVtssrkoo0KcScZyCoQatROq2Pbuf6GqYoCwy4uhCXrSax0Z+cVvQq8a8
	ikXD+XZBWXEoJJol8/NQ4QLlBVf++d8ntrVHe/wrCkdfkwQtfFQARrklabdzzLgbCrq1ChdEznR
	YrWv2OMEAqFeotUIk7HjvxcmcFZJYUfEp1oEObkIErx21WiNtIuD0hwxTeWPU0wB9WUlS314Z2H
	0wEOkCtzN4=
X-Received: by 2002:aa7:9062:0:b0:8e3:8263:7cd7 with SMTP id
 d2e1a72fcca58-8e38272ff26mr1114053b3a.15.1796679610660; Mon, 07 Dec 2026
 13:40:10 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-5-phucduc.bui@gmail.com> <sashiko-outbox-253958@kernel.org>
In-Reply-To: <sashiko-outbox-253958@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:39:58 +0700
X-Gm-Features: Aa3M54oWV8F9a8hTSSkU2j6_kQJqXMjayKdVnWms3rCLCNqpv4gDEr-cO-4OFek
Message-ID: <CAABR9nHqi5ht8vx_Q1cnJFuQFdDE+8AaVZPeLQyrkF25sete1w@mail.gmail.com>
Subject: Re: [PATCH 4/5] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can this cause a double regulator_bulk_disable() on driver unbind?
>
> da7213_i2c_probe() enables da7213->supplies and registers da7213_power_off()
> earlier via devm_add_action_or_reset().  Because devm_pm_runtime_enable()
> registers pm_runtime_disable_action() after it, devres teardown runs
> pm_runtime_disable_action() first.
>
> Unlike a bare pm_runtime_disable(), pm_runtime_disable_action() calls
> pm_runtime_dont_use_autosuspend() while runtime PM is still enabled.  That
> triggers update_autosuspend() -> rpm_idle() -> rpm_suspend(), synchronously
> invoking da7213_runtime_suspend() and disabling da7213->supplies.
>
> da7213_power_off() then runs immediately afterward and calls
> regulator_bulk_disable() a second time, hitting the unbalanced-disable
> warning in _regulator_disable() for both supplies.
>
> To use devm_pm_runtime_enable() safely, da7213_power_off() would need to
> skip disabling when the device is already runtime-suspended, while still
> disabling the supplies on early probe failures before
> pm_runtime_set_active().
>

Thanks. This double disable already exists without devm_pm_runtime_enable():
if the device autosuspends before unbind, runtime_suspend disables the
supplies, pm_runtime_disable() doesn't resume, and da7213_power_off()
disables them again.

I'll fix it first in a separate patch: call pm_runtime_set_active() right
after enabling the supplies, and skip regulator_bulk_disable() in
da7213_power_off() if the device is runtime suspended.
