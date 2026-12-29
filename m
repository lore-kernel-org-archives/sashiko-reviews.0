Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798565168;
	b=f4Ufz2hm35JtmP4mhzJhfcwklPgDEGedAmslpWtmAn89JZe0f5Noe2m27F62eVCmZp6R
	 WbLsVQQXRlkDrrM7TmDZJzHwiG5moXYWep1tutcqFhXhYR21khDYCQ42gpAVSvTfn5TQn
	 Ak04dYtZWzTcAulDqfLGpXkyaJ31+AWmYoE+kPSE3Gwzjdb5lo07iDkiNtTEhdrPbGaCA
	 Fp6ueMs3VmEWXcKwrZUFqmeVGRniEGvP1xZ2qUn30+3Oi+iC2px7fdG9I5J/aPvH7DpiJ
	 XjqQ1t62obuU+kUHwSXjGyTTuWCjF9XQEkwq4Zo07lkOoH+Ch0as8Je7HMBmv5pM90g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
	b=gAGsz8hPPgrSo+zYJF4EGD2Y9wanF9lWo2y+yfgYmOciRPovAZdc6uNUnkDyvvZ7a3tD
	 MGBlZFuZPRx5ZzZQMcXcjp84E4+rzezHAh0j5NWWpZLyLgEC8zmYPBndXE3mo81ZAAxem
	 xblko6C8jH6lfTEe1gte9ppEoZTw2Zgkjw/nYAdtSshsmKqjV/OygAvbHzTpKvTdu1g8N
	 cju8H6sR7l1Gau1sdeu7zoGD61gUz8IE9TLqsiAEKF3tWCdGwMzAL2YZNk5mslBu9IijL
	 LkIhf/0Ay90ehEXkVX0v1vPpmMDxSQoE4glbVir2cBfJVj8wu1aDeo1ok4HpLp0Hx5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eDiLb6G1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F124606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 17:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eDiLb6G1
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-499f20c7054so3390143fac.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 09:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798565167; cv=none;
        d=google.com; s=arc-20260327;
        b=PyNmRCm+2bEXG3JEXwS8hYh4kvJZVxO3TU+RmbsR/PhvZyPjQ8mmWUl798Gs6slzLv
         aovsCSn1wDwIDvBBS4ECzVjhsW/Co9Tqhhln3Eokzx0gMbTJWsO+FcUVpapJlOW7CmIj
         tMnii2RtUvPk2qifJAp3oRk6ytDRcuCnkUiRmweQvt55XjxyR8WqjllxNvr5esbrSH2g
         /4qxnLDnD0fLdr+GQR5XOI5N1+iT6pwv87mYy0p68MH8+ajC82alhX2FaCIdXQtorobe
         y486EpdB8QyY16+VrUdx7U3xgRtRzwPQIkwMfPMb2kgcS21D4rGMWkVXYMnO2D/UB16X
         5L0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=bANir+5Et2zUQaqN3sKuJYDpxX6duRf/6WWMVH3NuVtnIEfTlCqlh2SDDq03tE3c/N
         F4gmyzWWu0sURsW+9pXFMnhN/ovQYRwgoduSn8gEXUmM48/fwJosEgzm0sWVlZ9M0a7q
         klHRowl08+8zzjkWegvxNFoD8YcDrlqK4TMpQsZN+KG5Fa8xSz6FexFiYBmuyaOxPVxY
         mvYAFO8gjgDMLICXdZRfAvDQUJ2euZ52eI7+0APXHl3C7SefdTg7Gjzug46mIxo8Lqzf
         VkhhnGsrXyBQwrLQHEHNSZkhuOl1Q0sGJfGUtZLPbbxFeec+k7ZUjFTES9mgFFSSI3O8
         +5DA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798565167; x=1799169967; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        b=eDiLb6G1BWUQfYaLr1BFP8sK4hV2ifObJqfJwflk4Xs3yNlzvJWcZCwOukgRg9UnWy
         m2/X9W1oj1ynwjve47zpC63gPQc54J7JOdddLDfiW2lWEI01cUp+2Xd2hJnPqNgV49Af
         adQ4kKDQJ0Zsb2Nzsryy7Kilu15KyNt+VqbWgNlR2KrQ/JkHPFoHg4V27DkreWZ3CPyY
         HXk2RIdBsJskzjqXthsjxd6g8nPMKMR5FvKwu3DJp2YxTK6NIvovfCS+NER54s4/O6Cw
         BBOd4QLPO9JKCL5xG0VS+B8zPn9QuUwl6ARfbsMk13yKtWbdqoL42Q6/l4V23opUrqob
         fTDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565167; x=1799169967;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        b=AtDEmsUc2sTql9XpOoa77tdbB1t2RyNaOYAQvMdNop4JVQDbN2LTOiwHBEcW8rgS+T
         p6nucai6Qn9Nljp1muhWTlAqPHZZsqxlnTRGlT4rKUgHLbE6IiBG6PRHAoisJap+F7Su
         4UUhnndaHDzH4zJ4JXS5dCS5CtKWCGMPQcm4zuiNlX3gtvyex0TGAHp9/uB8L0iREyRn
         lYyeBANMQkNoRVVmdo7XSZ0cx4Gqm5jB85zUp+JZBxisivkNz2SNnjG9kKWrJ9x/V1MF
         yJ6O9doRyLnq014ZZMUCRnNLYDFUah1kgg24Bswv82DsPzuNXMXtHkLxarvEAVZvogC1
         tcsA==
X-Gm-Message-State: AB4q+uE18Wp0QCR88yp7PbVvmzT4BXU5VJIwYZJ+lR2vbyaYaiYYBn3i
	rxpPXSPcrcEyBnf1F9noeIdUeUqglZFLKhfJWr3h4pDARpYHacqzt2BijiNYVrrZJiU/cd2uiXv
	wxtstsuyfG4I59oSE3OzLn9rPr1QBYh6TjTccvWjF4MdxD8SeYHuZ5mMKfh4=
X-Gm-Gg: AZFdTZfbaSQ80/K/D3BZZxzVJNiae3nkiT4lP4yUbFpAXJD9fVRkTFZs3kvWlLmPcoq
	opYyAswIsUUtjdRhRw38BopXdc7ta9JIH7rBQbDbh5FyK5VF+QlY6HtfnTlgRPAqEAH0Hs5AFIF
	NZOn14yuex0CxjeMXR5WRLM6fWr9YUZJA4DEuyq+liRcHjp34sLkXa4WQ337ZfpcUp3WKgbqHR3
	CK8vsZNMDFAYAyMbpfw3PKb52qhMkUZe0LBFPoRAYQKeTZXEjRCRo///cJ+Ot0pQJhbS/B5R3K3
	hz+V633nNsQr5aiSO0s538MfZxNTJvuyAJc2h0rYUik51NY1rl22kPlMzavPSabjjEJgMHZdaqC
	k3A+i30g8GuH4A8T9H1vRHbH9pQ2iaOp270TPBAsAGsT0TmGbj6Z6Vx1AQZ6iCcfobljFIuBvbv
	NcAkFvzDgq4DsxEwIQ1WFE46iNPq117nbmLQwOTGfynB9cIr6h2nXpgZSo
X-Received: by 2002:a05:6870:c2b5:b0:507:c7:6ef0 with SMTP id
 586e51a60fabf-51a72c80cbdmr19314505fac.5.1798565166769; Tue, 29 Dec 2026
 09:26:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229170456.303187-1-jmoroni@google.com> <sashiko-outbox-291907@kernel.org>
In-Reply-To: <sashiko-outbox-291907@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 12:25:55 -0500
X-Gm-Features: Aa3M54p93g_d729Hc-wuclykpoikwQO9FUBDX4XUTLtslXhGKRrk4Lq20mLnBNM
Message-ID: <CAHYDg1Seg5S3s+8-GcdSP-a0h9beBMiyZH1zrNgW4Fo2CnM_HA@mail.gmail.com>
Subject: Re: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Can this race with active LAN DMA on dev->dma_parms->segment_boundary_mask?

Yes, the store is unmarked and the netdev can already be doing DMA at
this point. I don't think it can cause a problem though:

- It only changes once per PCI device, before the first ib_register_device()
  call. Later vports and rebinds store the same value.
- A single read sees either the old or the new mask, and both are
  valid. ice/idpf/i40e only do single buffer mappings, which read it
  at most once (and only when bouncing through swiotlb).
- The only code that reads the mask more than once per mapping is the SG
  path in iommu-dma. On these devices, only irdma maps SG lists, and it can't
  do that before the device is registered.

This is also the same thing irdma already does with dma_set_max_seg_size()
on the line above, and what bnxt_re, cxgb4, ocrdma, qedr and hns do on their
netdev's PCI device.

I kept it in irdma so that it only applies when RDMA is in use, but I
can move it to ice/idpf/i40e probe instead if that is preferred.

Thanks,
Jake
