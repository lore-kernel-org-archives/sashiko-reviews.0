Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409940;
	b=Kz9fjUC2KZwRfdxvVmabr5WOWejVhKnaUzzG42HQQmxwyNQjQBgIQcNV2nNrN+5tYxAK
	 Bv0yvjLEm0svjlAZFZ9WHmZB7QxisDVppHtS78VDj2JWnz+YnNH5mC277x8X02eZrnbp1
	 QjmQuCScvHM2omua/dCh+XqjhCXZqCy2SzGyS77js53UfZ0YKBzcsstOekfLRFNpQqWQf
	 L7Fmfvae96DUoxAXQ4TLqUMh1llKZ108kqFRlSzZxXvEBVL2DwVHgxPF271mlKiT4wKwK
	 TDmMUF4DukzRXve3/uws69BW5UBA/RquWYmBCXD2rohIwlxN6vaVXkm8R3183sWzkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409940;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PylQ34zPhu3vdSdgGIz1yoFuvbFdjaPjxm0YvOnkZrc=;
	b=yDWW+J418s63UZlyNXAkG4uZbNgNIkX9pL5UpeC8QyCxKjaw9m9jFwCe79B3WfvbiRQM
	 44+DFwnD8v0n6XMhde/mycWEtrda1+cYuXqPtG5wlASxFMfIRlur2QYs4VxUWJAMjnESk
	 1zXEcglh0ihseB2EmFbBrxM8RRYCyjEd/9eBjXljiTAoPHTZf6sfDy3Q5CEEuW/0QwZD6
	 hc8gzsjsmdg3LYxxD/zWtFc0/iu87+oTYP3ExFAxLP0u83Ln6Ak8jBlr/X2OPlWQu4fS1
	 Lar8DrJbQQUWvx13m37ZE0x86ym1PgsT2r7fa9QYjw1GD5BMLVdtmwXpD/Ql7vX6bjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRFawfYw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B7A606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRFawfYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9B3B1F00936;
	Wed, 16 Dec 2026 08:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409939;
	bh=PylQ34zPhu3vdSdgGIz1yoFuvbFdjaPjxm0YvOnkZrc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lRFawfYwjV4tv+A+0srH8lDImnsgzK7nKeiBCxClM0VagaEvW5UWi00HkWqktQ5oh
	 ilIybM0H+WE27Xq49sp4KK1KlnYjtxU5voO2H7IsKzz+GoZIrqRuGWocQ2WF4hCpOC
	 /SSkxZmi1EV2xZQE7N0Ljy3fPSIMYI7fw44ee39pHh4t406nucyxrYidtcrOuIxAC6
	 norTq7v9BiDbhX0zlazDFuJSz47lVaguuNqwLC7kzymRhkmSSxdQDcPzA5FEyQk4vi
	 o5cix0jmbyRjMQFtmg0eOw0a/UMVgACAT4gWICG4QfjUDLxyTpaJDqxQeNFY8wqSu9
	 lvTBk2ggb76uQ==
Message-ID: <4a7ff047-33f9-4892-b547-fca63cd94040@kernel.org>
Date: Wed, 16 Dec 2026 09:32:11 +0100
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
Subject: Re: [PATCH 3/3] mm/hugetlb: don't map page cache folios beyond EOF
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton
 <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Axel Rasmussen <axelrasmussen@google.com>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
 <20261214-hugetlb_private_truncate-v1-3-15536421e57f@kernel.org>
 <sashiko-outbox-271431@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-271431@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 21:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/hugetlb: unnecessary invalidate_lock in shared
>   UFFDIO_CONTINUE
> --
> 
> commit e967d0284edbc788076c754bdd0090f6c98fb633
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/hugetlb: don't map page cache folios beyond EOF
> 
> This commit checks EOF after looking up page cache folios in
> hugetlb_no_page() and hugetlb_mfill_atomic_pte(), and acquires
> mapping->invalidate_lock in shared mode during UFFDIO_CONTINUE.
> 
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index 6eecafe953438..8f8397bde078b 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
> 
> [ ... ]
> 
>> @@ -6642,20 +6646,19 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>>  	pte_t dst_ptep;
>>  
>>  	/*
>> -	 * Check EOF and keep truncation out until we mapped the new folio or
>> +	 * Check EOF and keep truncation out until we mapped the folio or
>>  	 * installed the poison marker: truncation unmaps or removes it
>> -	 * afterwards.
>> +	 * afterwards. UFFDIO_CONTINUE checks EOF after looking up the folio.
>>  	 */
>> -	if (!is_continue) {
>> -		filemap_invalidate_lock_shared(mapping);
>> -		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
>> -			if (*foliop) {
>> -				folio_put(*foliop);
>> -				*foliop = NULL;
>> -			}
>> -			ret = -EFAULT;
>> -			goto out;
>> +	filemap_invalidate_lock_shared(mapping);
>> +	if (!is_continue &&
>> +	    !hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
>> +		if (*foliop) {
>> +			folio_put(*foliop);
>> +			*foliop = NULL;
>>  		}
>> +		ret = -EFAULT;
>> +		goto out;
>>  	}
> 
> [Severity: Medium]
> Does UFFDIO_CONTINUE need mapping->invalidate_lock for VM_MAYSHARE
> mappings?
> 
> mfill_atomic_hugetlb() calls hugetlb_mfill_atomic_pte() per hugepage.
> Taking mapping->invalidate_lock unconditionally bounces the shared inode
> lock cacheline across concurrent UFFDIO_CONTINUE callers and stalls them
> on unrelated offsets behind exclusive writers like hugetlbfs_punch_hole().
> 
> For VM_MAYSHARE mappings, hugetlb_wp() never CoWs an anonymous folio, and
> racing truncation unmaps the folio in remove_inode_single_folio() under
> the fault mutex and folio_lock(), which is why hugetlb_fault() skips
> invalidate_lock via hugetlb_private_invalidate_lock().
> 
> Guarding the lock with !is_continue || !(dst_vma->vm_flags & VM_MAYSHARE)
> would avoid the contention regression on shared UFFDIO_CONTINUE.

How about no.

-- 
Cheers,

David
