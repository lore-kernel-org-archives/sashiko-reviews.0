Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898068;
	b=eVYvA6Lgc87/w0u0VmnXsJIcu1n2hI2tF32+hJP9V2bCQLFQU5hGZpTsAoaZyonCM9tI
	 ONixizRBRG21TgXwoisv6SW+35wxsv/phQSu/L2CaH0ODDGsyipahN215rASEbG17k9dH
	 +cUHntkxQigAHWXguT4tbE6qtflNx0Wd9FhsfqhqHYPoUDisENX9yJSJq6U+evWWOn0o+
	 HEh/xg4FzQtepBpyLluf6a7fLUDrU6g7JdewIW+8mKBieX4sYkHoionM/uSloJiApayTp
	 fW3o3wYIBwroh2EUx0DLeJgdc3DwKuBJi93hbZgGnvOGVAOOODySE7iH+C00bEeemCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
	b=lRRxL8EhnF+iqTc5+uCRKr0Irh7Dqg8QhUrPsLeeEoUWflfDdgiJl0xRCd5Lms+snhZx
	 Hu0Lcyi5OYqemGiYc//9byhY2jVd3Jx3OrR9PLckK/zNqmKAPkdOPUbyVxZZDL19eYLaf
	 MBypUN4ASlpsDa6LgqXiQJs1ccMW3wK+In9granU611wNql+GHfbNCyR4TWyXIXtiHA53
	 veiwI92IGqlKgV2UcdMEktMW3TPHAiAyfDECno007oDVUEeAjgSfXTFU72Wp/wYG+J3Xv
	 CcQE3OTk7s9Q027DMcPYvY7ehDR7uoIsR4tITDoRbqglswxvfO/C9tRpTv4fLu+luvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OHuwJwbG;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECFE606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OHuwJwbG
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4dddb4066baso520957f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796898067; x=1797502867; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
        b=OHuwJwbGBXSbaRn2s9YDf86eRGMo3HlSO/6+H8oamlvC3amnsxGA3np1XHsfreBlFG
         WqbgtQ6emM1wfq/d2YGM6f6LAlmZcFPYg+HVCcrQJs4P9SnSjtqKkWtalmYhlgqzls+d
         haeIYOumXqrQgcZgU5a1ytV9Tt8K6ttBrrngmW48+H6nOvzq+twEQ1PEKJeDKnxzISme
         G1w9vmLdlk17BWFWEbDZbHjee+qHYMHyINl0JezERnYSo0cfsD57P2lMuaUiGE3yAHnO
         hZX15XL2rYiUqxZJYqvc2mB2i1FOOO3ICYUYcy3IgwoAVHWvbUp9nvumdMO49dZHCv/j
         7aLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898067; x=1797502867;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
        b=rDCqijfez5UaMrX8+vZUmbMq+RbKn4EDgj+dCCmtYfHTgKGA8rrfQ2kizV2PXoyHgH
         FANyHqXckqBpxE6QB6BekmYNaDDSUtZeJWLHesAcgoNN8ahcDDJRaGH0IVt37WFfA9oc
         6T6OFIL8NERC958QnAypZ2AlNQig4RgSWpaAVDnlmn4JIsX2ev1IqEBdHZ913VOuQdB8
         uKY6yq3FEhL+x6xSqcXuKmRm6H5kn5ydGNkfR6ZccouAzNLOPyps1gyzTxPwY/F/Jzvi
         YjaR3GpS36ln9OgPh8SMECk/9mSAgZwMIp+IpggqnRTn4adHNmqZhQGJ/zwZPyJTn6fP
         JewA==
X-Gm-Message-State: AB4q+uE9j4I+arktiW0a4ErEFUT1qhXC0DUq8aMXwrZk+EEhKe8/LzoJ
	CNtvURbfkznVFDEauR/ZvdZc/W+g1e2EkfljLSbj96gJvCbku2se0IukNgaG4ONL5SnKh1daXx7
	gdoGEbnILXth2b+1GXtjKKrGZqwNM30V/SNIMyE4jr6qLWuFoMjg7EymM0Qhckn2EG6sgujXAf1
	KzpRPibPfqXUOjNR34D7RXbHBz+ca6m8ryiI4EYNgz2OaTOhGgmtzWQofBa5M=
X-Received: from wroi11.prod.google.com ([2002:adf:f30b:0:b0:495:fb6d:33f2])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4558:b0:48a:f4d4:e1f3 with SMTP id ffacd0b85a97d-4e1b93091bcmr2435677f8f.13.1796898066461;
 Thu, 10 Dec 2026 02:21:06 -0800 (PST)
Date: Thu, 10 Dec 2026 10:21:04 +0000
In-Reply-To: <sashiko-outbox-259318@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-4-jpiecuch@google.com>
 <sashiko-outbox-259318@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210102059.1814923-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 3/5] sched_ext: Reenqueue IMMED tasks left behind
 by core-sched cookie matching
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 17:51, sashiko-bot@kernel.org wrote:
> dispatch_one() then sees local_dsq.nr == 1 and __scx_settle_pick() skips
> it with core scheduling off, leaving the IMMED task waiting for prev's
> slice (or until the watchdog aborts the BPF scheduler on SCX_SLICE_INF).
>
> Checking rq->scx.nr_immed && (verdict == SCX_DSP_PREV ||
> rq->scx.local_dsq.nr > 1) in dispatch_one() would cover this without
> adding a spurious irq_work self-IPI in __scx_settle_pick().

This is already fixed on sched_ext/for-7.4-fixes by commit 5173b2965834
("sched_ext: Fix a lone IMMED task waiting behind a kept prev"), which
adds verdict == SCX_DSP_PREV to that dispatch_one() check. As noted in the
cover letter, this series is based on sched_ext/for-7.5, which doesn't
have for-7.4-fixes merged yet. Once for-7.4-fixes is merged, this case is
covered without any change to patch 3.
