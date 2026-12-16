Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448693;
	b=Rn+c2nV/WsTvo+ggJR81N7Nf2B6X2lJOfAxj2Kk3GNczRbLYE+daI6ft7OYDJhvBpeB6
	 V9m6l21XHM4wlXndspbypbLgZQsXjikrbQlychWt+ZnzoDYW3MEoObuHGgJgFi9DTg0c4
	 2XslHPmknU+k6bUqwJlGE1Z3v5uRvweA3mT4Es4Jx+VYnnsdtAIS5OvXjHu7t6BDe9X45
	 tsLW5M6NFQ1L9mjblCwIfCS8vWjxauGdV766nmCND5yADco6LGNwi/ZbfpXkGjiQO/UQN
	 +cpesqhaDv3a7DEhvjJA1acRYSRlUpuAZnPLRe7h5H0CDhLF2gXUPULvl6ado3VpkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448693;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tSa4VM8zOEV2YQ+OTS6OmVCwOJV/vaHWk18//zM4Ibg=;
	b=apzybFAA0JhaotPDvIkCjpYfW6z1auU9IWNdDwDQox1OdBR2uCoIT3vsCVrpaM+BiFU2
	 LJOVplS2LgRXjcWN64RKYgsDQSmHoJxSH162tZ7To8qP+NR9PTAuzfaAIyUgd1CPeOUSh
	 Re8LHaHTgQQ/w7DfP57SyWLhdEDlrdu1e/mve5BkTSgPnYEDt1sMyGVbNF1VZgzesVcfw
	 ZdUwt3dz9/bknu+4XCepvro1nvuHahbubDr7UDgFp1lVmpFVbDtxs6YB+Hdk2FnHAXwYU
	 0WmTY5jlGOrzWYpK9aAWUbga9uPXWtArD2rGj/ArUPAP82/3grv9ZfWhgGra491ZV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfcFxfxV;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3049C606A322
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3049C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfcFxfxV
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=I7n0Gb1hVA9JR1qUUqf2XYPX1Vwf4F4qkiiXI/MPmfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797448689; v=1; x=1798053489;
 b=gfcFxfxV1JuBVITwXHTE8qF2OO6H1OLQJ7rK7pm9Y4etemBwzGN5iht72PeDTupGSS3lvqCZ
 DZdxTp7aiPEZ66uoqFkMbzXMSvVhOTZv9O2ZVmfzZ4mAgREMpRGtSwnHRZtaukrH6bQo6Lt65Cl
 5lvqRPB/QOmkU0tweyk+BeAo=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4b986c6c1c5cb23d;
	Wed, 16 Dec 2026 19:18:09 +0000
X-Mizu-Trace-ID: 4b986c6c1c5cb23d
X-Migadu-Flow: FLOW_OUT
Message-ID: <a40e3f55-ca65-427b-996e-10d1f9c678f7@linux.dev>
Date: Wed, 16 Dec 2026 11:18:03 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-5-jp.kobryn@linux.dev>
 <sashiko-outbox-272020@kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <sashiko-outbox-272020@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 7:55 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issues to consider:
> - [Medium] selftests/bpf: detacher stall and fork deadlock in
>   test_fork_inherit()
> - [Medium] selftests/bpf: missing MADV_DONTNEED skews hold_ns in
>   hold_mmap_lock()
> - [Low] bpf: multi-line comment style violation in test_fork_inherit()
> - [Low] selftests/bpf: 32-bit AREA_MAX and size overflow in
>   hold_mmap_lock()
> - [Low] selftests/bpf: unadjusted insn read in start_busy_process() and
>   child()
> - [Low] selftests/bpf: unchecked division by zero in hold_mmap_lock()
> - [Low] selftests/bpf: ignored MADV_POPULATE_READ error in
>   hold_mmap_lock()
> - [Low] selftests/bpf: error paths set sh->ready bypassing
>   start_busy_process() check
> - [Low] selftests/bpf: uninitialized status read in test_fork_inherit()
> - [Low] selftests/bpf: TOCTOU race in wait_for_hold() between in_hold
>   and hold_seq
> --

The potential deadlock will be fixed as mentioned in the BPF CI reply.
Most other issues seem fixable for v3. If any are ignored, I'll comment.
