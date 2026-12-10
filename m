Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898667;
	b=hwvvVa3Zc7nOgb2s34SxJ9ET9c5THJuwEDquHVzFnAPEU0zmLwlCq+/5Zdn8V7KW3+I+
	 mW3j8Rc9WYR+ZVJ87px5GUC5yT3LBMdAB9U+B7O62/RvFc6Tc52Jl2HKchoahped7YJR0
	 ie26iiki5G/YCimbDcUULEn+V6bAJlNyJEWIuAgQnG7cd2wPNVKzfCQwFtfgajDf3nX8m
	 ukTn3Fyi5UeFJAp7OuNZf+dI8rOWfS6gA7IwvvQkawuD32yHK83OJ7Mkoo2wVS/YAoZk/
	 R/14oIjtZmbt6dA2Oynuj8/nSU2yEBYlDoCYjWVKRgyQ4pD7P/Gwa/92Jpph0mm3geg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898667;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
	b=y9gLboe+XbAOan9HYZc/FxJd7vtHN4zVKBth+OFY/yi/t6vmD/IRf2XD8g6BTS6s5qDb
	 tDk3L5Sheq5BQHD52vYQBxO3weZ23oD5BqJR52XlcopIJHTKGYK7mgQ6GpMIgP8l9MhTX
	 H7PF09t5oA56NN+I3LFYXAfTVCXOTwvHuN7IZGBDlOIjF2mHLn6eT20+H8Y/3mUUDYKV1
	 uBlqD7QrkQRk4CuJiPyTIonuIKkzAZ+RpThH2AWwYQ+mrNy3Bj8xlMKIbcjcYhdzgmMUJ
	 /+y6fj57g8bnVX66wxGMHh1XucXjptGWHc3pFukFoo23NZ227eljhpETMQ8Olpv8TVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT;
	arc=none smtp.remote-ip=95.215.58.237
Received: from mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AD1606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898664; v=1; x=1797503464;
 b=S7y7y7sTU1hSYBCcYhTHSNNtg+ThwUyM4bBzwN7B3pao5EMcl9hUfc6w3Wrh3TL3/9vOoZUD
 mTpsb8b7WWMyZECrwZFIrQaWagyuLrvsz94qatBwR2vpF+AJQHKmobJmgrcwjchW8WxmEudrajS
 0dwpZhlkPcIGtzyMo8PDtcxs=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9ecab6b9861d9f18;
	Thu, 10 Dec 2026 10:31:04 +0000
X-Mizu-Trace-ID: 9ecab6b9861d9f18
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c390766295so3787e87.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:31:03 -0800 (PST)
X-Gm-Message-State: AB4q+uESab6/YGIg8ojp3Rvlps17ICwrumaL89otPWs8CIcCNx/j/zQ/
	dza6XritorDZAYdc1MTVY3w2drxYUeDsjiZLNUt4ivOWBjXgEZ9tZW1VmjiTwBwd6eplNFYXxce
	QeM5/DRWBw7DXsGRuVqdGN1nBK7lbdt/9Z0aXaEUq
X-Received: by 2002:a05:6512:3e07:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c472a599bcmr91505e87.5.1796898662781; Thu, 10 Dec 2026
 02:31:02 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-15-fuad.tabba@linux.dev> <sashiko-outbox-260603@kernel.org>
In-Reply-To: <sashiko-outbox-260603@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:30:26 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
X-Gm-Features: Aa3M54rCI49NSt-1OUL2BOc32BriMY5Hlp0qZUx5F2-bVsR4XC5o0op_aETLGIE
Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
Subject: Re: [PATCH v3 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:59, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_process_vm_readv() skip the subtest when process_vm_readv() fails
> with ENOSYS?

Yes, the test fails without CONFIG_CROSS_MEMORY_ATTACH.

Cheers,
/fuad
