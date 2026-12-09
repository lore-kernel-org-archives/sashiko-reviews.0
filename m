Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808723;
	b=SaVeJ2EVndWy5tyLTgq/xjcYOADcEl/DwhgwfiIdnwyivJTdkVzLEPQ1z8sxEPqnX5cL
	 H/hyJ+fatha3fKrmAY5fzHi988pS5+luU9R3vVuZtrjxxiThYDaQvyCC7mx9ecdbKcnTx
	 i4WVCOAlRnMBlQn5pgUDVLkgU3Z28g0g046DEbs+uh5V/HRUh6Y5R663SV54mfV84pEs6
	 RzWwoSC+qypsVBRgVgw5WCHR2rZ+L5Sn7DJQWe+QncMKQoo/cuPo+JFh417q+MKtK2bEZ
	 9HzXhydlFgKpYMibayLL3UyrbCn102PE2RXZc7szEmqEhP8GAsj1MvOiu6nCux+RSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808723;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pQkm9PqQpB70miAsgAJbeLaDsmflWYSQeX8G0b1kXOM=;
	b=rcfWNGinKtWfguMc7FIJI0WKPwphBYVa6xHRQhVMxEcvvdfS4LDTb4aZ9D4+aMgVusq8
	 UKbWmHfvLmrKX05tgVFI28OcpBJwNwhVl7frW4MkHzKALhKWMmW+vWPrxYFwOD7eSazCi
	 1roqko+4Um0cIWnvJLkKy8Gd6uI/hzlELv2NdeojeZQ3Ur6TvwuoDnAXgld92SkO1x4Qj
	 dfMCi7jIPvN1QEOuj+vKVg0qoQ1lnLQh7dBSbxihwxdEIeKik5EOTzcSSlBAbjqBRQ9Vx
	 jARe68GBEmSvNJskI9Su7pXsofBfuUTIg6Mssw73fS8IaDgEaaXLXsV62cSk9tnyKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM9an1zO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04F8606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 09:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM9an1zO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2592A1F0092B;
	Wed,  9 Dec 2026 09:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808723;
	bh=pQkm9PqQpB70miAsgAJbeLaDsmflWYSQeX8G0b1kXOM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BM9an1zOtV8+wvfdG8k9RFRbOGBNG44H5JEywjj3kHks/gbB2QNAX3SjOQw+Bo+Gi
	 G2GDIb5gSjGLy4nzBHsVYJT/jfMbIvoFV9fvpUMfKFofv2xYrMRGJzR38YygWspewd
	 XVfgU9IvMM0eWvc0ma87P3FTcIFYTIziMvoqWjSsj4tWpK009S4aWZjbdTxAaun+AL
	 YCRuSuzo5MPNnV7NAkei76ihrjZDS8tsUyGJz/QeeewYmRlUrjTf6UIPeeXth6xKEX
	 QLhmuGlwBjzM9Gi/fw+/QxZVXnoP3IOCzGu/weBDxz9mFaXeW6dH6bg9Lx15cU5T5k
	 ijBuubNCjhnyg==
Message-ID: <b7f319ac-6a3b-42b7-9a54-36faa5b512e6@kernel.org>
Date: Wed, 9 Dec 2026 10:31:57 +0100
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
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>,
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, kernel-team@meta.com
References: <20261207230805.3005925-1-kas@kernel.org>
 <sashiko-outbox-257649@kernel.org> <axide7USyCbBs4tV@shutemov.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axide7USyCbBs4tV@shutemov.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 01:20, Kiryl Shutsemau (Meta) wrote:
> On Tue, Dec 08, 2026 at 11:08:20PM +0000, sashiko-bot@kernel.org wrote:
>> Can __shmem_faults_blocked() return a false positive when a sub-page hole
>> punch leaves [falloc->start, falloc->next) empty?
> 
> Yes. It only costs a skipped fault-around: shmem_fault() finds no hole
> and maps the page. The single-page callers are not affected.
> 
> David, could you fold the fixup below into the patch?

Done.

> 
>> Does calling shmem_faults_blocked() in shmem_map_pages() introduce
>> inode->i_lock contention on cached read faults during any fallocate()?
> 
> shmem_fault() has taken i_lock on every fault during fallocate() since
> f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched"),
> against the same truncation batches. Fault-around now does the same,
> once per fault-around.
> 
> A flag for a punch in progress would take both off i_lock during
> preallocation. That is a separate change, but it seems worth doing.
> 
> David, do you want that patch now, or should I put it on my backlog?

Are we able to measure/do we even care?

-- 
Cheers,

David
