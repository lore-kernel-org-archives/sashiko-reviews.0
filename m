Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711848;
	b=DGA7qtx8WKeg3PWOeS3uFfBuTpAAnk5cJVG+CC8yyMMsc8isXO4bHPMrc0T5YFjon7Fv
	 jLtdc3xSOn5N1/B4TtgB4Zig92tcqM+aXvaHkAR6L6XyvY/NaG5amBJtjrnV+SMtVWpOC
	 +2LCRlkRxjuV0qGEc7baigT4XjralPezwNJhOJNiPmffe+FyzN2G7Wd3qWqqo39Vumwia
	 TGQqHYG5hrqJ13icAo18aNVxaIse7Qe+T336xVQSL/XhdVKNOg1Uy2uByNFezK09K4msc
	 eO0BDSZRZsLmnaVZISsdexA6RTS/ObbiZYLwz8LmvK4MNUoFe9otShoE2hSUowCyfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711848;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=;
	b=UkSgbOvuihpWzxBhXAGwdNZl37BvSGWO28d4SLta/92Ibw8i43AeI0WluhbZtZMSgmG2
	 YTk6IvJGTkr+AX36iJIRkkwoNiQvYpi2chfbxNCjkAK5LVUmvUSTQpgBFQ7wXiAYJ1qIA
	 ogd5+QyL9RZH/wbPeBC+Is88gT+8u6TNtzo+zvxdXaQ/NGoWHvBnCy8CaxoAj4qd6N0bM
	 0L7IIjB/tcDXG0mbgRn/S/hV+3X5bVBuLg2NzhOOUoGyrDYDyd3tlxyEHPxIU2NBRLSlN
	 KJcODez1MnsTsMgxt93GqukO9wt/ugLjasgKXz7pNXYrrT5RV9o7Lq60cSoNCNzg4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpd32ugX;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E91606A69F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E91606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpd32ugX
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711846; v=1; x=1797316646;
 b=gpd32ugXbl8pPB7I+hAivoMr4dFYYVI7SSBllgpEvowhXi/t7XkyhAGpNl0nKUF8dQzVz7LJ
 KAlcXKlLDPcHw1RdoqRJmAtaW2zIrDrLhvg3kEBk+AZatPa0YZI4oJKZ7XRAl309JOj3qcX7N7J
 rXqhB00o1gu+EkYdR8nLY+ds=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f9e09a51913f81af;
	Tue, 08 Dec 2026 06:37:25 +0000
X-Mizu-Trace-ID: f9e09a51913f81af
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
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axd2FNBrnj0e2zS3@chrisdown.name>
Date: Tue, 8 Dec 2026 14:37:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 sashiko-reviews@lists.linux.dev,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org,
 Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>,
 kernel-team@meta.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 11:14, Chris Down <chris@chrisdown.name> wrote:
>=20
> sashiko-bot@kernel.org writes:
>> For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with =
size
>> covering the whole per-node CMA area (tens to hundreds of GiB) and =
align
>> as small as 32 MiB on arm64 4K without PUD section support, which can
>> result in over ten thousand full memblock rescans per node at boot.
>=20
> Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K =
pages
> always has PUD sections, and on both architectures that support KHO =
the
> gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So =
it's

Hi Chris,

Of course, I'm not entirely familiar with the KHO; I'm just sharing a =
piece
of information based on what I know. The arm64 platform supports a 32M
gigantic page. Because arm64 supports contiguous bits. I'm not sure if =
Sashiko
is talking about the issue in this kind of scenario.

Thanks

> about one retry per GiB of the area and the bootmem it overlaps, which =
I
> don't think is worth changing kho_bootmem_overlap() to return the area =
it
> found. Or what am I missing?
>=20
>> Also, both the comment above and the commit message state that =
retries
>> scale with the overlap or bootmem size divided by align, whereas they
>> actually scale with (size + bootmem_size) / align.
>=20
> This one is right though.

