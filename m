Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113948;
	b=D3hrPqUE8hdCio93BvQETALASHAs4bUdmfD1aNN/oZB9p4HgVn5c5gCDXFfO0wz8EySB
	 kXtudJ+HMzBYVS4tq0jbq9drGv6WJzg5o2z2/l6KtWPpBXpTKQHIM+Dq+pFyPYpeJJJwL
	 arG3qSjN5333YsfVZwDJcsOj8Z7shk/FmH3aEBcm6igIkDLah+IRnMZY9CbE0ws9WvePi
	 1PtIMzSNflbzIa9I8xIGT4eRkhlhQpww8BrmsTaK9uoM4P3Gv3KJbxSTC8wri3vtpMPDl
	 ybuiyffAuQ1sDHVDDJc4koGGRbmU5+DsK05YukZjTnW6wFoX6gFzNuBFSAaPkJ3r/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113948;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
	b=XEO2oOo/ji7INN0zVE2yWT+cTzJILILQ3G7K60qzGiGYoA+W1vc7LmBSDfnILJiQOF+A
	 gQ8TF7JrGdizUD81W+mod17b+i7qQpv3RsrB9AjmXtlkUJ2eg32aJx2KsLWw/PY3K7SGV
	 bBmEk2N9SuNlln53XzNOj8dKi0k0jxgqb5oLDDDqXziMHWS9IfvZaRsC/yKKL9qOlJ8tE
	 rrNZmyyiIsqjxHTatxkaFmmdffoi/iBGm8u3Z6EpPqZ2aprswNjOtDA9vvTPlOUacvOwL
	 grKdRca9E71Jgee0za414GgbGKy7y5IGlDN7HxdEt10WMRzlfztD4ZrhSTclPE3snXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=RjavHn0Q;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WMMR94cT;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30406606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 12:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30406606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=RjavHn0Q;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WMMR94cT
DKIM2-Signature: i=1; m=1; t=1798113947; d=exposition.systems; mf=PGIxYXVr
	bGkzZ3ZyZTVvNmljczJtaW1mamd6cXJ3cHhtcGZhc3prb2xjc3ZrczMzY2g2NXFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51
	eC5kZXY+; s=cf-bounce:rsa-sha256:agId7y/S5rspAKnKmbJnfkcosxL2Y4y9OhTRP2wI
	DfpBhaZn21IMShg2uf6HbV+H+BmjRdqXVNMAZciHy62L18vZl85oZeYHtAJKm81RvGRsR+8N
	xlRPyY5ilibyBbQZMt9yPW2D9ai9kTLAvp/O7IePPcung57JwS1Q/KaRpwYKrny6TQX3ZXlD
	IW2oReFSNunxegKwePJ1+FWeOL9cglVRs+plxQLmJIsNbTAVr8iWcLUTWT5BMB/PZitOv+4s
	rpN32l9T0rIPH6P+HvHsdirqp5WQAe3tTUQ26ZIHfMh1ugTVE9qTu+7JPCm1OPRjth8WzfsA
	p+UHe/mJoi5mVQ==;
Message-Instance: m=1; h=sha256:f916X79xJnSBnm7ayU8R2J0Zw3dOQ92pOcqtzFSl
	if4=:YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113947; x=1798718747; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=RjavHn0Qr0axK3lztSmxTf0ZzHa
	9bOgOMJf4qw7JGLOY6XHgrItuvaGs4CZ1QpGNu4zeg8ab4nyqbEH1SD+rqrOBbDqpnan1Omum1O
	4qT+G/mK9cmVmcWTf4x5LWsM2PRex3zewxzIka0JZzR1+CzvBesjYT002xH7gg5KkxMP2AZC5yO
	9rm4gxqorRCgmGvbCTS/JHPg21PLYzIIjBC0VW3w0FZ6Xp/RwlVor43rIiJ+iAu+RuMUssthIaD
	m1KWpQvbs5E2bwK+CYbwnZAJPhQ6NerenquWf79k6Gi13fdT562IAvWM1ighUkUzNl/NgPokcOh
	NkU7lfSVTiLRgcA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113947; x=1798718747; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=WMMR94cTK61WpNVkFb4v9udBYkC
	RrdjRfhG47QPZH/l+GflNP1oydEX0rE5ZL7yX/H7DN5933AhOiln+w1FOAVL28vYkZYryOy4Ke1
	FaXDK+99dtEp4LKCixjASG8roh5uw6PkhCf3+XlsplFfSfDpZAYGFYmDzQTMvUifjfqEh52x8S4
	eW1dp6L5NDd5JodKTHRwqfxzUp0D/ByOGp6FubLlWQb1dDaEdyZe7eH8h1wqTQ5sV1X6SS1v+FY
	YxWeC70ZBrj74+/fM+lCCm+4XgZQXSuelmt9eu2JFFUriiEGb3Pzxhz1TruydunsCinP26UrvLk
	q7j6Z0YlxoxWkEg==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <i1tPqTeKr7O7uykl46EZ9IkfI7truRDd2msk@exposition.systems>
Date: Thu, 24 Dec 2026 12:05:43 +0000
Subject: Re: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends
 the log
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <sashiko-outbox-287170@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
 <sashiko-outbox-287170@kernel.org>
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

On Thu, 24 Dec 2026 at 09:59:46 +0000, sashiko-bot@kernel.org wrote:
> Can this replay a stale preceding PPL when the newest entry at the end of
> the log is a full-stripe PPL?
[...]
> Changing the while condition to <=3D
> would let the loop read a full-stripe PPL in the final slot before exitin=
g.

Yes, this is right, and it is worse than before the patch. I reproduced
it on md-7.5: with a full stripe PPL in the last 4 KiB, v1 replays the
older PPL, mismatch_cnt is 8 and the array is marked clean. Without the
patch the array resyncs.

Please don't apply this version. v2 will also check the last header.

This reply was drafted with help from an LLM.

Thanks,
Scott

