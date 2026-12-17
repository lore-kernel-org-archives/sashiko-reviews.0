Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494118;
	b=omINi0FitJkSdV1eQ1zezf7kRmITSIqRKj8DLllCubnBiP+4+6jUlUGUNhqiY4aqjL54
	 ZTKFXg12aujQnJBbY6tLOjrIyo2EE9PfDJXeQ8XByspD8FaZr4kj13A9gUQgzGqQ7Kh1O
	 daBJfIQnxlhnUnT+DGHow6MfEjpaWoGom44cLL/ojE2btUW9iYMoKQPLD/Kk9sI4ieBSI
	 EDFQObSDSAFYMasA2k90rA+3nFI6jZwWtry4p40tT3gvhxGT1UVOxxihlvjDvoq2hkNd6
	 4AoDCaIElXMk3Mx3oOKxSqIiZoyKj3Chsy45rgBKnDYi29XhumuJGOVoNqSf6eVcTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494118;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sSxn0Qs4MPR4R0AeIagk6i4nYb4cnzNXnxOD/Oujp5c=;
	b=J6OUfNIBfVc7diDsgqHDuqRXLRPTqqJp6JlmFW4ZygRfcSWpzeC49/kPm7YRH/AvwiMJ
	 AYqivd7Z6EHqe2EMN29lDj9v2aOBBpy2UG+72h4FN4I6ckU7RLCVPrxowKlnQAG0z4nYe
	 unL31FIovzSsliLRXDdTja9fkRyV1qwxaBsUXM28bU2C7z83OOxnZ9YOsgIxo6hwHI7hz
	 8IXAvnOCHlHGcenrwHIJDhdmFwzDcz8X0eWZFORtRNXzx6Ck18NPiDOsJ54UdnPqLltVY
	 2OsLry/yoPTLE4Koax88GGQIQ9VcjRNeDn+DA1RmeOSXK3WQ4tnSokp0rczmrLLZSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qToFwsqs;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1EF606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qToFwsqs
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2m+k4/KVNfqT92Wt8LqVmfjACsV+dFfoFZMdm3ZwI+M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494115; v=1; x=1798098915;
 b=qToFwsqsOgHJkhdAXn6dqyZ5gsyrwpiqNiVLXslZMeAXUacgdRhqw7JOWPZQKSX36r4JAb+A
 7J1dLtUAKSYpz3GRhP/jS2dAvl/8C1ImlThua1p6JpLdocON4/YYpfWir8t4iPWf5miA2I821x6
 eQagMIsBSbDfsrYoUeveGuWc=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 97a9cc899d2b8fd8;
	Thu, 17 Dec 2026 07:55:15 +0000
X-Mizu-Trace-ID: 97a9cc899d2b8fd8
X-Migadu-Flow: FLOW_OUT
Message-ID: <b3f96316-d571-4e17-a5ee-2365d222c135@linux.dev>
Date: Thu, 17 Dec 2026 15:55:06 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: sashiko-reviews@lists.linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272768@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272768@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] iommufd: exited source_mm in pin_memfd_pages() breaks or
>    bypasses cgroups
> --
>
> commit 4b7f48a1559f9d97d9f8ce4e6ddae05c0bf28d0a
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> iommufd: charge memfd folios to the mapping owner's cgroups
>
> This commit threads an mm_struct pointer through memfd_pin_folios(),
> memfd_alloc_folio(), hugetlb_reserve_pages(), and
> alloc_hugetlb_folio_reserve() so iommufd can charge hugetlb memfd
> allocations to pages->source_mm rather than current->mm.
>
>> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
>> index fcdbde007a9ab..2ecf30917823e 100644
>> --- a/drivers/iommu/iommufd/pages.c
>> +++ b/drivers/iommu/iommufd/pages.c
> [ ... ]
>> @@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>>   	 * we can compute npages pinned, and avoid looping over folios here
>>   	 * if upages == NULL.
>>   	 */
>> -	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
>> -				   nfolios, &offset);
>> +	nfolios = memfd_pin_folios(user->file, pages->source_mm, start, end,
>> +				   user->ufolios, nfolios, &offset);
>>   	if (nfolios <= 0)
>>   		return nfolios;
> [Severity: High]
> Can pin_memfd_pages() pass an exited pages->source_mm here and either fail
> pinning with -ENOMEM or charge root_mem_cgroup instead of the confined
> cgroup?
>
> iopt_alloc_pages() only holds mmgrab() on pages->source_mm, and
> pfn_reader_user_pin() skips mmget_not_zero(pages->source_mm) when user->file
> is set.  If a confined child maps an unpopulated memfd and exits,
> mm_update_next_owner() clears pages->source_mm->owner to NULL.
>
> On later pinning, get_mem_cgroup_from_mm() sees a non-NULL mm with a NULL
> owner and charges root_mem_cgroup instead of falling back to current->mm,
> bypassing memory.max.  With CONFIG_CGROUP_HUGETLB and CONFIG_MEMCG enabled,
> hugetlb_cgroup_from_mm() returns NULL and fails pinning with -ENOMEM.
>
> The later commit "mm/hugetlb_cgroup: fall back to root when the mm has no
> owner" avoids the -ENOMEM by charging root_h_cgroup, which leaves the
> root_mem_cgroup bypass unfixed and extends the same bypass to
> hugetlb.<size>.max and hugetlb.<size>.rsvd.max.

The analysis is correct, and I will fix this in v2.

-- 
Best regards,
Hongfu

