Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594353;
	b=uBtWPaJT6Mq7vVKj79gjgmDpedMOHJmApNnQksIm4b8Qzh2YXrCDcJBL8E2Z2lF47wyB
	 CyrZYCLqujejXSoad4jsjrTTvtjuBGmbNRDZJe8gMoopw80vQO2d5MgMWoqYsD3SmQ3Bx
	 OE75kFiDHCFWN+7RlvwcOpSH78Fq/uBdDmhyY6DoHK6bTBD/FwV9qveNhnFSIPotNMQMY
	 jg6cXPfJWD8npVPd8I5jkSneQi0Mqd+CRGBjT4KbCEhSQQl6P8P7Wrpna1iXc5AdfMdaM
	 tLUC7D36Oj7d0S7l4/n9/jEOZbOAK2MqE6dtbjWDYjbngy4+k6bQnCcXDBEqVM4PVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594353;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Cm5oQGFw1mu2FNPsF11S3ZtD6pkN70UdaWg1/ZUuGpc=;
	b=09Wu0HcwRFd0w7Q3ECgZySPAuRsXEV06AEMdBzcM5i84uHtus774C6emFf6oN4ZKUIw/
	 vJ3p01AHjW9ip58knr4bEP4MRdK0IwUOjFdFE71mKClqtxcZwwPo2loNcflvs5yiHKVZv
	 nObOMOgCKW6vU0jlGkqf6IzRyKhNa7Meosx+IR05HZckmL5H2985oztH9R2ucpTDZ1uYH
	 jnBNwaZ1UsGqut2CMG1kqXSDcd4uItVq5y4UX+j0KIRb/qWSAz9+OsT+qbpjn576CkaDa
	 nI6+zvY65ni/ccgHU0sAt/u0xpww1hS4QXEwdfGDIsIfDn/4JbxGs0l+CwZLvjdwtxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=oBJC94QT;
	arc=none smtp.remote-ip=136.175.108.231
Received: from mail-108-mta231.mxroute.com (mail-108-mta231.mxroute.com [136.175.108.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFE6606A335
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFE6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=oBJC94QT
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta231.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c493baaf000b42b.001
 for <sashiko-reviews@lists.linux.dev>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 01:32:25 +0000
X-Zone-Loop: c0418b607efba8ce5c7d0861834a352ed7f618a62577
Received: by filter007.mxroute.com (Postfix) id 4jzXch09MczWZpJ;
	Wed, 30 Dec 2026 01:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Cm5oQGFw1mu2FNPsF11S3ZtD6pkN70UdaWg1/ZUuGpc=; b=oBJC94
	QTj1/MioixMYCDhfzyBy3jvLMa45JtHZUcnf8cOMQL8LEunwMNCnXsr8tv++3a9qzRm66keSTHrfK
	bO/IaPtG/gJbJkxW4ZCLUEVB08amajJJEfd0+P3/1vo3dwnnbvD4lR/hFL66eT7jXWjtie9z7Gte4
	ma0dUhCZCZ39VOCOC43zQCHVQywTVjtZvQUuw3IYk532Vn74BARLvArIJelj3QF46PIPavjF7E6Hk
	Ot+o4fC23Z8bS7bMtl4D9Z29/XdV1iwl8TWDgA8o+XgFCmped2VzED6UUKZYpQXgO4cf9Z/ZYaKAk
	04byIs1YoAq0/MLxL14BEov+yJuA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiiY6-000000020wx-3u18;
	Wed, 30 Dec 2026 02:32:18 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
Date: Wed, 30 Dec 2026 02:32:02 +0100
Message-ID: <20261230013203.40668-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292136@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-3-valentin@devling.xyz> <sashiko-outbox-292136@kernel.org>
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
X-Authenticated-Id: valentin@devling.xyz

On Tue, 29 Dec 2026 22:42:25 +0000, sashiko-bot@kernel.org wrote:
> Should this include:
>
>   Fixes: d7db7775ea2e ("net: veth: do not manipulate GRO when using XDP")

Yes, thanks! I'll add the Fixes tag in v2.

Valentin
