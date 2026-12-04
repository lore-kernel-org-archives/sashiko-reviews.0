Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379393;
	b=XFD0c5vJK+zxt4GVv+ZPNjyCcHMANd432FQ+/g4UXFbwZjwvjM66C/AAlWdlc/fbWa/p
	 o/cODcOf6o1PkRcRONiVBIQpCuIOiTPAtxxsLzvBxPSkOGuUiACsifh6Oa2Cbrey8VcJf
	 cFzw6Zvq8w4ET7Bq1IYv2ltYtBzp5AZtwAvegoHSSPfetN+2QJt/P5l+pCpsyM+nE+crY
	 uaBTSjaz0DCnEgY1fJmXmNYqAIvR1QRd0eLbTriO4q7sRH9OpkPs78247I1JsztDSpg0N
	 EQRSEk7EDR9k/0WhhEbByqY2Sfj8k3ril/8xluIyW0DkD+kA/uj97HB+ZuU1mB+YSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379393;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fU0Z8jf4eZNOJyl2oSa5ubOPUmWJf+jfeWkqojeRgto=;
	b=qAyelbxxdAIvDuGl1ZSlidh1p0ZYRXbjk/vaE7XOx0ErkW1FuQ2x2LpssQkjMvMHdy+2
	 6IN9V8ddJSj0wcOi4SltNTVBXtep7NmQGuhxUtczc/hVFuYROsdLYf7qPSVC85kzdC4E/
	 uboNhjSyJV8EYURgY9jRfAkOccvqrTPRAgQG9u+UlYNuqZDpdQDMU+QR69uH8UtlIe2FL
	 YYJZdthlivw/AitQgwxh+rjCrB8d3XAOex0+mIMut51FFkA17ufqkOS8eZaeC6ulT1VEw
	 qRFuEmCBTyp8GooRJ9ev7lOmDVck57AWHwk89vVMQQbfZW5pbbUd47Z17nmx9HEEVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=etoNHD4P;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C9E606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 10:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C9E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=etoNHD4P
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=73LL5/KS/GU8SnzADJRkyvMRuDJgrZWJ4lsz2EBUVWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796379390; v=1; x=1796984190;
 b=etoNHD4PIcuEKnla7Id9CFgKQOiIjBKjU6+XsUC6Qy3IpQMBhDB2cBdyobcvOOK2zWxk2Fw4
 V9RDAWpmgCm8O+uEZDwNUtO+agwtP1SUZWKrt7gJHxsRMoMnwlQ3xPJhUFUDD8c0XeD3BkUbzKQ
 ys8O5x9WQYTy8pHLAT++LYyA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8182b6a715d1fdb4;
	Fri, 04 Dec 2026 10:16:30 +0000
X-Mizu-Trace-ID: 8182b6a715d1fdb4
X-Migadu-Flow: FLOW_OUT
Message-ID: <f68eab5f-a8a7-4c2a-9b34-4b5649d66750@linux.dev>
Date: Fri, 4 Dec 2026 18:15:58 +0800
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
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
To: Kairui Song <ryncsn@gmail.com>, sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>,
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>,
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>,
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>,
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>,
 Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh
 <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>,
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>,
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>,
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>,
 Aveline Noir <jm5905938@gmail.com>, damon@lists.linux.dev, tj@kernel.org,
 mkoutny@suse.com
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
 <sashiko-outbox-248471@kernel.org> <axJdeK035BMK2hE_@KASONG-MC4>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <axJdeK035BMK2hE_@KASONG-MC4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/2026 3:49 PM, Kairui Song wrote:
> On Thu, Dec 03, 2026 at 07:11:35PM +0800, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] mm/mglru: commit message omits prep context and upcoming
>>    lockless caller
>> --
>>
>> commit a2034c75d6befdcd48b6458cbf4699dbb663c968
>> Author: Kairui Song <kasong@tencent.com>
>>
>>> mm/mglru: make generation page counters atomic
>>>
>>> No feature change, convert them to atomic so we can update them without
>>> holding the LRU lock. A temporary underflow is fine: readers clamp a
>>> negative value to zero, and the counters only need to be eventually
>>> consistent.
>>>
>>> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>>> Reviewed-by: Barry Song <baohua@kernel.org>
>>> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>>> Tested-by: Andrew Morton <akpm@linux-foundation.org>
>>> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
>>> Reviewed-by: SJ Park <sj@kernel.org>
>>> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
>>> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
>>> Tested-by: Tianyi Chen <hi@tychen.cc>
>>> Signed-off-by: Kairui Song <kasong@tencent.com>
>>
>> [Severity: Low]
>> As reported by Baoquan He on RFC [1], should this commit message state that
>> this is a preparation patch and name the upcoming lockless caller
>> (folio_inc_lru_refs())?
> 
> OK, I can update the commit message by a bit.
> 
> And BTW isn't it a bit too noisy for sashiko to keep reporting on really
> trivial issues like this?

+1

-- 
Best regards
Ridong

