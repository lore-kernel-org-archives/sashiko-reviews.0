Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419676;
	b=cE/5iqCinOAoUyuFzbP8U5VqEb+lYCghIdthaWMP3FONjRBRkGF4IUWKMlru1vNjEQrm
	 px+smBqpjIAU2YupqjQy8d3d2ra9LjhyUmFVu0q64q2fbj604C/Vy9UelQufGnpxRvuGg
	 8oJBsbb88zZ1OFIfOzT5P4Xwm+S1L/Zx0M0DgM3kZVWXDMqFln8WMTOdjWuykPLLmG+GS
	 hW5STUCVV/8EbEE+c3EWqHamUW7vwwu6fC5G+TFLilWf0bXSBqavjHc3eZB4sBwTD6a63
	 9nTMWYhlzsxpH4HaK68GtjD6p55dRAEZGViSzN6RLDjeCIguxeKYvmQ1UVrLove2r3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
	b=21+iHda4OLiB8tDuGeRfqr6VftrQIoyIDqDy1mPPnpITnN/Ip84f+qba9GEPny3UvaGX
	 SUcn99NI185ynTclaaYQNBRJ2T9JamDRcOrg7TWNasNYfzJydNx7jAVOLwH/l/OY15pyl
	 sT+PPOdm3K5srYChmcTzNM1yMVq/TO4xd33tKwUuHaB66ca10M+T9NDZj+jQ6XTsndjbc
	 s/5Jb6W3iMNTjX4DrMmEkRwcnB5hkb+iAp+FxM7S0Ta7J+vmhzO9C4h1Apt+KR2+5AMhe
	 j5fBgzxWSc2+jw/QS6RarmHNTSsY9Fk1mgK3mnkyNBzutfDkLrGvbUAdV9KaUj0HHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cq8jzKe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB24606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cq8jzKe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18819265e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 13:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419674; x=1797024474; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
        b=0cq8jzKeKGUDy11nfGWWdjavuKcLoKDVc279qrOFYDQbZQykfO30a5CCOtPNEBBcM0
         CDMAX5BHAR/hD6B+xKvPL2/e2C4dlUJXWUbP+sfLEWl7OzeXBYGrVI49sf/AXCV1m5N7
         MK7eB2pVDgDTpdrWg92OovybWlHfjSbusdOc2iHLSc4DSgSrr0WBkim1LOHzwtoBBBrP
         XRMu4Vo4+9BHZscfEC8FfCZgBaK7ZTDZWn5Ckp1GwJ+kf8hxjQS4x8dMPjQc3jOpr5eI
         qReUSlVlFP9nIf/vVQiZGa7wJm7hs7l1TivhL+n2xQWtmlnDDIi99QtpKj4DdgNy/Ggw
         UWTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419674; x=1797024474;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
        b=aoUEg5lr8W/w5MX6BleDW78YIQ1wzExju6fVRcyfPBtpD3kMjzmBfW2e0cDlLYkI9X
         OQPs0Vieg9Ny/+nH01pUaYjUJ3WLHta3MyFEX1aQ7HcxbmBZak3LVtYfCEp73nYr2AR4
         Oo+i3e0rV/ann0uBySUE92KbUvQQHXFDbvIwHxkK/Ee3R9WDNoEjS9rrigV0Z3AZIBko
         YXQgNSzLqXTmJZElTH75nlYjvyNtWerM8ckns/Fg9ilfoeP2kgfFnQja0GT97l4H2FLR
         9MOBpD04djV4sRNgarSfTGxP32ANvRMhNJ8JGx+tEA0W/JPRDZMhAgnjMLrKt63UDDCe
         ADmw==
X-Gm-Message-State: APuU4Z8o0BWRYmG44ryj9qioXr0LygOTNIQgyw5dn5QbQ986JvZW+c+r
	aASNq5StZVTSHklmY3VM9GLWv9SyspI/cRYkL6fbjHYA9bDGSenE1Rd8jZiphV+h
X-Gm-Gg: AZFdTZcQMai4Q9MckRAszvgFT11r8IAL1NwLnATcjOiZTIY0WYWY8IGSqPiaPsuqjFk
	pvGwyL0qQQV0LSJ8vbi+ymjzfvHh5dszWbr1iqSvshLhPzTKeVbv7TMSdV7ZFfdflYz1WBzaSGQ
	hbZHLWNjvpTgbCA4CE9W2Yfy5ANO8niLw6IuDvfHqvUCQg5S1BeCFKb4V0DxVfXP9dlIyn/2CuE
	6/TNxJ/yDo8OLDkIZorWz6O1UBVXYnB9eeNncXeMA+qOleXB2bK1751KO4n/JkV5+hhcrNdUZ9z
	ni479a6Up8R7jqH8EnjYs1oZY8jeooFORSSkvPyDr5lRq2ihe/j1Riz6vyFLpxGNRPxDiauS+wy
	BAXvPfAYOyuziXtYg4TWWshzEFTR1BgZ30rkZrXx4oWRngbp6NTgy1+HlMRH++6WgRK/7bjQyXj
	7+hZmmaWNTdolXk9YX4pirGWnUNGJSRif3RHKt7acNNEKv0W2S7Gm5LTz8Fs6YjOzfoRmFRXx+o
	uB403G1eQ/o4DOFl8yyRAlcTqULiGP9aW9YUHNKEZnvmfuV03PaQ6xuEdKSeYSXnljm3mmJLps1
	8W9mhb05uh8NR4XG/fc5ukRe2qqwO1ExarJ0MDgyxUNvTOkF0Kou+hMidJ7lmCjwubDy8XCFlqo
	=
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr68360135e9.13.1796419673984;
        Fri, 04 Dec 2026 13:27:53 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm152934795e9.1.2026.12.04.13.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:27:53 -0800 (PST)
Date: Fri, 4 Dec 2026 21:27:51 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	kees@kernel.org, david@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org
Subject: Re: [PATCH RFC v4] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <axMvhwS3HGQ-58PA@dom0>
References: <20261130122328.280061-1-vitorhg20080@gmail.com>
 <20261202205804.435026-1-vitorhg20080@gmail.com>
 <sashiko-outbox-248657@kernel.org>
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
In-Reply-To: <sashiko-outbox-248657@kernel.org>

On Thu, Dec 03, 2026 at 08:58:47PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: undefined CONFIG_RISCV_ESP32P4_CLIC leaves ESP32-P4
>   cache sync dead code
CONFIG_RISCV_ESP32P4_CLIC is defined in arch/riscv/Kconfig.socs by
patch 01/19 of this RFC series. This v4 message updates patch 14/19
and depends on the preceding patches. I built and tested the v4 code
with CONFIG_RISCV_ESP32P4_CLIC=y on RV32 NOMMU.
> - [Medium] riscv: global icache flush in patch_insn_write() breaks
>   stop_machine()
The Kconfig option currently depends on !SMP. In this configuration,
flush_icache_all() performs a local fence.i and cannot wait for an IPI
from another hart. The scenario you describe would need to be addressed
before enabling SMP support for ESP32-P4.
> --
> 
> commit 1ae24c8e510defc8fad5a55c9c5e8db58020214d
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds L1D/L2 writeback and L1I invalidation routines for
> ESP32-P4 PSRAM and wires them into kernel text patching, executable
> loading, NOMMU mappings, remote VM writes, and riscv_flush_icache().
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..10cf0a105fe17 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -75,15 +75,30 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
> >  
> >  #endif /* CONFIG_SMP */
> >  
> > +#define flush_icache_range flush_icache_range
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +extern bool riscv_esp32p4_cache_enabled;
> > +
> > +void flush_icache_range(unsigned long start, unsigned long end);
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +int copy_to_user_page_checked(struct vm_area_struct *vma, struct page *page,
> > +			      unsigned long addr, void *dst,
> > +			      const void *src, int len);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#define copy_to_user_page_checked copy_to_user_page_checked
> > +#else
> > +#define riscv_esp32p4_cache_enabled false
> 
> [Severity: High]
> Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch?
> Because RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the
> tree, CONFIG_RISCV_ESP32P4_CLIC is never set, riscv_esp32p4_cache_enabled
> is always false, and all of the ESP32-P4 cache synchronization code in
> setup.c, sys_riscv.c, and cacheflush.c is compiled out.
> 
> > diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> > index 2b5adf01c5502..a10b91a445c94 100644
> > --- a/arch/riscv/kernel/patch.c
> > +++ b/arch/riscv/kernel/patch.c
> 
> [ ... ]
> 
> > @@ -237,13 +238,24 @@ int patch_insn_write(void *addr, const void *insn, size_t len)
> >  
> >  	return 0;
> >  }
> > +NOKPROBE_SYMBOL(patch_insn_copy);
> > +
> > +int patch_insn_write(void *addr, const void *insn, size_t len)
> > +{
> > +	int ret = patch_insn_copy(addr, insn, len);
> > +
> > +	if (!ret && riscv_esp32p4_cache_enabled)
> > +		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +
> > +	return ret;
> > +}
> >  NOKPROBE_SYMBOL(patch_insn_write);
> 
> [Severity: Medium]
> Can calling flush_icache_range() from patch_insn_write() deadlock inside
> patch_text_cb() when SMP is enabled with two online harts?
> 
> flush_icache_range() calls esp32p4_sync_text() followed by
> flush_icache_all(), which sends a synchronous remote fence.i IPI when
> num_online_cpus() >= 2.  However, patch_text() runs patch_text_cb() on
> all online CPUs via stop_machine_cpuslocked() with local interrupts
> disabled:
> 
> CPU0                                  CPU1
> patch_text_cb()                       patch_text_cb()
>   atomic_inc_return(&cpu_count)         while (cpu_count <= num_online_cpus())
>   patch_insn_write()                      cpu_relax(); /* IRQs disabled */
>     flush_icache_range()
>       flush_icache_all()
>         on_each_cpu(ipi_remote_fence_i, ..., 1)
>           <-- waits forever for CPU1 to handle IPI
> 
> Could patch_insn_write() call esp32p4_sync_text() directly without
> flush_icache_all() so stop_machine() callers do not broadcast IPIs?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202205804.435026-1-vitorhg20080@gmail.com?part=1

thanks,
Vítor
