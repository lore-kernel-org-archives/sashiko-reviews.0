Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744704;
	b=flb6RIkeiGcVaNsAiwrEsjHT31BpDW70Q+qZyrH3xQ1x0aNng2BCu6z8wMOvSSwvFBw/
	 Ocvng3TVFZXW5GWRLb6PrbVpoOCBMN/EMQnkwiNKzzPPfZ4ejYBFSYUDNyIoxBDAB5S/0
	 640ZFItRyQM59HXbeq77CIG2PC88tF4grcdp67/7QePUstmMIPpPP7WJYwQ1wikRboEnr
	 Ya6NlhXXT2IuIym5KFiqZOCgV++d5gpRl08t/2E6GK8Qn5+fxeIwP9cY96UVLHf5bb58E
	 k31D4xfA0JSknrtjE0YO1ezRmRzD8HJ7xaGwKegLlXkLWRKvyjb10js6Tl4+NkKIhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744704;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=tQE8Lth+klFQ60B94Kx6nZy+im3Q2kcsZ3t1SQO3kwA=;
	b=XdU+6agkXXLskkN7/qASBREreupewJXEMSg459H4CD+b3fdR/Nizm6kKhtfs+/Drv+nT
	 fmGQeqauHFK5njlfbDWZ9S/XUkUr3JVbkkyEqdfo1bJk9RSAmXDF8IiCrpmCbwUke09Af
	 XvUyQizgo4k7GmQyel6+/zAzlI80I5TvS8jUaZQtqi+jLGu9GetoyeJ206dR4DVPUMG0b
	 VO0Sjse8RkssF0CyBWsZypFfGMw9BBcnDUL/RAH4zT6y/LRl24nw8CKKwWgNu0jWOYFuI
	 P8cTg540vHIdEeaiH7/7jQC0aBuQtnUKIdGjt0MD6q5T5ptojrjtptC4mc1Nl/QBJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=K0LFlbMQ;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D3E606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=K0LFlbMQ
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id B940C5F484;
	Thu, 31 Dec 2026 19:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tQE8Lth+klFQ60B94Kx6nZy+im3Q2kcsZ3t1SQO3kwA=;
	b=K0LFlbMQRN6mYhK3p1qS/oqLMN//fBWg/mWipA+pBbOLmX5VVW86RbEmUT9KaBHqTtUrIY
	eqnGDTxTj2uJNVwTjdrpWk1a506OXDcBdXezOTL7IsC/xUDeABr21QY/mV4VaZ0JS5BmAk
	rsqQ6d+0SxbSvZ+0hD5LOilNN4bzE2Q=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:18:21 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 5/6] drm/nouveau/kms: cache the DP encoder after it has
 been attached
In-Reply-To: <sashiko-outbox-292083@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292083@kernel.org>
Message-ID: <7c8203cafafdcb0b21f4fe8399f89bc9@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:51 +0000, sashiko-bot@kernel.org wrote:

> Can setting nv_connector->dp_encoder before the error returns in
> nv50_sor_create() expose a partially initialized encoder?

Both failures leave a half set-up encoder attached to the connector,
where find_encoder() and the detected encoder reach it whatever
dp_encoder says, and the mstm one is older than this series. Still,
in v3 I'm setting dp_encoder at the end of the DP block, after
those checks.

> Can a lost DP MST link on GSP-RM ever be restarted once dp_encoder is 
> set?

As in your review of patch 4: no, it's left as it was, and v3 says so
in patch 4's commit message.
