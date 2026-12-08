Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744187;
	b=LgLAsOclr7mP01rboPzSVTVSds3zjzokSs1JLcvJPMXjAiUod1lTBhlbyh/PTB5E0a8r
	 7qp8emSgkFU/Sm0A7NLqlZvAmecza2DniGM8UCUhPz4b0mVNqA+qOCnqqFlJPLbFg5ssL
	 pyOjkcC4D8ks1PRplUCr/2RtdO5quE8cUk7abtcjqz7s++sUxGcqqgSjUxzEQOUCFPkPA
	 egRZ9Pj5TGeBdRANimkHt+A/WQWmhMlooTyJS0pfX1xA0Iu4o9orTQO0V1TfQJRJevH8F
	 m7k9qt4Y1uCPfyru3QUBeH4uq5wQ9B46msG4bMgBlA2BZKuo0etcgn0eO7yZIIDPdRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
	b=zoKBztmrmB+FbtlM219kznk4YLTJCPNGuo/iGfMPuMAZunM3CG1xJG+XT7GWUxkxPWSQ
	 qEny7GZb3njPELSWQJHFWmuFautH0gT+C4yy8c6h0DCKWKrYHJDp+WwG/5D/qCQLxT5mv
	 xL4IpFdMAzFXA8b9XbOWaXCDhFLFZD9NVSzzEgX8MOfprUf2UmutaJPcdZRd/Kj7bnr1s
	 kf1jZoUhBhxaEgCxeqTFifnZjhWiPDG6BB1vDyD4/8pMhdVuGYGSaDwLV24vee7Fx+06q
	 Ukmxss8gnDzZaVrttPFqewcbSYEHflJZYY6Zq8qKvHDnhRjcaCX+Lq1uV/NmK2gE55g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDq0kbJC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CA2606A335
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 15:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CA2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDq0kbJC
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so2089403b3a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 07:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796744186; cv=none;
        d=google.com; s=arc-20260327;
        b=MyPApUG7/JDu/WWm8K9OBi9RtY3oBmc7hqvmphwfC4aiGs4ZfOo+1/j4ZmWbdhRA5X
         PkS1TY2FvGWVp/6/F+vKAaKwFq4uLflp85p5oiZIbRfYDhGaLu/XGrNEpI9DW0S+OtyD
         p4aCkaYcc+TnzrRMeYtfcl9H9pFKNP/ZreghtlpY7d5eIPRfmso4MUZuIYdqsVqu7XHr
         iyc/gvoE5FYwbG2j7+Fm5qMyvONXbU3CrlT7a8PzKn0f/eYDRHoN89MZs8pqSqrYcDhO
         ZjSo/NbQLZEc0N7s2rECdD6L/WTWSwji83JIXF8+6SFUtefVFWR2Kl8IhwCXzhrVLrWm
         np/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        fh=ijNoQzbxgLTLLqgfASdC//+eEiCrNmPtwcRZ+PsKcd4=;
        b=Ux7CpdS830F6O/ym3UkXWuDJxkFfi6OpTPr2SzNrnWfGidcw+K7tCYjMAP/D8M/xXt
         GhAs+z9OreDwrqDfjdnYebiKs1COrotPPofIpRHh53v1OHNpHWKq3wXJWdkH++5S9bDR
         Oi22NknABfolbDZp1rvEZxvDUZu95I36J4dz8Q42b2683caFSnxK4jCPPVOGydclePie
         uusPY2DbOeoUhKbywEyM2rMo3fQSb4eEqQeeTlWxoIKiIzIzoWA9hzgSXp0V/bcZM/DB
         Q2um3rgc7qRthznABUr/5NlvBnVQpkLqTPU4tSXmd7E1y6sSsx1tbNY3a6s1Pkb5/ssw
         PzjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744186; x=1797348986; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        b=aDq0kbJCL/P0eX7xPSxJIRH9ZhxaVPzw8E6KFYU+abmeqG8HKDLKHBVmuXcEFMZj5k
         7xMnmRbC6JIH4YnQOCRCsAzeI6iDIu3Y3uod1IUqN2X0BnN6iMv6AUcdAr3KXwjy9S/y
         xFOGMrziS1vESlfR/clLXvsSOhFdQ3Lf7zkYgnMEvB3PYoJKx8L+fiS2BJAg7G+OsjxP
         zv6cblnyxIoxkmmZMpdOV3qe+koqpV40ia54LNhC81neCe6xoW9g8dGiazxG4U4XGWYI
         ix1BOoPBcT3BKGl5HgTSPX4E4Fto4Q2LYg/7XBtjLlEHLPo8+sBOL6uql2ur758m8g6q
         Vssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744186; x=1797348986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1+QkID5N5c/pPTyO0688jViSubQaFhTNE9NfYZKEdE=;
        b=NBBGywLXHxWPn7VWQdYYwRqH5cDBIMPu401hqmUe9lkrjtnixz78AKzuC2CR157G8w
         KqliotdKMou/c7V2yZnwYDbsTzspFhEvjk5SbP576113kOWHwQqhriTVUVBoaBrkZ6CJ
         iYSzdmfy72mX1DvOXf0pUzV+BGP6JIIbFECOEjeq9HeIadCa4EFKcIDnfhtzffFHDau+
         x6W+QRFA8UjDjpynu9iKNN6LfFNp9vwycs2lbtBPnRdW/RgxPzV85Jfxq8w+qC/3gYAr
         qMVTiWjLh0LXF2u17qmLaOd7z3wROa2S3FyZkAczmyPGlhJdu4ukHClU0/xAl/S92A4c
         TczQ==
X-Forwarded-Encrypted: i=1; AL+hErFckLeY4PHLdU4KR2SpLl0a870HgaeK0A5NJ/0DAgipbgaroMcdTSv+MliERn+kgPn/YXcjRROaHPCnsOrdfl0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+vws7IRHMUzjVljfWoimro5GORtql4SBj+kBHkenb3CE/OROmr
	PISuU4KLrXpDDGuVoppn8wSDZmeP4RE9PudjKjtAJD/jMw17xXp+5fXVko7ang2p3CE14m9EG3D
	XOeND9FheBIOY7aduQCPM2G5ExjnSNzY1bEHY
X-Gm-Gg: AZFdTZcqWg7viDJ6Amj23akxOLio6q8/TntA/Cloc5NUIHEVO/Yg5XFHpIir28fjipV
	jldbDCaeLhPv99FfdMff7GOQXk4IePBweTq1X0JoWbMEHvVlcJVSmpZZQ84FHtNMXv110gFxsgS
	piUIxJvgEVh0en4BPEXVNqVVRY3n9qr0198i9rCWS3WyWMiFZjNqsZzBba4//tVx5wkxIVM97+I
	OkFK5qphWstb7sww0UFS97wRMn88qJ0ZUYcck4QFroYF1mOvPJE5v9ZB7hoga/Jb9gFJU30pdXr
	bL0ZST9/yoVQM+Dj62kqWS+gFl0+ahn7DJ6s21RK8pwoPd2mmx+KrMTJJZ6OfNcBQtIyiIfxUJG
	EtRMJ56gZHDYTjL/8twuc0rmwA7+dHMldbK5yWGOKPGtl7JqOceRJZXkyJdRc9QRYkt3IsMc=
X-Received: by 2002:a05:6a00:909b:b0:8a0:3ed7:93a3 with SMTP id
 d2e1a72fcca58-8de2d32fc75mr13590191b3a.29.1796744186156; Tue, 08 Dec 2026
 07:36:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1794315350.git.allen.lkml@gmail.com> <717bb0b82658f1dd800f6b1bc06b9cf283f77361.1794315350.git.allen.lkml@gmail.com>
 <sashiko-outbox-207180@kernel.org> <avt4PU04jy8a4e_i@SMW015318>
 <CAOMdWS++nM+r8G+YUj-hk48KKvYH23yv2f-4X9C5F6n+KZqJ+w@mail.gmail.com> <awALJBGCtHvZuJnh@parshuram>
In-Reply-To: <awALJBGCtHvZuJnh@parshuram>
From: Allen <allen.lkml@gmail.com>
Date: Tue, 8 Dec 2026 08:36:10 -0700
X-Gm-Features: Aa3M54qnqU2GXvxTmiA_nbwvMWbCRrosU61gwXvJEOe77wpgZptQlpZfdY5G19Q
Message-ID: <CAOMdWSKeZf3kJh_7nYmSWEPn1gei=5z0SC+_54eWHO8=twvwyg@mail.gmail.com>
Subject: Re: [PATCH v4 02/33] dmaengine: back channel BH helpers with WQ_BH
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.li@oss.nxp.com>, sashiko-reviews@lists.linux.dev, 
	dmaengine@vger.kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > > Can dmaengine_kill_bh() return with chan->bh_work still queued on the
> > > > workqueue?
> > > >
> > > > Unlike tasklet_kill(), which holds TASKLET_STATE_SCHED while waiting for a
> > > > running tasklet to finish so concurrent tasklet_schedule() calls cannot
> > > > re-queue it, process_one_work() clears WORK_STRUCT_PENDING_BIT before
> > > > invoking dma_chan_bh_entry().  When flush_work() runs while chan->bh_work is
> > > > executing, insert_wq_barrier() places the flush barrier on worker->scheduled,
> > > > ahead of pool->worklist:
> > > >
> > >
> > > Can you check this one?
> >
> >   I have a fix which I am validating, and will post it in a day.
>
> Thanks, I would like to pick it for this cycle...
>
> There are few more sashiko issues on drivers, can you look at these as
> well please
>

Sorry this took longer than a day. v5 is out:
https://lore.kernel.org/all/cover.1796741955.git.allen.lkml@gmail.com/

dmaengine_kill_bh() now uses disable_work_sync() instead of
flush_work(), runs a callback that was still queued, and enables the
work again, so a self re-schedule can no longer outlive it and the
WQ_MEM_RECLAIM flush warning is gone as well.

For the driver reports: xilinx-dma keeps its HI_SOFTIRQ priority through
a new dmaengine_schedule_bh_hi(), and I dropped timb_dma, mpc512x,
sf-pdma and hidma from the series. Those kept their controller tasklets
and only added a second deferral, which is what the reports were about;
they will come back converted as a whole in the follow-up series.

Thanks,
Allen


>
> --
> ~Vinod



-- 
       - Allen
