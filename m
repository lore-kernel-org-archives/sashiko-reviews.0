Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282256;
	b=gGfp1wDU24RzHIWd4lveFnVvYKRAcg0mQ4eqHatt16ZtfSi1GILXKBBEhRWFtzOSP0PQ
	 zrOWs1J0+dmQqgje5lN3unvipd5Cu3sGUR+R4+I3YxC05atp2cNjzpUCOinyHPId01udV
	 a3Yun/su+ZJbXxuROGWwJB0sFWCdz7ov7frdqZ2ZmvzGSeXrJLlJZ9QDVHRldtvVIAmYg
	 cw49NfHc+q0NmsRYtf/Q9G1jvKnUI+ka2p6zhs/NIZmhD3UxVrZHhOqgWdKki6RfezGeM
	 lopRvt+VEtcaKwomk+UEIiHt8Z0Zabt4hE5gql5o8PxNsEMgSNY5HM34KovwocV/q1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
	b=lEep96OIiN2GZxwGZAI+uB+ou4Ao5e5WUwyzPX4jYJZ9YZNV+kC7ttwvhjRi8JBpzIZ2
	 pUXN++co66I+L1j3stNGlvNQVlebUN/J8MloV5T7zmmJX7l1BsT3MgURLL9+Ka24tfu1H
	 aGpcmGeDJ8lqfBn+lKYlfl4XEsxFGe9Ku8MO6j4zIW2gmZs8cQeTiwgtwJ3xWoCi9PaJg
	 hGqgFw77n4B64A4/lc9sW8pTVvev+vN4R8cIngvb782gh4iGYzELw06R7UMX//0adb1pp
	 m3uVqvIP5+nUwHHW5lraNp68jnplW/mSEqWBfFv6m/MNib5CoKQ9ncwqClJ7D1l+zvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hihfQlNl;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00D8606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hihfQlNl
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so17128f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797282254; x=1797887054; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
        b=hihfQlNlad7TzzDtgP6MYTxOgO/ei09I9ctMqymu8IV8kmw1CoTu4cb+7QdCYPgrU9
         KwVi/voOd/D5rOqxq2lNdsUF6Cu2fOUeDzzC4kAC55XRNCr1nad86Dj9rWD4Y8u0K1es
         q/pRbtrRwTVvLkwz4sOMyGAUgC1U6kGPA46vs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282254; x=1797887054;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
        b=PywSrw4A4prD8vrIixAJH+UuwkdCDoYD/S2AzRwIr/pvNpY5Ui4zOYx0UOBPYyBR9J
         PifmEHupxVbJmTkWSd1M4m4RNe4hE6BbZc2xTJm83xOQJsaz8Q1ckOEc+6SajUdUn/w5
         oI+sCTomsMbzFF8IzcKqPEzfT1GOmMYtMti0x0KrEPlgouQsjo2b53o3GB0BxTF0BFUF
         PDuO0ZY3PwpQ6OFP095+kbam1lbtOMNmVmSfuVeRmGPwe65n6dDXkbIRWMRYcijvCi9H
         0NR3DWpspMVG3kuSSwKa7FTwZqd+XE8dxU/Sx/uYrXWMH98R+Xh3hiO6GmOSP5ooTHEJ
         8L9A==
X-Gm-Message-State: AB4q+uH74dLSn5td7k/dPGPO5TfxhvKHhiFEUiX3BaTN/DGBMrlH97nz
	ZDnmUaE5JOzPdBPAYdhNePnK6zS2UcXf2N3JwSeLfUw8XNBrVgoQ1Yuv1n8KCG1fdYr6EI6RuF1
	nN2bzOiMI6OQ3eDU=
X-Gm-Gg: AZFdTZfMZQNmahV7YpBTJqcRPL4vZ5TdXxbGjvw/PQlARSXHsc4tD+ZlBNnXLb0NCin
	RknkYLqL89dz+C7nuyyw88hrn+CHVqrL3Kf3tj/h4xX/siNkCBjdoJMf1FW1CIQxFX6od2FJrY8
	qV2pzenUwF8jfJTfG+Oc8BRWE/4iUZCT2J3Qy9Iw+ywoHgFmmUD2ZjHBLS+DHtmrH9+JHAGdvd3
	eTkcj5tMhgvXzfhY+IbOiHgA9KEif9/gHWZG/A+vCHEJJDYwlZUYeUTSFy15lO8ErGCQiOffYZ/
	eCCyvxfAgE9/w7L/rObFPAID1E11SpZl465sGDoPPgXnfjYZJwyhqoPO1i3qdUjFsJr8bpv7Xsn
	nWeM2VA/TKFmdhmzkgzeLOyCByyUs0pjYPiu3nEW6HWEJDcv+WIevwsUUHFQ0YNm2wNMdEXZntv
	N+SlC384xH6x8u0Qw8Utu0GAHh/sKLghZS1CMN84tC3KspCYnjSj3mcw2BKac24M3lhu0U95N8O
	hdUmVl752APuAHSOO/1lkisxRzOo93A9vY9zfXci3hRAlY5iBgiIyrW+PzPlZyzIXnuDlfliClE
	MvBcG3rxgcPCI7j1hf4mBsukwfkNMbKbNnDlZ4HB+AFaCtIiPedMg9ZNEFaUfBXDGXVw0jCNW52
	ddP3Ca3hTon7JIj3AfHOpaf35hV+QSW7RTeYFM2ugxs4nXSPC2ANijl2xxoCYnxceJ6HyYk5IjC
	Uj52VVjV5rNFYIkcFGbjDDjMjBK9+612nk9COBVKNC6mVcKcOYi9JSbOd8GYpPmvTHPdsl2zftk
	/k=
X-Received: by 2002:a05:6000:29d9:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4e4e69a11e1mr10159760f8f.18.1797282253608;
        Mon, 14 Dec 2026 13:04:13 -0800 (PST)
Received: from localhost ([89.37.173.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ace35sm341884f8f.42.2026.12.14.13.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:04:12 -0800 (PST)
Date: Mon, 14 Dec 2026 21:04:10 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>, linux-mm@kvack.org,
 Tejun Heo <tj@kernel.org>, =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
In-Reply-To: <sashiko-outbox-269358@kernel.org>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
 <sashiko-outbox-269358@kernel.org>
Message-ID: <ayBZyjb15ml0JZ2j@chrisdown.name>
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

Sashiko's reports are all fine and don't require action, this is still fine
to merge.

sashiko-bot@kernel.org writes:
>Should css->flags be marked with READ_ONCE() and WRITE_ONCE() in cgroup
>core instead of wrapping memcg_is_dying() in bare data_race()?
>
>Bare data_race() only suppresses KCSAN without preventing compiler
>optimizations, which is intended for diagnostics or heuristics.  Callers
>like get_non_dying_memcg_start() and __lruvec_get_live() rely on
>memcg_is_dying() under RCU for stat redirection and live lruvec lookup.

CSS_DYING is set at least a grace period before the memcg is reparented.
There's also no repeated load for READ_ONCE() to protect. So this is fine.

>The underlying race comes from plain read-modify-write updates to
>css->flags in offline_css() and kill_css_sync() racing with plain reads
>in css_is_dying().  Wrapping only memcg_is_dying() leaves direct lockless
>callers like __memcg_list_lru_alloc() and css_update_populated() unfixed.

Those don't go through memcg_is_dying(), so they're separate from this.
css_update_populated() is smp_mb()ed. The list_lru one can be marked
separately in the same way but it doesn't block this series.

>Using READ_ONCE(css->flags) in css_is_dying() (and sibling predicates)
>paired with WRITE_ONCE() on css->flags mutations in kernel/cgroup/cgroup.c
>would properly mark the concurrent accesses for all callers.

Every css->flags update is done under cgroup_mutex. Also see previous
discussion of this here [0].

[0]: https://lore.kernel.org/r/bb111514d227930662791327906e8d6d@kernel.org
