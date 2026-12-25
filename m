Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235846;
	b=YCZ+Zt/O76YD6/QoKOya2maXK0ROh29nwNp+a2M7QFQxByRhQ8xNhfF4SOMfaeFe8Zf1
	 zt+OtgjzKvzlpLb5ZeHt0Qc1zbyscYV62hA0ugSi6rw9r9bo0IE40/bKorC1JDOgzVmyJ
	 zbt686cbv/S9fBOSGCGYbkGq0Uk+31Uk1t85iRahC97lo3lXnit/tcIudkwOyX+mhfW6H
	 68YlGivbMc13+o6TFFjXONzKrSRZJFcB4d+yXIbG1TqntO/REoQfWlGuBALAB7xarTOx/
	 t5v0tc+XN5GuBJS5Ocjcxm9eiPXcMGMNFBoc1/b0WImL1bMQ+M7eN9uvQ0UbQnVurtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
	b=qEFs53qGpkv6ImkEtKWX7wvyeU0J67zuZ244TBc1MXI9wie7JAU03czVOh8QQj/vW/bN
	 1Pyp1ue3STkYOTOiOvqUXGTbgIgkc/m/gLoFCFOEw4csc54BlMwePgfdrcCkOFbbFtaRT
	 ONyYIP6uFVh8HpiX7d4/j2nB4V1SPzBLP6Y0bREVdTH+oYB/Sab9R0hluyRMMu/RfBFAB
	 iVfAE/6mdaRipMeC6ngoY457r7lj28M8LxY5zWtjqB9SrzSywhacXHBRMpjks0ulaM4kE
	 3kqYb5S60gCdnyMAmwNTJbDc448/hCvQC/2xxdwZFCr7RhT1jEBTEyIJVOI5z5x1hoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GkVwNch2;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E8B606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 21:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GkVwNch2
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95460a4e78cso448007285a.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 13:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235845; x=1798840645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
        b=GkVwNch2GBrrnFF396Mx2K877C9L1fdPExxYMd1P3sK3B7czwZmEEGD/Vt61RGKwUP
         7hcEXgbJli1cSGXfOPuyx7fi0Pr+KEiPL+VspgMMqT6AX22Odd5hxgsfwHkS9rfpqS5Z
         e0PU92k6ZWfban5uzrUcyUivtCtM4x5vkG9QKngArClpTVSoo4J7o8evJvAMCuCXB3B1
         ZpXpEmn07epUaHK0R11DD3fklKq+uLko5JMLYzmhoGWDgI2VfYvFEYcP1bZzFSkOosky
         lPaao2yAl6xwG/QOh2UHZ0u3K8LVjOGscojJsctV7IqI2xv5RM+hAZJbLaX+UAJMtTJZ
         GGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235845; x=1798840645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
        b=XUYyrwt/Cc248r/7y65WjiN15zr4WEZ4zIeim8ffTiNktPsIxwW0kD+djG/ntZ2bVu
         JSSEwZLj89rega9hGqS8Lvj6mOB/y6Uy9MdlI99YumxkPVrd3xG39UW3GaFEzNDTzIHR
         O1aTiFT0Zf06r2yhpi3nZ7rCdxqrawIYXtaIFXT9R7KAJ51UbxOF5YurMFmFEk8And4j
         Vu2UPq5QsB0+oG2YsAIbw40+uwdvK64y96hUJR4t63DTXEg/g903I5aCZxdLGyTJGw2s
         QaMzZiZm2HlYZYtohgYRaJTRNnT97VYwLl0kBznBq/8fnLiXRfIfbRj5+AijYT6lEj+4
         EZXA==
X-Gm-Message-State: AB4q+uHnNjDU4U2vAQ988md5dnByTeVQJht6mwX9SecJMKQGEfPrZldq
	4q9NAq3eCq2pGRqqWu8VrO1+AI3Rlz4MIEdXS0ZRH1+lIShiMiKtlGvSV+ekSgqvLQA=
X-Gm-Gg: AZFdTZfci19jZBTldAxeOyQzkQHDLN/42+RnCz66gxvr6+WUBtv7gMY93ANuErE2HJM
	At/HCiqThCwle2UgAPqdm0ojVbRXpwK6kvon/cnBhhIweo8fEjAsk7o0fB1k1maCthoWJwfMOwE
	t+UcVKE//ojZlAva7tUmVwAzjb9KL9xWAdwmUH5n3sqOD3T5tv1RM2HKRDjRDkUElufQy//mXtQ
	KN3WDMOlwvZ3mM6PvB8CIwKYFg9sMjSHYRVZg374BrgqaHCyr8TxYxgtnrMewjjVSe5GAEnDYDL
	DrCMPESCZVOwtcmFVyPgAj6yLzLfJ2Isk6LwN9GpqrZ63j+kARRGcxr0/3D5+NUABowSMNcrXyF
	pTeEA5W/CE55mAWCA84p4kJuj4OhCsBMiq3D6qXhJ+YEpG5gIsQdzRolN7/pD/mMqK3Kqovi7vp
	6zgPC7fQa3kXlh1/cuwy7R5i2lCzXkUn4i5XUvduBZ0wYT/tQq7MrQi9VoU7D/R0DChIFsaPjht
	kHoo0ur2VJ/MJlPADeDB/cyBrpMlSaV7idO/ZXGArwnosQ+9Yn83BzU5NVbTUpbyEEChVxa6Vao
	QyU7wULEp4YZk0kawogzCFAVFuIRxpOOPnIddr5cvMOyCGKc9p6kykbXu2BJa5Qfygin8kmI5XP
	jpPnfIhRYc7Wr112y6A5HJGYu0jtJuebR6e8Pqi2epKBimxg92utZTKr/aSOH
X-Received: by 2002:a05:620a:f03:b0:954:1230:ead9 with SMTP id af79cd13be357-9562b268451mr2421811285a.19.1798235845322;
        Fri, 25 Dec 2026 13:57:25 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1192338785a.0.2026.12.25.13.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:57:25 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com
Cc: sashiko-reviews@lists.linux.dev,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v2 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Fri, 25 Dec 2026 21:57:18 +0000
Message-ID: <20261225215718.997734-1-amit@modal.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ax-QkV11-bHXryqT@nvdebian.thelocal>
References: <ax-QkV11-bHXryqT@nvdebian.thelocal>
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

On 2026-12-14 at 17:52 +1100, Alistair Popple <apopple@nvidia.com> wrote...
> Admitedly that is also a pre-existing problem, but as you can reproduce would
> you mind testing the below fix instead which should be more suitable for stable.

Tested and incorporated your fix into a v3
(https://lore.kernel.org/nvdimm/20261225214906.860966-1-amit@modal.com/).

As-is, it lost stores when XFS CoWs a block that another mapping still
has writable (e.g. a non-shared block still covered by the CoW fork).
dax_insert_entry() used to unmap the range before the copy, so v3 now
unmaps it first.

Apologies for the late reply!

Amit
