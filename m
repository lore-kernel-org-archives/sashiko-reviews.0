Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632421;
	b=3Qb8eXbAbDbKR/zCZEp+gPctmR8Vtp0P1ppkysZXUybnbTWAHiOVXe52ZrxmN/z96jTc
	 3guixeo2LFi1JJmpliQEQhWXotA0Hqwa/gSASVSC20Wplo+kFzZugb3s11YzRkCaDoneO
	 fyubajccpbLLkI3mwTEJi0ToXTchSewfJ2K3O4MYN6iePQtQRdB2ISIPYLlyOu6oJggGl
	 wTpItSp6XjvuSK3t7X9dJEHbmK75imnn6MhIBH6F6iZrEoj3O5IZPJQ0974WkmGJ9ONNn
	 N+k21E6GmOKRCxYQD1UWdqL6JJei8z4r2whKDodicVwVJ+/twcGBhMngCBt6ivyrEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632421;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=aMMrTONcYI12Z44B4QyhQbohezyAYUMIAbu6HAfhH+E=;
	b=40NKxdfqT6YaUYWHeh5pEwGWGaxgWhtCXTnHf+7e6ulQOttYLSoBrQ5aQyyqnyS51azF
	 iu2dAAX6aTw80kMBh7c7nV54bIXUSI1b0sRMM9RHOl1hFXqYM04PNc8esz3OHoY3tcWp6
	 YaVFd/eUTcpFk5SATM+HgG2Sy08a/3dMbqavT2rHMUfLsBFOQMYtYz2gtj4ect38/UV65
	 3+9GC/PNg6L6mK+DZSzOlWOYAZQKn4uDkUWCNnlvmjVm7qMOV5uodraHTGqa4sGhx8o/3
	 0lOZW3mxr+GKU9ayVIeC954xGb6fPVZtJXboMjI5BaC4h7I1LfL6gPXk3Yq8S7ljo3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=alORpdSX;
	arc=none smtp.remote-ip=91.218.175.129
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30E606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E30E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=alORpdSX
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xIvHzQwBfLDWsxJ7rs3I0FA2q/BVsvCgq4+GflXZv/E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632419; v=1; x=1797237219;
 b=alORpdSXpmDNarMUd0q7jzXAXO7/RAShtN7SVfrJyjli4IXsCLARiWrO+Lf65L2vqb/yP6qj
 6DNcyxMqzb6HhyPtjyfHNITSggicJ4uBu1a0vxfjazzDBOD6JaFDmV9mQlRrPIX6tlpUgalhAP7
 VVt26Cr42kELYdyTAdNK1NCA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d75bc218079fac46;
	Mon, 07 Dec 2026 08:33:39 +0000
X-Mizu-Trace-ID: d75bc218079fac46
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/3] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-253412@kernel.org>
Date: Mon, 7 Dec 2026 16:33:17 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <3F4BFC40-077B-471D-909B-E10EECE2C637@linux.dev>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-4-songmuchun@bytedance.com>
 <sashiko-outbox-253412@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 7, 2026, at 14:39, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: cross-page vmemmap reads in remove_hugetlb_folio() =
under
>  hugetlb_lock
> --
>=20
> commit 9cfff416383af41ac15dd07bf3323510634916db
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
>=20
> This commit removes the HPG_vmemmap_optimized hugetlb page flag and
> switches callers to derive the vmemmap optimization state via
> folio_test_vmemmap_optimized().
>=20
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index a0f25fbb1a74a..e5c1f2a7e586c 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, =
struct folio *folio,
>> 	 * pages.  Otherwise, someone (memory error handling) may try to =
write
>> 	 * to tail struct pages.
>> 	 */
>> -	if (!folio_test_hugetlb_vmemmap_optimized(folio))
>> +	if (!folio_test_vmemmap_optimized(folio))
>> 		__folio_clear_hugetlb(folio);
>>=20
>> 	h->nr_huge_pages--;
>=20
> [Severity: Medium]
> Can replacing the cacheline-0 bit test here with
> folio_test_vmemmap_optimized() add cold cross-page vmemmap reads under =
the
> global IRQ-disabled hugetlb_lock?

It looks like Sashiko recently added a performance review feature. Since =
HVO
uses a globally shared physical page, and that physical page might be =
accessed
by many folios, from a cache perspective, it is really hard to say =
whether it
is cold or not.

>=20
> Previously, remove_hugetlb_folio() only touched cacheline 0 of each =
folio on
> !CONFIG_DEBUG_VM kernels.  folio_test_vmemmap_optimized() instead =
reads
> folio->_flags_1 (cacheline 1, via folio_order()) and performs a =
volatile
> test_bit() on the tail struct page at +PAGE_SIZE in a separate 4KB =
page.
>=20
> remove_hugetlb_folio() runs in unbounded O(N) loops under hugetlb_lock =
with
> IRQs disabled, such as set_max_huge_pages().  When HVO is disabled at =
runtime
> (the default), that +PAGE_SIZE tail page is cold, adding DRAM misses =
and dTLB
> pressure per folio that extend IRQ-off latency and global lock =
contention.
>=20
> Similarly, update_and_free_hugetlb_folio() evaluates
> !folio_test_vmemmap_optimized(folio) before !atomic, so the volatile
> cross-page read cannot be elided for atomic=3Dfalse callers right =
before
> __update_and_free_hugetlb_folio() checks it again.
>=20
> Gating the hugetlb check on CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP and a =
static
> key when HVO is disabled, and checking !atomic first in
> update_and_free_hugetlb_folio(), would avoid this overhead.

Just complicate the code.

I don't care about this report, so I won't make any changes to =
subsequent
versions.

Thanks.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261207060713.11094-1-songmuchun@bytedance=
.com?part=3D3

