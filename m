Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113985;
	b=G5U6X3qhyoEHAUlKncnz5/kK9/uMnGFNj0Z3BMcJBKAsET+3gRZa6XVB8Y9k0ZwSNmFI
	 1ROoADAaCVMmfHUPUmHx3kNTtCHyKi9naI/1Tmj+dThZfSkMUMeuW/jGtIl4bxD2QL+3H
	 wqsC5gkQoJ0YdZ2GmifG7bbtykXDsWs+sKCZxsIaqr5vpTIWfmLqY38KPZk6YsArKnPsV
	 HX1edysjNE33zsWnC3n+uy/8Unqlxvdw60geF46xrAo05jc4YZ8ybHZutD+M7lrD2GfBh
	 gQ3qF255Hsg1J1N2OmleiZAS2RfoHbmIK+SlgxkybqJ1ZABVLTj1MuZn/zkbJcTDK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113985;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=;
	b=CsDXXWbYflV+zZK+u5kPhWHhiUUATXHs0nID6cL9IKZ26uLWr5wWcMACsVwrZD7Dtrv2
	 BX4i+NbtaStBAYb+fyr1CL7oMw2wsuhxrsTRiHJqwJrUcZoSsmM1EqON7Pb+HG7hjifxh
	 3ZYy9ddnMFO5bLD9uyeSKgYmu/SP+k6nKMPrzMV473kyf91j4WMnu8c8pHoc9yYWGRKHT
	 zrI1N0dCLG2GUnoJ7FbJySrkdudD41an2ct+Xxs8KjarOgvhZwlbMG4Qb8lh+4vjGsfnu
	 iaV4WIllVosjIVztBkC0IiQfTr2vCyNqgWtcrwO1iFTZO+rrTWK5zAdjgGbSKJfdSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YV4hsTze;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HA95p5bT;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9490606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9490606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YV4hsTze;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HA95p5bT
DKIM2-Signature: i=1; m=1; t=1798113984; d=exposition.systems; mf=PGIxYXVr
	bHplNDMyd3J4ajM0M3N2Mm5zNnVuenJ2NzdlemRxMmZlYW9icTc0eWt2dnVteXFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51
	eC5kZXY+; s=cf-bounce:rsa-sha256:aorbuMS8J3mq4QvtKrJHwGplvvSTsLHwW4HWtCV6
	wUTUzYmGX+JpF3rCiHWWWxcWb9CPTjX+pxb3KFXHUlQgUyoohsB69fKdZVJI5KiJZslCTzBb
	kFHnArVbADKTsL5cabNUPCYadxGNK6hwvpDfWYYHrgPBr4n8le/ILq5LLmQ9C5sbFHejDIgx
	bmucIswVYi+ejwUdP3SlZ2jzUTQG225ipibNXiklAsHpUli9PqAEyUrucQ9rMirYq4x9eN3h
	2TaZBQeJo5Fp8qmVRDmhmYyAv4YTBRUvDbaqzjSzRCPR1zQxDwyWSHg9fH2ELMziBZb9TBx5
	aZz5GBOD9nX9Bw==;
Message-Instance: m=1; h=sha256:uFPrH3hmnm6wr3nqDC5TBhjtNQ2SLKmLIZA8A65K
	g80=:JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113984; x=1798718784; bh=
	JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=; b=YV4hsTzeZDlkjuJjOGekvi9KnlI
	hFnmZ5yAxk56GjMtoacJu0Kwj8HKDAAU4ykFJmOGOUdfu5NvWbuGaq0bq40a2KBD/w4acUvZxbQ
	NxOCpuPUI+DomJuF5x+ti1nh8IPldhLmtWCqQlg2rMNliJyIlxMIwtKMni2emlhOs8OyYzDo/zd
	aKkpZvfAqYUcMEw7xno8dVX390wsrWelQRzYuItWJx420wqijsBEgzYqB0dHNo75y9d/JwaaDX6
	6P3csEO+WvS4zarYPF1Qzy8Dfr9WCPOeZ+kRxUpOCyINVhhUQjyvTnMpGq3KlG89FXKp7lxjeiA
	VTOMUxLCiDdgLOA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113984; x=1798718784; bh=
	JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=; b=HA95p5bTYwTGc6Pk0U5yZ/TPYk2
	9VxBODFsT9OXwCAQTsGBR/kAA6Q6aX2gMu9B9wq6TJzriiPK8GKlsp7wbALh9d0WWquCn5pFmsK
	pPSvVO+iVRzdI7rBdqIqBm8POeC4HkOplch4v9kFmy5qBig1jUv/hQH/tZGCYr8cDzFJbTi9mbC
	3LquVSwqGpG77i+Fnl7fDDoznJgwOWMRkCVoqXkJDICf07yeKqUxenRz3LMgCZv+GNfOKCnCG5K
	MJmcKdVJzVN4APUZ2ZUv4o7QtMox2CbkUG8JCf4LHgSOA4L81e2g12dXlV3bQrlw0s13jsESb/+
	HS5nM9wc/apfVPQ==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <0HoznlJwUOOYXyI6MmrvIoDjRyLMZXRflHdw@exposition.systems>
Date: Thu, 24 Dec 2026 12:06:19 +0000
Subject: Re: [PATCH 3/3] md/raid5-ppl: check entries_count when loading a
 PPL header
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <sashiko-outbox-287169@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
 <sashiko-outbox-287169@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 09:58:50 +0000, sashiko-bot@kernel.org wrote:
> Moving the entries_count check right after the checksum check, before sto=
ring
> ppl_conf->signature, would match the bad-checksum path.

Yes. I reproduced it on md-7.5 with an external metadata array set up
through sysfs: the rejected header's signature is kept and the array does
not start.

v2 will do the check before the signature is used.

This reply was drafted with help from an LLM.

Thanks,
Scott

