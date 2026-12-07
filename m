Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654000;
	b=hb7S7GdE7IPKakIQPiQEg7f/guO1gkiWnBBfh5lb4jPsz9dcbVfgoog/Po9B+JsPQU0b
	 t1wF76dZWbhtYPBWzVPLSsD0np/3L97VRf0iJPbKMRn1kzccIzKpakSfwMvY4nehODl49
	 6/SWn8/k3cL1DI90qa7dxKkObXYp/ag561mw4ABjfDSDMJn4ciaJIKAcFEF3GSwiAeUSq
	 VV4efb/aQDMPgMA9Iw+msp9uixAwU7r+XXrXw5yn1CxX7y++RSydcyW34gOPcAnEC4YEp
	 47DwLpLC521gwDtVT95wxcYoBY0cRGt05f0xJgEzlfu88oQM9T5AYsiOo/f4E6A0M/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654000;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hJg1I9ifryTDe7m/yiIDgS6bTr4c42NtDdR5wk/dc7I=;
	b=Uf9m5fjjHFqQJpNWGqmPQOAvn4EDdso9ufTRVPmWvCYrGTrCVv+uGucLw+855Zyq2mL2
	 SH9obnfnSCG4VRqvbgr5uQoq8RITa3Mh7NzsQsWVLKK8J8LkL6/UvE77uU+sB8+gCKCwb
	 Bt9tKt4IS+/XVHY3qFHdAlhKjbZbxdbRjGo4es3gFh3OnhOcXVbsoHRgPcdLPFHQIO7LC
	 ESXdCoPV+IRD3NK4SqySyyHpFK3sLj5k1CCHQQz1e+q1RzCW05RZUSZGn9ye7Gohdkwwx
	 5Y1CItKeI7lUnp2I2/jljrcRXwMH6XpMytyRIM941D2V/+JpNZqngE6ghGIe2CJtj2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S9AkikSE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BF40606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S9AkikSE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BA2851476;
	Mon,  7 Dec 2026 06:33:16 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 274293F7B4;
	Mon,  7 Dec 2026 06:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653999; bh=hJg1I9ifryTDe7m/yiIDgS6bTr4c42NtDdR5wk/dc7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S9AkikSEbyK/QdHd2jpm4csdEpC15YpbG9Axn4QW0k2gZ/5EhGP4hKQKoCX7dvJWZ
	 1/q8vdEeYIl3gAaBl94XFDD2l9RaZUwMYjHh76M19n4vHVC6SMb9lGaD9QAw0kZJLm
	 lfAfHOhx8RpGkoMwcAz69khlHzGbfLcAdJF14HyI=
Date: Mon, 7 Dec 2026 14:33:17 +0000
From: Leo Yan <leo.yan@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v3 4/8] perf stat: Release the initial evlist before
 opening the session
Message-ID: <20261207143317.GK3159023@e132581.arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <20261207-perf_fix_large_threads-v3-4-7d7f40389d0d@arm.com>
 <sashiko-outbox-254044@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254044@kernel.org>

On Mon, Dec 07, 2026 at 12:45:23PM +0000, sashiko-bot@kernel.org wrote:

[...]

> [Severity: Low]
> Should the Fixes tag cite ba6039b6c8fc ("perf stat report: Add report
> command") instead of 2b87be183bca ("perf stat: Avoid evlist leak")?

I’ve considered this and would stick with 2b87be183bca. Changing it
would complicate backports to much older kernels.
