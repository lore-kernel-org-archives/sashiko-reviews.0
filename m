Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536638;
	b=bT1NwgziPJ0C2N/Jha6tlfwL5r/bNB4J/x3pcfA3XMX0B/R/RPyPxMN7top9Bo1VM9jn
	 WbNyxF97T60BOP8S4BYzmvThnPAjhoQ4mvYCXMU0ig0V5GjJKzrKRGdTm56+NpwDKC6xQ
	 Pay6T0ay9Qjr3hOS0+j00scY/pcyvqD4RDZPtMdw10+mHvpE4DBKjEhpGLpwx2U4Ui+IE
	 SdsMcJYk5eV9nzpH4FIMnSctuFoysFPzh8Lqb3+SH+0ysLMYWIvK1TtsbuOdbCTiSgT/P
	 dRckJu+2V/bKuII8yq5N9z1tuIzV/vEYtS2+uCl8lTdDmFqb1LT4jPBDroXxtEi9QFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
	b=C6nwyQQYJG3Q+KmiZxc56ZCqg6NKsaResV4b9VfokhPlzCjroxNRVuF3/pBh+8pjTfIZ
	 JfVcB6I2y8hFqNJJgKlDo5SfMy01JtqmYylUyaxsP7BWzGQALKPhrLu25yrbuhPSgXmVi
	 Cs/IFq6Nyqzx3wdlbRxoadirLu+gSO55Q3ZktDCi5FJos1rxr0QVTwTgS5tZdeDFe+0iH
	 pkE+Qq3ZHtI7okNB3Moc1bbk94IJjayPNngabqejYrzYtEGiZ7oqa++UjT6gcr9aq5X1h
	 lmsDIeQ/eZ7dF7Bq1eN0SlQDB1UeYdiPd5iTzAqdaEDxIA4JVD61m7r0CpAibJCeJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O5ZvuAoy;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45AC606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 05:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O5ZvuAoy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so4128895eec.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 21:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796536637; x=1797141437; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
        b=O5ZvuAoyHDWwcDDg5I6KTVLgyt4rjZ6v3h3xF6lzI4xyJ9z+7hUmE1BvxM6pqFgOe3
         TE2GQutICC2mJhZipW8tJu5c95pfewcfCvCJ+ayeuU+1+QnoY0Oe5Qj0FmZnFRfXECKE
         8Mlh7vDCLG5QQsUz3npBqB29ZaxTj5EsRGyNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536637; x=1797141437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
        b=HILL9DCZYZ3DOWx2eP+FEnnKLBMeva2y3Wfr6e8LRUCFWlMvfHW8TWoCQ7C1d7V4mC
         DQOiFvY3SBFxxhFwT6vJs7T/kBzVxGnPUctqRBmH5vKeN1Z0+Pl09Dc3DDVFtOXecXRA
         sPdahG8XDlywSLe3Km5I+S1Wj2mj3RTBEIFdVHJho+egt8470AZhf1to1w901TFFVxJ1
         CHwO9NqAuy1Q30m/kfXosIgBfsmkigXkHyVAlYYBNF/E8cwrX/S0KT6k5/o0M3vE7oiy
         nHzxnQQf82yBAHi7gHlRmP1xaPmvQNMLOzyhoyKv5jEVZzAMqdB6h7TvAD/x4rH04nbE
         EdUQ==
X-Gm-Message-State: AB4q+uHq3K8G5SkjshFEssT8YOYCVNyae1XBwZGoo6xo0Y6+SdMB1OFH
	Yta8Gw5df4pqdwAD9iH5Fv9FQZv9LXfGo0v9Ig7Cy8WG9l9qHVBpPUZc4Zbdc1Gw6+suU5NV1RM
	BNw8=
X-Gm-Gg: AZFdTZe2XJLAmlCdsrOo64xwxf6xahg6GzVs9LarHmUiu3pSIpiS1osSJtCePH3UftD
	ALMNJKc25C1T6baUIpQRTdqx0GZ1v0fOZRMMeOEBRXQ/qQ2o6lBEoGvQq7/u/BVuXfNm6j2aYAY
	juRkPuTTuYdc6dJLZn32teA1HwKwC9b0V2JA6TKBS8S0iXjQlzEOqA1Y+qAuOM1cq+afj721KcS
	vk2KJWwFfnNCwomM9lvJ0iGcc1Uq4hOei1O2f/TWDP4V5YDEkZEFJhbmLqJSmRsB5a9LNpDQDWA
	ME/XBoSaSK3ha6NQO5kOA/WbOAF0SecWdOzk9PmjrJpOPSZwCYOfnwb9XPQulbim/NQy6VB0ADC
	JF6I68VtvqcPKgyTeP7ti3i4jww1BVXjNBMmTXgaXKFeFYpfbk0TZWQc2DfvHx3FFbYwZ0BaEnF
	VUlSGlkW5ur5vkMTedOH+nBBIYLqBffCHBRqyXOaRO1CtF/QPrmYnlzTgrF8v1PbuYwGNXs1ktN
	QpN7p7F6pf60Gbogv4S/2VM+WNg02e2Ra3Ye44lKBkjjQUI69TMAFZrcanqqyw4DruvPSfOk983
	aYicbe9cjQFgv8VV9tMTjL7SnOFq3gCfyYbb5oiLUB2E4Z0mb/qAPzMUVtLNcT6TczAa
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr7639110eec.20.1796536636989;
        Sat, 05 Dec 2026 21:57:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm43474690eec.18.2026.12.05.21.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:57:16 -0800 (PST)
Date: Sun, 6 Dec 2026 14:57:11 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org, Chris Wiseman <chriswiseman@google.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Message-ID: <axT33BKUWq1gJwj-@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-2-senozhatsky@chromium.org>
 <sashiko-outbox-249579@kernel.org>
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
In-Reply-To: <sashiko-outbox-249579@kernel.org>

On (26/12/04 10:14), sashiko-bot@kernel.org wrote:
> > @@ -270,17 +269,12 @@ struct link_free {
> >  static struct kmem_cache *zspage_cachep;
> >  
> >  struct zs_pool {
> > -	const char *name;
> > -
> >  	struct size_class *size_class[ZS_SIZE_CLASSES];
> >  
> >  	atomic_long_t pages_allocated;
> 
> [Severity: Medium]
> Does removing name introduce cacheline false sharing between size_class[]
> and pages_allocated?
> 
> On 4K-page 64-bit kernels, size_class[255] is 2040 bytes, so the 8-byte
> name pointer previously aligned it to offset 2048.  Without name,
> pages_allocated shifts to offset 2040 and shares cacheline 31 with
> read-only size_class[248..254], including the huge class at index 254.
> 
> Every zspage allocation in zs_store() and free in zs_free() updates
> pages_allocated atomically, bouncing that cacheline against concurrent
> hot-path reads of size_class[248..254] (such as huge-object lookups in
> zs_store(), zs_free(), and zs_obj_read_sg_begin()).
> 
> Since struct zs_pool allocates from kmalloc-4k at both 2128 and 2112
> bytes, this saves no slab memory.  Marking pages_allocated with
> ____cacheline_aligned_in_smp avoids the false sharing without changing
> the kmalloc bucket.

Dunno...  had Sashiko supported claims with evidence (benchmarks)
then it probably would have been easier.

size classes 248..254 are probably huge-size classes with one object
per zspage (one physical page per zspage).  Adding/removing such an
object by definition results in immediate ->pages_allocated update.
So I guess that sharing is not bad?  The same task that added/removed
zspage updates ->pages_allocated.
