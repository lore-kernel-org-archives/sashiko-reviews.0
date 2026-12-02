Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214326;
	b=gMCMTumHqlbMWwt9VAkoqizUldxSgk3FAWb5C60ojOyiCfezyb/kxC7lCs+5Z9wwecs9
	 ngWI+LTKHQ30KimYRvVnrVr3S5ngvPPI/Y8+rUvUReybP6+7E5ZeYTo5sx04yzWlhyAK6
	 o+Xs9k66ufytv7QW1tUvObrddxxN/LyX2PJGvLNKncpsZOaj0ksYYv9Vi7JsBSADxNyYw
	 Yc97Vud66zjo8mKTaiZN1ApzwxvBMpSBzBy3d1A9PdQ1eBfQyY6JoZGRAuUpKwm7QkTnD
	 gj2eZQYLQvJXO1zwiuQ/BeakJs84+9NwTOClpgNR23fHQ5JRZ35D0bo5pj3DB8Zx8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
	b=B9xD/aouX/PQBv66NqrFzT6i2Ol/DLQ/NdxOdvIfzXwsA6qfgwejvpcP8IQAWhtp1Odj
	 udtqbBWEUIHbKaDPytP/hLB7ctFW2GGJIdxf35p66kuvkz4ENmUrRQ9K6KexoqqROy+ES
	 SSRZb36Vrt6OKtIZDvH6oJLFLuXmkIcKlR5H9aR77AaJj4FcDA/I+VrTj6O1JLwi9zahQ
	 RWYSAYos+bE6FhAmrCQw/9DDUgxmQp41zBlU67mRYXRVRrUv/y7fwNOgXQ40i+AIvwLNb
	 mpcmoosFU88loum9eRqq8L3i2EVsvp8K9ey5R6K3Knnu6fr7DfpihrXwWNmlB4c/LvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P0O3m/bO";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C83606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 12:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0O3m/bO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so7970950f8f.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 04:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214324; x=1796819124; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
        b=P0O3m/bOrDZviYDbx7+WHkkWfyme1HL2TEmZssr7CaMrZIatHCzbjQP74Wcpe10sMR
         MIoLW00bAVR/8LYoQ9O9XqAWVkzs3LiFMeztyNQUqNvvJZfcguZuvXjdKTnbGoGIhGiz
         VLA7i1Xw5xVA73SVhcgmSvQGUUWof8ninz2lFP5nQ2KZf+VmWPNyRF+mDHNW04BMTRNM
         bEIthPIM80m8J25/SmBqgbTJEx+MWy0iO4jj4ZZm7x0nUcA4x5y0zwLRiXj5ItNw72qt
         e+XwNuc2vaxvBvT1LBzYxunpWA4Ze7WZIHkt/FEZMu18U2B1tIf1dFds3SRlAsQzZpjy
         7nhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214324; x=1796819124;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
        b=totNhM8Bcxrt+qZbx3oS93f9F1/M2S2crpTLrm8GetmIPUvlAF3TKVxYptSonmkn86
         lPs3vb5AREqB+4yoUMFS3lWolvSNnC+WWL+bMe1+3hs6VAo6rAAShQN8rYwGmHr3oRE0
         6iHQCqnyCfC1Y0CiD1b/CuL1rA/cYMakh13Wr7i1ScxySsghnA010Vv39srV/dFbE6LS
         0UPhSdnrfKXGf+UL/shyRttfUeEy7HDhLgua5k77hmLi/JS10nwn2pJuj7Zt9QJ21A5V
         XL6vTP6a2rNKHUEjqjU7a+thmzN8T8TfmtEOYd+wVN6im7x0YaNFk3yzZN6W6jWWey7+
         Voww==
X-Gm-Message-State: APuU4Z93FAdGJ+Drc4exRj76E0LMv35ymlWs1floUhsMAaGtVmbD6oeA
	w34AJP7X+pirXUfyL8ciiQb8Ekk/xX6CXaHB8ksOg1Lnr5cQYV7Z3Io88g5UNvSW
X-Gm-Gg: AZFdTZeEawNMXuBPj+A98tBsqRnfjy/Xbwxx5JYB2GStWErl0WEDRO6YnX4A700hBf7
	lOc3aeSNGjI0xFzD7FQWZBeQq2hM9J+GxTcznlw68pBr/C+5dP4rVXSJyf0LEq8qkiP3oBEnE4o
	JN1KWqXvp7Fi3FosedUbJJimR79TY2rUKfGHQupjI1iYtvfmLThohnEaNBh17dWYySqryRjCsT/
	cPKSuHuZZ/bAOaYoVGWdFEzeYyWiqYSPATKM5U5W8VYhfJCRlL5wJ+hhXR2yDR7K2DpAEwn+8mp
	fvkV0UKkEnMMtYUxbQ4zrwQbEkShSA0EMAMrs0A3t6EuXm6QW/44ctsFb9X0YqW0abua90/gHZ+
	pP3RiFRJOh3uu5EDBgXnG7OV7g/JlgzdDz/4Zzou0i/vyRuCOyR4crKrznC2kW9Ejwrkdyqkmau
	DK5Db54q3LHMRbv6Hcnvl4UpihlJgSH6klBuJG57VBmLs42KDUMFfkpqbyEt0LuDXc5GlyNKpdV
	TnchllDEc8E/zGCeTXOpLqYQisvgd3Nj3j7DFV1ibqB5lzyZ2SEGj+1+nEwTauolNskzLca8jy1
	G28TPkl1GEC7PP5/82BMB9vo+ptDm+p2gYTWbBaWhYawqFvyJRiHA1XH6PHorjGfen0Q3Zy3HrE
	=
X-Received: by 2002:a5d:5888:0:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4abb532eaf0mr69412455f8f.30.1796214324286;
        Wed, 02 Dec 2026 04:25:24 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm85021030f8f.59.2026.12.02.04.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:25:23 -0800 (PST)
Date: Wed, 2 Dec 2026 12:25:21 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, kees@kernel.org, david@kernel.org
Subject: Re: [PATCH RFC v3] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <axAN0LIsa0CN4xuu@dom0>
References: <20261127221346.197911-1-vitorhg20080@gmail.com>
 <20261130122328.280061-1-vitorhg20080@gmail.com>
 <sashiko-outbox-243254@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-243254@kernel.org>

On Tue, Dec 01, 2026 at 12:24:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: undefined CONFIG_RISCV_ESP32P4_CLIC leaves ESP32-P4
>   cache sync dead code
This is defined on patch 01.
> - [Medium] riscv: missing ESP32-P4 PSRAM cache sync in
>   flush_icache_user_page()
will fix.
> --
> 
> commit a93787bea05c89af4cecca5e149bea63b6550ca3
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds ESP32-P4 L1D/L2 writeback and L1I invalidation routines
> for PSRAM instruction ranges, hooking them into kernel text patching,
> executable loading, NOMMU mmap/brk, signal trampolines, and
> riscv_flush_icache().
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..b87b06292606d 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -75,15 +75,26 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
> >  
> >  #endif /* CONFIG_SMP */
> >  
> > +#define flush_icache_range flush_icache_range
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +extern bool riscv_esp32p4_cache_enabled;
> > +
> > +void flush_icache_range(unsigned long start, unsigned long end);
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#else
> > +#define riscv_esp32p4_cache_enabled false
> 
> [Severity: High]
> Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch
> (or a prerequisite series)?
> 
> RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree, so the
> #ifdef CONFIG_RISCV_ESP32P4_CLIC guards here and in setup.c, sys_riscv.c,
> and arch/riscv/mm/cacheflush.c always evaluate to false, compiling out
> all of the ESP32-P4 cache synchronization code.
> 
> [ ... ]
> 
> > diff --git a/arch/riscv/mm/cacheflush.c b/arch/riscv/mm/cacheflush.c
> > index f8ead7cb7c7d6..b8cebf1882105 100644
> > --- a/arch/riscv/mm/cacheflush.c
> > +++ b/arch/riscv/mm/cacheflush.c
> > @@ -4,10 +4,147 @@
> 
> [ ... ]
> 
> > +void flush_icache_range(unsigned long start, unsigned long end)
> > +{
> > +	esp32p4_sync_text(start, end, true);
> > +	flush_icache_all();
> > +}
> > +EXPORT_SYMBOL(flush_icache_range);
> > +NOKPROBE_SYMBOL(flush_icache_range);
> > +
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end)
> > +{
> > +	int ret = esp32p4_sync_text(start, end, false);
> > +
> > +	if (!ret)
> > +		flush_icache_all();
> > +
> > +	return ret;
> > +}
> > +NOKPROBE_SYMBOL(esp32p4_sync_user_text);
> > +#endif
> 
> [Severity: Medium]
> Should flush_icache_user_page() in arch/riscv/include/asm/cacheflush.h
> also synchronize the PSRAM range on ESP32-P4?
> 
> arch/riscv/include/asm/cacheflush.h:
> #define flush_icache_user_page(vma, pg, addr, len)	\
> do {							\
> 	if (vma->vm_flags & VM_EXEC)			\
> 		flush_icache_mm(vma->vm_mm, 0);		\
> } while (0)
> 
> When __access_remote_vm() in mm/nommu.c writes to an executable user VMA
> (for example via PTRACE_POKETEXT or /proc/pid/mem), copy_to_user_page()
> calls flush_icache_user_page(vma, page, vaddr, len).  Because
> flush_icache_user_page() only calls flush_icache_mm(), L1D/L2 writeback
> and L1I invalidation are skipped and instruction fetch can still observe
> stale bytes from PSRAM.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130122328.280061-1-vitorhg20080@gmail.com?part=1
