Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387491;
	b=oekyd9tFghzF7qJnD8HWMpjxsotvPN7kNvpD67GUvgo4E8daxPvauYKmch+DYpUXhsPl
	 jLqggtyHpN2ivwrVD+HGMKI5HjERZfNGUsXHj39FCqVOIK3KzTOYxXpD2wHVm+6ZCW1Q0
	 V1hgXqFmfedf6Iwb9SnqCtoWeWH6RAIhY1xI7Qv0kUVQ6eICavbTy/ruqL27+LNQ6iief
	 gXbYxoiQ4OTR+acZdz6Koyw6zocEWsuRFLxBJsv5DMPzL/Anx48LZR/BQZf8XNQ65BMUp
	 MJlvjMj3LaYEyVZuoZdRTYw+OVL/Zw+IoKn0liMjCLLt7sh1xN/7DVoYCNrYjsRXbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=c1UeXRTLPlZiA77cdxrRU/mN0E0qsmbaIUErTwF8Oj8=;
	b=3I9UfAWgfSkhcGbrsPSRa0V2XE8JfW1VTfE2x5XmIdlgPnyriySTe56qmL9YTFtId9t4
	 MfTpv8I1j0Upi6fBJEsJSFe3GGXEoKLN0HEw420OGfao+bibTwLh2kEeIv6v+FcHE16wD
	 +wEY0JYGsXkZWK39PGzbKQt8MCWuX67jb1KnPPEKd5zi0UET7pum81KfNupJC1Jf5isfp
	 y8n7jivhNLvcgNZEcc/PLNPwLdBmG2OcJkhvdNVCZyTHbhUdT3t3voZkc3C2GgeobeHWf
	 OGr0Hv+PEV1ANjxZ2t9Hf3EpW8njfVBc1FdQmvxVuaDqlDfZm8pic9vfA1x97TCo3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CvoEIWTg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0441606A336
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 12:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0441606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CvoEIWTg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4568C1477;
	Fri,  4 Dec 2026 04:31:27 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A33373F86F;
	Fri,  4 Dec 2026 04:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796387490; bh=QcupTOdYi+8332jenW68q/a/xuEEk/EOp6ymoVYSDYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CvoEIWTg4Da9jYhH/8H7JemAL3v9Nq22vI2VL5XFy2IHbhhqOjQlRO7lq+VMUK9S8
	 dtZJ7qL/R9vFCR9kTIpqiLDKEufBR8SjZguU0UD9kht5AVXG8B5FJNOgWo1MDXy96s
	 0Qd12bdjjiefDcukhiEuD76kt6LFgfA6LTZijLIw=
Date: Fri, 4 Dec 2026 12:31:27 +0000
From: Leo Yan <leo.yan@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 4/7] perf synthetic-events: Split oversized thread
 maps into records
Message-ID: <20261204123127.GB3159023@e132581.arm.com>
References: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
 <20261204-perf_fix_large_threads-v2-4-a6c077f3037d@arm.com>
 <sashiko-outbox-249772@kernel.org>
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
In-Reply-To: <sashiko-outbox-249772@kernel.org>

On Fri, Dec 04, 2026 at 12:15:08PM +0000, sashiko-bot@kernel.org wrote:

[...]

> > +/*
> > + * PERF_RECORD_MISC_THREAD_MAP_MORE means another THREAD_MAP record follows
> > + * for the same map. A clear bit marks the final record.
> > + * Each nr counts only that record's entries; concatenate records in order.
> > + * A map fitting in one record has the bit clear.
> > + */
> > +#define PERF_RECORD_MISC_THREAD_MAP_MORE (1U << 0)
> 
> [Severity: Low]
> Does defining PERF_RECORD_MISC_THREAD_MAP_MORE as (1U << 0) collide with
> PERF_RECORD_MISC_CPUMODE_MASK?

Makes sense. Will respin.
