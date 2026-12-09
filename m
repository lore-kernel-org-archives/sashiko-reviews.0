Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797679;
	b=CHggoSaijzZyWSBjls63tyDXZrH8siBBXuYogRy3UfhwguzA7rP0X+vlaDMjd3zvBM5s
	 UdzXua+NqU/hYGjC/0JdusagZ6UlEvs4ialV2QwGm3bLEro0J5Qwp+L2bNOHegwALQbyY
	 3OiqITWiz0QVDVrD3dT/LRhI0PwXIXmjHVbP4gStgOf9V3DFzaYHT9hBDvS85VXsWehY1
	 PL4FQ6F2etnkI79a/UMAVy9O3v5z5ZKZywdlW/2osdeYeePmmtHds+5sqkPRNcQxqKDXK
	 fnFcbsXDRZxGgdM52qZSh+HgmC372DfAiCp2SkdFPDPZgL2K0eSaM5ObClDU/SlZ70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p8P5h7RuTgvKdn5htjFA5I0xmXktcNqxNV9jUYY7lts=;
	b=EiUgdxWWn1akQT7ibATZUTlnTWBUzb58dtkcDv81ZpTrhVjD2WTbgYn9iH5v1MQq/g5g
	 +IrBdhUh06bYITtsDFBiE3i0EsNKFLpbUPL7EkdgxvYq1cTqkRnpEBkkr/noMhB/R+gdH
	 Lz/PQ45gyaAFxOqL9AwxLff5/DddgDK+DCedt/YzKNQIZaBUouVkWZmQ7iOBDxUd20Gc4
	 irScCuNaQAorBLc77k5uUlJ+7pYAaUpFojPkPmC03b0pZKpGOg6/lOt9L8YuYUS8pPPgb
	 NrTjcoRrj+fLCpZOy2diJKMXACtXamOUmuQuLr9bBuDLXqBQXebryQPczbpmKrf7spQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zc3p9R+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17384606A335
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 06:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zc3p9R+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0FE1F00A07;
	Wed,  9 Dec 2026 06:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796797678;
	bh=p8P5h7RuTgvKdn5htjFA5I0xmXktcNqxNV9jUYY7lts=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zc3p9R+3mUhvMtSqgleW8scMTeijVL5DhbMYiga2PBv+n1cifWd7RssTlYtEotoSU
	 teYuLp7PFamUFG6miMHI78KpVNswbyOTzZOKEUkB4Z6vYr7nYDwRbqDjZAA+sYxZHf
	 c+epZXq+1fw1VCmu2wWIER68a+fZh4fBJFby1fbc=
Date: Tue, 8 Dec 2026 22:27:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Andrei Vagin" <avagin@google.com>, "Shuah Khan"
 <shuah@kernel.org>, "David Hildenbrand" <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, linux-mm@kvack.org
Subject: Re: [PATCH 2/3] selftests/mm: include linux/mman.h in
 map_fixed_noreplace and mremap_test
Message-Id: <20261208222758.aeeea8afec676723701006b1@linux-foundation.org>
In-Reply-To: <sashiko-outbox-258110@kernel.org>
References: <20261208234322.886919-1-avagin@google.com>
	<20261208234322.886919-3-avagin@google.com>
	<sashiko-outbox-258110@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 06:21:56 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/mm: missing Fixes trailers for glibc build-fix commit
> --
> 
> commit 7a506c5b667375056dbd14abcad6fc1191593f9d
> Author: Andrei Vagin <avagin@google.com>
> 
> > selftests/mm: include linux/mman.h in map_fixed_noreplace and mremap_test
> >
> > map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
> > MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
> > versions 2.28 and 2.32, respectively. The tests fail to build with older
> > glibc.
> >
> > Include <linux/mman.h>, as other mm selftests already do.
> >
> > Signed-off-by: Andrei Vagin <avagin@google.com>
> 
> [Severity: Low]
> This fixes build failures on older glibc.  Should this include Fixes
> trailers for the commits that removed the fallback define in
> map_fixed_noreplace.c and introduced the uses in mremap_test.c?

In theory, yes.  We do want -stable kernels selftests to work well, for
the kernel with which they were shipped.

>   Fixes: 0183d777c29a ("selftests: mm: remove duplicate unneeded defines")
>   Fixes: a9cc9c345655 ("selftest/mremap_test: avoid crash with static build")
>   Fixes: 7062387ed690 ("tools/testing/selftests: test MREMAP_DONTUNMAP on multiple VMA move")

In practice, no.  glibc-2.32 was released in 2020 and our oldest LTS
kernel is based on linux-6.1, released in 2022.

