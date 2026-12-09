Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860448;
	b=EFSCw4J6hwGkv7wfbsE+Z/nL0tr6ivtziSRji0KXOd7kQ4wjz4w3oHPg7nmcti8PomJM
	 zLpvlZNgLpbVcSYfqItczHib0F2yTxvi/kZbzWyxdTGsIInBKMaKDIofU9OWUoLYsPvyi
	 BWrUkvV41ctoh7ZF2DP6zvPHNiDblpAXJr63+FAAu4u2yyfZChGA6nOPeGWoI13i4oSDX
	 h7uBRstx+Bti3nyZLK8rxr33nf9nIW5XmWJmHro9h8cdrKPFn+FAjSuSERWI6WLicQw7P
	 XBZajjixjbUU1AUhegCZpDFZ7B1Y/gXMcbWCyZhYFRatzS1YbS59fCx/kDAMQ4+wXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
	b=4B0/u8+Ef1ojMG0ahBQ6hPHebNTmJGGwVWnCsZ2Ep7YjsltfMYPRS4PSjk6htp6mBgvZ
	 PA21gui6V9Lf6wHPbFqnVY3+6fC9KgJ38DLQWtIQQWLvUtOuWQl74oEoWwwXo8bMOzVrx
	 C5/PAJJ2mn7IJwyHoHpvkhHXcs6PJhKDx/IUI39StFTxJgqeOM5bKXFYeOBNN/5VMeIrV
	 neddbjzdv6IEAtuqdJaBe75F/lxib9+SIYwq7YwjFuQZyKGL6bxzY1cn4ocXZkhQCxDGY
	 RFbOnEyZVwaftlmJuPeHH27M386S5pEFwDLqxGnqwAF1HUZ4ixrG7Lzgt0aYnFIqFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMAF17LO;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC505606A325
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC505606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMAF17LO
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4db3db8687fso1856803b6e.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860447; x=1797465247; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=AMAF17LOvOkE6usR833F5pDSc+69EvDNuy9wlokGUyICg2SNemXypvAaJwfs+UewX7
         HS4Pz68sr937QAusajqzftjxF+vYMoxDCtFMP32Om2p5MzNNlYoRAHyE0BOiIrgitxUJ
         pKmJ2e+qB4oK3v/FcHTsBvT2BQGvvzhP946li8rTGPG3TC/0XRX4GKdDN1YUfuF+g8ZQ
         DOiU8RronJ8km6mJHIMIRL+DS8MnuDa2FicrUisjOcyAQnEa9tHWRnZ7Fo3j121+KAKf
         lyvNaw7eS/a1tCYxvyWUJWTcyOZa5q0kkzoxnUbVT8XvyUHNvBFfQVtpStNZ9N5pCNjT
         rW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860447; x=1797465247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=IawNo4YDxzQ/tExM4UV4A/azUQimaDlrbe/KZx7AyEW5uO0r8kG+ujgIhRTTU2MAA7
         MIXdztStz+7Y+EoN4aGyfcG3NWMkY79/zYjf/5XCU4DFnMssbqPzsYJtt/RYuo+sZI64
         a97XMBtqcH9BkAlE9WSo8ruIejxARf0rpTH1Kzlm9xNxIqGNJiPaufJey6LXIztRrZcR
         GGnJu0EB17JjPKEbFrLvwwbec56uNbM4BvPzXBLzHlwWtCXWtFBbBoiHZGCSVNdk1E1t
         aP5iXbBKUE+FpY3FoOGTBNHm3glAjLh2cQw3R3qeHqdH4ikCpmUtodNlu2gc2AsN02j7
         KIPg==
X-Gm-Message-State: APuU4Z8CwQhJksZ8uDDb57oWrHvL/RSPCNfnVTkO0h2Mw8e1MZeoUUSW
	S2IeU34j3GhtDeCvdOD3bYh6J1SCi/VA/oeSprghlCpnMye1Bj82jMWShJMjBMftnYRdPn/Goob
	dLhhIJ29RFADdmkApeQC/Jkc/O5MO4q1FdeRA1SDYXKgW2d7hsG+uI9oyO8wJFGD10rLmwqZOgQ
	Px9W6jhHv7NZ7t4uYtJvw50HWAHar0xD0d7hGzPoOe5SghXwsRiqXqYW1lGbduWSB8ObBAb0e1W
	Eo=
X-Received: from jatu9.prod.google.com ([2002:a05:6638:25c9:b0:624:43ed:bcfc])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a02:b0:4d6:93c3:3e8e with SMTP id 5614622812f47-57f93f94ca7mr3765718b6e.65.1796860446454;
 Wed, 09 Dec 2026 15:54:06 -0800 (PST)
Date: Wed,  9 Dec 2026 23:54:05 +0000
In-Reply-To: <sashiko-outbox-257661@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-2-coltonlewis@google.com> <sashiko-outbox-257661@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235405.2235751-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Colton Lewis <coltonlewis@google.com>, Wei-Lin Chang <weilin.chang@arm.com>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:27:31PM +0000, sashiko-bot@kernel.org wrote:
> - [Critical] KVM: arm64: guest_s2_mapping_unmapped() drops entry despite
>   skipped TLBI

Commit 8980b5ce5824 ("KVM: arm64: nv: Upgrade sub-page TTL hint to
maximum size") on kvmarm/fixes already ensures compute_tlb_inval_range()
never returns a size smaller than PAGE_SIZE. I will rebase v5 onto
kvmarm/fixes so this prerequisite is explicit.

> - [Low] KVM: arm64: question on sub-block deferred TLBI before tracking
>   removal

Per ARM DDI 0487 R_TVTYQ, a TTL=0 stage-2 TLBI covering any sub-range
of a cleared block mapping must invalidate all TLB entries derived from
that block, so no entries outside [addr, addr + size) can survive once
size >= PAGE_SIZE.
