Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665647;
	b=jRcoGLQObIx+kw3EBRmaDcIyEPoQVaQmv7dWakKy8U5g1j8044lSvDOx/mZ7b7rsiv6T
	 6C1JOJOxygsMgwLN2iL3ksEwu4GwsWpuS28NgENGNbTz5NSEt/hXaZmEnwq3W0pwbBRho
	 MShFY6P11pzFD45JVsWIjfWy7ZGZ8K7n1a0bfSUJohPR0AD8wgdDzf+883LcNjlUMtsT7
	 L+fiTSCLw/v7BA5i2jtPwpaLpw8ymCfwnE8D5vB2MFQqIWO4M4Ee9FH3asrDYnrIPLH3u
	 wdTdhX1xfxdlDSexrjNxQE+P1FNrjT5Yks0fXncDTSfImwDpYiWSAsjJ76HWwhK53Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
	b=DUQGMq/hQw49B3KWhYb8t5mJUvAfISi0/puTsHBYIeUjy2YpWt1iTMd0xvjGxxnKLKZS
	 4jkTJlRYgVxkCQrJaJMkqjIf2lskf8ubKVTDgdvtVvJio5YZuu3/5z/9xMfACdKSU8+lW
	 RtOzSk4TWDp7kQscGV3y70OJDVVZl45vJRcVFqK2OGH85B5/qi5Elp6pTW6S2nDFOHkMo
	 /Vo9UbGmxnIOEN82i+DMhAMeUX8OzFD8k5622Gs+0iwqjaNjY3dIuyHRJuysGdtFQwdMQ
	 HbAw8U0xFgM3aTLnXDYsTkgTskJq21Jcy7fPPm57WMSsgJ8r9YGHdjWRqI+VH3+tR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7KEcEIe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7CB606A689
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7CB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7KEcEIe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so238775e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665646; x=1799270446; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=l7KEcEIeSxbA5xfuPNLVI44k955rxvK4Rii/Nwhy8lNiUv8Baw2E36fv8N4HUvsMjF
         pggGxLShUCuJE7M7hju0kqhELTO27Lt6msl56/4d6JB+3DbP605YhY5+YpCD6efak2Gw
         g+IQ123e/GpGtFrsvMLOe1e7Ja1PqnHQ5d8GLj0otg/6Q/HxV7QoijahntGgIiB5mPgX
         yS5bD2jvD+DSQuAvH8w70opa0x3rPTihrEI5ETy7RUvMFAoZRtAdgpMaG3OieYQqD108
         915q+kF8Garo+6IOEQpFDE04/GOhj6xWFsnI3Y4bn6+jbrzMWH48IU0sxUS17rUhRkjV
         JgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665646; x=1799270446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=RYRzinuzm11jtST5lh4dQgQP77GAYMKvg5ij0ST76z/7mMG+xErsC1lgXi1++LpnnL
         cOAVY2mbmAGomvzMKx0vCaWnqtY6hG2bA/+vkxNUwzE/TcRT5Lx22aJ4U1AAIJHGBfQ9
         qBb94MMl+37kN7VewcrI5tyFUJqAb4DuMY3pd3HzRpJ4rwK9W/hxE5yFEgUMSwdAKBiR
         5q5Mx2Xu3B8HUME0Wf+BBqYPTm7LfD62kana062Urm/0dDfry39XNwNGFPxbxdzgGIqY
         I8v6fmfKuX2H9NHlJN/SY3tBVjzuevrljLEHit0Za8hKxaFMIOZYfP3cjhI6edmP238l
         OKLw==
X-Gm-Message-State: AB4q+uEDyR4zlOvHJKPpiYjoK/m7p6JjogZAHCWf7HoLNJyGyKs93fjf
	T8JF92486nrgI8l6h5qHoYEgiUt2vGOj4VkSTcEzcvAGVI6NA/9a8kmw
X-Gm-Gg: AZFdTZcLymz6x3iBlWv3vtTZt06wB4Ei0rILK2xDkJyTqZKuAMI7m/GyZ30VPJ9i4j9
	TF6f0531OpJLacEzPMxDEMbf5+fTC1TreA55DGonI21bY9UgYZnS5DtS7Ery60LmA6d0SBAE0EB
	TCIe7usxuRUvHZ+RFF+4uMPJIg7x38q9MG1NzC3heRPSTU6XXr98amQgB2yHLcfacZg4cp3dG9c
	4GjRoXD3UZK9R5iBOYjltLVco5leQXNveCME/McC5maucXujuFkGsBcqtX04hJFf6xM4FMp9X7W
	7UQMhO1WTdSGbyeE5urPp+dAIRdLxUWbEpkD0pYtFhhdkaoKDScoauZWB1MSbdlpr1u328NuSb+
	IhJunnL4D4apHoanE8IMrwTiqfFO5TF5x5Mfv1PJ1A56nPwziZ5wPS0u6pIj3ZBEIx6jVRvM7mL
	ltlEdyFOIRVVIKnc4m12+A5c64ftfLZIfguKg82dPqsXLxA2QE37+WMUKoa2voAdq+ZtQM/yPU6
	ulz1SM8MGb28qKZwLfoPpB5leiQYpOGBjRtI4nDa55dbDwoXTAk6UpxLB20E54nSJmj52hxq8FH
	jM8i9BdpKgOfnsuSoIvQOZe5Uft5zBPExvkmXqlrIrHbPC4WwRYf7Ie5lo6OIa/uQDrCxdsMRHs
	ZqRuHingpX3tXn/yUVytp86E/1H/0Qtf2hQmLarzZ0QWy2vx03bZayk3KvJ0+RN1Tp94J9sVrTM
	g8KyXBXrZ29v2IV1t9d4kj
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr400945485e9.18.1798665645684;
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm908364795e9.6.2026.12.30.13.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	Chen Pei <cp0613@linux.alibaba.com>,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Wed, 30 Dec 2026 23:20:37 +0200
Message-ID: <20261230212037.51135-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <sashiko-outbox-292966@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com> <20261229150506.1644-2-kazuruuni@gmail.com> <sashiko-outbox-292966@kernel.org>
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

On Wed, Dec 30, 2026 at 03:05:33PM +0000, sashiko-bot@kernel.org wrote:
> Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
> v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

Yes. The cover letter lists these cases with test results. Mike said in
the v1 thread that the rename should have changed the string [1].

> Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

Also true, and the cover letter does not say it. Mike, Pratyush, should
this go to v7.4.y, or to mainline only? I can drop the Fixes tag if you
prefer.

[1] https://lore.kernel.org/all/ayesLWYsZz_OB3H1@kernel.org/

Thanks,
Seke
