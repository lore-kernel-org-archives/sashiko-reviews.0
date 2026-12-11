Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956628;
	b=b+TkoNCp8LaPF5TNHgLzFqlvf3569IgUvig0BeHK+keaImDNbWRXmkZbMfCkc02fsGFH
	 1wb/KUmH0RPqqkeZNRvtyyIRzgpadAexzoQFcoXCXrB9C07uWnjlH11RaeQIj98ZzZmu1
	 wNh5TthfH7HSxqNY7higFbeS4tdoMoQ+yUj2raqPF0h5IS5JhzFxtffU0oxtSRktsKEDv
	 tOSdKTa1+Jw8E5XJ9jbnV6D5KQntSPA/LQdxgYAII4CbIVhM+18vuHr6dZiDTwbUPVoqC
	 3SUBwzv5kRJkq8OMhh1U24onGeEc9+HPIVzPG8b5rVYqfvPH0h1iDfq5yLg11gZAWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956628;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=E56gMZr2tp716LlHSaF3yBLzsT5pRUQWjDOQd9KgrWw=;
	b=YpVqxNJQS9eEdxK9nk2aH5eJ54SxlNXIAtqtzVX1cnA/cOaYIQ3KbS0S5j1+Zbs/xnZn
	 +xfyBou7ki+nG1dmSYJ/c9Cb6IrcoF95dsTEw/gKvK2QJtQ+Siz8lId/SCkSQYr2m69ZW
	 X4t5vYu8Ys0L44KoyOFtz4QIA1VdTM1J8N6rpEjJfGV234561GehBlLGaS8qvLSfOZQh5
	 Te3NLsZMuyado+l4grjxf8DwDBY5EmESOvraYk3wO8w4Ew3d/zcWKKraFpfKqPni7bmoM
	 0/ANoR0ALM/NKqaZ1Nu/uhRf7CG0rUuwVr2fsVkEGX1+OcrE3QHnYkwBqYLoiYWPppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j4oKXpsZ;
	arc=none smtp.remote-ip=95.215.58.112
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A02606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 02:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j4oKXpsZ
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZV1LAVi0A5ki4MEhkUEKhrE8kOD70eGF9GNtTjW1SNY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956625; v=1; x=1797561425;
 b=j4oKXpsZ6PhBb8VY3OwdpgKBW/SMLHY6NT8X9gtIHHgtdg8P1bapiKTRmX4KAxvHJbLDN8OW
 N/OgCXq7qTFTm5OrQc4a+Xm5Sgfc7GHAQ1St9Izk9I1JWV6X0iXmALLoE8wlRLgOdRcQkHvSMUM
 Jrt3sGGq+xTdnrZgcWbcfJvA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0368920ae24b5afc;
	Fri, 11 Dec 2026 02:37:05 +0000
X-Mizu-Trace-ID: 0368920ae24b5afc
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210124226.101196B24-hca@linux.ibm.com>
Date: Fri, 11 Dec 2026 10:36:50 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 sashiko-reviews@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5514D74A-10A5-4827-BC52-6D4B43F2DD57@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
 <sashiko-outbox-261060@kernel.org>
 <20261210124226.101196B24-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 20:42, Heiko Carstens <hca@linux.ibm.com> wrote:
> 
> On Thu, Dec 10, 2026 at 12:36:50PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>>  after crdte/cspg
>> --
>> 
>> commit c91886297d70d1f258d3938885b0f8c74d74a0f5
>> Author: Heiko Carstens <hca@linux.ibm.com>
>> 
>> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>> 
>> This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
>> implements vmemmap_update_pte() and vmemmap_update_pmd() using
>> ptep_replace_kernel() and pmdp_replace_kernel().
> ...
>> [Severity: Medium]
>> Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?
> 
> It does, but this is accepted in order to keep the code clean.

Make sense.



