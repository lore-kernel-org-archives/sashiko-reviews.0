Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548098;
	b=yPm9tgGyI2kAfAFXPbYRF2K6+aIjvgq110g/13k1hf6r+Oc9AmMf6dSulvAUe2nj9roO
	 HPhFjXyGoMGqif9O9lLvEZOIUBsmRdG4BZqQtprc7LT20cahE5xjZsQ2eFR9/nZ4ZNnLk
	 ZfU9hBzysa8RSAFttliAxIkAgKd0H7bFdASaToRO0BUSEWRungTJRALXTBJhCeFXShWeL
	 gPvXBlSi3XSP8acZ7Hl4X9i5ZhtZsKDlMomFMc7pmsecsv5biASCKCxXz2cFR8tmqPOr1
	 d6a4cVTb+CcCPbZTtXOlXQPTki8MKHnYe7QAdk1yNPg9qacZERmbAflZhGG5wrnE4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
	b=0zid0aX5n3agivkW/1ENwztxm/cKSphtX2qPCxGYSXfEqI0wRp56DeGZAtpw3Klc9Mme
	 9e0H66N3Xl6IREGkWLaqKVbuaR/4CEDlAznIQzUY/qGhctk8FILDQS/vt92Na9avHgrfF
	 uGrH5P17rFRK3it4rdIMjXaKksjY63vl+dOjIAloTOCOt80gKmSQz+MXnKYoPGQqQi2va
	 Gkke8lUbnJCSWemewvU6Xn5PCnvQSk6KFjonzvFoy06msDkS7DCB49V6fJ6t67BfBCIXE
	 hkd7Lb7WJcQ/EYX34g/474aL55JZ2d1KF0LMfQXc19EQv1yBXEuF1/ZwjT363/WGq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="fGeq/sK1";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB653606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 09:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB653606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fGeq/sK1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so2882621eec.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 01:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796548097; x=1797152897; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
        b=fGeq/sK1G29fGRQb7De/QsuGmntu+xbL0aEY4tnRbfH5SKMXkkNhKan/gAk3QijeEf
         XdJM7foEjMN2mEo3WlanJVlILijGBawJuhe+uFM3wWZu0K5x8q3SjuKG6aL7F3O1Ojop
         8isYvm6LnT67bxS09+WCLTqitTlYAKtutrzzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548097; x=1797152897;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=my60IoKI8+po9XDYQ0qgSuTNMD8mNUrMju0PafUWP8Q=;
        b=jrlsXMPDCwvK8V5TmYNj3H5/YoIA9NMH3SLWlZAmOsrEe93C2QKaLgojRfvymm5qzR
         aYguum6doGMIEnq+U/I3qmzwM7G2sQ3vI4vXQErmp26ozgdn3j+Q7b8EF80OJAJqlgI4
         q3FTD6gmuL2A446sDoxU321muib6hAtUdezWesIP/oOcq1YD0Nm4OzHGxPt//jNQ5uOg
         QZ071BpYlSAagUO9Cl7Q0aeNytrHqqB9/gug8/6EfZbVIYkGiohGF6zrdqp3kyXY+rt+
         jXEbJHBwkNkZxrX49dVtCoOMajNUGGR5i0ZM6GGUW3cl/wq+zCZRRsnoy2VIemhBYNRK
         Imjw==
X-Gm-Message-State: AB4q+uEI0g4miqeNXiGFYE5HDgsKQ1qk//Ihc9adCPlnn6rWB+aMJwgm
	PUjP5BR3uvzgMTGAb4Oz6rg/A1b2A1CpGxqTMm6mcP7qAEI4VDSBreAPVkkyNFLBb64CNFSifsd
	nlXk=
X-Gm-Gg: AZFdTZeDMsS5+iD+LbHXQJ8U/8ORHmB2lyuNRnkSRCgFBxvBUWPJ2Vh3JTNW7ZiUYz/
	OBgP71Gj1IneuA3Yp0vPdATjsIx0LTzuUEpXo/MVw9RToBvsPaDeJdNIoR2HJDc8cDkXTOqdc6g
	kocMSva7qPHpqznk/TcIITVV7alvxoTJq0KYBB6iHjXo/blCxQSExNkh6ktuiPHA9F8mpf6veJP
	IBL1TMYprmmzcs01su8JcUwnhgNzotr+4y7VZWPHI+q1bpP19slzy4bUhsJCfb11iM7ZC2+zA6J
	fFHkpVVffw/u6T481Dykufda9G7xV0kylGHcuSnA488KsI9RbncCqsQYD41/U1HMZtB4n43RVlr
	Tnrkjw6PW3IYspRfGLg+JBvoINKNZqwroD59qg/DJKXnXJqRvih+gkkV9QqyGsFJbsO4RA6Ude4
	Qst60Bi0t4go6y+PMzU+ChA1TUlyVDDx2KiZeZxidXDJJmmc2a8F4R8rKBxH4jys4zyvhDl1ox1
	M0XcfsN+G1bBlCl2eFUK3yw63sKbYXnZUmhFTz0TC92qobn7t8RNwb4tTkZb4Jp+6XWESpmyj0H
	G3+e4qvr2iwmErK6kRG3QvuhZNCD2Wb2cplnfizbxTQp80qmOaCIGx16f9fIWwtHbsMk
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr7174230eec.13.1796548096877;
        Sun, 06 Dec 2026 01:08:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm30668609eec.25.2026.12.06.01.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:08:16 -0800 (PST)
Date: Sun, 6 Dec 2026 18:08:11 +0900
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
Message-ID: <axUls46RUkrE_fM6@google.com>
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
> [ ... ]
> 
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

Wasn't able to see any difference on my QEMU x86_64 4096 PAGE_SIZE
test.
