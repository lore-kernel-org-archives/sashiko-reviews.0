Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140598;
	b=pPcs4cCVGBzOpOezt3dIaZccsKXH7GGfLq1MC6e8VMLiiqID11Enakn0rI7t0qwHkQwz
	 SOaBGsOEKV5Z5fX4osHBtmmkhq3RMusduzP7QN25a8jRvwXmcwZnOK5ZDvtUZkHH+11uk
	 b+0UByvZ2dTHYhEQQlwkZvigF3ar4d+A5ZPHN+OdnXqosBHPsXceewg2sEqnhywS4pjF9
	 cjJnpbEY7Ap8l5pCQiYlstxCqIiuwtvjFtkfcJetJ/d4oayp4tGE1AzWw/24HeFIyu1ov
	 1STl4enrhoJr+zSmo8So5jWpNlriqVBvppWRlJPwVUl8kOc9cZEczK/kwenPhRThV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140598;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Thlqa1lUdLx5fr+70kLAGmcww4iQdWNMbpkjqTb8c0Y=;
	b=WpI8XLu3Qlb+TqYr46kkzI2I+YFry5TCaAf9YHif1lH0slaAeZNWOMIQBuebEjdAeJWA
	 0xwLTdf5Lm5WrO3yYe0Henfh1akQWfdoqYQax7eYJx0wLLoCzoYblMQRwO/Y9LwDI64Ex
	 C48+uV1fU7nAQG06Cf37NAgxSnIPNU+QYtW85DlRQ1RQWkzlyjKUjEnne01Wp/JyTKv4R
	 xtXNRuY6GPx2jIEkfwaAli0cWijdLVOYmd85Ecpv8DVzDq30dN6IctS6BQJpgDlr4+tEi
	 mkZRWV8i56Yxf88WoN5MOF3mwnSAc8X7jw0kmh7UErU5c+kirS+VFqpY+oTJ1gKQ7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BM7FKiOv;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07111606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07111606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BM7FKiOv
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QJhXBcRM9qvYz7yK293ukl7FDvvAIRq3pMg8a92Ngrc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797140595; v=1; x=1797745395;
 b=BM7FKiOvCPAqldEmdCGRGk1ld5N5jg2KD4Pv7fNv25PFKvtGg6AacRMmNx+TYKHPYndE/xWE
 imHSEU0D73fjBU02MdulCZbj2k85R/qVtTbmx8A7O+n9LNuOCOZXf6y9kkPgdGkqSao8q7Fd2x4
 ZwTXS6Xw6Bye8eW1AXz7X+0E=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f3a48334a52af11f;
	Sun, 13 Dec 2026 05:43:14 +0000
X-Mizu-Trace-ID: f3a48334a52af11f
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
Subject: Re: [PATCH 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-266282@kernel.org>
Date: Sun, 13 Dec 2026 13:42:56 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 linux-mm@kvack.org,
 Jonathan Corbet <corbet@lwn.net>,
 David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>
Content-Transfer-Encoding: quoted-printable
Message-Id: <47C0D991-E597-487D-B307-F06C22007403@linux.dev>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-4-songmuchun@bytedance.com>
 <sashiko-outbox-266282@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 12:36, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: wrong vmemmap_remap_rwsem and deferred TLB flush rules in
>  docs
> --
>=20
> commit c3c4df5613b2a277a9aac991017c9b659a0aeeb8
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> Documentation/mm: generalize vmemmap optimization documentation
>=20
> This commit replaces Documentation/mm/vmemmap_dedup.rst with a common
> vmemmap optimization document covering the HVO design, section-based =
and
> folio-based interfaces, and architecture requirements, and updates
> references in MAINTAINERS and the code.
>=20
>> diff --git a/Documentation/mm/vmemmap-optimization.rst =
b/Documentation/mm/vmemmap-optimization.rst
>> new file mode 100644
>> index 0000000000000..6b51a7b6f6b2e
>> --- /dev/null
>> +++ b/Documentation/mm/vmemmap-optimization.rst
>=20
> [ ... ]
>=20
>> +Remap operations are serialized with ``vmemmap_remap_rwsem``.
>> +``vmemmap_pteify_folio()`` requires the write lock,
>> +``vmemmap_optimize_folio()`` requires the lock to be held, and
>> +``vmemmap_restore_folio()`` takes the lock internally. TLB flushing =
can be
>> +deferred with ``VMEMMAP_DEFER_TLB_FLUSH``; in that case the caller =
must flush
>> +the TLB after all remap operations are complete and before releasing =
the lock.
>=20
> [Severity: Low]
> Does this deferred TLB flush rule match vmemmap_restore_folio() and
> vmemmap_pteify_folio()?
>=20

OK. I will rewrite the text here to make it more detailed and accurate.

> vmemmap_restore_folio() acquires and releases vmemmap_remap_rwsem
> internally, so callers like hugetlb_vmemmap_restore_folios() flush the =
TLB
> without holding the lock.  Holding vmemmap_remap_rwsem across it to =
flush
> before unlocking would deadlock on a write lock or a recursive =
down_read().
>=20
> For vmemmap_pteify_folio() with VMEMMAP_DEFER_TLB_FLUSH, the caller =
must
> flush the TLB after pteify and before remapping starts, while still =
holding
> the write lock.  Flushing only after remapping allows overlapping PMD =
and
> PTE TLB entries to map different physical addresses.
>=20
> Stating the locking and deferred TLB flush rules separately for =
pteify,
> optimize, and restore would match the code.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261213040601.93822-1-songmuchun@bytedance=
.com?part=3D3

