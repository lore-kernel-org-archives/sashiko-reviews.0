Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864183;
	b=p5CDi0ny9yW7hZet1iiezQ5LZCCllVxVrQEX1s+JuBfap0RQp8vjCT4kdVysHa9Bc2Z0
	 t1foBVMK2NIedSSxF+REYYB6fTiKhjayEWWPx6pSrL3pUQ3XOd8wD2mnbmZY/qNjeYAGC
	 i0eMDtW0KezuJ5bUYCFGmlQCIfVCTmeWf4bLsmJSzgqNdwv7QL7lD9mzXXfGi5ugxWMBy
	 ezZeRWN2rm/L6QkKzovHCYKwU9Z8umV7/Nik9lTzhrAIY1Bbd3NdVG9bunCJn71P5iGsP
	 HM7BJ2EnpPTJS4eahoY20XQgrQg+BkN45rFfJUHPKTVETJr9rWX73zb7qWo3khDwUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
	b=ZcOT8CJ2emgRf/7NZFKcMxOuxtK02Vs02lvqQ8JsGDiWi7SDuk3ED0KNo4YYLefw/ghL
	 6wq5Ipp5bzca4D0dVhECe9xMMUKKz6bHF9kUVm+Pa7sD00GWlzGpQQUNIvmza6qRtbGpY
	 OqneckoTu5bBSwdc3pFbdg6qB0LuYFQwClYSp/hFFywHXrMTMNclRKw/sRHzeGrqVz8vH
	 0devUfGM7oZSCzKqS/9dby+QVRoq3QkH1GoUMftvOcG0cXsWoCdkJphpRnoZyBtDqkvx4
	 7E9NIYjCP6sxbM8dAeChMlntRt86Xz824zBIk34lTKZz96oVAXLvFGP26nAf8BFMX7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oVUYSX5L;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26343606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 14:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26343606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oVUYSX5L
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1851988f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864182; x=1798468982; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
        b=oVUYSX5LS0pg5t/6/lIFtiukeMG/NgaIvT2zzbA2BJmwDQI+08cx8wFpYKOp7KtPTk
         Vh5vGamLhUvCtutBgiF8oj/PaopeUwivbDDVvYEjIJjegex6A8lzW/GMNZsQScyL2Knp
         YIErAW5pd4eBskdWC1MYcUkaLHpZy8Mwy4Pdg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864182; x=1798468982;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
        b=tPu4c4ZzmUn80hqFwqa6QZcoxVncdP7zEbodK8rP3RGibCg2Nsm5h4Oo/FC7Z9bNVl
         5KTGWlHbNsi/8OyuFSj03MxuiiU5Y4ef2JGoJ7+WVl7+6wiAnbtsCOAexGkK7zMgQKDG
         PXgFgf/Hl8qS8jhaD4vqXIkscG0YxjSFit0v3q3OWaDl4esqaVK2WwijEGX+5FC0fg7N
         6AmKc7MtEaXTwxZ+6XtXoOOtcMByAp4pmrsuzpJfs6KuYk5np5HKKRAvxtzk1V1xOi2A
         SXh99jf4sVEg54Fo+eAJd6F8+0DJeKYd1eHHBUyk65JAKtIWL6zcKhXZhJoOC1bdy6nk
         GeZQ==
X-Gm-Message-State: AB4q+uHanw4VtphlcIb+PYfgXFH/GfefZ6ElJF0s/w4xAgB2Bf/kOV8x
	1YKYr9GzCiAeJbNlP9VUeDbTxML8A1iC2iFcaHtdUIU2MG8EWnnWOuS1ozcwN+GSu4wgoE9BFkx
	R+8FFsJk=
X-Gm-Gg: AZFdTZdAcfB6ISde4IVTbqRVQWrHjTz74XAY2vk15Mwd4R/cAv0PT9Rz0ESThkdLxqM
	o54LLtuKnCGE6MELJFK6cFAWpxB4pvG9xRUsqTWRuow7+iptNje/bXlHZLWP4de52EAJVqWwdYG
	ZlbHUoVUMCT+AaB7iwSL/K0c0PO7KtMi8+R0TsJaowqnrSz0MPpG3TOLImziRnjgcIC5ZtNCVeq
	FOqNuWqFXXwmKH38WfkvbUKmTbwk7h4heCKS0ycdEtLTd2GyaHBKAgKneIT2iFL+W/c4ruXY/XX
	0TqPLbBT9fvo4lnse5FH4pIgeEHlp5o54mGsqEU7+MgUEYQJ9dPPW3YxEUYSBuqpp0GzUmXdg63
	Laol+1uJ2LlI6PN0UQAdXNwIjYATNVsUEfRaW/hT14HVBuRoKXmxTvyhr1GPo+JXmTP0YEanXtl
	AFwWrqMdAyY94HA7T+wc2JScQBikzIk4w+Hn4+jloc4mANQ/nYa/46gCzxG3ugn6wrKv5r9e2Jj
	oKYMr8SUI7hXtsEVIFMiakSCvSijl/tCn8yZjYu/BGHCAZlNtdaRA9Yy40A/XdW7piQ/XWWs+5J
	gt6Qonjf8QJ6SuoqXR4kxaeiNWIsivOyp5C561qIeW2vhMzVlQmjXB8yHUPgPs3VIv4APfebeRJ
	QE/yWuvSFDK1YI3SrsyQHK+ST/R228dUTAPJ78yghY69VtesB5rgC93u7nseSdMLmAoRGF1P7af
	gEkQs7Um9fgD5rdmRHTRsuXNAXtdHicbZSjfhdBexLkNWPXSym11CnL/2mCl1O0MWlZJ8eT/EKF
	aIi0wxCDQ==
X-Received: by 2002:a05:6000:25c2:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4eee32f1be0mr11354614f8f.13.1797864181579;
        Mon, 21 Dec 2026 06:43:01 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm17610551f8f.4.2026.12.21.06.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:43:01 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:59 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk68zHSn2_-iu7d@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
 <sashiko-outbox-276319@kernel.org>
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
In-Reply-To: <sashiko-outbox-276319@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can returning MEMCG_LRU_YOUNG here cause severe contention on
>pgdat->memcg_lru.lock and wasted reclaim sweeps when all reclaimable
>cgroups on a node are below memory.low?

This is not really relevant, a memcg below memory.min already returns
MEMCG_LRU_YOUNG on each visit, so this is just parity and making the
semantics correct.

Before this patch memcgs were simply reclaimed on the second visit instead,
which is the entire point of the bug being fixed here.
