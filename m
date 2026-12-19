Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668066;
	b=1Vq2jl76e1yP591+bHXIzX1qUsO7H9Kbzfnfy1leHNM+5Zw81FXxAKoVCdPlg6aLqmda
	 PDWzb3sKOYaMQElKBY9BLI5s2vDgXOaL9LWnjIoZyFGmxRTISraYo8p1H+begiRG3Xk7Z
	 k1mUVUrDlrpxo+6e1BjnijOhJbSucaO2TwT6EPBavdPsfWvrgfjEsJH8i/en1bs3gaxg7
	 sjP7FsGVN/6t+Yad5zM5MCWZ3hfvKtL4DAlSSvyATOiesqqBIaRWd5V66CmjRA5sGDIxR
	 bVTY4DCuvwQ1K1tOxnqZItW5JQCBDO7REAIsDsjpZqf5KbCulEQcJLgA8tBznollAIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668066;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EMgIGn8PRf2Ze15RnXo0ZfIxFWbrDEBm1bRm0+eZxDo=;
	b=U0hjktfdo6hOEKZmjLR1f507/7YcUSE3yLSv5Dn4+HPCW4WuQSAJJXUEeq2wJ3k9S5sm
	 64Orus3RkMebcmHuu0ym5Upc2nBb5h1IQUMEW8Xm2YbLyGp4khtD/xzG7OwYh8m2kE4nZ
	 KfyvkgERfLRnw7USuwAr/vQot6wPqbuJAvwh8FrdaM0Eanp3Phvsx+Calh48OO24wj7PL
	 UXu5DxKBHMeZ1pVaGEbmxKd9g7DObtKuXbjMXP5+tgUWezYT/Iz8SYeTUHdwWGBHhq7f7
	 INvJxExtLCccmixhlSlqguXHQWasKiz+88pAFT05ga9fT4NkNZYgTuNMPPZAfZw4MzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="oYq/tHZ3";
	arc=none smtp.remote-ip=95.215.58.21
Received: from mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7748606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 08:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7748606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oYq/tHZ3
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=OzkOtArGOMk6G6kSEvPh1puaJ/ULxATZ7d6wau/le+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797668063; v=1; x=1798272863;
 b=oYq/tHZ3RO6TmJGyOM9QTiKg9dhyg81s14sk5chyIbZqOQRdHqmCf34e9vsRrtX1uK+1qMWD
 3YvtXy4xt3FpxyUERwfTfpWtaPK5biMCgnJuxpz771m8kn0ap4zye91eJDSR/2f23gr1+HRDzBV
 tKvEdsx7irVDLcWbJSztdaj0=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 421f7cc1867b236a;
	Sat, 19 Dec 2026 08:14:23 +0000
X-Mizu-Trace-ID: 421f7cc1867b236a
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 16:14:14 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev, jserv@ccns.ncku.edu.tw
Subject: Re: [RFC PATCH 2/2] selftests/sched_ext: Use the new helpers
Message-ID: <20261219161138.d57f@ccyhp.duckdns.org>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
 <20261218185234.19850-3-cheng-yang.chou@linux.dev>
 <sashiko-outbox-278466@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-278466@kernel.org>

Hi sashiko-bot,

On Fri, Dec 18, 2026 at 07:01:33PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/sched_ext: missed helper conversions contradict commit
>   message
> --
> 
> commit 45591cdcf9e3d33e26c204bc8b5c0ce8e6f7f8c0
> Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> 
> selftests/sched_ext: Use the new helpers
> 
> This commit converts existing sched_ext selftests to use the SCX_SKEL_SETUP(),
> SCX_SKEL_CLEANUP(), and SCX_ATTACH() helper macros.
> 
> > Convert the existing tests to the new helpers so that the copied
> > boilerplate is gone and new tests have in-tree users to follow. A test
> > is converted when its setup(), cleanup() or attach step matches the
> > corresponding helper verbatim.
> >
> > SCX_ATTACH() reports "Failed to attach scheduler". Six sites in
> > ddsp_bogus_dsq_fail, ddsp_vtimelocal_fail, dsp_local_on, enable_cmask
> > and init_enable_count reported "Failed to attach struct_ops" before,
> > so the attach error message is now uniform.
> 
> [Severity: Low]
> Were a few matching sites missed in this conversion?
>
> In tools/testing/selftests/sched_ext/rt_stall.c, run() calls
> bpf_map__attach_struct_ops(skel->maps.rt_stall_ops) followed by
> SCX_FAIL_IF(!link, "Failed to attach scheduler"), which matches
> SCX_ATTACH(skel, link, rt_stall_ops) verbatim.
> 
> In tools/testing/selftests/sched_ext/peek_dsq.c, run() still attaches
> skel->maps.peek_dsq_ops and prints "Failed to attach struct_ops" on failure,
> so the attach error message is not yet uniform; declaring link at the top of
> run() would allow converting it to SCX_ATTACH(skel, link, peek_dsq_ops).
> 
> In tools/testing/selftests/sched_ext/dequeue.c, setup() also matches
> SCX_SKEL_SETUP(dequeue) apart from printing "Failed to open skel" instead of
> "Failed to open".
Yes. I can convert dequeue and peek_dsq in next version.

I would leave rt_stall as is. Its setup() has a skip check and its
cleanup() restores the CPU affinity, so they don't match the helpers.

Thanks.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261218185234.19850-1-cheng-yang.chou@linux.dev?part=2
> 

-- 
Cheers,
Cheng-Yang
