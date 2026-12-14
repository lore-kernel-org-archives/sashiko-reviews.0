Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244007;
	b=tL330KPt3VozU7LA/83TwdnO7CsXgoP8o71XDOWlD0rdbT2xWVtNf9Hyo3IwXqr0VRyz
	 Kv3a/UaNk/Az5OtoEc3GlQyue+bIP+KQowulidbiAL3U8lTLSbt7/oD8KL4U2z9iLSpVn
	 aNNhQyQKjQ2tgPYdjg8LJ1fPt6w/GNza02hZQq5xJxJ3bGvzLaB8ErWhxXrQ/KH9+JPC+
	 Vdgg1FTFEMflpUEovtG2+7LR581Fa4X8oh7pf3Mu4Wj19D1t5GcdvZgCNlIrjUr1Mioje
	 4SfnROuQiMZLlO2Gc3Xtz5mwmnhxxQG3+5cUV1SXUY9RM3HLMN2cxYOnRaOr2wMfuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244007;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kNfvYxlvX0GAzNHIxx3og5vnM7kamIzf7EKEBXCCmNY=;
	b=q93abaMF3Ni94xdWN7Dzf1nJNAiS3xtSDTLd6Zme53Orq9d8bXWQgVo38LiecC/jyUZs
	 pYco2bvGSijyFXhU2/qUmlXtp9lS83H9NYVfXwnS+zNO8VeQPuMACh/0W/IFWMBiauOnE
	 AdeNFbHePImKytHq+YIlMk7fhfUhM/LJWHZDzcqinWi8G5TPjQdCk6YKjTEORuEVkLiMq
	 15zAILcJP94TRyg+TxGJPHOz7VOgYC0INosiL+bZWaeDRSlmiNxnFG2/hhVgSZfrN8DTs
	 YKDPUsrUiY23gYMxChPfdqCu4qoDPvZHABek24uBIWqzLvc0Z0Bdo8cCfjVesmaArrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="E/89QDic";
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64083606A32E
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64083606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E/89QDic
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/xkTYsbPA3O/7YH58l+Em6aPPSCid+9EQmp3AaBeCGI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244004; v=1; x=1797848804;
 b=E/89QDic9S/gqa2ANR6/dO4aR0a55ISJe1mBacbNrHr31WJLOyjG9gwoQ34JedRt68p6BA4e
 uki8oC0R0v/RidCp/B6XFwm8uZK3ap8W2PxaDzuFhEWP7eOwMQEYLjrmLCii6G9szhPJTTH5IPf
 XuCUu2JmPNcSbLsVahMCtzUg=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1ec19872495a8c59;
	Mon, 14 Dec 2026 10:26:44 +0000
X-Mizu-Trace-ID: 1ec19872495a8c59
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c35549daeaso10240e87.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 02:26:44 -0800 (PST)
X-Gm-Message-State: AB4q+uEWVb0AUiELbZ/uTs3AFsSIlEs+sbXPuSTj0uuZR2FcsgD4lUuI
	PwYbq43jdufVon2yiHG8nxeaF7qSHBuymzRVJPmQPAKzEvy84lvfb2QzWCAq+4chPhX/uGcByZd
	2tRBUx5HX9GMIVjGiuMYFA1uiK7Bv4MDONRRlDzte
X-Received: by 2002:a05:6512:2245:b0:5c5:f3b:a883 with SMTP id
 2adb3069b0e04-5c511bd15c2mr128766e87.7.1797244003314; Mon, 14 Dec 2026
 02:26:43 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-17-fuad.tabba@linux.dev> <sashiko-outbox-268246@kernel.org>
In-Reply-To: <sashiko-outbox-268246@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:26:07 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
X-Gm-Features: Aa3M54qQ20TVRCa17cPlP6Gi_HXqWKWd9_BErkeaQ2mjjdVWXnBf6GA8cCDR8T0
Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
Subject: Re: [PATCH v4 16/18] KVM: arm64: selftests: Add pkvm_exceptions debug
 and SError test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:57, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: off-by-one step guard in ss_handler()
[...]
> [Severity: Low]
> Is the ss_idx <= NR_STEPS check in ss_handler() off by one?
>
> The three stepped instructions populate ss_addr[0..2], leaving ss_idx at
> NR_STEPS (3).  Allowing ss_idx <= NR_STEPS lets a spurious fourth step past
> msr daifset, #8 write to ss_addr[3] without failing, and guest_single_step()
> never checks ss_idx == NR_STEPS, so that extra step goes undetected.

No, QEMU takes a fourth step exception after msr daifset, #8.
debug-exceptions.c has the same check.

Cheers,
/fuad
