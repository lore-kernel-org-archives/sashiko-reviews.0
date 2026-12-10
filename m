Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934803;
	b=ytLFzvIYwPKop2aW6VJH1FP30QFtRrufqXYgUlmGedYm80rsmuN2brda8sY2oq3j6wth
	 KLxsO5CcC7/8DzX9p0fj7VGbyS48I7VwZQP9T9jt45BZJN2rW7tWp64Q25I6y3Gv1n5x1
	 p+iR7mtWRzVWquWa4aeO/V53rMJ4pS3gxXl/t+r+2AnJb+/JCw+wKuWesBrjzjUj1IE6t
	 0StNvmlNZ/KFxVQ728P4AQy9/xgkYL2NtAT6qfn5pJBcjPg4P9FKlLYs2muuq0s5eXme4
	 9NN/lSpuHT3addgfTmf+IsXnXf2TPxwZypTuP/ZHCKT/buLUwCwiELCTqBPDmeQPF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
	b=niOZhfdBgyI0Dqt6OdaXhYixaW+g3Zl8yEQWhiguyBsYCbLWjwak/w9WSs0JEQj9zaot
	 HmqWe0iuDIDAatCDjicOdxcsQh3vlTZpdISLxakqBjEWKCyAmjAWHNDo1rGBbmAwzeBkV
	 FSPxZOjBAPhe3YALQBwvdeFnyIb8AZmRbKJIei70w2UuUW4JqPRwbYgbcLLI6uZIqJCm5
	 h2lD/FNkmpk6Uthn6Q+oVJ1IwH6zYhYhY4gsHRZLq7ebv+DBCD6YJoyJ8YPNuGvY7JiHx
	 5yMeRJz/ndfF3qnT8tKB99UMWlho3JrKWe759sb2XrGhMaEqiG07OC0QYiGzGQCQ1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ote8YEd+;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CEE606A334
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 20:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ote8YEd+
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so75733a91.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934802; x=1797539602; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=ote8YEd+YE6qezOyMi4R49mC0Jfw4PxR/XJ1cju0/Qf2RT0TA4eJzAGQ7wy7otCNhY
         lsOQbA72Iz0qPTvSg4lAqRfI06astUG3cUol0Ac5K3lGSJ70rBym0fpkGA990XNgDLQP
         i9CSv0T3Qie62uHoomkZC/31T089Lmbl7UXICJTpNrWjRgItDys18JeXtgPkaIUWqE6o
         4OZudHbUHq7+wsSviOfMAYu0WkTf4fK2s77JLaGqH8iGjaYDuW4s2NJ0JU2yxQ2c3Q8k
         SNkUFrz2FYwzA7LWB/wvyDTxEs2os5D+ymhExqKZj6bm9AvZVDqb1i92ord6k3dK4nIn
         TjZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934802; x=1797539602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=lgRTMSA0HsDCyvjvilH/Buy/B/6pirjKcLoI3Km7fjgnGgHs9I5917MAYNDGqPI3EW
         v3/PRD9KO0+7YyaY+fv6XwX56Z4cWct0df8xi3Rzj75YLY0QBaKye7vWmRzLR8E6c0b9
         Rrs/GHT00ueZyP9eUQh68nFwM0+SmYJ0RetZg0OZCEjjouAwihLqpuXhjlXXrDFP2eIk
         b6a1IbyDyoPDJ5mSqIodolqSeRMPMU0RDAmoJ6VMlXwAa6tthlIsPxYyroDPbjLxt4sb
         UCItsAGJRQxKQFSb1c4Cp440rV8utEdN/VDd60F3DkNEg3uHrJMw0MotC+dCQn7wQgFx
         rWiA==
X-Forwarded-Encrypted: i=1; AL+hErG8xNBX4n8BFHUHFWWNL0OeAUfHl8K90A2EblmmgQD/snVn1bQy9GezwmpLgoB9pfAitr5V5wsrEbxVYYzi9CA=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4q8n1cY5k2aGtNDJdd3/aHJ6BaXMZcoz2mepdxWRGkem9om9V
	4y9AJsNSkWwobFnDxZT2HTXchZNzeSLvMfc2EEzYOID3Gw1IteryQnRQ
X-Gm-Gg: AZFdTZfZwiIlKt+7+P0bcY/bCIgnD3/yfvOpmZPq7dpg5XZEW6AEjV+b+zuD9IX6Xby
	qHPsQFGUcxT8lF7HVfc+XLjkIbArlEMR5NJeMA5cwdCgnX3puZ5e47GJsIEU2d7ZPKwTBdgUXhh
	EL6OBRszOqJSmx1mqtki8TQwj3mGOagLbA9iw4XtYJZnr5WGONPBfepTVE8r27N4rCUKGHJZnsA
	30fDoKOXbQWi23YFf7SV+8WwmJ5/0XggSDM13W0hcthzXk+no4ZNI6cnFenEKP+bSQ9GXt6M3yT
	cY1DzTtPWOBw1cIcSAdYCQYoene0GWDFwgSa19kGP3eomzffCKCx9CYu6xFumZU+UlTT99nR5JO
	SfdRWlTpY+4ple9HB2p+e6q5btQdRIGhJDixLoryzG8Q0/nbxGmFiYntcYXq89ahKRjFzW8bHeK
	qOH4DeypnPVaAvGeHGdb4iOydrfuIYtkZYFoLoQqGZWmbFCYsEuW9u43W+okk7HURFlX1z1HFpF
	CMFYRNIL213drgFNnq5+xTphbD90Ap2/PXuVuU/8YN8dPQ5cs0iDGKiLVIhg1DmXsXPG8iDvSvw
	3jt4CGqJ0Hlj9Uw+zKLTHrrwjsjC9oai3jlAmUvyQmb+ZXigYVMsSrpaqxrWP/0PSVz2KuGXmLu
	8u1qpvWOrdElaJBVhFI9toBRtSKQR09Oz9e70xVPUzD5wRXzyrY1FGUC2L8SMCCkU
X-Received: by 2002:a17:90b:390e:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b8ba6daadbmr212437a91.21.1796934802141;
        Thu, 10 Dec 2026 12:33:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f293ad99sm115453b3a.53.2026.12.10.12.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:33:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 07:30:18 +1100
Message-Id: <179693461861.2.10788659130882113571.b4-reply@b4>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Kairui,

On Fri, 11 Dec 2026 02:27:03 +0800 Kairui Song wrote:

> Hi, Aveline, I think we might still have missed the page table walking
> part?

Ah, I missed that. Thanks Kairui :)

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

One case I’m unsure about is an unmapped file folio that’s already in
the youngest gen with refs at LRU_REFS_MAX. If I mark it idle and then
do a buffered read, gen and refs both stay the same. I think I’d still
need the idle bit, or something equivalent, to tell that it was read.

Thanks,
Aveline Noir
