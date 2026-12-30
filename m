Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595261;
	b=Xm9NV2smk3nm3hQS3N0PrxS9EutCOFqxGUe1np4//T9MyRaQ7taYrBm26jgd74e7T+FX
	 RIKukUgShmS0pqr9A25ZGvyZwlHujeMLbqR7F9CALyg0UZ3/Zu0zBKHvTdzKOuZh6ZzoF
	 vOnsK0e/WZgoQBsON4VHpoclA6oDceN5KP0GNyKBjVT3VtSx+qzp/2fGXkmC/UeVKMh3r
	 IUR6LFXSCr+4YJJVUPVrBuwlJc/j0WJxgOzDi4levX12imv3hwAnf4sS9AdYHmMQFdCtK
	 dRcAM6SIWdHuXRspa8PYueW7Oly2FTWAYh2TKjyfSO2mqlobohx2D03EBerVef/ihQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595261;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Uc7mY4NNiL3BYPlMIabgOlfdQARwJX+DpWowehS0Dno=;
	b=FHwcq5eQPSAJCOcaONCLCAPXzdGwgczIHo5LpB8ml6OzN/DggLYSE04UeKvAinr5cpyH
	 qqzpS+QThQkBW3cakhZspocF6AefQzAai3O/nNY1+tCeVQILnd2QsTzcwV2MV1xsU3Em+
	 rdaluNeSAAZx22I0xbkAJr4b/fp9T+BNdRQwK/ZyvORwCdcedSx4dTToK4vJ87sRKvR5I
	 cBYhnBcvjf3WbdA3sePGbRcA59HHzff5tiFS/lbDwtu6h7p8xsRp/j75CD8QVFJzCFqm/
	 70lwNO+jrj4NePoGUUyT4sgymhz4ik0Jf5+kJLui8cGprtp/AA4/ESerdgKzVY8HRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=FuVWPfE+;
	arc=none smtp.remote-ip=136.175.108.19
Received: from mail-108-mta19.mxroute.com (mail-108-mta19.mxroute.com [136.175.108.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D0F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=FuVWPfE+
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta19.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c4a18ae7000b42b.001
 for <sashiko-reviews@lists.linux.dev>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 01:47:30 +0000
X-Zone-Loop: f525c57d046e69b6eef7fed1d5bacd67564472debca3
Received: by filter007.mxroute.com (Postfix) id 4jzXy524V5zWZYy;
	Wed, 30 Dec 2026 01:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Uc7mY4NNiL3BYPlMIabgOlfdQARwJX+DpWowehS0Dno=; b=FuVWPf
	E+5E3nKVQxHE/gb53vvH5fHBWnsbnbo3UoyehWQZI2i4AcczwY+6IPpAzMVCEqpHS7AiVKJxOJUAw
	EisQ1Q7CJUlYQREyWYIAzDHYmX0zgeNtGwtCL4FGmrplgEbI2R2ekgTl0B00mCeALaE4jUK0nj1UE
	Kn8KbIQem8VEQlO0UcP0ZEK3F6b3zLsjqovBP3Ds1NoVIG9cpOSXh9eJ13s79RkuqhnqIxIKuaFq8
	Tb96Kj6tjqbTIRb/IMLPksJk/wF8bkz/U6lV7OrOJTJI9mHBysWPbmok/Q4OyXTStLjyXjLN/OE/t
	ve2XFThBLI2d9oYCzp7AzGCmmBFQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xiimh-00000002MGA-3KZA;
	Wed, 30 Dec 2026 02:47:24 +0100
From: Dra <oss@bydra.dev>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: tests: Add tests for critical clks that fail to enable
Date: Wed, 30 Dec 2026 12:47:16 +1100
Message-ID: <20261230014716.81827-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-292181@kernel.org>
References: <sashiko-outbox-292181@kernel.org>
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
X-Authenticated-Id: oss@bydra.dev

> Can clk_prepare_enable(user) remain unbalanced if the assertion in
> clk_critical_enable_fails_register() aborts the test?

Yes. I reproduced this by injecting -ENXIO instead of the expected
-EIO. The parent remained prepared and enabled, and unregistering
it produced an additional warning.

> Tracking clk_disable_unprepare(user) with kunit_add_action_or_reset() and
> releasing it early via kunit_release_action() where clk_disable_unprepare()
> currently runs avoids leaving the clock prepared on abort.

I've prepared that change and verified that the injected assertion
failure now releases the consumer reference without the additional
teardown warning. The existing regression tests still pass with the
fix from patch 1.

I'll include this in v2.

Thanks,
Dra
