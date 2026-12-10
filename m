Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897820;
	b=07Dznirg/B/7VMCDAngjOXwq7XctFvvNQgioqMURYHdD+1EVLrflhRHO97cN+SaRb5fH
	 oEOb4v4v8k0LgFoMUAGkFg28no+SK1bBGyd3IIR4+M/Tgh7jRfeFGnBRWaQtBA/TBlGMX
	 oZetJU+3ArBb+WQq5MhhuT/tV2GJRkoqkZUcj5tovNUJcb+M5uv/I9xWByIULxXlkHISd
	 SkRgf8azHiqIpfnulmoDXxYnUQj0aDl2GG8kgcSzGpwsYNxoLu8UHxrZDgZ+6zh9Ohmks
	 wfwqlqoQu8Vz7mda1VOuBUJb8hvnatKALw/BeeuwtPeAdu2kHCHvEVQ8p/HWk8DtnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897820;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
	b=5RdfY7YpurU0KOpejaoAOtHZnjy8esZLXtudBHsagANORBvmcpvBB1gzEIa4i97ie8f0
	 DoGUTVu1+6RmgBEsLFyAs64yKajNMbioWr0EBNUZ94GBjdjwD30EbF6/FugHXKlKZHBR4
	 mcwlfg+yTDXFAmqGZPNZJhKW2tEMyty0vNvk60CTxewTNLx6CUqRnKQrzkknPQ8b60nfY
	 fu7Dlpvigcg8vsEVEiKjRUuxu2gNiqg4PAQteL0uxpCUgCDA0r9Or5m0v08s6QvIBjeA7
	 nze1FvDWUZRbjyHUxbwi6cZlBBNfOwuep3SGFDbSkI00uZqRrVE0TPUmYR3LKhwx+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB309606A33E
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB309606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897817; v=1; x=1797502617;
 b=QiZx0Qmbwc9pxdRVOjWDuxRZyBafYKwtSsQxHdT9/JtfkPqnTnK5nNqWIEQkjLB24v48BaBJ
 d0guqqupg01c8p/8m33N8+KGt/25RR+Te6FbEwG/TwUCBLXdJgnMQJuNv200Xkaz6WoH9qc/4Df
 cUjqQhs3k1rNKcVfsOfb2Xv4=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e474a7bdf0f8656;
	Thu, 10 Dec 2026 10:16:57 +0000
X-Mizu-Trace-ID: 3e474a7bdf0f8656
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5381e87.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:16:57 -0800 (PST)
X-Gm-Message-State: AB4q+uHrwlGhPvTjNS+Xs6hsG0/SJyObfiO6IRW9xHiaMdgh6oNlyGDR
	faizh9CQ2sl2ZCftYFDOK/9bsMhGPS3EmUqYT2PFuOCR4KYZ8AAizwumPoXeYnc9dYcaRxU3YcX
	7fEpKMDICnnxxCr0zflzH2pdeL1KTTHDb/NSpkvy2
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr81912e87.6.1796897816356; Thu, 10 Dec 2026
 02:16:56 -0800 (PST)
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
 <20261210083513.2257593-10-fuad.tabba@linux.dev> <sashiko-outbox-260584@kernel.org>
In-Reply-To: <sashiko-outbox-260584@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:16:20 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
X-Gm-Features: Aa3M54rosr5JNanv71R4irhYiIxC4fqJvNXNqOJ0RWesORaeaKdRIN1BE3wprDc
Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
Subject: Re: [PATCH v3 09/18] KVM: arm64: selftests: Add pkvm_mem_share
 hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:54, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can PRESSURE_GPA exceed the VM's IPA space on 36-bit IPA hosts?

Right, the memslot needs a 40-bit IPA.

[...]
> [Severity: Low]
> Should hugetlb_free_pages() subtract HugePages_Rsvd from HugePages_Free?

Yes, HugePages_Free counts the reserved pages too.

[...]
> [Severity: Low]
> Will GPA_BASE fail hugepage alignment when the default hugepage size exceeds
> 1 GiB?

Yes, it would.

Cheers,
/fuad
