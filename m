Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546440;
	b=eD4tX+T+C1aoRVR3M61yYGZhJ4FpnxxJ7wHmYjbv6HKK1fcNMy45NbzmXr8uKo0royK6
	 RpDLPXNysz/lvVLTew4NxTRvZ+bb3sscK94lFX9wjylaNgH4ZY7yAdLrxCz+u9YZaz6a7
	 ErX2O5GyNV7do5AA21LF5jBFFx9+FRIZ2jMsOuimNvRdZNflyNATBElTbScLvJV75Z1i5
	 LpYCJD+3mJwGrKoYhNKJH5BZjBeIA00//h1r3DUf/3FNOvHF9yn54tRq5BCzkRu+WD9fU
	 EGABENTEe2Zr5HIkrPP1LrTuGa3V/7dGFHTkQYd53msHTI3/wYmBvXPPUMlhHs2L2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546440;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=3lt+Y+W8Gb1dPog58iAzaCDtUf5mRna2hEIMoUoar/I=;
	b=BzlofY+W7l5/lQ03Sm9KuuGV295V+GM4WZPnIaQGfZqrC1Q9JSULj5H4LHw7RehQWnaH
	 vOgeBpn8eDvhvqEnhsorDrilaFA3LAlg5o5q4e152326D2dduUyK5oJXkuxGlOV77nBIv
	 pCKgrFGN0djBS2lFikcYuyzd4ugnBC0RAII7potUv2q5TR/PtVdWhUQzwm5tTLj4Y3ZuL
	 WMd0MERePCEik9VRO8vK1P/1ALksBI8ce324EskU7KqMWaldEp/ToLj5aUhPMFHdT2VHs
	 8CLfvtZQSW29I6LszCKIZLRrlryKGezP6uplsw3gy60Ut7sx43AtTH1Nzqic80ZhFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cFLO2Mbw;
	arc=none smtp.remote-ip=91.218.175.207
Received: from mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284B0606A334
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cFLO2Mbw
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ANrvGFc7/JN0funvvUptvVZvpwmxLaqqF7Pv77ObalA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796546437; v=1; x=1797151237;
 b=cFLO2MbwKirkTm+no0mEF+pJLhzpPuT/PHrYeUSFIdwuPkZdMQwSVELn05X6J9QRUr6Nmg2Y
 PlcvgdlXOHusua2319Zk8LkwId+pT9SToS9UPC/p4exm/rRkgQP/bOSw8XqCUjOxIoVQWIjTLN5
 CGORmulVNUrgUryPHEWBXs0E=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 769781890889987f;
	Sun, 06 Dec 2026 08:40:24 +0000
X-Mizu-Trace-ID: 769781890889987f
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
Subject: Re: [PATCH v2 1/3] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-252286@kernel.org>
Date: Sun, 6 Dec 2026 16:40:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Huacai Chen <chenhuacai@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <34A42828-2AB7-4843-8487-17214BF1D6F1@linux.dev>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
 <20261206081324.8274-2-songmuchun@bytedance.com>
 <sashiko-outbox-252286@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 6, 2026, at 16:35, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: unused vmemmap-optimization.h include remains in
>  arch/riscv/mm/init.c
> --
>=20
> commit 777766be15729c82e8bc1a4cd01cf53ddb061517
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
>=20
> This commit moves MAX_FOLIO_VMEMMAP_ALIGN from vmemmap-optimization.h =
to
> mmzone.h, gates it on compound_info_has_mask(), and drops the
> vmemmap-optimization.h include from =
arch/loongarch/include/asm/pgtable.h.
>=20
>> diff --git a/arch/loongarch/include/asm/pgtable.h =
b/arch/loongarch/include/asm/pgtable.h
>> index f876031351319..cf29a4c8ac593 100644
>> --- a/arch/loongarch/include/asm/pgtable.h
>> +++ b/arch/loongarch/include/asm/pgtable.h
>> @@ -72,7 +72,6 @@
>>=20
>> #include <linux/mm_types.h>
>> #include <linux/mmzone.h>
>> -#include <linux/vmemmap-optimization.h>
>> #include <asm/fixmap.h>
>> #include <asm/sparsemem.h>
>=20
> [Severity: Low]
> Should #include <linux/vmemmap-optimization.h> also be dropped from
> arch/riscv/mm/init.c?

Yep, a good point of cleanup.

>=20
> Commit d3a699634c2a ("mm/sparse-vmemmap: move vmemmap optimization =
helpers
> to a public header") added it solely for MAX_FOLIO_VMEMMAP_ALIGN in
> VMEMMAP_ADDR_ALIGN.  No other symbol from vmemmap-optimization.h is =
used
> there, and linux/mmzone.h is already included via linux/mm.h.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261206081324.8274-1-songmuchun@bytedance.=
com?part=3D1

