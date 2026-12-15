Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313477;
	b=znd+194c09104RMMoes3/PVXLP1WQ2SRetFKIOtSpMrocOSgMB+AO8GcZhWRLccaaM7V
	 Fd5J9dH5HIx87tkVOPTFVBs0CQ5252fFcej4wOM8cpGaNo3QTREGjyanLrmhj9ql/znjh
	 uJMPCu/N2Sm/++lNEc/lwzKvFhg3seEeckzKv/+/7TgF98vlnPQUyiYY0slW8tbzsq2bx
	 5m2MPIe9xvheoe/3F6/i2DzWUIWZs7bP+nHC5bl4jnsnyNkGSqKlgICu4cIIcxAvNpbAI
	 rrOsTZ5WClULN/H3szUyNsjW2a+7Dk3ySZ5rSJ/pBeNFwI9cueb4PTf0qNgwYdo3fAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
	b=bD5ehRLJZrN6BhbE7vhTVSUTsn5Iiix+lmAQA7dgExk8aT/y9ByuwOxsk0jmcQ1ltHTK
	 LOWQtw/8vv8t4Nab0SgAMcwnsnlNRWX2Aofp3eHvFi6X0yYkAkODXD1L54a0oxdS5vOuy
	 uoW7MgeUrJtDoLvECV73ZKjWodTXT5bRKQt2Ols47GFJ7MBaWi+gwuJ05ETSX3BDAig+K
	 xw2+phergIrObI2vYhwiVf4xXGldReMZmi8AoGolIU16vCSlJtEZyeNZCJ6HGwu+AW0tu
	 rEgBEh8BpLgQ/bRX+vOcM8R3DjWmWd1UZULRKG1VQ361RG5y9xB0vqqz4nV8edDq8nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUQKjjfI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F360A606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 05:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F360A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUQKjjfI
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so139338a91.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313476; cv=none;
        d=google.com; s=arc-20260327;
        b=XQGCgb9KIxQhBlegdnPlcwEpPV0bDuzx5mQDz5fu0+eZ4HsySUcz5vhQ5AIJhdhUMH
         /CfIU2RO828Cw1uGigItRCQDvVCwoV0IcoBj1197J+K9D14x7AqrChyI1CzoR+E40Yeq
         V1hus4wcQkjrSuAJjK0lkIIOLg+u8ufwwvT2QUkVQWf26utHwCLInb3xbqBnpAPvG8GD
         MpsjEMYJKivKY1G7kPd68BunJ9voCTNIcJ092EwpMg8tZrzbyXmWchgZEnqbSsc3DVOS
         CPb37miCnfhkE2XuX8PFAhW65fnWaxD7kdsTlFo/IBn1/N9qJUyotN4n0orhhBw29vkl
         HZqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=gWRCRLQALJcf17oOjcgIc32NW35e9yMJC18ujmnxD87Kk5itNrVrGHxNcOdwyt8Evy
         2hpjTe4eNFFTXwGKk+AbxiocR3CmCmJDkvvNw68cvqcqUFqiB2bVcjJl68zj/SNyBO+a
         GnWwpCvbLNgKju6k9k3IfYw2f9Hn42e/erFXdoQEqSTzpve+oDrJWUmXOPPShInNzXrA
         zAXOSjU/qdulo9kpRgEScraHkD3zlT0wpQZZvWZycgfXEfVZKi/+VCe5A0FEmJy1DWMf
         ilanduTFOeGHr1UbOMvqM7iHbaYSy/43fmDJNAWjRWuH3sN66gUq6x0d9r5vIsoKrB9p
         3qCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313476; x=1797918276; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        b=bUQKjjfIgqzcXCcvUpYTQ5eQ8iNVddu0zc1G2ExWLGs6IqKXZiq3DxMvaMSCJHqCp+
         m37Ga3h+Dxo3gvezl695VHTr8ipPoeIkAok8mv6b5W12DZzRGxx4csVwi7Zsv7ik4m5O
         zNX7gm6cZQraYN5BTXUX4/cytEM9bO+z+M14pR5WHYkBIAPUr8mFNdcJWQA3bL8LuFv5
         Af8qfE/qdu6yp/rk+hvtLG5E3dW0gocBX88GRghNWUSBbhb+74Hzy69V9DNTqDLZz/NA
         Hp3gL4uGN5q1ipBP0hMMhom80MhTrikFS2DBHddG+54WSDV2dg+uMXurxNGFeFSmOxrH
         QXjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313476; x=1797918276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        b=o1jTlfpdBcZbXlhvpHvLiQJFMsH2kTFHz6+zwhLe+7EaM6pMPI/xGyThoXzKpFcp1Z
         uZ5mhDfwPCyTqSgOztp2GY5uETDLubxyHRjXlP+sqwv8tjy9om5LpcYyrWSTvsF2jSZf
         mKxexB9xjrbwD6nx3jj1oJ6NcwR24v+cpOAK8Cb8neiEQ168kuKlZowozOGfV0zd5fBu
         diPAgaVbarmBua7afoQdb5Tcv6VrmtawBgVs2Q8AqHx0w4QzECllgYYtTBDgp3sGNsNA
         x8cdy/G9Q/NVvAy1GmsvkriqGzFRJitEruuxfvDJxtFpDCVnXowB+5pUIjGfdI0fbaWp
         mzkQ==
X-Gm-Message-State: AB4q+uH2Dj1mDitrM57s9xLzxWqz1m7w4iVOLkJI7khPItRcg1Z9WtxR
	Ci2VbzwvZKLwQF4s8k/WJH9jhJE1YKIOhywKdRoSLAOs/Yjv9myfKT+fdnxzv6s+Uc+4g8hJ+e3
	2802RKa466Wgiehd1HIlIwrXK/HgajWUU+g==
X-Gm-Gg: AZFdTZd00Z7Q/YFUBtofMkqYA0mfYQfAmqpbzW/8FlKu2woPkPsoK8Bh57Bvr3AhSjX
	8haar5iA55gSZLKRxAZ+IQ4YDu2FFeXoO/UOaQ+SveuwYnO7psa5d9f9S/xNbRKC/8SvleQrLDd
	cS3Uc+5nQRTs0KwsFvh+JqEqkT4DNoCk2lXQzf6TaE/cEPO5cJl4ak8Z1Btirko7cU2eO6Cg4T6
	1Joyfkk5KKjl5/OSIyc1TZTzE8KnZhAOXjM0WGu7xImBoFJwyrxE1TwQMJZBIsiIKV9SoNKrJB0
	xyHheo+++qjKNl+sW1prGFYxBQM5BYZycjFE2CVDULuvvlncNKuw7a79UjBHD/E99QrSosZLprM
	zcGFrCgXnMFvcoYtRIRuncpBJ//Kv0hFc9yEyIe1gX8BqSzkGYlgLhlImaeMFfC3vrdJhIlT+eH
	44jg7au5L1RDwEzENfX2NQfAeA20lxsGTnIP6p0+0OeoirVMMG
X-Received: by 2002:a17:90b:384c:b0:3b8:a6a8:e89a with SMTP id
 98e67ed59e1d1-3b931b17cf7mr1062176a91.36.1797313476033; Mon, 14 Dec 2026
 21:44:36 -0800 (PST)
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
 <20261214112640.532744-3-phucduc.bui@gmail.com> <sashiko-outbox-268459@kernel.org>
In-Reply-To: <sashiko-outbox-268459@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:44:24 +0700
X-Gm-Features: Aa3M54pJUx_FD9xM3IfQvgfVAEnuGeXer-yIy1GNydBcmgNcVqsXiJD4-mSDK5U
Message-ID: <CAABR9nEXPA1SEagd+y+GrEV5PC6K+e-ZiyX=_4i5Y4zLvPZ62Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM
 earlier in probe
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Was dropping pm_runtime_use_autosuspend(&pdev->dev) intentional?
>

The driver never sets a delay, so it stays at 0 and behaviour is
unchanged, but it does keep power/autosuspend_delay_ms usable from
sysfs. I'll restore it in v2, before devm_pm_runtime_enable().
