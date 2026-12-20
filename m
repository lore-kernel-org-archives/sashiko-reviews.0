Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762565;
	b=YQMextBGxYK1dK4CxlHp92HLAOSUi54PXjmXMV8YAbWE8NYRgNdQewm0oYnGlIyt1g7Q
	 1dCYE9zr6D881vOcN/zaeOBU03iSiaVt1LHUvFiuy9IgV+kSW1T38bCMoz0wAzHHdD2KS
	 dnV5YiKMbizEoc2J/ZwpkHmegUwPGhL3+uWwfA9jTKdvbhLBuTd4mH/dyZl47aaCbs6+m
	 prmOq8X/3qGCZxYarSJU5N8/bNb0rb4ckMu2kIHq7xRRJzic1zogXWfXBsnFhpgy9/SBj
	 8TOlskiu9giFSECZEQIGgSBAxOU5mNLhtz0UK9meGlI1QddoQ2IxZC4i15HNudD6ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oc6AcrXQv9hhQcFjfq+8jpHWUTBIeHiMbp/V/H+X1qc=;
	b=DrjaEZ1JaJ4LnfSOpJ3bMyyEhZOlGM4vpGP9YRLH8iuwM2S7mgZhFc1JmMTzfWG7lzRn
	 tXTLhxtJDuTTBeNWePV9MLIZI4IJOJJ9iCHGWTGG9pYQIp5CamySq5vi655LtcvpuiraE
	 x8HKYX4vqTk20Oaz9bSfmQTKUjngOhPGoF7NhMXx9LYn+sYjDT9ZEXab8rKFEMQEh7L2O
	 hkZP/Uyfy6Emsstle/3IUXjtVFAstUvW81YHG5w4sMqsV8D+kqNwdCchMttaczOhI6NEk
	 BJtbN7b8PAitWPwsxga45MP1BNgyJiVY99xHjg3YIV8Z3ShacmoVKtxG3Bu4dQA6S+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzkKy5E+;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5308606A68D
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 10:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5308606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzkKy5E+
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=fJ9+mLvB5hkf7JscA5AgoBgplhajwvMqftin71Geu8w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797762561; v=1; x=1798367361;
 b=vzkKy5E+VmA8xCOVVXuuoUo7C49NvyQGFakZ2coRjLaw4sgBWUDchkcg02vPu3rc3jC1QG5V
 doKYjBfCaPea5US7+4MGoi/puWd3r+cvnRkN5QU0o/uMQPJ4IF1bb9vUkmLszgZgeOsu1VhOE/I
 kA5EfP81iGw0xmKJEG2YxDNE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d2501ba63a2c3c7e;
	Sun, 20 Dec 2026 10:29:21 +0000
X-Mizu-Trace-ID: d2501ba63a2c3c7e
X-Migadu-Flow: FLOW_OUT
Message-ID: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
Date: Sun, 20 Dec 2026 18:29:11 +0800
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
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, Barry Song
 <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>,
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>,
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/19/2026 6:10 PM, Aveline Noir wrote:
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
> 
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
look-around and the page table walker were added later by
018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
add Fixes tags for them as well?
-- 
Best regards
Ridong

