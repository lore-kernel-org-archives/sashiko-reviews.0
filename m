Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778617;
	b=sPFQtJSu1VJgCw+1M4flm4KJZ5n7UBX2K+SM4ga8L5ydjoIxtqVy06WTBqenxORMTZSy
	 EBjU2zAp6EFBFMD5LPJhVBg8kEc6mJxEDd+krbwIRAjUwe9nPOKFwdc/snrKktg8nYqPM
	 9/N1yawld2OujIVF+Wr3xaWlhePCbaDdgWisH+FSUAltA41Z/poQ5cKBjrDfclIJiLmWA
	 di4GmZetN5Nk2ANeAFvh7+OzNBFKSXyfXq36iw2+AmR3B8+emD9Y693y2fPn1WNfDDPsq
	 AzCEbrKNlanOS6J6v6sxEjm2SVoigKAUDy0FxxlOsrOJIkz8fugED5krrBlHJTIMGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
	b=Wp7ub+n+JZo9qdpz1FrBY46+6EduU05E/Yan8/F6OliakIX1h8xXYgBVuty/4kGsc1MC
	 H3hSOafyXtUrVcJTBuhoz+892Leeo/7X4oX2NmX5fFLyNTfWzHC3/xw36hoeeAYKrS/sb
	 eIoqk+xvtk8xLVYyVS2C7SQDdbKhU8rDgGJtnyP2cgZjFeZHGDgawfs+VhVEEdCg2tjK/
	 ofE2SB1ANKI9ptsk67W6jdYlK/66tpJ6X8D2P4B0gWxf0XJN+ZbiiQEtVxwJ9mj3YmYnz
	 glqNg8KpVgA1jCFMFnnZ/F/amhG5piU1+pedX5IZFLQ1IKvN53tBAZKwW6cciwr/8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZbjykgoT;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629B4606A33B
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629B4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZbjykgoT
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67921b515a7so219364d50.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 17:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778616; x=1797383416; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
        b=ZbjykgoToCNFINjnZMY4YC6juchFwEhZJ65lSmDsSYiTdH4akZd73sVDXM8+ewJyPz
         gOhi5nt2uMClrhwl9s1QNqsmafB6rQhJg6ZnzQfLLZEAY1KxqXo/nc+K850ecmlI5dUj
         FYi2LnByOhO8iSXgzGz4U69M/GTQraCchjMi4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778616; x=1797383416;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
        b=JPEEAv7cNvPDn7BM71ugiNq56Y8kpi8/7oRbntTnELrIF9UWxREJ8toCIEGdvkeutY
         jBEnd+uzYqt3HJ7yr1Fjz5ok8kvFfO6ikfLOplyxIp2oTjd8JkZsoKBRg6rt3CGGeI/K
         K8YKs0fdfvb63YrBclYznG798G0eIyB3eX4+JI6dnYdzB1hMToZhHXLhBztjKVp1UGhd
         xnHemPmkKKzVJozZ8FIaAcY8k2vzdvlIRfzNPPCIktijq4XzWKPNi/eWHJCoHbtcaoC4
         0Nafy0BCx7J3jk07OQsxaoIWN1ZcP+zDIgBjildecRzkft22keyznewqrVb0/gPfoePv
         T7rw==
X-Gm-Message-State: AB4q+uHBCUJFuBHwWWiv47Vndezp3e4Y+QgR6Zura5aFAUwYThtTVree
	yvL8NbmTgxjRLlS6HQ7f/T33CEnBkHSmiBd2X4FLjwN1QH/KGBeknUM3CUZ3EnE0p/l+IlXIhTD
	DRxHExS3RT3sY/ak=
X-Gm-Gg: AZFdTZemS6lO54o1aTWKJgwabSy/mk01LVHSr9fDWc3MpRRuz2FnLDHgXkBupv958FL
	Nd1e1q2TdhUWXZlibs90wUJl+GviWyJ7jGmxGtUmwezGVjTMUXF3FTtr4OwOhSOD2MF3vn+3RE1
	hwvJQ5XLp6Q7c+SboLWTymf2rDwOHBj0Z4L9lZgUwfgyc0ufnS01xV2AlsjfSqfo+Zd5f2r25g2
	KNdsXow35hm4+U/Fo8N4C6uOHM2ApWx9VloA95zl3igtN5qAhETTO40vYCHWPkMpv+ux6kXVNBd
	CHbGSLjtBewXL/pODzhkB1bWQpvKvumTqAr4yKlzdxzU5/O5TQKWJtkS07rxlOhE3s4vCwv9bQ4
	1LSNIFvLqhDz5xJoCE8rc9wfQThjnWoaMjl0hTo+FsBSoCEI4rGE08R9IphDe7H0TKP5RW8EvTY
	89LImys9I4zo1ic2d0hlMF5FtQB7dAciZmS5mjyftGYJ7RlOUK0bighlo0jjMoXcIf+Ev2+o4SR
	4ZBAsfLW6hxp14zMsMZGNSmds8tce5tKEZ8hAQTiu17T3Huf513XChUK6lSkqHx1wyM0LrUqX+K
	9tnXd4rU2WaRNO7AK4RdF5m21ZWVlWAsSik6zZN3b/sHchAxDDM8tsPp1W7WLN/HnG/kBxnepc0
	Lp7ZJ052IcN/rUqrfY9oekfpKvzbAsJnlilA6+e8aFlXSg1kvU01QEntGK5PsQwGpvs/Z5apio5
	/+rfncCi+o1/x3p7YFqHAErs+gyvnA0WegUyyKkx8c3jYQztLmY35TW0jS+LnIqYn0E8VgLHfjL
	3mpUwv7WioRlh1LGmw=
X-Received: by 2002:a05:690e:12c4:b0:67d:ea44:ef04 with SMTP id 956f58d0204a3-6802db62cbcmr454566d50.94.1796778615919;
        Tue, 08 Dec 2026 17:10:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm616128d50.19.2026.12.08.17.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:14 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:12 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
In-Reply-To: <sashiko-outbox-255283@kernel.org>
References: <cover.1796670031.git.chris@chrisdown.name>
 <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255283@kernel.org>
Message-ID: <axiqdCa5_GN-jlMz@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Does routing all kmem page orders through obj_cgroup_charge() and
>obj_cgroup_uncharge() break per-CPU stock caching for order-6 (64-page)
>allocations such as 256 KiB GFP_KERNEL_ACCOUNT kmalloc() calls?

It's not as bad as that, since the charge stock already misses for these
whenever it has something left over from a smaller charge, but there is
something to this. A slot is trimmed to 16 pages, so anything bigger
usually misses the objcg stock first and then goes to the memcg as it did
before. Order 5 happens to show this particularly.

So in v2 I'll charge and uncharge anything over OBJ_STOCK_PAGES_LOW pages
directly, as before. Here are alloc and free pairs in ns, in the same
setup as the changelog:

               base   v1   with that change
    order 4     143  104                106
    order 5     173  186                170
    order 6     255  260                253
    order 8     378  398                382

>Can calling obj_cgroup_uncharge() here deadlock in NMI context or violate
>raw spinlock nesting when reached via free_pages_nolock()?

This one isn't new with the patch, let's do it in another series.
