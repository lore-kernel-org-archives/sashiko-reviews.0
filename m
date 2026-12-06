Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572607;
	b=XqJYBw1GoRX7V1OIAbOSW602tet+kZOxkOteoPHGncjcDc5MQ3VtIGPXUS091DNvNOP7
	 EIO2L8u5eQMIJrmhs9nNFyoFmIERJARifM6e9cM3w1jLW+W5btyIAM6/97MW7tgZCbt8F
	 KRqj0/Nak5Mp0M1VquWQFpau9OeLff2zthTJIwh8Jl3AXCe7h2ttivyw8zpjNxm4+qeLH
	 Yra8kRW6GBqo1agur84KC0t4mdq2hM9hHdlRuy9eLC2X0vlTzyf0/hCoxul7DYU76bTEQ
	 0YVJMTD2ZLdJL7Ny+7guwcwav63R9fSS/bqbHAaXchjn8xyUa+80fCUu5xfDyH4HsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572607;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=nOETyDEGdVOAx9wtGjz+8YF2MfPZJPRkg+aXmSv9QHE=;
	b=N9nhPFIfnvPj23y+CGE5mqmyFL+fwFDuLeVzppL6hx2vV7sMokyESucPKWrvArM4mjLc
	 2pVfXZQB1tCt6gYIIxq6yCwPhCtlAfZB0v9IACqezM1i5nOqEWHXH7k1uGMEHBa3TDCP5
	 L5V+bodavD3tRhgp8YvsTj0uKmksoq/n8ujrBC9zsjO1X4y+bEeiXukEQv7PsDOnrGjgo
	 fzn8CB/jnOJp4P+UBwxIrIEV9zQz5olrDsamGetzuUlWrRZzC4+sM3Er2RHEmjutFQGTX
	 TQ5rTLz+UD4FpVMdbD1cV7Gn1Ul1+g4u61xU3Nvhpn/keBwmOA2ONbAlHUeTpZbkm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuta.io;
	spf=pass smtp.mailfrom=tuta.io;
	dkim=pass header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=yhCdo6pd;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98F0606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 15:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuta.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuta.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=yhCdo6pd
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id 2D8301B3DD63E
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 16:56:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796572605;
	s=s1; d=tuta.io;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=nOETyDEGdVOAx9wtGjz+8YF2MfPZJPRkg+aXmSv9QHE=;
	b=yhCdo6pd544pNqiBqN1J3DjpCrg4oA8hADm5DxWXPXccv/l5H1gMI9t/HXg/Y7dO
	ARngWVavaX8nL1GvYpx/4iYR21/mQyWxNasUEWiKDsuZYx8sk1hU2uxgG83snvr2fZZ
	GPSssvv29AInyZkZL1rZ2KNU46xQBjelVOhpMr4brSlqOuKTzsI4XOt1NFWFQTOmqv8
	KnJoSZRRwzLAvKWPy95r8bz8IULv51j1JzZnv5S26n9Zz1n56NN0YKsEulMxAB5o8cR
	YC4f0n5qp9gdd8iFjz6MqPtM56nTvy+o9oVw5JphQqWPEch7WTmxFOuj7fbimIZqtk8
	UzML+wgNjw==
Date: Sun, 6 Dec 2026 16:56:45 +0100 (CET)
From: jakub_ludera@tuta.io
To: Sashiko Reviews <sashiko-reviews@lists.linux.dev>
Cc: Dri Devel <dri-devel@lists.freedesktop.org>
Message-ID: <P8B3Xx6--F-9@tuta.io>
In-Reply-To: <P8B2xWZ--F-9@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io> <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io> <sashiko-outbox-252496@kernel.org> <P8B2dwL--7-9@tuta.io> <P8B2xWZ--F-9@tuta.io>
Subject: Re: [PATCH v2 1/3] drm/nouveau/therm: guard fanboost against PMU
 control and split gv100_therm
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: 018c141f50a8b3397113e834a0906b94deaa2c94198f99b0cab13b25f735f5f2cfd390f3e14aa858f30071a891fe6b0d33c13e573f746ad8a177df8974fe63400d:01a2e5ce129657b251f8e4c48ea3ec6443195d22117617d53e385b3c416c452a1e53442ff7f54ebe4c777ccfbd433367af:tutamail

I notice there is some more hits from the Sashiko bot, i will no longer be dedicating today's time to these patches as a new RCE reportedly surfaced for Valve's Source 1 that i would like to investigate.

