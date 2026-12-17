Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494536;
	b=RAHc6btOrMH8HskAdZa2i4l0Zf5nGScpxgycwN8X1LTvTfxjPOhakasbi3MaiDaChgP2
	 9/B/fkW39MFleKb+J4J3Hf4hUtF8Vdv1uZwZYi4/pDEMZlJmccjwUFr++fxz0cWdIfzO+
	 VAR3l7XqRhuFASEbGGOTYvgqhlfsVM3l3ghSV+68JZkjkwNDC9TeTS042kStX7i6Hiw61
	 Z2DzIRXEW/XrfkbO1iOSM0d+SmaB7hDx0diR1NJWwUHFn/DPyrRLjfWvE2Be9PMjVd8/q
	 tFWOLTslomP2XZuLKeJPVCs3Sqp9GOJZIQKTL28lSzlGqTPdRdNzL9eiTtZ8D54Nj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494536;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ebKMRjEcF1wJr+61ogFohQl5SqX2SDwphll5RJAwws=;
	b=zUbP8JggC2H1S3y9vxeufj8bMMlt4+af3pzFXZ9sMlzJuXI6bWrG6dwrpwhst0Vqs+2K
	 eDgA5PYtJUgRAAGdCt6/dobresqVSOEn1qW3zHbe3HzQt4tQfezL7d8yU/UQdg/hUuX8w
	 9F4sARu7NI1LHIowp9bhuK0/VumN63mIyHtZwTy6o6aN1Rsf3uOBVySLrdEeHeM/pZZGG
	 RLLITyouGIC3+OSjFm5RGwgbj3mFynRdtwStL6Etm7+vquPlgaZJH7oQ2aG9/g4lb/R7Y
	 c6/5IvWdglkPRuPoSIOcut0Ycb9NIDUOEvrOlhcw4rlF0Fv5Uo0FXWssHrYERDRsT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EHiKhcPQ;
	arc=none smtp.remote-ip=95.215.58.148
Received: from mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2789E606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2789E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EHiKhcPQ
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=24QhpWvum6DPOHsxi4P0+VkkeSCAmIJOtX6an49BR0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494533; v=1; x=1798099333;
 b=EHiKhcPQF1sjzp77ZDDEVpD/ls5L77JI/qfEsSNMtksBYOYBl+h5XMYhK+PXQJtSR58XxXDj
 Gm2KlPxrgj0S+X9m1UwPqmBqgNXHavUcp85eEknwCiTjS03ypjrEQKdL/JM18w/IjqOcQ840L1V
 pW6eZlVZo1TBkrF2i3HsFDtE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b5b61dad513a4685;
	Thu, 17 Dec 2026 08:02:12 +0000
X-Mizu-Trace-ID: b5b61dad513a4685
X-Migadu-Flow: FLOW_OUT
Message-ID: <ced5c32e-2d5f-4bf9-b97c-0e063fea38ad@linux.dev>
Date: Thu, 17 Dec 2026 16:02:04 +0800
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
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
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
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272770@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
>    limits
> --
>
> commit 0e8b7876cefb8cc561d577cf657073e58370e6df
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> mm/hugetlb_cgroup: fall back to root when the mm has no owner
>
> This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
> of NULL when mm->owner is NULL, and removes the resulting NULL check in
> __hugetlb_cgroup_charge_cgroup().
>
>> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
>> index 67446ad417571..51a62f4c4f09b 100644
>> --- a/mm/hugetlb_cgroup.c
>> +++ b/mm/hugetlb_cgroup.c
>> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
>>   	if (mm)
>>   		task = rcu_dereference(mm->owner);
>>   #endif
>> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
>> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>>   }
>>   
>>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>>   again:
>>   	rcu_read_lock();
>>   	h_cg = hugetlb_cgroup_from_mm(mm);
>> -	if (!h_cg) {
>> -		rcu_read_unlock();
>> -		ret = -ENOMEM;
>> -		goto done;
>> -	}
>>   	if (!css_tryget(&h_cg->css)) {
>>   		rcu_read_unlock();
>>   		goto again;
> [Severity: High]
> Does falling back to root_h_cgroup allow an unprivileged process to bypass
> hugetlb cgroup limits?
>
> Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
> deliberately failed the charge when mm->owner is NULL because root_h_cgroup
> cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).
>
> A confined process can create a hugetlb memfd, fork a child that maps it
> with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
> process_vm_writev() while the child exits.  mm_update_next_owner() then
> clears mm->owner to NULL while the mm and VMA remain alive.
>
> Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
> alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
> page cache, letting the parent use those hugepages with zero charge to its
> cgroup and exhaust the global hugetlb pool.
>
> For the iommufd case described in the commit message, userspace can already
> transfer pages->source_mm across exec or fd handoff via
> IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

Patch 3/3 does not match the behavior introduced by commit 5e8c440eea2e
("mm/hugetlb_cgroup: charge faults to mm->owner"), which deliberately
fails the charge when mm->owner is NULL. I will drop patch 3/3 in v2.

-- 
Best regards,
Hongfu

