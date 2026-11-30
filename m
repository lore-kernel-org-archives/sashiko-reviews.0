Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034709;
	b=HrnK9t8pg/PBj73iH5tPOmwIKGj/J7sXcl2atKHUApfXa+P2VswlOpzxEF/NVR+ILFCS
	 b+FqZWyc5bBtha7123UAwBS8GaxE1r6pu9YuTRS9IugDqw6wREn/JvyE8+GOSs4o3FQla
	 l+l49NUoiqFes18DnFURCAJ3qRkxrnW/7aJQ5mf8sUQUrcKw5oaDDgfCW/mKVgsJ7icFh
	 L8RUEv3Bq2KcvltXA9n3ja3BDFsSJIO47tCuD4BNjfZd1b92KyJNORPOpAtstB8zJxEQ0
	 sxL7XcsXfcET2SQDC1pgUP6yNTtgXxrhadioJbNWWXo8Opol28U4Baj9CQ8PBaoci8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
	b=WuqNLxhk1H3mCR4qd9TCDo9hDPZl/V9BQ0OYxL2tQq6HPInYS4wnAaxap4XCRXtN3ikx
	 cQImNnNE235JnlG6MgdT8LyneeBHoeQP8lr09iG/hf1s2Ikr2wKrTbmebCA5tydqftpD2
	 JWR1AF3Icm9Ipz+se7elYLwHRYavOK4qY4tD6shRF3/5rbcJ4Rr9Wt08fZYf9YQXne0bE
	 8sYBvVFwaUnWycAxYz+f9MlO+Rp0veXQkgrFyhGrJuh1NT2oX+2Stzb5LNVjKq6+0cIWU
	 89NwV5naXkck18ZTiS5/r8wLqG6L229YfzTGN6PPH+9kUGgS3TUlnPnlGMsj4pqg81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IG3d2+7z;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB939606A320
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 10:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB939606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IG3d2+7z
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso127041045e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 02:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034707; x=1796639507; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
        b=IG3d2+7zgmzv40BnQ3D9RF1bZvzvuDxdz6bmyijoOZ2kn2pGPC4B91q5WtpigT0j6f
         ugow0Qc9eYUgU/ghKoPS5NHUQmPYU2goAlpmxp9keJDfWGpRoesb1Z6QQDxNSRlDFiD9
         plphBMoSL3/xjtYn7+0ZA906hSEOIstOjoqRhlOgWBfT4aspGhBQQjYUh1/5Upcbr4fc
         dNNNyRwlOx6jLwz+PrjGO7+FhOCI75xPsOXidu1Ex15uh1b+a+tLihqcVjaDqiD4sIeF
         xD208oKt8PgTmfuQ7HXATPp33ciYyg+8zUp+aPqoxztYmArfX9cdTTFISEqP3FA2Cusa
         msUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034707; x=1796639507;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
        b=J60KPe1MqeliRspy17EGKsoOCoxog3udmzYGzgPMB1SQuDyr0yiQkeOhdlNFwweq8J
         YG5eBkNzdKFQTO4uaVt/Sxlc62IXHelpvt3BbDBxDng0XbEDNnQEhCpBYMVx9saVn2FV
         LuXwCiTxcrNI5ktXNFqLP7w6PdzRvlTtrEdqB84lYJRoBRGjMK/KSx3RoL2k982jbGzW
         U8gMl5L2Cfm/GDGQKQycUORmmbBd+HUXNCpUjd2O3WXPLEvu6WaFkxS4z+Pb/Blhyisq
         TY2+jX3j6xIoI9y+vZ8gxUD6m2n55AMBFU8nZosD+0Xqjx6XxAslV4HhnLp1QEh54jsT
         JdwA==
X-Gm-Message-State: APuU4Z+55Hh4JiH1J6Vz493g/jc1yWKGERQwluX9WXvUP9CVhUdPVYTv
	r1WdpchUMjfMrpCpL7DHGH8rNtguqd9sb3cqBK+PPwYVvD1gfJwa43dDTsUcPfiqe+2GZw==
X-Gm-Gg: AZFdTZfo/Hs2nXS9CebbnwfXsckz/hw6FgGSqAVFBKmhPezyTVPqRYI/VCdyvJFkxHp
	Swh20WxuTcjAzZAXQIOeoADOTt0j05D82+mYKf43wFpk9gzYb+Vhn6ZvRHoMnDRkuENdRKL2M2z
	3vPNqUZp517NFOrhkV9qL/T3r5XAvSUTvPQOoovdPpyfTsrFq7t2YDs8wvQ+Zm2aCfKSWbqDlKf
	02jS/hW3ju38bi2oUt79ChFkHL39HiwLyW5Vr5tR/+3kKCVw1KgKW08MB2AR3xXRiJywvmkpXJj
	PsyMy6RQ7dBOIKfV2nvz0TWtWKYpYXxSFyruDMhRjVa3s0RQ4DSv3to/4GmlH3R3+dOwhfIKPNB
	PYgV88UD/eOHD0UzhLFcxwplpTt8evQJ0TDD4RU+a9/3N8h2PZU3xWSD2upquCk1U+O9kxA/1mZ
	Pb2JnTIaYhiJ/k7jPHDD1OzaaZH6dNSq9PSpGAs0DW8nrOcuN3fy0DrNcHqDy6naDEYBhupP1rQ
	sVwnQqPQhOvBazmwXMBYtf78Xg+cJa6LnZoKZKvR0mNwP9OSDVwR4tnJqAlEsOI5GpsmTny/SWB
	dj87U36hb85Zc4m7G+uGOO+SEk7e+co3bUdOTxHTooqi0Z+Iyx6z8MoLJ6BH5EQV6xzaLupxEo6
	t
X-Received: by 2002:a05:600c:6219:b0:4a1:d087:f6ab with SMTP id 5b1f17b1804b1-4bb8880badfmr634609975e9.18.1796034706659;
        Mon, 30 Nov 2026 02:31:46 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1026759855e9.3.2026.11.30.02.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:31:46 -0800 (PST)
Date: Mon, 30 Nov 2026 10:31:43 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, kees@kernel.org, david@kernel.org
Subject: Re: [PATCH RFC v2] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <aw1P3YCtUN13aiRy@dom0>
References: <20261125233020.1380594-15-vitorhg20080@gmail.com>
 <20261127221346.197911-1-vitorhg20080@gmail.com>
 <sashiko-outbox-239081@kernel.org>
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
In-Reply-To: <sashiko-outbox-239081@kernel.org>

On Sat, Nov 28, 2026 at 10:16:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] riscv: unconditional compile-time ESP32-P4 MMIO access in
>   esp32p4_sync_text()
> - [High] riscv: missing ESP32-P4 PSRAM cache sync in
>   flush_icache_range()
Preparing a v3 of 14/19.
> - [Medium] riscv: CONFIG_MMU guard mismatch for esp32p4_sync_text() in
>   patch.c
Nope. bot got this wrong. Patch 1 of the RFC defines
CONFIG_RISCV_ESP32P4_CLIC. This depends on RISCV_M_MODE on which in
turn depends on !MMU. I have checked this with olddefconfig on the full series.
When CONFIG_MMU=y is set, the Kconfig drops both RISCV_M_MODE and
RISCV_ESP32P4_CLIC, so the reported combination cannot happen.
> --
> 
> commit e405e543af82d7fb854ccf2765af90d8953d2261
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds ESP32-P4 PSRAM L1D/L2 writeback and L1I invalidation
> helpers for patched kernel text, executable loading, signal trampolines,
> NOMMU mappings, and the riscv_flush_icache() syscall.
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..a5c20d7d1c9d8 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -85,6 +85,12 @@ static inline void flush_icache_range(unsigned long start, unsigned long end)
> >  	flush_icache_all();
> >  }
> >  
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#endif
> > +
> 
> [Severity: High]
> Does leaving flush_icache_range() as a fence.i-only operation miss kernel
> paths that write executable text to PSRAM without going through
> __patch_insn_write() or flush_icache_user_range_checked()?
> 
> For example, loadable kernel modules copy and relocate text directly in
> memory and rely on flush_module_icache() -> flush_icache_range(), and kgdb
> single-step breakpoints write opcodes via copy_to_kernel_nofault() followed
> by flush_icache_range().  On ESP32-P4, those paths will not write back
> L1D/L2 or invalidate L1I, leaving stale instructions in the instruction
> cache.  Conversely, __runtime_fixup_32() calls patch_insn_write() twice on
> adjacent 4-byte instructions before calling flush_icache_range(), so
> hooking __patch_insn_write() runs the five-command MMIO cache sync sequence
> twice on the same 128-byte cache line for every 32-bit runtime constant.
> 
> > diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> > index 2b5adf01c5502..7ef5565765e63 100644
> > --- a/arch/riscv/kernel/patch.c
> > +++ b/arch/riscv/kernel/patch.c
> [ ... ]
> > @@ -173,9 +180,136 @@ static int __patch_insn_set(void *addr, u8 c, size_t len)
> >  }
> >  NOKPROBE_SYMBOL(__patch_insn_set);
> >  
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +#define ESP32P4_CACHE_BASE		0x3ff10000
> > +#define ESP32P4_CACHE_SYNC_CTRL		0x98
> > +#define ESP32P4_CACHE_SYNC_MAP		0x9c
> > +#define ESP32P4_CACHE_SYNC_ADDR		0xa0
> > +#define ESP32P4_CACHE_SYNC_SIZE		0xa4
> > +
> > +#define ESP32P4_CACHE_INVALIDATE	BIT(0)
> > +#define ESP32P4_CACHE_WRITEBACK		BIT(2)
> > +#define ESP32P4_CACHE_SYNC_DONE		BIT(4)
> > +#define ESP32P4_CACHE_SYNC_MAX_POLLS	1000000
> > +
> > +#define ESP32P4_CACHE_L1_I0		BIT(0)
> > +#define ESP32P4_CACHE_L1_D		BIT(4)
> > +#define ESP32P4_CACHE_L2		BIT(5)
> > +
> > +#define ESP32P4_PSRAM_START		0x48000000UL
> > +#define ESP32P4_PSRAM_END		0x4c000000UL
> > +#define ESP32P4_CACHE_MAX_LINE		128
> [ ... ]
> > +static int esp32p4_sync_text(void *addr, size_t len, bool fatal)
> > +{
> > +	unsigned long start = (unsigned long)addr;
> > +	unsigned long first, end, flags;
> > +
> > +	if (start < ESP32P4_PSRAM_START || start >= ESP32P4_PSRAM_END ||
> > +	    !len || len > ESP32P4_PSRAM_END - start)
> > +		return 0;
> > +
> > +	first = ALIGN_DOWN(start, ESP32P4_CACHE_MAX_LINE);
> > +	end = ALIGN(start + len, ESP32P4_CACHE_MAX_LINE);
> > +
> > +	/* Allow interrupts between chunks if they were enabled on entry. */
> > +	while (first < end) {
> > +		u32 size = min_t(u32, end - first, SZ_32K);
> > +		int ret;
> > +
> > +		local_irq_save(flags);
> > +		ret = esp32p4_cache_writeback(first, size);
> > +		if (!ret)
> > +			ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_I0, first, size,
> > +						 ESP32P4_CACHE_INVALIDATE, 1);
> > +		if (ret) {
> > +			if (fatal)
> > +				panic("ESP32-P4 text cache sync failed: %d\n", ret);
> > +			local_irq_restore(flags);
> > +			return ret;
> > +		}
> 
> [Severity: High]
> Will a kernel built with CONFIG_RISCV_ESP32P4_CLIC=y poke hardcoded MMIO
> address 0x3ff10000 when booted on any other RISC-V machine whose memory
> overlaps 0x48000000..0x4c000000?
> 
> esp32p4_sync_text() only checks whether the target address falls within
> ESP32P4_PSRAM_START..ESP32P4_PSRAM_END before accessing
> ESP32P4_CACHE_BASE, without verifying at runtime that the running platform
> is an ESP32-P4.  On any other platform or QEMU machine with RAM in that
> range, boot-time text patching will fault on 0x3ff10000 or time out and
> panic().  SYSCALL_DEFINE3(riscv_flush_icache) in
> arch/riscv/kernel/sys_riscv.c also changes its behavior at compile time
> under CONFIG_RISCV_ESP32P4_CLIC rather than gating on the running platform,
> and flush_icache_user_range_checked() adds SoC-specific hooks across
> generic fs/ and mm/ code instead of using standard architectural cacheflush
> callbacks.
> 
> [ ... ]
> 
> > @@ -208,10 +342,14 @@ int patch_text_set_nosync(void *addr, u8 c, size_t len)
> >  	int ret;
> >  
> >  	ret = patch_insn_set(addr, c, len);
> > -	if (!ret)
> > -		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +	if (ret)
> > +		return ret;
> >  
> > -	return ret;
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +	esp32p4_sync_text(addr, len, true);
> > +#endif
> > +	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +	return 0;
> >  }
> >  NOKPROBE_SYMBOL(patch_text_set_nosync);
> 
> [Severity: Medium]
> Does this fail to build if CONFIG_RISCV_ESP32P4_CLIC is enabled alongside
> CONFIG_MMU=y?
> 
> esp32p4_sync_text() and esp32p4_sync_user_text() are defined inside the
> #else (!CONFIG_MMU) branch of #ifdef CONFIG_MMU in
> arch/riscv/kernel/patch.c, whereas patch_text_set_nosync(),
> arch/riscv/include/asm/cacheflush.h, and arch/riscv/kernel/sys_riscv.c
> reference them outside #ifndef CONFIG_MMU.  In addition,
> CONFIG_RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127221346.197911-1-vitorhg20080@gmail.com?part=1

Thanks,
Vítor
