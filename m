Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681095;
	b=xOy5HNgqWwbOrOd0KQanG2iYfwnG5jhRDDihnAdwLblZ3icS6rnPXSXQ6TuM+oN4HkxI
	 8LjypJbFlNbttn36jnHJLgPWWFe+3693WRGvd68uqY3xZjo+Gh2CUoHJf/6jJ+00O3zbO
	 1tSkS/LfVN1Hz4KwsFV7lFG4rx6HektAoCnmz+q+yCklWdtxNoVPgHwawmqjKFUWTYwMy
	 1VvgIbrcSOy6d9p8WkZCJdcR8P96Hga8fsFfuZs8cuhsLX17qXPc4sTERoWKwnVf/atx8
	 TqWoMk1oLEjP2aY+c0cQV2b6ezcvtPGYCXOXSowPE+rpDbjbBeqL++fZmpFsm0X9ylw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
	b=K5CeKm2AWWPgR/dl97F1R3D2/wh7uvc2JxGMp1lWdovbmFfvNB7PtJU4fABuOQtLV99v
	 UAKizyYtQsOr8829IkV6dQ+XJ9y1jWhycLJOTQo/x3/SpNNmEu7Vi6JqfZqq4rD3Fpjv0
	 pEfiQAaQBXuC4wwNWZIMHSjvbEM17oP+TqantmIbsS8vxWo7v95XrT7L4nCL7pecePVd+
	 vKVPOPn44O2llFe24GqJQxKM6NOIIpcE9VUZ1QVXdv7p6gBL+KqS34UR/OQ8NC8cJacAn
	 i+Z84TEcTH0mNBpJ3OISmLaLX5IXAHtYxNPJzsxohN7mQI14YzspJ8UcFCgbMyH9L8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9qfTvCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DE6606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9qfTvCF
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1444714b3a.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681094; cv=none;
        d=google.com; s=arc-20260327;
        b=HPEdi2xYSOP4I82y7JfZFxHXFIh3Huh02BtAFxcyRUgB75DoZ8hOhI5vHXF4mVkHGy
         01qXSI164KFV8zBavEn8NcBZl5T27DpoVP7hPuRaeU1CZbQqm0thchvA4rrNrUlxmkUe
         jyMAGfpDpzC6KzvO0A6smDsG3yFVqc4oNGY+IZDMxao2nsSPb71uIq3BWjYhzyDWH/ga
         DIAp7BQp4egYiQ0OFU487+bmz2N4Kj7EXUBqOwCIxgpSCWEkxnXVR2WAqzw9WzJR+faG
         LOnHaT42QeTpC3PL2zJ6uMiv6LXxWn0S6LMUjVLuTl4l01txn6PH1A9w0PoaBQZLub/I
         CZGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=kWzClzVS5jS+tmj32ZCdaPHArL59chaB7OodslbvdUuVK96bMtH9c9td6oUYxshtcX
         1OcWKPk+7MPA19ZbkoUlt2jTGq0yGe9hgGDXHOpEpX+saP+5WRJ7TAguA8JImDdKL2HG
         SPYy/ysY+5YhVfImfXXr8XXuvhKRsLoLP1sWIzYl5GNFdzWF51ia0aycRWAUTIQafzH6
         lSddcu9SdB3tD+FQ6q3v/UAo/cYhMuvAuBkq+8m8C1GITr7ejaTh8gSFlgXI6zXONhzi
         3gFyHDjxrSzzDZSlYw5l0lQXDGvG6mGuwp5ZRjXJ6xG/5kT9nripDhME94ySGZvQahbg
         2p6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681094; x=1797285894; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        b=d9qfTvCFzdcxD/Ydo3vAv8/1kZxyBWsyE4pZpV+1sGY4E/P5OuTzaEorlt4k5zzrmp
         DY4AvNeRO/vae0RtSOCbnFNh4EZW58Uw/zn9GmXqD2y1YNFhz8F8qbVAR8UOpoo/plW/
         Vqze1z5jUjMTXQXNc0zwlBgRQHJj4+TgJRSGz1jPkcqJHmI4FRc1b1dkWVCya0ewO9/1
         oUP4l+EhAAa8vF433ZXxDGGZ6h/IsNy477gFCKJTr6JXAE3ciG/jglzsdoCAsDEApKFl
         65p7MezCB0PlMdWhwiavGWr0Nw6aRTWdgA19EL9RdpwOgGZFJdA/ANiiVWMd0g3SvMzw
         EAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681094; x=1797285894;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        b=o665Y+m2G+bkShj2gcZIlZDOv+o404AmMWPCzODi6CZdSmgTQoNd/t4B4Bo/ew2idk
         ZBblkGNRU7DGBDyLOsOF2x1s/xR/ZlJymGXP5ZEF6W/jSdqlMvLlxkmJG6QLsRoPlpbj
         Fh57ptH8JiKMrmSJMkfwp/Xvi1udtaOJi6m9lY5+ZgpwdKNzBf8/eRaDjVWGmjFV/2+T
         K6YU6xFW8/MAbePdEBIRjG5FqdCGsd81PRu3E3ztgC1r1hv4AbSzfmjn2mdSaVw2gec+
         O2kK/kcZ+cJqv/iRQVKKufz2XbgADNtwaX5bpEdH66tsAYW5boi7bl6bVB7EF0OwMhGz
         2j6Q==
X-Gm-Message-State: APuU4Z+gpO8O4oq6oyXdzp90aYYU01d/fwzdeqfUN59riehQd25TP1j4
	YLAyydfk3DddXnCN552x6C3VT6QTnVcK7/mmqlnTdhMBzEEleX0Dbb0vB/PKAm6/7Z/ToQYqwhR
	yaoFB2MeeIikc7XEykB43xwWvehuQXVO1hap7
X-Gm-Gg: AZFdTZc/IFN4oDUHLIvDyC/hWqu4PayLO3zjO9FDE2Vco7kwuyOumWTLbh4TlZyj+nv
	k1SkrNeeZzkF5i4KeAlN2Qw8JyIWuPIEjYZ5TNq1x0m83IlQ71xjBPSb5uYX5LqBkHjbO6pJ5v3
	nfUowdn9Sb4RVey/xymWu/5Iylq0IyiXcY+QHDd/dEsB3UCQtzxx/5ZDG74NwFKuNIADtawLnA0
	MwfO+nb2vXJ3b8kTvR0sUEwXgj/41W1cJwyDYLiOHkLSlsrOrbSTuB3tabwlG/DaUvJXIcVIGd+
	I0ozzA3J883aw4a9c2jrjsdLMN9Bt9nXjCk4qrPdWVBCpC6F3w41p7QyaEZA8m4fZds/pKde+4k
	dMEfgKJBwHSOZQXO+hnCUwEzQBSjKY1VIwlww3YD4Gc0fOkoRQvJUjeCqgnalCq7uQ83TVWNNZ9
	MciUcVEucOXXmImLEOj8t/8QRcA4oAVeg2uZ14kJvulgmkLYJNnMU=
X-Received: by 2002:a05:6a00:6c8b:b0:892:a8f1:c53d with SMTP id
 d2e1a72fcca58-8de2d32d4bamr10255444b3a.22.1796681094360; Mon, 07 Dec 2026
 14:04:54 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-7-phucduc.bui@gmail.com> <sashiko-outbox-254164@kernel.org>
In-Reply-To: <sashiko-outbox-254164@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 05:04:42 +0700
X-Gm-Features: Aa3M54r9Zl9QvTExPep7q1FkpEZszeCvKoXGtGzBs_YnAB0f_EUAlaoiuedhjOQ
Message-ID: <CAABR9nH7_mT_0v7nCnG9E0tRYph2cCG9Hr+ivrJ5n4Kr_GREmg@mail.gmail.com>
Subject: Re: [PATCH 6/6] ASoC: fsl_micfil: Check regmap_read() return value in
 IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Low]
> This looks like a bug fix for the shared IRQ handlers.  Should this
> include:
>
>   Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver.")
>   Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
>

Agreed, I will check and add the appropriate Fixes tags in v2.

> [Severity: Medium]
> Can the remaining volatile regmap_read() calls in micfil_isr() and
> micfil_err_isr() still leave fifo_stat_reg and out_stat_reg
> uninitialized?
>
> CPU0                              CPU1
> micfil_err_isr()
>   regmap_read(..., STAT, ...)
>                                   fsl_micfil_runtime_suspend()
>                                     regcache_cache_only(..., true)
>   regmap_read(..., FIFO_STAT, ...)
>     <-- returns -EBUSY, fifo_stat_reg uninitialized
>   regmap_write_bits(..., fifo_stat_reg, fifo_stat_reg)
>

Currently I only check the first status register read in each
handler. The race you described is indeed possible. I will check
all volatile regmap_read() calls and return IRQ_NONE on failure
in v2.

> [Severity: Medium]
> Should hwvad_err_isr() also check the return value of regmap_read()?
>

Yes, I missed it. Will fix in v2.
