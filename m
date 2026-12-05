Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446067;
	b=u86cVS5Pok2yoqtJGsI3d8hXUl0d0I2lHgN6hsO7dYmLCKw3EwO9VGfq5A/aRNiaIPUo
	 kvwpT1L43cvYcDDYTn7i5xHA4dvt58Ys5p9HjPZ4fjfI0Gvyk65ZFLhS2GD3F3K7CDBrT
	 MkluYbZb6LftPoDa3ZFdZ053UUdm9O6kkBrLEi0vtX+PmXkj/6b5EoOBntRsPzPV0vE0q
	 vNlNbVFeYw5eLCnWsizWh5BTTC7xh77RQz4I4JE/WV5aM4W8FOTxXCH2vCr27wzBi7Yf5
	 RJARMT0CT0TL7G5R7zLiXcPs2d9Q8BlJqmhcE1BzRGGS+Gv9DkABl3ApXdXFsGralTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446067;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=4PaQuSZnE+42tj2yjB6bC+bUCHWGLCQ4ADztVYX6XSk=;
	b=M75ZGdO9gm1QJ3HkS/WvjANcoOP1lIajtLkU+4TKeSQqK35++V2CjyqqiBqb+bxnntrT
	 jMKxNKQF+6P4DDB27aFoUTqGKYPMLOcabsCX1C4f4qbO8h8tBmL7WF6pd7CoI1dO2H1Z1
	 QSL6OjJ3/T2Jtju/W1Z8Yg7Kz30iwXI3CZY+vhunYG4NUG3/Tjtgpa7ElNv9CfssHnnHf
	 wEEaxHo/KI2LhLVKyPvyvwnjBx/sgfIJoCBrGqTUD4nD0YR9yHWdtKHL3gxWC20tk3DRv
	 j79rNjunH0FmXSZhx8tIpyez3Zzrbkywd5W/xlHr9ixJA6YLOtQgzmkgom3tD78aA7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GUVwWhit;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8A9606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GUVwWhit
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BKICsEHMzChydgQDoP3iDniT4oGisoRFzVJ+i3X5FBY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796446064; v=1; x=1797050864;
 b=GUVwWhitT4NUsQgwCmjjSseIU8JRyYSbJFDFojpSf5BIQRDh+wrvx23C2zya3KjBCQEvUTv1
 EvawjsSwgOqIvzI2Tua+0m6NewMbALfOSjSTNOVO/BXZDiItPxNot00YFIuIT60pGAoFvsTK/yp
 mRq5QLsRs77s4jlsBpUb5gMo=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 56c307d52ceba04b;
	Sat, 05 Dec 2026 04:47:44 +0000
X-Mizu-Trace-ID: 56c307d52ceba04b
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
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning
 sections
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-251033@kernel.org>
Date: Sat, 5 Dec 2026 12:47:24 +0800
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
Message-Id: <0E9804EE-AFDB-4FA0-8107-1348A4A0FEC0@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-5-songmuchun@bytedance.com>
 <sashiko-outbox-251033@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 5, 2026, at 12:01, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: vmemmap_populate_hugepages() omits section size in
>  existing-PMD guard
> --
>=20
> commit 55f747691766c81eafac3af7d218b9f6c570e480
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/sparse-vmemmap: support PMD mappings spanning sections
>=20
> This commit updates vmemmap_populate_hugepages() to reuse an existing
> PMD vmemmap mapping for an HVO-capable section and disable HVO on that
> section, warning and returning -EOPNOTSUPP only when the section's
> compound page size is at least PMD_SIZE / sizeof(struct page).
>=20
>> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>> index 9bcde4f695232..2dc0b3533c3e6 100644
>> --- a/mm/sparse-vmemmap.c
>> +++ b/mm/sparse-vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -492,8 +492,23 @@ int __meminit =
vmemmap_populate_hugepages(unsigned long start, unsigned long end,
>> 				return -ENOMEM;
>> 			}
>> 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
>> -			if =
(WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
>> +			unsigned long nr_pages =3D 1UL << =
section_compound_order(ms);
>> +
>> +			/*
>> +			 * A naturally aligned HVO compound page =
covering a full
>> +			 * PMD-sized vmemmap range cannot share that =
range with
>> +			 * a neighboring section. An existing PMD =
mapping is
>> +			 * therefore unexpected.
>> +			 */
>> +			if (WARN_ON_ONCE(nr_pages >=3D PMD_SIZE / =
sizeof(struct page)))
>> 				return -EOPNOTSUPP;
>> +
>> +			/*
>> +			 * A PMD mapping from a neighboring section may =
also cover
>> +			 * this section. Reuse its ordinary vmemmap =
backing and
>> +			 * disable HVO.
>> +			 */
>> +			section_set_compound_order(ms, 0);
>> 			continue;
>> 		}
>=20
> [Severity: Medium]
> Should this check also reject an existing PMD mapping when the section
> itself is at least PMD-sized?
>=20
> An HVO-capable section is always section-aligned, so when
> PAGES_PER_SECTION >=3D PMD_SIZE / sizeof(struct page) it owns one or =
more
> complete PMDs and cannot share one with a neighboring section.
>=20
> On x86-64 (SECTION_SIZE_BITS =3D 27), a 2 MiB device-dax mapping has
> nr_pages =3D 512, which is smaller than PMD_SIZE / sizeof(struct =
page).
> An unexpected leftover PMD therefore bypasses WARN_ON_ONCE() and
> -EOPNOTSUPP and silently disables HVO instead.

This is expected behavior. Because continuing won't introduce any =
issues.
Why not keep going?

>=20
> On a multi-PMD section (such as 128-byte struct page on x86-64), an
> earlier PMD can already be populated via
> vmemmap_optimizable_pte_populate() with PAGE_KERNEL_RO shared tail =
PTEs.

False positive. Struct page cannot be 128-byte.

>=20
> If a later PMD in the same section hits section_set_compound_order(ms, =
0),
> sparse_add_section() and memmap_init_compound_page() treat the whole
> section as non-HVO and write to those read-only tail pages, causing a
> kernel write fault.
>=20
> Checking section_vmemmap_optimizable(ms) together with
> max(nr_pages, PAGES_PER_SECTION) >=3D PMD_SIZE / sizeof(struct page) =
would
> reject unexpected PMDs on full-PMD and multi-PMD sections while =
keeping
> non-HVO subsection reuse working.

So I don't need to do anything.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261205032627.4745-1-songmuchun@bytedance.=
com?part=3D4

