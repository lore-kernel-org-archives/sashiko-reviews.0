Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783363;
	b=kO+PYcL/P3o2uJ3qfPpSPLlr7PYJ9fQk4sXGkxG3KZbylS72n1tn/zM6U9xvNHiUj1yL
	 IR17PnHecDRQT3etqAzF5UzsF+7TGPMncodruWzifCM3aB7R6oOUuPXSlwwxPuQTUHm9o
	 SDzSYPg0n23Aio3yr7pzoTXNpAS4slcfMF4Ej8J7vqmY6sZgS4an62jEksiP6I7NH/xcq
	 3+EeQhgxe14f1AbXPgJHrn14ucWUkUlwqk4H0PkNpn3ViCdDlINXgjDM96hpDueZggSy7
	 dGqsKCi73EieZSLfcbn3bxeDTdKojCYll3EeDfAqm4MMHSLZcJB6G4h5zhmd6rPOfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783363;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ZjVjtKJvYqJ37YSGkXA6/FDRmfeD1p52YePldTTs5ew=;
	b=R9cFovhVGzzs3seiiQJkxqclx4X9BjFnaAbZejdaa5deT3umK89P0xTT5sk0vrhaKaC9
	 N5AqTGHIQ1SvUSwoKFhL+p0k/8n2twp6FLUf4FyVNTCr+Bvsp2+E1A3dBrbmIe1a+IBvA
	 BsM/uYHuZtThNVncvJElbgAB4PcCwAW0O+ct3zOG0bKRanBfcv+8lt1gxfBT3dTNXghdK
	 rIVH/v8fC6da9HE/WQzkAxwrFGmrb+a08LC2R02eLO/4kzsgCmSIwmkxBbotefqm+xXog
	 xxcx4adJt+1WoX98Al3cg4zyU5fbx8gHdhR00gybHwHaZg0JlaVpXovfpppZDQYD8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mx24D9fY;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A777606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 02:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A777606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mx24D9fY
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gwvdT4/9/rMhRjRoAO2qTRIwd1lMMeQwZxvdAcD9wSc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783360; v=1; x=1797388160;
 b=mx24D9fY+yt9ztphqwVLQ1G0sX0NkPPmL11dhxb0EAGJ9dEaVbAkKWYLWoHc4e2NDKgVoN2O
 iadJZs4st3GGBZx+uTLHrQRfAjfic74phd1P/wOY11dEqNaux3qaGwS1EgmQ0rojFIQoWCP/xyN
 ueUg1/poygsRcZm7yY0EuLyY=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ea39f9c6386df981;
	Wed, 09 Dec 2026 02:29:20 +0000
X-Mizu-Trace-ID: ea39f9c6386df981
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
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-257883@kernel.org>
Date: Wed, 9 Dec 2026 10:29:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <A6551D6C-E468-4B32-9E43-615CD0F4C336@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
 <sashiko-outbox-257883@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: document locking context for arch_vmemmap_replace_pte() =
and
>  _pmd()
> --
>=20
> commit 516ebddcf0ca81b19e74d12159882e4a56d09676
> Author: Heiko Carstens <hca@linux.ibm.com>
>=20
> mm/hugetlb_vmemmap: add arch hooks for live kernel page table =
replacements
>=20
> This commit introduces overridable arch_vmemmap_replace_pmd() and
> arch_vmemmap_replace_pte() macros in include/linux/pgtable.h and =
switches
> HVO PMD splitting and PTE remapping/restoring to use them.
>=20
>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>> index 66d369870a740..654486210ad6c 100644
>> --- a/include/linux/pgtable.h
>> +++ b/include/linux/pgtable.h
>> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct =
*mm, unsigned long addr,
>> #endif
>> #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, =
1)
>>=20
>> +/*
>> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are =
called by
>> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page =
table entries.
>> + *
>> + * Architectures that do not permit direct valid-to-valid page table =
entry
>> + * transitions (e.g. s390) must override these macros to perform the
>> + * replacement correctly.
>> + */
>> +#ifndef arch_vmemmap_replace_pte
>> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, =
addr, ptep, pte)
>> +#endif
>> +
>> +#ifndef arch_vmemmap_replace_pmd
>> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) =
pmd_populate_kernel(mm, pmdp, ptep)
>> +#endif
>=20
> [Severity: Low]
> Should this comment document the locking and execution contexts for
> arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

No. Please ignore this. I don't like this suggestion.

>=20
> The two hooks have asymmetric locking contracts that differ from
> set_ptes() directly above, which requires the caller to hold the page
> table lock.
>=20
> vmemmap_split_pmd() calls arch_vmemmap_replace_pmd() under both
> mmap_read_lock(&init_mm) and init_mm.page_table_lock, so overrides run
> in atomic context and must not sleep or re-acquire
> init_mm.page_table_lock.
>=20
> vmemmap_remap_pte() and vmemmap_restore_pte() call
> arch_vmemmap_replace_pte() via walk_kernel_page_table_range() with =
only
> mmap_read_lock(&init_mm) held and no page table lock, so concurrent =
HVO
> operations can run it in parallel on sibling PTEs in the same page.
>=20
> Documenting these contracts, and that callers still handle deferred =
TLB
> flushing if an override does not flush implicitly, would help prevent
> sleep-in-atomic bugs, deadlocks, or races in future arch overrides.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261208133219.1559914-1-hca@linux.ibm.com?=
part=3D1

