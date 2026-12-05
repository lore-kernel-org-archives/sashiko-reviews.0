Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446261;
	b=EEXWHMyRHKrJm64lrzSChooKI6KOH9UvnROIFguC4keO3d3p2eeKFQ7OBkCd63dWAj+A
	 J9WnzMIpufIMDdG/Psz4ECgF17Z59IsxQ1EUTErKFAgColbQHZAuI7UuysbXehFYSeuc/
	 JcfC4GQ3JSdEutNqrwpkgkXDgw/eM3ik2CfUHLxi4tJzmlXInDoxYDl8gRbc/NOaVN+Kr
	 VAbtaY7F9ByMb/7mkYCY4Z36V9Aps9LAWghiwvhEFm2xsMHkcuUxRyqNV4Pb57VXJGOE2
	 tcwllWyJhKJWey6bmiCS1JRMlfOILQrFctLTpq4BWubqCU/eYmeJ6G4qFttuOiPcBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ONVZ92S45nLuGTAU0aNQl1xZIOLCjoOeWujHyXIgnxY=;
	b=HiCUw1bpsVIUv07yDZOGaT1P+rX8iCQWfA1UTBIB+FFcewk77Fy/SBmrenkwqQdM/+8x
	 dtXex9LTVL6/QlxuBpDetovbQejPDVtOUBgXovne32vLsE0bC1e6uZYyyqkNqpxqY7Hnk
	 u/sB+giSlGcKCZBcAvcR/9aH70JpamsW59vMwynkNBD7oR3yu3Am9bLqTW1PBwAApMFD9
	 YtB17019d8Rmf/W6u8u9E7ay/LEdM1tanlcdFqV2+5Xu+TAi/iIYk/F6YbltPOIYTx+90
	 ZVe6BbeWSwL9RIMosJE5C6E/XgikESlarM6+Y5q8f9xWpLMD7uQywtirrQWWHaAO90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nZ+niAtT;
	arc=none smtp.remote-ip=91.218.175.153
Received: from mta0.migadu.com (out-153.mta0.migadu.com [91.218.175.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2474606A334
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 04:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2474606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nZ+niAtT
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=rbYPSN4C0dxCtfz7JP8Xi5tJhN29Ap9bYg/0LBNC+pg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796446258; v=1; x=1797051058;
 b=nZ+niAtTsunQOYNLETHG453XUHQWQsMRP7qugo08+bUsc5QR6BK0wI6mrb1RZHTjNsR1bSnD
 deKVlNthvpa2jtv97UBmQfixxfPyYmXQTL+t8dRaaLYVi5FKF+VDabFB7+47X/bvE+2vFOuJEiN
 jYoFHZ2G7kgHRFT4pHx3Ea7w=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 866b2e08b93ce4ae;
	Sat, 05 Dec 2026 04:50:58 +0000
X-Mizu-Trace-ID: 866b2e08b93ce4ae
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
Subject: Re: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD
 overrides
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-251034@kernel.org>
Date: Sat, 5 Dec 2026 12:50:37 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Chris Down <chris@chrisdown.name>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5A9EE026-3EF6-4013-B77A-F5D53E705D5F@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-6-songmuchun@bytedance.com>
 <sashiko-outbox-251034@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 5, 2026, at 12:01, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] powerpc/mm: generic vmemmap_set_pmd() triggers =
DEBUG_VIRTUAL
>  WARN_ON
> --
>=20
> commit a9504cd665757ddc46e5e09b6e4346110cc1bfe2
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> powerpc/mm: remove radix-specific vmemmap PMD overrides
>=20
> This commit removes the PowerPC radix-specific vmemmap_check_pmd() and
> vmemmap_set_pmd() overrides in favor of the generic helpers in
> mm/sparse-vmemmap.c, and drops the per-PTE ptesync in
> radix__vmemmap_pte_populate().
>=20
>> diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c =
b/arch/powerpc/mm/book3s64/radix_pgtable.c
>> index 63f369d296b47..f8217de00bff3 100644
>> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c
>> +++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
>> @@ -978,31 +978,6 @@ int __meminit =
radix__vmemmap_create_mapping(unsigned long start,
> [ ... ]
>> -void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
>> -			       unsigned long addr, unsigned long next)
>> -{
>> -	pte_t entry;
>> -	pte_t *ptep =3D pmdp_ptep(pmdp);
>> -
>> -	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>> -	entry =3D pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
>> -	set_pte_at(&init_mm, addr, ptep, entry);
>> -	asm volatile("ptesync": : :"memory");
>> -
>> -	vmemmap_verify(ptep, node, addr, next);
>> -}
>=20
> [Severity: Medium]
> Can removing the PowerPC vmemmap_set_pmd() override trigger a
> CONFIG_DEBUG_VIRTUAL warning on every PMD vmemmap mapping during boot?

You're right. The bellow diff will fix this issue without affecting =
other
architectures.

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 2dc0b3533c3e..eaaebb9746b5 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -434,7 +434,7 @@ int __meminit vmemmap_populate_basepages(unsigned =
long start, unsigned long end,
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
                                      unsigned long addr, unsigned long =
next)
 {
-       WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+       WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }

 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,

>=20
> The removed override converted p with __pa(p), whereas the generic
> vmemmap_set_pmd() in mm/sparse-vmemmap.c calls virt_to_phys(p).  On
> PowerPC, virt_to_phys() runs WARN_ON(IS_ENABLED(CONFIG_DEBUG_VIRTUAL) =
&&
> !virt_addr_valid(address)), and virt_addr_valid() requires =
pfn_valid().
>=20
> During early boot in sparse_init() -> sparse_metadata_init_nid(),
> __populate_section_memmap() populates vmemmap before
> sparse_init_one_section() sets SECTION_HAS_MEM_MAP, so pfn_valid()
> returns 0 for p.
>=20
> With CONFIG_DEBUG_VIRTUAL enabled, this fires an unthrottled WARN_ON =
on
> every PMD vmemmap mapping and panics on boot when panic_on_warn is =
set.
> Using __pa(p) in the generic vmemmap_set_pmd(), matching
> vmemmap_pte_populate(), would avoid this regression.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261205032627.4745-1-songmuchun@bytedance.=
com?part=3D5

