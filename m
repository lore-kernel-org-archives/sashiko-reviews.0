Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709134;
	b=ZtgWtZTkVspMYDak1u53nt4vENu/FloQT7dHqrT2YOqIwT6fr1SgPjfxQq+/o6OYN0JF
	 7c2qTW2jzS54vIAfuPSgzM9rqqPsqAEoxzEjTfyXjqA3wPJAe+mpjeG51F8KCF7ARiU85
	 8zocJbwNxDagSoIhG8NJG9dWY+J30y82bRDFnBCtQUdSsmbno0mN+aemM09Gh2Q0ziCt8
	 CBKAWQoq44GFQEyZUSdx+XZrt1lxPTq8DkVBIX+/fqMa4esO95Ux6DxQCsa6uq9umm345
	 qqXLmLNt/8GPAZvJ29q2Lvbt03XXyz0bzDPnVphijJ8T3IHrMFCwkz4KyVvJICpd3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=B/If+luYluJ0wEPKbhQss/rGmJhNr/Arwo/UhlztZHw=;
	b=O4kwp/Jz+OzOieJ3/luaufoHGrirc7HRDZx55mfbsnRaM+qmRcrnsfQRdER55748sYDI
	 0l2NW+zEguyTfxQ4IQErGCNy79Si++jkPfezkQ3NRWjNbEsAowY2J3xChi2iwvcmJCsXt
	 DNHgEDF+XtRGi1iMsiudJNbHav/dWgXieL4SzZsAvNRtTbKBqo0IBNPw63K6Ot6OO637a
	 grHxY8VYeHErT7xKifFUF9xTNuwssErZGDgTndqzVq2N68Ca05cEOoMRBhUKSdNj1bl3A
	 UMSkCcdMDDbv486HW2ZS/ZsOnp0921N6uU8NJ77K9CXhof27V+7ejNxHFmTv3I8t3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXx9Gs8L;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64548606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 05:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64548606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXx9Gs8L
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/dZgEyJS8x/KbeZJPrzAnQRsj9JdkP2dCLSB8PseGH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796709130; v=1; x=1797313930;
 b=lXx9Gs8LD2HBqp5aUzaOgfIvHGn8/9RGkd59eWytnE7RZnFD/RLD2Kvz1oWIIknenFnNQVOW
 3n7UkbbbROJoK6h5RhzcT8r/Cnbgn+u3+7LK8ke6GuvPWGtxuvSlT0xoQipvMyXdkj0vt9DTEGP
 i6m0lOEgwQTxozBA4b+aFLDo=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c89e5e1067d88089;
	Tue, 08 Dec 2026 05:52:10 +0000
X-Mizu-Trace-ID: c89e5e1067d88089
X-Migadu-Flow: FLOW_OUT
Message-ID: <9599b82b-781e-4ba9-87eb-3f2a718470a3@linux.dev>
Date: Tue, 8 Dec 2026 13:52:07 +0800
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
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test perf event and
 multi-probe link creation logs
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
References: <20261207143634.40150-1-leon.hwang@linux.dev>
 <20261207143634.40150-5-leon.hwang@linux.dev>
 <sashiko-outbox-254379@kernel.org>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <sashiko-outbox-254379@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 7/12/26 23:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: commit message misstates tracepoint link_log
>   subtest behavior
> --
> 
> commit 80f85899b1e32ccc8d07a8f88bcddb954e6344de
> Author: Leon Hwang <leon.hwang@linux.dev>
> 
> selftests/bpf: Test perf event and multi-probe link creation logs
> 
> This commit adds perf_event, tracepoint, kprobe_multi and uprobe_multi
> subtests to the link_log BPF selftest, verifying the returned errno,
> diagnostic message and reported log size for each failed link creation.
> 
>> Check the link creation log for a perf event program with an invalid
>> target fd and a tracepoint program targeting a software perf event.
> 
> [Severity: Low]
> Is this description of the tracepoint subtest accurate?  In link_log.c,
> the tracepoint case sets .flags = 1 with target_fd = 0 and checks for
> "flags must be zero" (-EINVAL) from bpf_perf_link_attach(), rather than
> opening or targeting a software perf event.
> 

My bad. I forgot to update the commit msg.

Will update it if the next revision is needed.

Thanks,
Leon

