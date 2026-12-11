Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992935;
	b=LBn/1Z4FBGAEDNxyiwz6s8rQsrADMQ5cmobXjmTVr41EwBvP1nRRL2XCSBKuSIzMcuZA
	 cIv+HiqMjW7mnc2h7hl0OTGNRE/nwIqVZV3ZUMj6W2erg2inzBm+yX73FyfsgPBp1BO0D
	 Sw0x81FGyrISO4DnW46//tNqnPPbnylPYNcdcx/sSwzNQ2pITqQdjqSXA+1GcxEpKdAGd
	 gYIckSvsgWP37Squbbalwah12GHVIQyl7QwaFFTb+rLQtCna2zqrg+NX0LglTPgqJlkf7
	 o20E+HOFyulcYkkPB6MK/rWW7Cv6FfgTq5lykX0QFlWURotCaqub1JrQMC9B1/sTMsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992935;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=HLnFDN7zMWJ0gx4vBIBB9Vd+nFDJ7YuVmxCxtUiV+Lw=;
	b=4kcjv37pVn9CM1TaWNjYVqloYpZFjTjzY2rXbidCbYoABASprLeCMxQBTeBu/VDQec+z
	 AHUHBdcc4Xbo22jsvjllaU6bZl7hiovr5ZTmimuEq/AocrpvqKthsbWLh93DeeIgOQ/Sy
	 n2qlaIZnnIpKgEoUXnyk+ViLo4g88hSfH7CIqgS8ucdBe0FiGluls63r7jGOIcg7ml/E4
	 3BZpXbeGpQpJv5zSJAP+Yd07WBs8AAN6hc8jy9Oy/3I/UylXB+wrF+gvapZA3537aUEjD
	 l7DxrK4caMNtA3LN9+Z2ZYIrB0n5eNclIogEXtMVGftlfj6m3qKYnqd5gl+RxqCvuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sD4yP9P8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3105D606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3105D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sD4yP9P8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 68ACC1476;
	Fri, 11 Dec 2026 04:42:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 54E313F632;
	Fri, 11 Dec 2026 04:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796992934; bh=vMxwiAkqFUpSA8pK/Md9k7xtGQq5ZviGTJ4eGCdKUD0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sD4yP9P8yc6Obeib48YjOoLjh+PWJIOTHl8UZedXhiDSsNVX+1eqwBD2MrJwxU9Ei
	 w9CvgfFADyHFfAdkOmnJzyXRv2ZLHbLYZVFdlQCqWANkL7s20qH7HAYxgpmNgw5NwI
	 ojEj7X2anT9B99mBZtXSmYXgXF08k36p+7DCK/Gs=
Date: Fri, 11 Dec 2026 12:42:08 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH v2 4/4] selftests/mm: add a test for populating a page
 that cannot be read
Message-ID: <axvvoD4uk4v2fif-@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
 <sashiko-outbox-262963@kernel.org>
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
In-Reply-To: <sashiko-outbox-262963@kernel.org>

On Fri, Dec 11, 2026 at 09:09:41AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/mm: commit message misattributes retry fix to previous
>   patch
> - [Low] selftests/mm: check() reports EXIT_SETUP as test failure instead
>   of error
> --
> 
> commit 15299762538ab553714fa5ba54d577794ee25c4d
> Author: Harrison Crosse <harrison@crosse.dev>
> 
> selftests/mm: add a test for populating a page that cannot be read
> 
> This commit adds the populate_eio mm selftest, which runs a minimal
> in-process /dev/fuse server whose file fails reads of one page with -EIO
> and checks that MADV_POPULATE_READ, mmap(MAP_POPULATE), and mlock()
> terminate with the expected results rather than hanging.
> 
> > Without the previous patch, the mmap(MAP_POPULATE) and mlock() checks
> > fail this way.
> 
> [Severity: Low]
> Should this reference commit "mm: gup: handle fault retries in
> __mm_populate()" instead of "the previous patch"?  The immediately
> preceding patch in the series is commit "mm: gup: make mmap_lock
> acquisition in __mm_populate() killable", without which the retry fix is
> already present and both checks still pass.

Okay. I'll reparse commit message.
> 
> > diff --git a/tools/testing/selftests/mm/populate_eio.c b/tools/testing/selftests/mm/populate_eio.c
> > new file mode 100644
> > index 0000000000000..1099bd7eda9dd
> > --- /dev/null
> > +++ b/tools/testing/selftests/mm/populate_eio.c
> 
> [ ... ]
> 
> > +static void check(const char *name, enum call call, int mnt_fd, int expected)
> > +{
> > +	int sig = 0, ret;
> > +
> > +	if (!server) {
> > +		ksft_test_result_fail("%s: not run, the FUSE server was killed\n", name);
> > +		return;
> > +	}
> > +	ret = run_call(call, mnt_fd, &sig);
> > +	if (ret == RUN_TIMEOUT)
> > +		ksft_print_msg("%s: no return within %d s\n", name, TIMEOUT_S);
> > +	else if (ret == RUN_SIGNALED)
> > +		ksft_print_msg("%s: killed by %s\n", name, strsignal(sig));
> > +	else if (ret == EXIT_SETUP)
> > +		ksft_print_msg("%s: openat() or mmap() failed\n", name);
> > +	else if (ret >= 0 && ret != expected)
> > +		ksft_print_msg("%s: %s\n", name, ret ? strerror(ret) : "the call succeeded");
> > +	ksft_test_result(ret == expected, "%s\n", name);
> > +}
> 
> [Severity: Low]
> Should EXIT_SETUP report an error with ksft_test_result_error() and return
> early instead of falling through to ksft_test_result()?
> 
> do_call() exits with EXIT_SETUP when pre-test setup fails (openat(),
> non-MAP_POPULATE mmap(), or die_with_parent()), so falling through to
> ksft_test_result() reports an environment or setup failure as a failure of
> the behavior under test.  Note also that die_with_parent() exits with
> EXIT_SETUP, not just openat() or mmap().

Fair enough just change with ksft_test_result_error().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com?part=4

-- 
Sincerely,
Yeoreum Yun
