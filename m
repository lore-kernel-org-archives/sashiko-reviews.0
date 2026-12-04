Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343784;
	b=4qIFNAc7lsFOy5pPh/Bv+GucvSbzD/+vb6zYZJ8f3hbaU2ir2Jw+r2s8Y1PIWBjLOTqa
	 wJC4Pt/y41CzZAywvx8+FHU1uxZFj7ypcfoK0U1YsHLazytDU0X3X16StygzQobmMFUQw
	 s+lHFYFiw/LDWp6jZTKpeuYo0aMtA9s8FzoeW+UVQrISQLeDZAyRmhKGFTg1jjpbojh2B
	 85Qsvtlqai6/0Q96aS7uuTwOrKvbGCbh1nZR2n6gsnSBTjhR3WOAHr3SApMz3ynCAdbgn
	 HJUB6SxSlp9BKrTa8QRP66J8zASqfEI6OMkzWMGjsrD/mXoiw3t91TJPnVcWYZuQJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343784;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=7uzK0jRNos2bph9a8D/CnOztjtp94FaUlL1BiWXxnf4=;
	b=xQ96mRhMJ/CxlLsuzmw1MG0X78hnvaBqKtdjmkSBfhIIcUhiMcZWM5KtYSE8Ande2mtO
	 lu9DQ5LVWr9HklkFsbnbMB96qCF6IZfRf/yr64kWKcsFSO1QsmO0xL+Vmk1EmujAGv5/p
	 szBKAn3wNXwpnooa0HYs37GoPNbmDXZsNUIt27AFtO9bjHPMP6bWu5CJwp1YNP5roPvdK
	 nrteIrfnJOUwYBkWGaQeEerXiZQ/lVjINe1WPYDxx6vDvn5rAwVRb3q9uHVhlZ1xFRYW5
	 o2UnFmV1kFMVHrbyhu8q+p0lHSuu3EJyOBnzr8sdcSJcibrXUTRp1fp4DRbNQBWdb/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNwfhltl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E829606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 00:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNwfhltl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72991F000C2;
	Fri,  4 Dec 2026 00:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343784;
	bh=7uzK0jRNos2bph9a8D/CnOztjtp94FaUlL1BiWXxnf4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZNwfhltlXzx7zXpnqkQSDkB7F6/Yh/zdf7xfBhWvUkSbveIkYUT7264dNvhclQxwf
	 IB3GshAOYkzSw2vIii/OIebaLOMN0ATuvbCpBqzc10/3uGP8rNyjrw3ByeTQQOa7jr
	 lddpqBHQrwLOCc36Y6iEiql9nRN8g+XdAe/ux0oHCQR/pEyTkJQ92QBm8x01WTBsXZ
	 C7CEQAdCzrC98/WuEnKgmiW4ZWJaAyJv3cPDC1JqgF+xD0bbv/tW5q9JYZpEIOYdwP
	 Avp2+M0xDRN4UywGboGHP8hIoZtFTQqaeE1uARZnxwHocVpJvTGa3+WRInTWnX9QxU
	 WSKUS/yXpqsRw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 253E7780043;
	Thu,  3 Dec 2026 19:23:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 19:23:03 -0500
X-ME-Sender: <xms:5gcSa2pDmnHb9pS-Y_8Eec6GX1Y7J7omr5GybU2iRod_8Avt3BfkfQ>
    <xme:5gcSa_fDhuT1MyyPnyBw1da_1KFSt919bTjsEX-p7KaO50fJv3J2dsguJ8k98kg3B
    Fq2IFCiG0_SxDegfsOmkHsDwqtEgF-YmSDn8msyn6MICi0q9ki5VM2Y>
X-ME-Proxy-Cause: dmFkZTGQ+vHtzDaBWeuBdgQY2lWcl/3C/FrpGmZgNSghM7f9dtClFnU83AMhqy5XzEdRhb
    BtgqR1pngAUB4cBvpGbi08x5tMX4ZYJNOjBrac6HNaT70uc/2cG0pyEvdR0u2N2YdT8bhH
    CE/QoQceFEwOUnhO0GPX9Ymk+fa+tfAS0PywglTZynUwyVIALRLtKFhiar/LAa+wEjHI4R
    9J56Mcs36ZyTbhelkFuC1YqgcGL1bAofnn26hRd6yIR+WOZ0GDbzqhl6LR4EARfeXDpjUx
    uCAQ9n4zGk4TX3fV9vWZ8BUXbjWVioNgD/BQGSBEucVqBQ9vtlK61o8ipW302+bucNHDn2
    pSWiUKagvXzrKe0687yeKtJmnUXZn5Fsz8AIRhFtjMLzZxQKR9DSlQrYw3Ur08vsnseXYU
    0nmdJwyH+UBcOnLE0UUzcogFPcIj3UWJWhAg7xR5M9ed1YTInP8wIKEaPhmut/4JPvnS6t
    83qGT7GAkmcJHnI9hNp0reHNlRaOdlE7Mvkr5ezUw66XK9OU+09JsjPauLFTUBjw/oI4AJ
    5np4QUs1ch3q5a7Gs6ouRVh+Pz3pq2jalvf5OMFgF5PACNDlt69i+OsWXgrmgZt/xFMQDz
    zcFFIlZGPjpUZT8rIcnAafU2b0K1ltyJp8prElqoGg4mxLy73OV0jRaoI9YQ
X-ME-Proxy: <xmx:5wcSa6_lkkFxboh_49maMQ7UHxfS3_8S7DCwo866DR6bm2BBbGXmOA>
    <xmx:5wcSa0sjJNqIlesNqZ_hvQ-XauU1UwU33cNLt50C18uXlUfwdleiPg>
    <xmx:5wcSa2r3ehRtQCQWaqXAOF0DOyEBLZLxmpOiSZJAuDpdZ5huOCrvZw>
    <xmx:5wcSawqSFBWja23kWURBp87bQSYPxLUjnIoMkNhKaiDmijRB00f2kQ>
    <xmx:5wcSa9Z68kRDwL1nNmVJP-HVGL6QZLvveq2UBRFFk1JNiaJQ5O7qQjNn>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id BD556F6008B; Thu,  3 Dec 2026 19:23:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQxvcQjYGZiB
Date: Thu, 03 Dec 2026 19:22:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Muchun Song" <muchun.song@linux.dev>,
 "Oscar Salvador" <osalvador@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Hongfu Li" <lihongfu@kylinos.cn>,
 "Naoya Horiguchi" <nao.horiguchi@gmail.com>, linux-mm@kvack.org
Message-Id: <1796337278.1.9.35@kernel.org>
In-Reply-To: <sashiko-outbox-247732@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247732@kernel.org>
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes on free
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 12:29:20 +0000, sashiko-bot@kernel.org wrote:
> Can this free a healthy surplus folio on another node when folio is
> hwpoisoned?

With this patch, memory_failure() no longer recovers from the error in
the program below.  One more check fixes that:

-	if (h->surplus_huge_pages &&
+	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
 	    h->free_huge_pages > h->resv_huge_pages)

-chris

// Is the healthy part of a broken huge page still saved while another page is
// reserved?  Needs root, two NUMA nodes (numa=fake=2), nr_hugepages=1 on node 0,
// and nr_overcommit_hugepages=1.
#define _GNU_SOURCE
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <unistd.h>
#ifndef MADV_HWPOISON
#define MADV_HWPOISON 100
#endif
#define SZ (2UL << 20)
static void bus(int s) { }
static void bind_to(int node)
{
	unsigned long mask = 1UL << node;

	if (syscall(SYS_set_mempolicy, 2 /* MPOL_BIND */, &mask, 8 * sizeof(mask)))
		perror("set_mempolicy");
}
static void pool(const char *when)
{
	char l[200]; FILE *f = fopen("/proc/meminfo", "r");

	printf("%s", when);
	while (fgets(l, sizeof(l), f))
		if (!strncmp(l, "HugePages_", 10)) { l[strcspn(l, "\n")] = 0; printf(" %s", l + 10); }
	printf("\n"); fclose(f);
}
int main(void)
{
	char *a, *b; int fd, r;

	signal(SIGBUS, bus);
	bind_to(0);	/* a uses the page of the pool */
	a = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
	if (a == MAP_FAILED) { perror("a"); return 2; }
	a[0] = 1;
	bind_to(1);	/* b reserves a page, which adds a surplus page on node 1 */
	fd = memfd_create("b", MFD_HUGETLB);
	if (fd < 0 || ftruncate(fd, SZ)) { perror("memfd"); return 2; }
	b = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	if (b == MAP_FAILED) { perror("b"); return 2; }
	pool("before:");
	r = madvise(a, SZ, MADV_HWPOISON);
	printf("memory error in a: %s\n", r ? strerror(errno) : "recovered");
	pool("after: ");
	return r != 0;
}
