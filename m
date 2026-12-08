Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721220;
	b=ivxGG/CX2vi0j8Dma8VKAQ0/n4ne0cOryQefa4T8xXoEU2DQCyRpiZpClL1YVGYT6R5f
	 mjr8IhRYX/0HyToLRJ12ZoD7+SOxnJvs8SzXMGgeK3OCmJiPBxC8WBv1t6xPAJtgWlhGE
	 r+rOfsRybeOZNjZTixy8qq5U9hFiYcNTiIY5J8vuhiq87wVwfZjOJTlc2lMA2rmoSdhRi
	 eC83Y77FqArDgeuaVm/vnIbBbptdAs1kEfavPikjNrUx37ruYi56/HXDiO4MfS1m/fXtG
	 ziSqUaq0trFSt3fAhIRgT4Sl/dhnqwRQU8+wZQmB+mAHG2WDwB11w00X5huEhUEIg1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721220;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IN9NGBXwYkFUcVuuN7ofBLDue9Rf3kvKZTM6CJDAE90=;
	b=lYrdwnRivJznC5fRkdn4UoRQDHaYOQtMBuReGPeRGLcpMyJCy4xv2A3MVICo/VQHEGSC
	 1uCoZScaQOc9AC53LSevXD5EpqIq+k1VGNEL9H/YQCCwzIg7JKBzpWWGYziZ3pRa36w5N
	 nq0rQE0ScIXlEt2WyeUlBR6Dy11hWgUulzSSy4A38OpcBFhRw1TxYLOcagD1FCqry0AdB
	 FdHElFQXLcjLfYre64f7TUzqNhNTNjfejI5V1hrO6FX3MoMlSxARftfV+Ztl51ZvYKl+B
	 0RPLedf6nlEEOGtjcrcD9c+uw9PrR0t6LXgZQQK5GmYVr8J62H62HO+E0WRVac3h9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qei1evr0;
	arc=none smtp.remote-ip=95.215.58.50
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E95606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 09:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qei1evr0
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IN9NGBXwYkFUcVuuN7ofBLDue9Rf3kvKZTM6CJDAE90=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721217; v=1; x=1797326017;
 b=qei1evr0gE1MT9Gr9IY6FI2b+CreglYelmSfweMrmNaBEZT2eEqL1HwHQPwzv6NWfBfgyCO0
 ndPHOvPuBkS65ZpLUsh/D0hxL32D9FqvGGwnyj3NH6xmtFUqFcT5Mq3ZBANL4R2IwWwbPJTiZvk
 ple5tdZcp7twAPn4wxnz8Ixk=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fe71c29027dc3a8d;
	Tue, 08 Dec 2026 09:13:37 +0000
X-Mizu-Trace-ID: fe71c29027dc3a8d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4215e87.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 01:13:36 -0800 (PST)
X-Gm-Message-State: AB4q+uHhy4xlqtt9p5clQZYcjbg2mAq3xo+oYEDcmwGP0MXmY2OQ02Sj
	2e/3T1BGbjJFIioLxt5qgbX1+UCbi5DNEzOCe4rjnrIkKobXQ731jSb+FSYuFQQZG4HnXH4sVaF
	U1eeh8XhvYyWdr6pQSvkwlXXAVmI807+Pc9foY/9L
X-Received: by 2002:a05:6512:684:b0:5c3:a01c:2da6 with SMTP id
 2adb3069b0e04-5c3ab6bb48amr46452e87.22.1796721215659; Tue, 08 Dec 2026
 01:13:35 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-4-fuad.tabba@linux.dev> <sashiko-outbox-256033@kernel.org>
In-Reply-To: <sashiko-outbox-256033@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 8 Dec 2026 09:12:59 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwrYbbq2W69kztPZsy6vwHZkt-KhTcD33OXnNPt2bWasg@mail.gmail.com>
X-Gm-Features: Aa3M54o5gdge-ka8ukM_T67eoHYWJvkXNHZa7ikuAZsHy2pFV-4-L3A__3w_REE
Message-ID: <CA+EHjTwrYbbq2W69kztPZsy6vwHZkt-KhTcD33OXnNPt2bWasg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] KVM: arm64: Update the host's copy of a protected
 vCPU's mode on every exit
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 09:03, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: missing Fixes trailer for commit 872383bd12e1

This patch doesn't fix anything, it's there for the next patch, which
isn't a fix either but a behaviour change: the host kills a guest that
enters AArch32 when it isn't allowed, instead of failing every
KVM_RUN.

/fuad
