Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807028;
	b=xXHLrdZSJmN4XLw76N5W4s6KuF49UjHlT9wUvcNsD3WTOKWv1FVrM2sGnwrGrdTulWRm
	 Va1n7J+VetgCgrSe1iofGRTf+RzgxuZ4Og9soQf7NEjelzdAFU3YZ37E/gMukv8SNPqB9
	 8vK5qQEJ98DhKWrZCdzdTkDAg6KOKeR24LwGQvqOh7irStH9IOT/WGkHK5XmPhuVRUIkM
	 Uuva+uQ15nLgkPK9bn/Urh7E6pWtz8Ch3qfzt16fLhloYVMkspZDogM5g04lNVKD7Gu0v
	 tPB8f1faj9U/mwfea6WOTdyoH1/lh/cCvknwOlNXUtPb4F7wWwsuYwpb+0Lbb17RuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
	b=bosl8hG4MgjigL1m1wX2DW53zukRt872fijpE5GjMoqd9MF9DYhLit+xSLfU1DU6z1a9
	 pBvsto/Tpm1UTRzsOYIEKxEe93dO+SdjbmHGyUOPeQea32hCfWrK9arMqP2VAD6cu39D3
	 uY4GIXFcUizg4+ZSc0yYPS8+s6YL2zfc6hvskXEBjQkpTKcXE5ns6suances0TFMCVFHD
	 tyZX2E5Y127HCeG6LIRskn5u/QQ+SY+RforYurdyBWMDhvELJTLbrwwovV9R5gQWnetjI
	 s36OmwNpV3ardDK5ytb7SUShW3Q6/zoa4oaXpOZ65lXKPyOYPjTDMQkqd1keWU8D0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVNrY8S3;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A8E606A689
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 12:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A8E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVNrY8S3
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b324c772so4784545a12.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 04:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807027; x=1799411827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
        b=pVNrY8S3zWm+x2eXI7QvT1JR2LffLyPOo+ileHqP+D06q4v8o+3Wp/Cr88NqMiv9rF
         heMMkF/zu8gwrJiqCqifSCqIlJfu0GNE4icX+PyvgLx6a+MnjiWlrxinLlQauGJrAmuG
         5kF7zfi06rSH5oCF8oZnjb/H9x+f1IRS96MK28IUYzsdkJAfxQOFuuC5YUdd+ce4aoFc
         DUpQoSI3DbJx8pfRKF3uMQRgpiciRUwyOjEP6Obm0y+g+YM65yuRQGI5ZJT7VSkvlHDP
         1kayDs1bhvtnHWkzHG3fCO64XWeJ5mIVSQ7S8Oof/WGL04IE8n66UBQVLEg1zSmdM75n
         2xkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807027; x=1799411827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N6qlznaUeASuvZF1TPIBYWqy7FMcQ2XJ7lBEY5IJECk=;
        b=yQ9YG48So3hqCiYy8V3EWXZmn1iRAcoIqYLNR0dKbUqnVQztd2omifUKyrvBwwu9Sv
         Bn6gKb+MHjonc2Y6/Q56iFdqPuLjJmjfd4JQNyLmvD5480bW6zptXhOe605SngEPTcKv
         ILhRpEAFOPjO28YpS9n4xYNNhxLXlgy98hV2IXowJ4S80wVIfAne2A/vN+ACcgDbjdTz
         RNDVM6IfFUbSzk7hD+ijxnjBOjcQcLko4p2THuI3Km5F7QjSx9b6tSYp+4c7kumlNfQB
         nVt4qbBWVVzsoAahRSo09f4vU0mWYjadKOkZ3AILbztaitSJLoPwiTD+rSVu2W7l1HRm
         DtWA==
X-Forwarded-Encrypted: i=1; AL+hErEM97ZRDBpdyy5+ewZBMZ5nabcEWZFaWhmiC9gyw70dOWyeWaAmMWrebHKT6bclShbgj8E9nHIbIha70OHkBu8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIDPxWCGBsS8FJpuusft9c6ypMEmHNBLvQL6js7tO6GHfta2q+
	I7z7wGg5RQP1Rkwhwa/4fevBdOC2ktRcYc08QfS9Kj6u1AQqDJT4HXJT
X-Gm-Gg: AZFdTZcxY4a2WzvRI1rb5ATiX9cnb86Va8mJXrRl5gLzaxuqxQ7gZ5sD8ZXbss2TiH/
	Pulao06eUDFI8Y6sLqAG8pp2g7rVZBbpMvP7pqwYEO8ys5DbDmsaX6GGe2G749uQ/qc4gZGl8qE
	5Gxpnx4dEgIGXykEnESbPfxUEJNnpDCF3VI79vRZffHTB6Dq3oun+wR5FJm1l7fBvDoc89eaHyY
	EI3KTIGcGk02rwr1Mias2/o7Ix3cREnFL0yv7z6/2lRf5+setoly/L7Ma2LnZ+tX/eO/QvAOsKN
	XnK+fsjpimySX5SeTMKsYRfbIbx4NguaSQdntX1GfVTXBhIW2akUXJtf+0DG+Pbsl2ERVxEdXYS
	eGTnJaCLSCSfdKaK7TAUbPjL65SiF7n+ItP18xRzsOVg7q5T/wW0xgGJdFSQ2wkKdlNK5qQLz+D
	qBGPr5ymIOMd9Pyh4CWELIwi27hwJTxhCKexAFKPQeqrFi1ezlWKRc6AuxoKTdYoODe/t1JM1Jy
	eXmL32w6W+se/kWTzcBL/CDxrelx+bJGDnWqalAsJeR8VopLfvKnQnUETuP7iUo7conb3VV3Q/Y
	nhPglcQ2pfhX4654l5SuG9HxPoa7UbXUh8yszA+MxcqD5QA8zk1cUhI1aUtypyV02eyiqI4FTYX
	/1fojfcSdKSqaWXFqNHrbvL4=
X-Received: by 2002:a17:90b:4cc4:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3bbbbbc8b13mr24896350a91.60.1798807027359;
        Fri, 01 Jan 2027 04:37:07 -0800 (PST)
Received: from celestia.taila51cc2.ts.net ([2402:1980:846:e5c8:7b96:8583:f824:fb9e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm31949680a91.4.2027.01.01.04.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:37:06 -0800 (PST)
From: Liew Rui Yan <aethernet65535@gmail.com>
To: sashiko-bot@kernel.org
Cc: Liew Rui Yan <aethernet65535@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	david@kernel.org,
	liam@infradead.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	minchan@kernel.org,
	rdunlap@infradead.org,
	rppt@kernel.org,
	sashiko-reviews@lists.linux.dev,
	senozhatsky@chromium.org,
	skhan@linuxfoundation.org,
	vbabka@kernel.org
Subject: Re: [RFC PATCH] mm/zsmalloc: show objs_per_zspage in class stats
Date: Fri,  1 Jan 2027 20:36:58 +0800
Message-ID: <20270101123712.16274-1-aethernet65535@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-293513@kernel.org>
References: <sashiko-outbox-293513@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sashiko,

On Thu, 31 Dec 2026 03:03:32 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/zsmalloc: Total row in zs_stats_size_show() missing
>   objs_per_zspage column
> - [Low] Documentation/mm/zsmalloc.rst: remaining sample tables omit
>   objs_per_zspage
> --
> 
> commit f10de636917372c7a274c8246312727208bc0be3
> Author: Liew Rui Yan <aethernet65535@gmail.com>
> 
> mm/zsmalloc: show objs_per_zspage in class stats
> 
> This commit adds the objs_per_zspage column to the zsmalloc debugfs
> classes output and updates the sample output and field list in
> Documentation/mm/zsmalloc.rst.
> 
> > diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
> > index 8132cd70a61f2..178cd8b74c02f 100644
> > --- a/Documentation/mm/zsmalloc.rst
> > +++ b/Documentation/mm/zsmalloc.rst
> > @@ -42,12 +42,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
> >  
> >   # cat /sys/kernel/debug/zsmalloc/zram0/classes
> >  
> > - class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage freeable
> > + class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used  objs_per_zspage pages_used pages_per_zspage freeable
> >      ...
> >      ...
> > -    30   512         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1       14
> > -    31   528         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4       44
> > -    32   544         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2       26
> > +    30   512         0         0         0         0         0         0         0         0         0         0         0             0          0                8          0                1        0
> > +    31   528         0         0         0         0         0         0         0         0         0         0         0             0          0               31          0                4        0
> > +    32   544         0         0         0         0         0         0         0         0         0         0         0             0          0               15          0                2        0
> >      ...
> >      ...
> 
> [Severity: Low]
> Should the remaining six sample classes tables later in
> Documentation/mm/zsmalloc.rst also include the new objs_per_zspage
> column?  The Internals and A synthetic test sections still show the old
> column layout without it.

Yes, thank you for your reminder.

I will fix this in the next revision.

> 
> [ ... ]
> 
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index a1b6161fd2378..10da186cecc13 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> > @@ -581,11 +581,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
> >  	unsigned long total_freeable = 0;
> >  	unsigned long inuse_totals[NR_FULLNESS_GROUPS] = {0, };
> >  
> > -	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %8s\n",
> > +	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %16s %10s %16s %8s\n",
> >  			"class", "size", "10%", "20%", "30%", "40%",
> >  			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
> > -			"obj_allocated", "obj_used", "pages_used",
> > -			"pages_per_zspage", "freeable");
> > +			"obj_allocated", "obj_used", "objs_per_zspage",
> > +			"pages_used", "pages_per_zspage", "freeable");
> >  
> >  	for (i = 0; i < ZS_SIZE_CLASSES; i++) {
> >  
> > @@ -611,9 +611,9 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
> >  		pages_used = obj_allocated / objs_per_zspage *
> >  				class->pages_per_zspage;
> >  
> > -		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
> > -			   obj_allocated, obj_used, pages_used,
> > -			   class->pages_per_zspage, freeable);
> > +		seq_printf(s, "%13lu %10lu %16d %10lu %16d %8lu\n",
> > +			   obj_allocated, obj_used, class->objs_per_zspage,
> > +			   pages_used, class->pages_per_zspage, freeable);
> >  
> >  		total_objs += obj_allocated;
> >  		total_used_objs += obj_used;
> 
> [Severity: Medium]
> Does the Total summary row at the end of zs_stats_size_show() also need
> an empty %16s placeholder for the new objs_per_zspage column?
> 
> Right now it still prints only five trailing fields:
> 
> mm/zsmalloc.c:zs_stats_size_show() {
> 	...
> 	seq_printf(s, "%13lu %10lu %10lu %16s %8lu\n",
> 		   total_objs, total_used_objs, total_pages, "",
> 		   total_freeable);
> }
> 
> Without the extra %16s blank between total_used_objs and total_pages,
> total_pages lands under objs_per_zspage and total_freeable shifts left
> under pages_per_zspage.

Yes, thank you for your reminder.

I will fix this in the next revision.

Best regards,
Rui Yan
