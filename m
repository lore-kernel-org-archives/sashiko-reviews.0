Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630304;
	b=CXh+zeoOmCNeuijNtujAyqR3weQD52yhcic3CQhrVXIgoI4vSaN04UB13ajJxsDNO9UF
	 zdkib9Of72xie817n/WTmfVPf4NbwUZ4V7LDNWXBUVYODzBuOs5Bif5Rt0rwdSRDqMY2r
	 mNeosB9Nu4dgKj2D7AFqXQnofP2PAEQ3vBTvz3FuiTs3lz65rrK+2D/d9Kt5z+l8PrEiu
	 38WCejV3ldhnJny0cYFToDJysj0KzFEg7H5DZ/4njmftmbIv7JRu2llGEZzCqa6Zc2LH6
	 T9WEsNJf4NH938/GqSOMVrHazfJTKgnM2X1RPMqC344f8zLUBeywGW5wWS2PFofPdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630304;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=AMEFK0wnJtGQDbHYkrZuUDQTq6KoDL4Ahnt9mDv6Fkg=;
	b=AnJYGSAqrRT7vKBr4Rb/opqEqUhBXgaL+405Ef22+ntVQ2N8wdhA2CZ8RU4A2S2eYC2l
	 8B+qUgOFSKfBDVY8uCwpuqnpyBc0W5pgKpbTAwXL4+985zZEvYFoe7yFgyjj3DDEM4LoB
	 72hXebH3p8qHL6nq6IsGJGLweAmu7YiSsFJYWCPZVU+hEWrWfahviVhwqnvtedFgNmMO0
	 d7AkNaYejRitxRrfNVzS1shSXm/UD8HgrHecu6SgYwp7U+N0CkS2A5QVD42S0/lKX7I0f
	 Yaw9AebS+FGvIvQWeXGwB5u3i/Hi0tduFuc5L1ob1ogGE/JSiU1gUq25B+MpSkCUu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fa46BTrp;
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF8F606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fa46BTrp
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=J9gcz4CGHYr+AEEgp+faBx2ZBFkwtmoZC4fUZJV9XLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796630301; v=1; x=1797235101;
 b=Fa46BTrpV6hpnz9E3yyNinwMLwmAxwFrsX1B6TzNmKAb6GQVeTVe9/qiBlLbD+XnUu4lGDnQ
 n+IRPzRfk8Y34g8kQf95s7EigVntBBNyz1SgIuYenb631PWkVCqltCZ0rOeC3/og/ryIl3TZsiE
 Y9swuLnJVXuNLALMowOkApDE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 63760dbb1c1338c6;
	Mon, 07 Dec 2026 07:58:21 +0000
X-Mizu-Trace-ID: 63760dbb1c1338c6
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
Subject: Re: [PATCH v3 2/3] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-253411@kernel.org>
Date: Mon, 7 Dec 2026 15:58:02 +0800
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
Message-Id: <8C0CAB11-65CD-4D0A-A9DC-67007A60346E@linux.dev>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-3-songmuchun@bytedance.com>
 <sashiko-outbox-253411@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 7, 2026, at 14:39, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: PG_vmemmap_optimized aliases PG_foreign on compound tail
>  pages
> - [Low] mm: vmemmap_restore_folio() omits deferred TLB flush note in
>  kernel-doc

Sigh, it is genuinely difficult to get Sashiko to shut up.

> --
>=20
> commit f8c819f467bea29a91eb2001da26e5b122b8de1a
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/vmemmap-optimization: track optimization state in shared vmemmap =
pages
>=20
> This commit records the vmemmap optimization state in PG_owner_priv_1 =
on
> the first struct page of each shared tail vmemmap backing page, and =
adds
> folio_test_vmemmap_optimized() to query it.
>=20
>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>> index 2b8582838a4e2..0da1f1ec2e230 100644
>> --- a/include/linux/page-flags.h
>> +++ b/include/linux/page-flags.h
>> @@ -132,6 +132,9 @@ enum pageflags {
>> 	/* Some filesystems */
>> 	PG_checked =3D PG_owner_priv_1,
>>=20
>> +	/* Set on the first struct page in a shared vmemmap backing =
page. */
>> +	PG_vmemmap_optimized =3D PG_owner_priv_1,
>> +
>=20
> [Severity: High]
> Can aliasing PG_vmemmap_optimized to PG_owner_priv_1 cause xen-netback
> to misclassify vmemmap-optimized tail pages as Xen foreign pages?

Yep.

>=20
> PG_foreign also aliases PG_owner_priv_1 via PF_NO_COMPOUND, and
> PageForeign() passes enforce=3D0 so it tests the bit directly on =
compound
> tail pages.  Since vmemmap_shared_tail_page() sets it on slot 0 with
> page->private zero, those tail pages now test true for PageForeign().
>=20
> When HugeTLB or DAX memory is sent over xenvif with MSG_ZEROCOPY,
> xenvif_rx_copy_add() calls xen_page_foreign() on each fragment page.  =
At
> those tail pages it returns &page->private (domid 0, gref 0), causing
> netback to request GNTCOPY_source_gref instead of copying from =
DOMID_SELF.
>=20
> On Dom0 netback, Xen rejects gref 0 and the guest drops the packet,
> stalling the stream.  In a driver domain where Dom0 has granted gref =
0,
> Xen copies Dom0's granted page into the guest RX buffer instead.
>=20
> Rejecting compound pages in xen_page_foreign(), or avoiding an alias =
with
> a PF_NO_COMPOUND flag, would prevent this collision.

I will add a separate prerequisite patch to make xen_page_foreign()
reject compound pages.

PG_foreign is defined with PF_NO_COMPOUND, so foreign grant pages and
the compound-tail pages carrying PG_vmemmap_optimized belong to
disjoint page-type domains. The collision occurs because PageForeign()
tests the aliased bit without enforcing that constraint.

Checking PageCompound() in xen_page_foreign() enforces the existing
PG_foreign contract where the bit is interpreted. This does not affect
valid foreign grant pages, which are base pages.

>=20
> [ ... ]
>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 336b1405cd6a3..c8247a3d7bb8b 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const struct =
folio *folio, unsigned long flags)
>>  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is =
deferred,
>>  * the lock must remain held until the final TLB flush.
>>  *
>> - * Return: %0 on success, negative error code otherwise.
>> + * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) =
returning
>> + * true once the TLB flush has completed, or a negative error code =
otherwise.
>>  */
>> static int vmemmap_optimize_folio(const struct folio *folio,
>> 		struct list_head *vmemmap_pages, unsigned long flags)
>=20
> [Severity: Low]
> Should vmemmap_restore_folio() carry the symmetric note in its Return
> kernel-doc?  It also accepts VMEMMAP_DEFER_TLB_FLUSH (used by
> hugetlb_vmemmap_restore_folios()), so folio_test_vmemmap_optimized() =
is
> not guaranteed to return false until the deferred TLB flush completes.

It's not a major issue, but since I have to respin anyway, I'll include =
the
fix in next version.

Thanks.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261207060713.11094-1-songmuchun@bytedance=
.com?part=3D2

