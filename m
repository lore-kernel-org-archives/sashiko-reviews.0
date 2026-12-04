Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355036;
	b=w5V3MT3dSGflwq927+wHriMguA73KMm99Jga0mhT7UlDY5+NrQAP66J+3offEmu1jCLh
	 q6k4omOySt6MDCvzlIdNm67bTNHQcgIAoz8rtnbCyBb1m/XvyBAwA1jJwi9x1tKQjuRBH
	 SUBUmgSm77U/Z9X6QQDtHFGHIcJRAfpAmsEMJbLlYt0XHkR1vOdOctCi11JsGzvbQBxmr
	 juB+VL+CmUWse0qmBN9LPYQVKvbNy8yRZPhekoI6huXbswcO2Y7bWyULNhrySwdY20UPv
	 3nq8/N7TO/TuJiWSNOvzcYs74g2UGLjmT5yRYNDX4uohEqFzvJW0SQvgB3MWBJJYEkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
	b=Q7iMl6E+Mh+vTLOYHXP2HZQIVmTrpyD8nyBycM3MDpKHBxW3A7ps0jEafy+UGfjZPjz/
	 DCxYIGzSYlR67HdEYfPmDrStBYQUnw3s3aD2rScU+QWZ5S6iL0WW+temtSSplqrCnhE6f
	 Yz9e53dy7VAXAPstLt6sRwRqsLYrnoPfiKBO8XiKtmdIXam8NKoK6kg2YowHaI7kpC7oB
	 nJW1tfTqghjuyPSj4upknber2VFoIrjpp8k6SpHmdicc8TqDP39xVO7OmuJqIzYOxgiKN
	 XoBjaTB8v73pReSFBkZ0eaBR/xHG9cNtxIp3DUYrQtk1XgjeMTzv0tf9lHzdHIUIsWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZcajkIS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA94606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZcajkIS
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f1a4443407so3530535ad.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 19:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355035; cv=none;
        d=google.com; s=arc-20260327;
        b=QlYv1NQ2+necReleMsVG22N+nZ+BKc0iFpH6Eo3TBimulfdeRMUdp/EprLZNMQb3Wb
         Ouk95uM4YBOQZ2+uaRYXjxyPfJLqX0TLc0grGxV7f2IfPxpVG9v4vreQM5Srw3uVmerX
         4CcgmyP0cIQDqZSYsLzvjuGLxca8LslLsfvaxBGfZMcYyiOtlkq2bG0K0vKWxND+vMfS
         427oql3b64GKDIAqtRMi7uWi6EsaY7qQKQupqGCVWvk8kBoZmNjtp09I35o4PGUVVxtd
         4yV0zQT5Vs0wLsT2VPMRdODVdBk3TjbBuX1yIzH/TCCHPJx0v+I0qddGhGa3LmZlL0CZ
         bB4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=IiyiZM0QxohZJYH/gATyNzrPkuUCJZaokROMDruXi5kFfyTzuXwG0885fOwWXRKkVX
         Ibk7wR0+qLQ2EfrkCa/1utqVojum+pyCiIr23kKAiH6hrSs36d1FC7p7jmA6r1KBk1Xq
         dUVsFlrq8vlrPCAJxHyPPuUFinjSgy9aTwkT8+BEkm4xs/ZG2utbH8sZXqaUifHF6WKJ
         x9A/wh69h2/s4uds6QB8aIKlgPTfl82XnjkGtVvDmSTyZotdPd5mu/senyLQ5WQox23K
         5o2YBI/QFjUEzU2oXK5qLcueSQBvXrn9fF7pWKFu2IPsukAZlLSCYYRGuRnIhGrywb5i
         WSTg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355035; x=1796959835; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        b=tZcajkISQnW/kTqEY/hPZNjuOBSoakodrKFg6bWyJ8r/H0K33KAPgyJ7xTpcqWUVd8
         9jmaw7n4gy+nIQNyvUWH9WHTxkJhJk9SU69sKsdm/7l/kWFUxFIdzn5hii4ehXnD6n3p
         A0Eqb7VnY4mIJas7PjtCRY8RlELt6t/w3nPPdo520HLEQuHDVtTbiEn7lM//xTF6rh9u
         IkIGgcHkVR1zcRTsj4jgSVJQVFdK/PY8Zw8WsAh11ghpt6+DQGHk1HIPFp+s+G+gynCT
         5okDBTmS/uAYLGrDbd4ff/4AFcQKj2SqAv0L9gBo3DEE2GQTc/lz0VMvgQydwZh6XJDz
         KKqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355035; x=1796959835;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        b=0Xlrpcm8jrTl3ja4uPlRUDZB0XDtuO2kR3YmAHD+6LjR9fSQ1Vq1PicTFpRrbLa9oG
         w5eAKM5Hyk4bVOL1+Kl7vma//Kt7CqkQ/frO+97zHIUvu5WAP3o1SM3PNM6aKncIrbae
         O6guVIEpp6mkDD2U5r07zifKgs8WH1OTR3Abz0ZXgZ5Viow7hT365FPV4jAkE/CjM2yd
         YqDp5vqhOK15jNYR1zFWQ/uvGGOiUHVVU38RyhXfbFsZsaeUUXmiErOC54PogvROyOJZ
         yEknsCgBDfT0oR0umx6mdvcqMey486/EKO43iZMs94SAlqZ9h49ZeR+5f5qha3GljMHZ
         jS9Q==
X-Gm-Message-State: APuU4Z8tsOHoDmqPfu1Qe170KGmdWV4b8fOtZEkCAFxA23xkPRpMVYh3
	6iGEXYEg9Dpc/1bgyijMxJHZ0LswuzWPd2Hc2KK1QuW+oH0hLuy4DFXNauQ1cKcLNtsGh/3d5oN
	cXbgKvzPTmF6+ZAE44u7wiVAq+RwKZqEjnTom
X-Gm-Gg: AZFdTZdPa5/n+lYH17SgsJ3m00JnemStH75lSJ8qvkQPRjRGgKvVj1Dx9HEf/VojxiW
	3WkFZTZK+Mb143FqZek1TpIAVHjQsYYbdOrUqxnzg4A4Fw28QbhI2DAVFi+s2BkdhH2+5sGEIPk
	P9X2VWYO21SQnF4w/JDbl8pqSoiHr7RfAvyyPxcuCpjMBMBkTqnKCRj5ObHxi7bTKL4NgtArXrU
	mMvWnm8fSGMELYXqT+ikOhxsQDH1TaQyKQITN5J4dOubbSzDr/drKiIIadmP9mcvYmcAeSohzD/
	EuGieH8oAMpcW/o/+2XdhQ+YfOzOba0t1JIXmemAzy23bqk0FQuUlcVqZGE7IPxGhTC12CMpGTd
	u58Az/oSfsag1tv1ob9MgyVK5M4Xc9rpOd4pAOcrm/XMQLtRkYVJq4pquXtTL1T7b5nlhOapoZR
	4CuZMfcxdujL1IfIkG1SlC6YskIPeachvQIJYK7+IDoEdcUiwGl2EiR5HwbRt/Z7Eivu5DHA==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id
 d9443c01a7336-2f1b9ffe9ebmr6239305ad.3.1796355035114; Thu, 03 Dec 2026
 19:30:35 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <20261203094558.26423-5-phucduc.bui@gmail.com>
 <sashiko-outbox-247526@kernel.org>
In-Reply-To: <sashiko-outbox-247526@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:30:23 +0700
X-Gm-Features: Aa3M54qyqoNU-EnjSY9L9go64mCFQmeFWRFXMos_HF2wLEGZWJ88J6ho1DAQj0o
Message-ID: <CAABR9nFbrdMCi_LRUuDkgeXnYwipN_GETAG5yPHfeQVmfnZzLA@mail.gmail.com>
Subject: Re: [PATCH 4/5] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can switching to devm_pm_runtime_enable() leave ACP_EXTERNAL_INTR_ENB
> disabled while runtime PM reports RPM_ACTIVE on re-probe?
>
> Unlike acp5x_audio_remove(), devm_pm_runtime_enable() registers
> pm_runtime_disable_action(), which calls pm_runtime_dont_use_autosuspend()
> before pm_runtime_disable().
>
> On unbind or re-probe under CONFIG_DEBUG_TEST_DRIVER_REMOVE=y while the
> device is RPM_ACTIVE with usage_count == 0, disabling autosuspend
> synchronously runs acp5x_pcm_suspend() and writes 0 to
> ACP_EXTERNAL_INTR_ENB.
>
> If the driver re-probes while the parent pci-acp5x stays active,
> acp5x_audio_probe() marks the device RPM_ACTIVE without re-enabling
> ACP_EXTERNAL_INTR_ENB.  A PCM stream opened before autosuspend runs (or
> with power/control=on) then skips resume and stalls with no DMA IRQs.


Thanks for the review, you're right.

In v2 I will:
- enable ACP_EXTERNAL_INTR_ENB in probe before pm_runtime_set_active();
- enable runtime PM before requesting the IRQ and registering the
  component.

The raven patch has the same issue and will be fixed the same way.
