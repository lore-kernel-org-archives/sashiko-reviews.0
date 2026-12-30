Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642605;
	b=5Kbu0hx7Mk/zFRWJ7yS8BXnDP6Dl+J9aAV/ekDXWLfU4bN5fx43IfHrG/++rloqHqt15
	 kWwNRJE6xGfX8V7LhbzroCstZDgVmFKESLhW9JphKDYnJhcDc7S6NL5p6stDDzyBLHOpV
	 3vdySJJ26I49DXpMwDWt2rN2S1e+xWpPnuzL1+Be+6979VcMOZFHwXrCUlu6LP5VLThh4
	 QmxLHKQG0WVtkEFztfZmX1zdPMJTjBj4zfJ4tRPuiQNSl59aIyn+Slo6zE0YE8kc9O81a
	 JzX+PHIKFmv5Nd17MFSgRIGDtaFFarG2yEZev0C3wWdBKx4E9u3VmBWxMVKjAalg3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642605;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9H/NOb+gm1vHg5X+ZKl2+MI6SuqwPQN9L25v324pdhc=;
	b=XbmrOI5ZHcMTt0u2EVowEhkqfXkzWgOf2wAgX64FN+KBaUg5kBiC4uvizjmtBhZ1CzFg
	 PdnkxRpjtAEu164BiGEYnlwOFLHB4bC7CV0Fzig+bWtfAjOi69rYc5QB2AzesZmoCvIm7
	 H51UFO5WOTZ/HF+WGyO7uSOTp1P4Q3uGdmSKJdB9S6XxkEx+4GPtYCLRka2RDz033yciB
	 AJbvQlvhNd1YAA1ZRHrHxk6TlKqNcEw1f6+4uMq23SOgGaNpO6rD+Zb6JTnBqVwo6uPxc
	 VneT5cdRRzuvUXVqBuqRKMOr3jiROd1Y8Bm2LXB+T33X6Fm0/fLdXUi1k/nJH4dFIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XYyKtMGw;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1998B606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1998B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XYyKtMGw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A69F91A1CB9;
	Wed, 30 Dec 2026 14:56:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 78B48604C9;
	Wed, 30 Dec 2026 14:56:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBCB111550051;
	Wed, 30 Dec 2026 15:56:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798642599; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=9H/NOb+gm1vHg5X+ZKl2+MI6SuqwPQN9L25v324pdhc=;
	b=XYyKtMGwK9RyP7aEl3rnFrFpYC8D4bLVxnh+poKpA7LzMOvBV6T+tHt0/OkU4CdSbHyNCo
	QMBO63z6G1Kz8EW8nxejw8WNAl9INEK5Lf2v3hAeyHdfr8RkGkmOvZSqW5aJX0uAtnF97v
	tm1poPOrbWP8PhF/5jfSbQT5KafPVAvbVvlLUQdvo+IBO11+Ngu9x0z5onLOAk9wKj41vg
	TyMWMdX9b7O+zU86JNbyksiQtmq4sNo+xqld9BMXI0hJFeTICKhlyPb7CBpo21+ydmmC0M
	K8O3Rq13ntmZVirnZVJUO12XtZA/eKlFlkBhi1F+kJSu3etM9OaO5EnWuYe2PQ==
Message-ID: <290555a5-a0e4-45e5-aa61-597f2eb75baa@bootlin.com>
Date: Wed, 30 Dec 2026 15:56:35 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: Skip pre_blend_color_transform when pipeline is
 all bypassed
To: sashiko-reviews@lists.linux.dev, oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
References: <20260909021028.105837-1-oushixiong1025@163.com>
 <20260909021913.30B371F00A3A@smtp.kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20260909021913.30B371F00A3A@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 09/09/2026 à 04:19, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> 
> Pre-existing issues:
> - [High] VKMS composer accesses global colorop->state directly without shadowing it during atomic commit, leading to a data race and potential Use-After-Free.

Pre-existing issue, the patch don't introduce more problem.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
