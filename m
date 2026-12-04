Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370559;
	b=booHZ4QQJHfVhDzNvQ3d3N6zRAfaMjJRiH3VtCzOfh3YIVxHBw5Vpw1xOFqoO30/90DK
	 PI6uNuMioSKzDpY/B3wovoI2TZdsqa14mUEkETV6hJjcNYmrpvg9XqSx6cirlq/ZCGbEL
	 9InH8HegJ01XxQPL62c4rOI9v7tUljueojMzh03Y6AIKwjFy4fj2pVSy6HH6vIJ5Dgyes
	 p8spO3tvZL1eAhIug6TfvLI/CklvTU6wdusPd8IvNrlvTiSizGtKT+efF9xwvJdT+yTBc
	 Ar0MYKmFILOC6mCea3Z/9KMThXLnG6ZxInI+yTNyIJBuLQeGanXL0kXtIhY7lwA29yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
	b=o+WKEUVjG9XQI2Yxkufnqg6tG90oWLy2ZQ1S80gfq29T1evTX+XZjFPRi4rMYlq1Nuch
	 zT5+o8Dyp8hp71GU7sHMRpqAy28itgr9FQUzko1nv7jMi7QFd3mijJRkgBPy1sMZJa2j/
	 49iKs913ezQ/LlUFsD/G4ImPaVXiccL3/EM2kXAHRinWIQP9UdT6uSTVvZ9JP5oz2IzF+
	 cNKTSmujY34hHPTIScNlSA3B9OWKDU/nNbDxnzRizLQ6SPKYYx0cGbwUDjZmlVSBpaIqE
	 oXhbQ23rw7XbCHUYb2HhAMNwtJkBfARyxSVGac5UZNCGqaAPsyoOet/qB7UD9bnUr/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/PUHgYY";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC4606A33C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 07:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAC4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/PUHgYY
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b271e573adso303441b3a.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 23:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370558; x=1796975358; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=q/PUHgYYRW65VwZL3RZB3njqIWL9M2ObaHN0C+Xnx6p6sILe9zUdi88QGbq0w4LzQd
         nrbvnaxeFntMbbqCJs3Ouxw9iY6r3iOkCbn4o7Qbt5m/308D69TExIocFzzjJQfxzFk8
         3oQOPRIRobi7nX4H0OACj+FYCK2MbK/I5+AizfFI97rDSu+hXH6mcgvi7DS6YnBKff6W
         TAAs14LSz6y+Lm35nlNinPnvrazlOPyEPaSTF76IN78SoKOS0my3Os8ylA0k5xrunlws
         vw9JA/vt+cZ6Fcig3Fal17+FhD6Qb6lggeJEEEy3w49yI881epw7UX9iIdBrkeplkHoF
         Wktw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370558; x=1796975358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=2ui26JzDhwUdtZAxhXNlwq1s3lytyjtemrO9lSFtKS80HQXZmTgFSaH6pbo0pvpTS0
         PikpL3GvRrJ/vZZ0vwZc9r/8hctdCpO8PdLx5877uplz/trbt35xb1k+yda/AxVUS2AB
         /U9gHKQxn2k2ollvB14m4AoRfeMyr1khYkBMO4m96McqZ5uqLRj5OkFb9Qb01h7PZt5S
         ydMKmS679Coo/gxl2W6W3pZLGNsW4HWUVpjyITz+rP/cndfDqqg8yf62qHMncpAGFzqS
         ut0fYiMFNDnOrYYhlDZq9X06O2f6NhlDOEnfDaIwKKzr7jIg62+ziEfszhVZ16MUeKDI
         jGPA==
X-Gm-Message-State: APuU4Z8t2ORyrH3pl+7Ln8JOdS0DZRBtbf7meck6qhg8tHrVs5OPfjLR
	26hT3moPwIVsWMbqy8+5JvwnKoqn98XDgzuKyOzZ69NucJS2G2W/0mq3HkAHTQAMB9k=
X-Gm-Gg: AZFdTZejYNSYACOqQ396laDruG8wGNuv8fh+aXpFznfH9rWtqv/KQhQ/2xzt1ba8lnw
	3+sRuq2ZQ3xivVqwhxt8eaBMoJ1oJXptfn2+38Sajuy3vet8dZqS/lNvS9Id1rzbUR86IB0reZ1
	wgiK8MWhOHYvXw4qbM8k2xpW4pVCrJBbQvwPuliO7m99s1KLDRrPY6o8gNBLmgo48G5RGCtjqzM
	ZwT7lStjGpeEkgyevnsei+Pr7U/a2iE/UkwVcAFWVRog6IzeFMUZhPB9Qr/dKNKN1oz4xbdzwf2
	1A1twFv2BJf3xYW6ovkNKZ34V5Zi6NJMtMovP50LCNLrEboonNFsCtL62rVL5Zva1uKWbP3QOYn
	wo4C61qKK7jhz0+NfpsM9FplZEAI7uGPZGplHJvUELFjvO9wrE9bjv/5gl6cMwLyAsBtLvIpolg
	2zNoNYPc42KwSFjDy6OaBBxwNmvpnoXD0zCSgyXQsUJqrQdY+LDBEBLCyav1T/ScvjKJbIEb46f
	hRxy4YPaCzQyPL7rNuhikCYZ/yUSTnVxaS4N10zCzoUiOPiUIDQO6j/SEyMNQX/rHTsW/Y71dLo
	ayvkxGngGjf4lbp4jf79DZspdSkHcopiT8G5FPZZ4w5iT3IttHP9eeQlxvT0cWVESZOQPbK4bR0
	=
X-Received: by 2002:a05:6a00:4c10:b0:8c8:a4ac:f57c with SMTP id d2e1a72fcca58-8de2a98ef7emr1339763b3a.7.1796370557817;
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm960593b3a.47.2026.12.03.23.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Date: Fri, 4 Dec 2026 15:49:05 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
Message-ID: <axJdeK035BMK2hE_@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
 <sashiko-outbox-248471@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248471@kernel.org>

On Thu, Dec 03, 2026 at 07:11:35PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits prep context and upcoming
>   lockless caller
> --
> 
> commit a2034c75d6befdcd48b6458cbf4699dbb663c968
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: make generation page counters atomic
> >
> > No feature change, convert them to atomic so we can update them without
> > holding the LRU lock. A temporary underflow is fine: readers clamp a
> > negative value to zero, and the counters only need to be eventually
> > consistent.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Barry Song <baohua@kernel.org>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Reviewed-by: SJ Park <sj@kernel.org>
> > Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> As reported by Baoquan He on RFC [1], should this commit message state that
> this is a preparation patch and name the upcoming lockless caller
> (folio_inc_lru_refs())?

OK, I can update the commit message by a bit.

And BTW isn't it a bit too noisy for sashiko to keep reporting on really
trivial issues like this?
