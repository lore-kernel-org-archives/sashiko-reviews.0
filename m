Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898096;
	b=NzLPunUzlS8v8GxYPO1nlxHQQcxdfUNVjiISAHOF9AW/rNxohPD6YKtCwjSprg9+CxX4
	 ixw4MsmBeLsrUWave1XrH/OANMJM5Hsg2TBpA/UKN6v02bxEy+wzUP8K64AZEAQEh0Yvp
	 jAIT/zeOts5wPDnSPlLGytCcdGsy7qjc9vOuMF4FzATBLkADmZWC279MhU+uPXhfbGBxw
	 zmX5f+5d0PucfVNpVWgOVUK0pByXU2ZEouCIQSea55ayrb1oQtqHebBSHAO7QXZ3G/ZTD
	 VfZ8CKUfbV/Uj001bY7QRLF4dR+HWDiKCnnrVQqQswDUA14Akm1xy8iXe2pN1eZqWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
	b=LP2HF46r3ykT1Hrv1xksrwTLnzeEehWgYa7BsfskNSGI26l/aTkDLCA7aXsBq6nnLZXp
	 4bQuphoWTogmYQb9tagXeLXW/Af+DV9imSY2UADizkKFu3yNOg6asg0s3KBntEvReNgcP
	 VmpbTHr0Njr0D9pDUGZ2ZB1uDGaIyKclh4U4GcTI2kZqTXy1hnB75ZKw/2PDNLXyyg4Q3
	 +hKuV3Dxh/jfS2DwMwMsGltBuRQjX4USXRQrTcp9Md9nqn5IzcyM1fMFnjV93kZJc9GAF
	 6fsron7UVUxNvM/e8ywotXFHJBqOsXkHdHBp3Bdx/V0DYAKlfwyxEwDOrgzfv0WO3ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FhOCvF23;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD2A606A334
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD2A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FhOCvF23
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898093; v=1; x=1797502893;
 b=FhOCvF23k7CWxzNc4Ssvt+Y5Klc1TGiC8M7MfJbWR1yyNv6MIqN7LKy0v1BU4ujF3KZ+d5u6
 D1JKNGABxcHzI0aMJM+5+Px5asWKTwp1aKGGVHGhGxu4kB5jKRyIxRPCJGhXB67wzmffI8q2rO0
 QZBDPpS9o9nDZC50yQrsw08A=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 491d0981c2c67f04;
	Thu, 10 Dec 2026 10:21:33 +0000
X-Mizu-Trace-ID: 491d0981c2c67f04
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9144e87.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:21:30 -0800 (PST)
X-Gm-Message-State: AB4q+uG8xXLlO5oEiCQb5g2xORT71oInC+K6vdAMXewwz8Y5TQ679RtS
	agi7TSK+f5sSJGV0kNtO1wBzuiPNa4rmpFuFaKf1PwS2zpziahLrNtyLhKHz8JQU+SdeYlEUiVz
	E0IsQgp0ccouyyu44RVvacq2XSKU6ub1ZOHWDTpxG
X-Received: by 2002:ac2:4e07:0:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c4f393a438mr62428e87.31.1796898089333; Thu, 10 Dec 2026
 02:21:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-11-fuad.tabba@linux.dev> <sashiko-outbox-260572@kernel.org>
In-Reply-To: <sashiko-outbox-260572@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:20:53 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
X-Gm-Features: Aa3M54og23g1_dqrAs1bqbg78-dk3w6sUvbVG_eMS2sfyriwMTzIKsWSLZ2iDU4
Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
Subject: Re: [PATCH v3 10/18] KVM: arm64: selftests: Add pkvm_smccc hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:48, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Should this inline asm clobber x1-x3 (or x1-x7, like __smccc_call())?

Right, a serviced SMC would clobber x1-x3.

Cheers,
/fuad
