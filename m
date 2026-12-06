Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536670;
	b=dxSi+Lo83kfYyXlagbK4b1S0j/aKRW/F+VNCzvcsYX58DKnOdFrTawpUT5F4kAk//i3y
	 ctzjltGLlVhGCK4CAO651HTiyTuqB3jaVrWkWWuraInFLV+N9QYNAasMM7GrG6l/fMTM0
	 ZdO359iSL3ea7k6/QPi9MgTNcjFpM8neP2bFG+8jQjWkKdZvWHpj8DZ2HylP7ULoQ5WWY
	 EPyRW8dwhuG9bpSALjcuH+ngQrRGm/33J+E3jb+1NWBOYt49iDd0WLUXRjoUrJ9iTqHk4
	 k1wkRqYwqr94j6HwHtNndLvXPs1mxKzy50gLg6nX4sEGrLF5AomnAIUG6V83TsRoGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
	b=KWNrX+mMZlrvI7TgcweHSoqrco/pVaFgRixMXrKFdUzz+bu2i74e8DCdnzpJqgMuVsvh
	 IluORuYlUppE8Q7PeYuNJvGdH6WPFsHxXXy+mQleziD1KD8Y4kW83onKxphlwsg5laOQN
	 qsc5Gu/UML+881zOydRIb7+JathaRTJBzi7JNPHHd67Fj1q0wC5wdNbllQYgJOavnRPdm
	 WnDDBXcK0i3380Q2WDGhYuep5fBrNj4DNSoULlwusYIHl0++Z39lCDNBfYDxy44OK1Ft+
	 pucYrryfvB5Qph4ykJbquMyaOT5MIM4QfvpTsaPccs4e6IKoP38mhfoggKAFCgt1/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q67/QvfW";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2057606B3E2
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 05:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2057606B3E2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q67/QvfW
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1443318a91.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 21:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536669; x=1797141469; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=q67/QvfWyi5vRBd6qOr/nxK/ubWO2cS/6ZWbI+dMISjq2qDyJdpwZ9lKkWsVU4nPBV
         Zp6Aos0Jw1RcAOSNlfyF3wPplGMjScLPoZIwgZFQh3nUAI5E7ZktgFo8WqHhs5yUixjc
         BhdWcAo01C78LuGigYpdfPY6NCW1yqaCLOguxERRU/opYQ3hEc0Xqng1lj1Q8gc7dlqB
         8NZf/8ftl8MKsSenwZQea/SQzQp+6yXcX1hCH+qaIPeEoplzKGPfbCbrhkyTOauuOFwO
         /7+YqQGr4yo9ENcGDQOdyCMw2ROpf7Lj45LRUzHs+Nmy+np6D4doYbeebyRofYhk308c
         oaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536669; x=1797141469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=tWajzcGqD2fgMoy9SXSlhMdYa4BfX3+MVwcoHrnYRGOpsOHYMAQo+uIM2yB7rz2a2L
         DR8cS7wCJEyPzGhnkVrqXU66SZ8cPZuoj03eIj6QresXdbsDy5wIbzyfVJkrRSkFjaB1
         bmQYZXVqAGEIGEr54htA52SvWYydAv4Xk4BBM8IEOwUs8E9eqalToqohI1lVH/fMB7d/
         86jsqoc61Q7sdPddTBvvZM6LcI8knGIb6kDriGtb1YuVdc+saqXeySMeKor/ZZBWatLe
         wOWfmchZYiV4ShDG8v40DKySY7ECAoMwtAFryRgn+nEWchJ/5OSIjFvAs7NHxRIYWmhL
         GYYA==
X-Forwarded-Encrypted: i=1; AL+hErGnie/CpBKAAbbQ0+hkAKNHp6tG6mUzBOKFPdBSpLZJm98NIgzIDf5yvlppFKDbJpmOmZgBUgMLqkzDxok9ymc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGkUGX78vPsxUbayO6cXK8B2Jim392fM0ElkXgOx7YcoSdEO999
	ZbZgKxNo/XxZEaqEnIgq/Q2/pOaGT8sNT551YtjUniDW6oajoZAh39Xw
X-Gm-Gg: AZFdTZfXRFWXlgrRE693GqlR2kgskHvQSPdLpFYmWcPDjDhfTc2PAeMGI9GESAS1cEl
	HGakyxyPsVxv952dLI8dcVTjAJHqspzbYRl+3q9W7JTZorrkVeC7YwuYXnLlmOWDLGZd+eqag27
	PqdL4D8RcKFFEwE+0jvc9uG1HUBNeLPr3zsc39MsXEOLKEVhQSQKZv+M39oy1YTD9celRPdMvY7
	M8/SfH3x5Buk5UJFGPz6l/DsfGzp0Y1x1HfZsWMUpj+QXoJd/8uy9XBbdYtZ0ansP4sxoJ663N3
	vwIwqIXAqvLfTwSWzc/TZ2RRAJwg1/I/WFgLiyhkINHuZcFKhw/OC2kqKBkyP07E3Jw/7YezYYM
	FZQKse2NPlNoUfl0A4WZQoXEaDrbM6wHk0oMqs+QSUf/+fTP7B7Rkr3k4sEAuRBKeziVbJik3wo
	szAXcuHntWuoQVy7EHSbIhMe1r7PYksQAJt3Rm6gMXe+qA86lV4EAW89qz3N+oeul8ZK1cEFb8I
	MZuVX++6fp3xGRaLZZpT4qlljiwzrbFNugl1GZEbiy0C+lf4ktyvxbTUy2XzGXZLirZkqJ1yKo3
	zMisY/X0wutjT4rYvSgIIQmtdOxp1073u4sp3w==
X-Received: by 2002:a17:90b:1843:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b5e0553bf7mr6942700a91.9.1796536668985;
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
Received: from VM-0-14-ubuntu.. ([124.156.198.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm3604115a91.1.2026.12.05.21.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
From: quzicheng315@gmail.com
To: peterz@infradead.org
Cc: arighi@nvidia.com,
	brho@google.com,
	bsegall@google.com,
	changwoo@igalia.com,
	dietmar.eggemann@arm.com,
	haoluo@google.com,
	joshdon@google.com,
	juri.lelli@redhat.co,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	mgorman@suse.de,
	mingo@redhat.com,
	quzicheng315@gmail.com,
	quzicheng@huawei.com,
	rostedt@goodmis.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	sched-ext@lists.linux.dev,
	tanghui20@huawei.com,
	tj@kernel.org,
	vincent.guittot@linaro.org,
	void@manifault.com,
	vschneid@redhat.com,
	zhangqiao22@huawei.com
Subject: Re: [PATCH v4 2/2] sched/fair: Keep load_avg in sync after reweighting
Date: Sun,  6 Dec 2026 13:57:39 +0800
Message-ID: <20261206055739.472932-1-quzicheng315@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
References: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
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

> Does it make sense to do something like so?

Yes, the helper makes sense to me. One small fix, though: reweight_eevdf()
should keep update_load_set(&se->h_load, weight), since the new helper updates
se->load.
