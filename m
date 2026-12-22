Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938734;
	b=N2V2TblCi9ONO1ryUK/wgZoCqUDQ7/PeLafRNiNP4oNfQBtgKFxwHgMwGaJefgVeNnj5
	 7keWIUPEM/jrq/7BFD1egbg+cAKjk4vljM8ICzQTpA8s9g6m9YULhHleW3xWkWEYV2lQj
	 CYsdKvIlreI+zVy2lkQReXN6pmzkH/+vRSRVoTW7aYasdDwDKAaV0BlaumJwNALmv+dgF
	 nNIkih9D9/bBsfqOqxhMall/CPYd5pJXnDClEwfRpx1rAJO93QgxMhpggq/mVHaH27tyP
	 7TeXDeIDK9tihY7T/akP/HqsxFtY7IQrLR+apo0sI9gSL71/mcdmvQhi8+O6XGNoxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938734;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=boS/kiBagYZQugtdn3OSggtpLAqAl4rbxVZneNb0sic=;
	b=S6QoZErcH/923fPel5JFn7M1eUjsn5yh3ol5y+N6NvQ/OB98N1HTrueR+0/9gzLudy1O
	 OYouSqyUGEZahUl0H9JhjEJEtDpVL4Y1RwA9hJniYiC7EiumvO3BenMVjcZm31bKx7p+R
	 IZ6QnNSoJVOHUSPTddYgW98lhYcHanF3UpLAsX3cUOL9CoMGIFZ+26IEF3IDFOfo9Gisc
	 e1RcULuIt7/1ronoZ8ZD92QcgsFM9so2K4dhyxhL0FhqXc6Bn9pNW6FGaFxCHlN6NJnnm
	 rUuhjy1PuNnGX8UCyeCHViUBf8zhBdqt6kN+z+QANHExxxdbFFCMxdC93+ayymy+q6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Y/MwENLu";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="ALP4wL/F";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E103606A687
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 11:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E103606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y/MwENLu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ALP4wL/F
Date: Tue, 22 Dec 2026 12:25:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797938724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=boS/kiBagYZQugtdn3OSggtpLAqAl4rbxVZneNb0sic=;
	b=Y/MwENLu5wuBqU8JQYpxrY8Vsmyf5YYGvkEHP3hYNNmZMdSMtdQ/jiFfEUFDjJJJt7NUIY
	fXaOt1QyMHXXZqR/7m6CUYiEgsqGKPUUR5GR4qgJgrpNd3jqHtwQyWwjUE9nKcE9FhTtN0
	pIjl8NqgKOAa/Lk9thb4GmzOERGqKwsQ8DxUqMfZ2hpK2s7wW1NvcSepVdOYJjw1baK53T
	LVO4+H01gPwwYGySHWRIQtSZG8Af4j0/VVe2/QLuHyX+6O+hSJIq42Fro8UR4Kr+iYZFWN
	hGLBtAcYvc1a8WZGi5C6KdzmKA+D0fvxe0WMSIj6cdO6LpdXs4AGuMBsgY2rSw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797938724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=boS/kiBagYZQugtdn3OSggtpLAqAl4rbxVZneNb0sic=;
	b=ALP4wL/FdkPwSAFdSjzGw7v+/k1zv6cgRRn7WZrtp/G+b0RHwZ8iC2zFFs93VP3sNufxnz
	GD5rZYnCicdqmmDA==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Stian Halseth <stian@itx.no>
Cc: sashiko-reviews@lists.linux.dev, sparclinux@vger.kernel.org
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
Message-ID: <20261222112734-3cb0af0b-fbd1-4291-9f92-3aef0efdde66@linutronix.de>
References: <20261221200901.515739-1-stian@itx.no>
 <sashiko-outbox-283259@kernel.org>
 <d30abd2bb3d572931de9e83b29a49df2db7b9f85.camel@itx.no>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d30abd2bb3d572931de9e83b29a49df2db7b9f85.camel@itx.no>

On Mon, Dec 21, 2026 at 10:07:39PM +0100, Stian Halseth wrote:
> On Mon, 2026-12-21 at 20:31 +0000, sashiko-bot@kernel.org wrote:
(...)

> > [Severity: Low]
> > Can preemption in update_vsyscall_tz() migrate the task away from the
> > writing CPU before flush_dcache_page() runs?
> 
> Yes, I think that can happen. flush_dcache_page() only flushes the
> local CPU for this page. The other callers run with interrupts off.
> update_vsyscall_tz() does not.
> 
> It only affects the two timezone fields. I'd rather skip this one,

> but I could make a patch that disables preemption around the stores
> and the sync in update_vsyscall_tz().

I disagree to do it with a simple preemption disable.

The whole timezone handling is currently completely unsynchronized.

1. settimeofday():
   1. Updates of the timestamp and timezone are not synchronized.
   2. Writes to sys_tz may be split.
   3. Concurrent calls to settimeofday(NULL, tz) may both warp the clock.
2. gettimeofday(): 1.1 and 1.2 in reverse.
3. update_vsyscall_tz():
   1. Writes to sys_tz may be split.
   2. Preemption may break __arch_sync_vdso_time_data().
     (See issue reported by Sashiko)
4. __cvdso_gettimeofday_data():
   1. Reads of vd->tz may be split.

(plus all the sys_tz accesses from architecture code and random drivers)


If we care about the consistency of the timezone data, all of them need
to be fixed. The fix for 1.1 would mean calling update_vsyscall_tz()
under the tk_core lock, which would take care of 3.2 automatically.

The whole in-kernel timezone machinery is somewhat deprecated anyways
and maybe we can get rid of it at some point.

> Leaving that for the maintainers to decide.

Those are not Cc-ed on this mail.


Thomas
