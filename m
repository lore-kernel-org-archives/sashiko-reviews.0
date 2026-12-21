Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843656;
	b=nG2cHYUdc68xAe4JSkiPXzuyY5UAmuGAk4lAmJAJLvy9mDmWo65JeXXdSiFhKm0YOeeY
	 Fz6l7yJ59DVmoi8BAOu+7fcHE0htJ9b1VKwe1k3Nrfx/kX8hGIw+akEZ8va95AwN8fB3j
	 5cq8Vk4HdiXWaweHw0sfJSAfjJ35ZyZqAFqM0PVrpCO9kJeqhiGJQfxM5Qgwk5OjV8N4c
	 K9xhc5z5WDY4r1y3idyGuOOMshwvxmHdmFQdC5UkWeuGO3TS6ES5zQdbadJpWfbSwFX+4
	 mstMX5CTqWrEQDP5RK3D0D9uNJoGiQJNPdsWPoItPaGg6+iEeftSOTtx2CwRE6UNFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843656;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	b=qqfOXM05oA7te5ThXVfB692F/kKNrfBp/m+MKoXLEuq7yKcJ0d7oF7KQmrle/SvI5RsP
	 VUV3pjr1ahv7iXJaDpgxIVvzAUBGL1AkHCcNJ9kc2yHMJKGedlxUOM5K4j41usL2NhUcX
	 D8XoCtSDE3PngT+VK8DGW5ncG2Sf3NphkG0yA54paA15VgHgLbhdgVNgE5ijE+sXlvV/C
	 paEcgvfudN16r8ImYzqVYtsNgIeMrCb3bsmwEU7QNYCzX+6Gmk+6WmMgvFLijoWYGQ7OV
	 X3hbjeOWY6gh310WUN5/te54iQSues7cx1I3htM5MJ8FCK4KzHzSuj48WFPT2/IokuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJiKZ9+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA79606A337
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJiKZ9+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6905C1F000DE
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843656;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SJiKZ9+WN5GFDPUw7GwiFK1Luqjesb7eems6B4lXlFWkrvFPl9e5Jt/qBm3F8oA0D
	 acHxtIoEbXlBCMYP3ZzdMZy7qWC88PzifBYYf6NZaVu7lCRu1Z58db8U7f4b9bO/Z4
	 MrGQFOPTE3u/ImYamgeeW1aW3Qf7xisR5F5Rkvx1KRU0AecjV6QooWG5T5NRYkt3ZS
	 +d9PWXncTn8oIi+SnJC99Co5+1xrsQ7JC/5aA2+d8xt8T0DoTLZLBpW1uYcMzTmE0P
	 lT8Jr7H01wp1AeUrjn1zFGHHdxXGMTZ/nl/2yA8S1jVd1yYqQsbqR9XVqhZwiwe7/J
	 arwnanqhQeQMA==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0803169eso459717785a.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 01:00:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFr+//jWW314vKuwAVX493GC2XpidxXjTHrcTm33ZPo6II85fH97trDjCDrDiVqn+HqBL7c+iyo6MZ2L/hPSkM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjLv0LqrvvwpLEqQ9GkfSSNThAK6SmoTRCp/vxNfwhf+313WNm
	wyWENej/11dAt/zWj3lsHbp78qwrOsm1XYQsl6UlBa8ctxjVbpJqwpUPEmtGPh+ZuT/0IQvk/NE
	yKZEwPG47g7DJi5BTNzVfu0f6cxRqHJs=
X-Received: by 2002:a05:620a:440c:b0:949:6e5f:7395 with SMTP id
 af79cd13be357-9520c51df8dmr1120427385a.79.1797843655169; Mon, 21 Dec 2026
 01:00:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 17:00:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Gm-Features: Aa3M54oLxpk2gLXDRa_F0Dqf0GALiFFHt9jA2wD7D9mLStZQGGXeB1ARp7aIHIE
Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:47=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> =
wrote:
>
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
> Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")

I'm not sure we need all three Fixes tags, given that they were all
part of the original MGLRU series. Would the first one alone be
sufficient?

> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Based on mm-stable, which has MGLRU-FG now.

This looks like the right direction for the fix. However, there is
still a difference between classic LRU and MGLRU.

Aging and look-around only consider folios belonging to the lruvec
being scanned, while a single folio, e.g. one backing libc.so, may
be mapped by many processes across different memcgs.

With classic LRU, we rely on rmap walks to detect mapped accesses,
so we have a single place to clear the idle flag in
folio_referenced_one():

if (referenced)
        folio_clear_idle(folio);

With MGLRU, we may clear the idle flag during aging or look-around
in the folio's own memcg, and then clear it again during a subsequent
rmap walk.

But I guess that's fine, as it still reflects the folio's hotness.

Reviewed-by: Barry Song <baohua@kernel.org>
