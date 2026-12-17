Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531989;
	b=PHwkvzyGPBXD7PHT0rH6V4DXFirc7E9F4F9Qb2sBynI6qN1zWuuABWMqVrEKMXzsJog1
	 Ei4M9GIeqaHnOL3221Ln0j3yi4cI0DZ10fjZwwT8NlpVPgGDEO9gb1XLDyHJyAm/3kG8v
	 pzEQIzJ/yzjEFWCdaChTFzlo6UIvuR8wPrFJWJ2m/w7qlSozOZYNfpdnLJYlkcl41MMO7
	 3XJMdR+vm/DKmcm11oADfPvJY9PJROxCinYTtHZhrSTtsC0U7A9tDbXttJhtXmebnRYfm
	 2nzkm/nxO0zVVNNrmyGpuTOMlWyIxK4kflhvZCWeGGqIl9nPi/ZsnORqQZBOU7ibC1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
	b=sBmPZRbbrrMc5nYnlP/XmIOo63deNr4TtVWpp5LkIPZElswDpwBzJSvp9aNX8c3i9OGB
	 CMB8taXqzjip9bPDnJt7SOgVrSFhH+VA21MEeEVZCkrNZ4GbfyHKskwUhCQNmTb8XSvHV
	 6Ftqf8RWFHMC5FUMxgVv4p2QbYsINAUh+0hjKraJxeZiBE8dovKYg0M+h0PguLW3dvFg5
	 l0mjnNkCUBnomZalyukOcXiJV7eiZ9F+D8ciVXwA0yeP63UpO8pFRZlYwL7O9v2XkEF2E
	 X9Owff3pylBOJj4rBpcNPZBBn0x05ei6JGE1+IVgK+fZqvIsML2GiBXJOP05kmRbAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2yUYxji;
	arc=none smtp.remote-ip=74.125.230.192
Received: from mail-qk2-f0.google.com (mail-qk2-f0.google.com [74.125.230.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDD0606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2yUYxji
Received: by mail-qk2-f0.google.com with SMTP id af79cd13be357-945bb0d6defso39442685a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531988; x=1798136788; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
        b=w2yUYxjiFGqdRRU29xacV9FlmNzI2549BJMw3uNSNUi/4+Le2Rz4cldkje2P1T01ow
         C3JJe/i9CZ1XuC42plNQuPla03uu1/eGGupqUgg9E889agracMuQkoequY4B5BheDX78
         mT2PeP+S9RTBT4+udsv9bemYU4RenTL+723MSUGWXvyWICm1uACSIJpBvnzjevcnMQOh
         dGKA88votersmEiiWHJSDXK543naGM0EJaBcI5H9Gc1zkZfF2kDtvFLPk744IL2V9MQB
         eYBUa9DjX3wFMLkiXqhooVzG5ABuHVi8oRO2CJW4M5Wo5Ni8DaOUSOv48GgoLR3s2Kwj
         WgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531988; x=1798136788;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7/n8sp6XONQmFz0IeEhep1YWK1/HUmLfiBkUCMAkM8=;
        b=jfQ2RMEBnh4Zw34HkTfDVtFSzym+mAaXaiXC/Y/qLaCEuZPlhlFPOLujf24BiZ8i49
         BalcBu0Xom7gKb7ZFhKQ/Bn3maNtQLXnIq0payn471PgW4IPQD+DcjfTjIbb700KwEKa
         DTpgEAR89MMX0EsmOfaSsmDYcz95sLOqFZ3sLTWuWXxg5U162oHJIP5DVoGGoYXRkNe2
         cVhZUBAKLmKVAaE8LE3ffiaUV7GRE77x3KXRUEzAx4QbAIqIElRN2T5jDXWBWh6Yny8t
         FBmBOIXz2gSPSIy3lnhX5sDgbwLzrbrbhZgIB3qeA7cYhftpFutjTlN0DeSEKyr3juNq
         pIrw==
X-Gm-Message-State: AB4q+uEpPngVEAozE2v6RBme9ZgA971PndNZHpoW36UxX2FxSQKEm62P
	VawQMmcIjcZjHwcmyYmUSMDq7cYL02/mL20yTyGOoe21IRlSYjGa3z1VngifJzGCKWM=
X-Gm-Gg: AZFdTZcdN24euP42vh2LEPNPYVsXzsQcav91LHLtiyk4vA8ONt8sl9kIi14QGCRJgiS
	DzBmQwhleHbX+DRhaxceJWDYQSPzwFjP/iNrIA22sUAFhhnGRfzmnxSPFB+XUpENa8Ra6U8LCvY
	10GiW48W003m1Bv4HfN3X6Q3ZL2doMn4ybtwP2reFuqxVLU1lXCUTmJyy81ZBtQ9U+wzPdMKao3
	tX2Df4zV68PZQ8AGDd1xAYrOZEc8NR5dBrK9eWxOZRux1J9/PXjSoxrHI/kn4/NIdua9llE8dvA
	X2gPqouSMeLV9m8K/njtxgcLmli84qo4AUKybDqL8byBabJFZTYYPtJ5Wvn3No4MCzCufkbgHC4
	kFBIDnrtbi4/vtHwXnMuYSX9wiXbeOCieY0Bz62b10SMdF1ofqz5VTRQc4z0oFLfNjk6nPDxWIG
	ORpFHBDG8K6Hw/NVQ0l/W+lVW2MtQahyk3txzj297Rxlv9vOgws7i7IcW3qppohrpnx/Z0+Ud+q
	2LVuh0jTy3ANEHZPoBJEQ9Y3v9lugj5d3NWfz3kHRQtGuhAvAEqgNlz0tWNGb0e69qmid8aVJZC
	BVEskk9iGFwBDzKXoVNsWIyg3VqD8/8Cu40lVilArmQ9dRWYHvKMCJufUyNJ2d3JJ7aXiAyNwhV
	2trdYR3s3n9xhrpMRpY27V4XMiQo/PwgWKumYx7vxMc5wu52+PEiAcst1kw==
X-Received: by 2002:a05:620a:c42:b0:949:74d8:470e with SMTP id af79cd13be357-94f0ea77cfamr492414285a.5.1797531988369;
        Thu, 17 Dec 2026 10:26:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm466151085a.43.2026.12.17.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:27 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 35/36] selftests/bpf: Test typed arena objects
Date: Thu, 17 Dec 2026 19:26:26 +0100
Message-ID: <20261217182626.306128-7-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275806@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <327eeffb9fc0fa1599387562ed8bd1f25b4ec185.1797527076.git.memxor@gmail.com> <sashiko-outbox-275806@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:44 PM CET, sashiko-bot wrote:
> [...]
> Does calling bpf_kfunc_call_test_acquire() here break typed_arena_setup()
> when bpf_testmod.ko is not loaded?

Yes. In v2 typed_arena_setup() skips when bpf_testmod is not loaded.
verifier_typed_arena skips then too, since it shares the probe.

> [...]
