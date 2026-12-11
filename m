Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797033049;
	b=MJbNnR0T7kVWNoCiqYhVhNVFHuSNGkyO2FJLB188Cp9r/fr1EUzlTgG0W8Oytw8g2tHC
	 edjkBrNmzcfBnlrjyyXr515qbJuBvno+Utt3UMKRZvX+g6uuY9oeuCu2L06TxtFw0DzYu
	 RyRNOwhA09RkoUMr0aL5THPW4ejGUwb6KU9MLpe9kAQvhG9x86FXFui3fSHHJA88wxGC/
	 RINhZO23Lc4QVsIjGMSEY/sZTLl+NxqoxTk2QrS7nbHYPd2/4uGF5yUBGOsPvjwh6KwJ4
	 6re+g9YJSRsJRFvunBYVJVtfHJUBV2Kzbu07NU/Klb0kO/K3UPu/+JiIYttVdeclvnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
	b=T+YPLieP0Mqinxn9vEtdNiHZAarH+J46tRQdmK1dyqmWdMAhDrorXnswjJElKr2iZALU
	 2Sxn5z1ulgKrpxxmlF3TvTIViHbwDxTA7BamDW8Z/5DOx4wJt4sSMysfMrhy5+t73nAXx
	 mYEH3aeT0K6Gyz3T3MPkRy8W1YicpUjAmK4YYcqFDkapOXPGuLs4TcW6IUlWFOMneBCib
	 U+2suZ7GmAXOaUYhFZF9fcv4naiSpkEhkKt/hY6nloaBqgZGOZW4OE7qZUYaOGy1GLLSs
	 XBU7dSl+hr4wbYVcvt/gfBWVfv6Tf04n/loYAakMJ5tHBiPfQE1cS0cgSAXcXgyFF8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWDmrqn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A6E606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 23:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWDmrqn6
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4cde045b023so1038972fac.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797033048; cv=none;
        d=google.com; s=arc-20260327;
        b=es3z5Vunk1xLRiN8WsSk+BzrbgEcWS9oQeJ405aIvWW3FKc5ZVRl+dnoKfrapTArys
         Gpb7nd+nWYFHi4h4slUyEWIEGx2Zvdu+Mue6Un3ah8N50hxxVzsoHrJAvnuWWg2/0MFc
         VIuJhgCCBgf4qyPCcGVj1YcDCXn3tBMIROx27eAxt3WUjkQ3Ax6VCsZTOl8sPw8FpTIL
         59BVUuRoMcR20WXzC+yauQSOvnLug8il8vCj91wtJbRtDcGaUzcZ1aTtKirnAByCqWGA
         +/dPk4OkRxLczF19053BqziJJ6KIosapd3u7ANLpAar4sRC8/N7nBxT6cvhIwpzk6TPN
         3AYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        fh=/qU+yrYvr4MDoF1NVWDDCongjaKy85ReHk7GnUSfThw=;
        b=HbQ7/0KMqhcR3E9SO5hnj31U9mz97U235qKQNOufrVJR48HfRVF0vZcj8mqHzsu4Ru
         F9acl7ne6QjgC+FPKwHa0arWHOiLbPbPEI2p2Ds1z+uwiFxuPkadUyA3JwNS1BNSaduG
         wCI4p9/j2MF3IR/axadHEVEcgAmQ6q7KRQ0FBCh1W+EePruzJ+9MONUMMCkdQQFvkJLC
         lLcEtuse+IHmACI4aTVUVsnvR7U1NYN1nR+rdvBY1IVvCjX//+eF8MwT6CqULtquIRl8
         qXFFVAzzBr9ZEo+cJyvkFCxZ73rSnNrnCj4X7IK+ZCJXW4rzRaCucdLHyLZoIgF0MsRH
         3bYQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033048; x=1797637848; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        b=WWDmrqn6bCMKPMqA8ZP1RjF379XrSmfPbJuipKKsaXmz2mFP8N5R7dGFdxcZp/x/uO
         TPczIKCCfnxMM3Zm5yqvRvq8mRb+dpodq+YApgv+zvZ5XWjpkbqkytEeHvRFosZ+rUKL
         SJZmZSMGNoJtHEP0E5J8v6K4MtZ/55cbLh2T10uB+NyiEvWnvEogFLTFKbJWT4dzZ2az
         0dcF3srmWCNncqOnLCMquasxgh/yfjW7GuTPaNGDSNlzm/fJGTM4AlJdCb5i+HjEL8Wr
         z8gpSz9L/VCicQltLxKtq7GHyT6r51AMh9aGJWFIre2BU6kUxGwS17D3jetZHNLAiV/w
         Lc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033048; x=1797637848;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        b=fCd0d1D4/nSdLQKPTEYb9apz3DULP0iWqT8lKX7O/lb61iUOXorHAMC9bBtohQNgBj
         RtMJWrV+kwoWfmUb8wAjMxROLcV3dvBQlLnieBFz4oDKTIuTmhAO2ex3w8maMQe6mATs
         bbrN0zUoihCW/wNwQKWnFcOmL6fiWnAwodjP8XIkSgBEG9KWXwGtHSYSk8h1hO4rFv8l
         9ww9hkBO0T1b8OVNizdI+FWoUgP6J0uo25X5k5Ft7XdCu+5OVvNXzav/t4V2+mFLQu70
         s9CBaqxeaTL4xmXj099AZztCsb/czeb3mdzzoRfvavC05C6Mm3h0w5oceGt2P8/qIroO
         d/ZQ==
X-Gm-Message-State: AB4q+uH3s/KimwsyEn/M1Gz7dFbn4ceAbeqzP5Jy0Nvr8uN++j9s+4uu
	mHSlUNN4oI9DRWMgA+NJMiDH23L4feL3TCI1lGhFoq4yYocJ0M2DbXaj2PPGrlMmD9tn+55T6gD
	mTsqtxIoiD158nkN48dvBXerwM+4/oFgGE8P9mpfBt3ewWiuFrs/wO3vF4YM=
X-Gm-Gg: AZFdTZdXleQrLGP5dkHQzhxQu7Je/ekkjeMVEfoC9SGgw/QHXpvEEVqoh4YRXe9VnjB
	TYzgkyZosv3kgc1zAnLqOkcSKAnYejdk68VfNyXpgLwzGXO8eUuH6v6amCPFjFQan1cI8Qyug1J
	6s4rvCwv5Ta0ZaD9cdjL7r9aq+LDPVVrpB4sqCvOqo0SfugKE+uIhZk7UhqkWr4fiaTLD6XiZ0M
	O1t90aQICn6c4TdDHCBRBrpxKlVfdfq17OTPSaZGFiiXpfUiYcAmOImHOoUkKDg7Cm3gnHvj7KY
	OlS/Hn58vLm0TgIjFPvIqqTyzDj5Ehk909Nb6CmTLI/kjMyu6RS1XRYtVdZ0JN6QzY90PRwIVp1
	BxUa1YiQHYxumNLNdUU2I9OwfdYjkigzyoFvYzG/AFXI0cZAsvAH0yJZKmLkACQZYNDAst9v+4I
	lrnBibzQd50Xd2euGuI6pmMnMrKms=
X-Received: by 2002:a05:6870:8086:b0:491:8695:3323 with SMTP id
 586e51a60fabf-4fac48356efmr3996960fac.24.1797033047272; Fri, 11 Dec 2026
 15:50:47 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-4-jmoroni@google.com>
 <sashiko-outbox-260022@kernel.org>
In-Reply-To: <sashiko-outbox-260022@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:50:35 -0500
X-Gm-Features: Aa3M54pHuZNjmXt_PrHY_2ZjtevCRtgWstWmH3OswFwObRHPb5e-SsL1i9-4_Fo
Message-ID: <CAHYDg1TNre0COY1cGvyo5f0TN4U8ZUSfoCcEz+z=kmgiDd1rRw@mail.gmail.com>
Subject: Re: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: High]
> Can irdma_wait_hw_reset() deadlock for the 30-second timeout during
> idpf_remove() or idpf_shutdown()?

True, this is the same issue as the remove/shutdown finding on the previous
patch, just reached through a revoke. It requires a dmabuf MR dereg to fail
(e.g. device error) at the same time idpf is unloaded.

The WARN_REMOVE event in v2 will fix this as well. It will be sent before
idpf_vc_core_deinit(), so a revoke that fails during the removal no longer
waits, but the reset is still technically not confirmed so the pages are still
released like before.

> [Severity: Medium]
> Can ignoring the false return from irdma_wait_hw_reset() still allow
> DMA-after-free when a reset is not confirmed?

The revoke callback cannot fail and has to return in bounded time, so
if the reset cannot be confirmed, the pages are released as they were
before this patch. That needs a failed deregistration (e.g. device error)
_and_ one of:

- The device never completes its reset. The timeout is intentionally longer
  than idpf waits for a reset and it completes reset_comp so that each
  subsequent destroy doesn't need to wait.
- irdma is manually unloaded while a revoke is waiting. In v2, if idpf has
  already started the reset, the revoke will keep waiting until the timeout (by
  which time the reset has probably completed). If idpf has not started it, then
  it cannot start until removal is done, so waiting would only add a delay and
  ig3rdma_core_remove() still ends the wait.

I will document in v2.

Thanks,
Jake
