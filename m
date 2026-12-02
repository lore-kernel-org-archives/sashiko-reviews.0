Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245098;
	b=Dk8UA+O7v5q68RI/3cP+xb+9Foxo+fVDGuumjsZTe5wWP9fC815/IO8IAYgNx9+BX0HR
	 RRMjNY2RRIZa2oUA8t6be/ebO25wi36csXiYxuYZVkxw6qtzkfeouSRr2gbcJVvdh2M1I
	 mJ/GQJdI1cPRHas6nc29VEd5DYlZLBu1lGvRASJWKHHacfOzkQeUtx7wfN/Q8B9Jbc7YJ
	 vqFko35AIc7PZJgzU7/KbkJEcoLHhcMR3NXqW6R8qcsS8UmSliKoqYXxfczE+K4PDSqjh
	 EK2Eb20JDdT6UylEOv1M3jt7OTrRqXxy4+L6TekafkWCSo8miKowLzQB1h9wz1aHW9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S3O+Hh26qnCTcO7bSf3f+7yLXOxppkMqeUCauX6HeEQ=;
	b=IKASWJLsydyIvP5I5GDcgYFC9Ta54dr6FwScCQt5BzSyvOfBsxvviTn1nCxTdTaYyhHC
	 TfknWOUhX/XZXDAFEamffW6mUs8O1Hz1wDhWAXN61xkVhzSosWl4gi2Ds1z+k5OOzBpWo
	 iStrX8XsyLOuK1ZIx/jW8Lee0tZkJDHHdheRuqwn7s6Q8ZyASLFDMwxhlHzKuh065kE55
	 F7AHMYMj4N2QybRHjZarlHhUBDSNQ8l6Nk659qOt2vFQvA5EoEh9KqhrCqH1uQmNvy/a2
	 fqu3hdwfPIdTk8rzAD9rANUi1LOPZhyKUpYUYhgsZ67PiJXkiejzAjEY/0kcrpVaV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khQFdBLR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06901606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 20:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06901606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khQFdBLR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so73277285e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 12:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245095; x=1796849895; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S3O+Hh26qnCTcO7bSf3f+7yLXOxppkMqeUCauX6HeEQ=;
        b=khQFdBLRYLt7y92qGsPtB5z51vtFfYNbmwfIIeqrdnVLaAP2VR+JLBkp4Z89QqUucE
         oq5PCM+BNPhkRXvwRvuT3PoR3r8lvfTJ3m2vkvi64ayFJr5dXky24PyEc27YA4W6kLMx
         BNPd+VGlQKqhFps7pdBDSqweY/0Fut1x9slSS+Fw6L/RIT7YxRd0Wl/5UA/MnAqZpRa5
         pSzwMfxw3pXp/yYLYycfluXT0XxOfQhlrdaMLto7/Y2Pvc7SEFdt5PrGfdZCJX5WoqLr
         hi4Ue5OHk6LCf4fJTEUrAWIvKWA5FG721akOOyWupjwm0Mr9gJvK8ZMUGNhyLlNJmVxW
         sf6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245095; x=1796849895;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S3O+Hh26qnCTcO7bSf3f+7yLXOxppkMqeUCauX6HeEQ=;
        b=MS0XrMcOq20IBFibG0/x5d0/XzYL6hL8ink3KFWvFyXR8svdgA8UG1/z8L6R1kfr2t
         ubTpxvhk9vkJQ7FIQngQniG0m8y+vY5MBG7/gZONBlWFm1OY5DVQoF+GPF/cxidcCGDp
         kmsmd+JN3xRGT79+XUZoB4NYWSbhNsMQ5QaLHRKWS0ZcQqpQO94HM7AZJaB5EwU6GmYq
         BbDzlsHUsVY/n1cKEMx45gT9tKgzJS56AYguFhLsN847MJ/OT7zDpXFH0yR6WXWdY3o8
         obeVsYtWA7ky+gqqvETjKUUZRcYf06zf5lLX/r9x6M+iOjZcjnN3YFxpVRajNXcSQhdK
         u/yQ==
X-Forwarded-Encrypted: i=1; AL+hErFcBCucTrg9AvnxiTK9n36ymeULxvoAbeJmPFcdUU6pI4gFtbz8fSCwcl6b744eXloUKXjLrVYK+7HIdo+mpVk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/pCYuN1yEkvz4GbP302bKOWV+VflvGYpOaRDCCt3xt/79QzjIJ
	bTFpkxmNDwWxfEkEvKLg2dbqfgsX0xcZ7FxOTfEdwnQmiUWtq7cXtBmY
X-Gm-Gg: AZFdTZduEvwzK24miOzKzrcjPKnVlhHXOAZJHjYsDaGlXC50WpmGjM3locoVe/0Ds6K
	wCWN3YxqXtvt/j4f6sEcrTvisYl7hwjY1uijvCEhkDK3MtHAGbpDL+93qjcHd4jnTLaPiF5fyeR
	gZg0qkXHAu9L3ppTBJcaHVwSoY9+RYNAHoyDU0D9rFnwYTcdQfhwMeJfIgcfgjTp36OdJWUFv74
	MOZdBPNS892IxOLL5GxCXQBLfgNfRxhtytJrRu1zydh5v+ClvB6P5UnCRvtsbtohyadGhyH97q3
	8QyMsskNZuxrpJO8lXcWQS6eJf3okReC/MqhkdPNxo3YNUtADb89uK3X07M0LXUFQcF9o5R/y2i
	qRw5VZe+MAVKU85VGvWcSlosluY3eMz5ztrlnAPT+4StztCBjd06CPw+H4x5oPIAnoPyw921I0M
	R+OCHZm8l1UWZ/zGwEKwMTVh2n7/qEa9Nnh2hY2DbVDj1akl/p4sZArNerPGz7oJ3bWxIKnTNMF
	VaV3RHXOzN2QFMlTNFskRBIXnRWwLZNBGLS/iWrwGdsMpMtkWrS+sidmmxpOQ06MMGBNnmqjxse
	8ZQSFjv+DGkrLpfTNR0F/CLLJuH0Vqu0daQw2WwUxUUVRulbZGp7XWAnD13TBeG9utjypLJaFJl
	UXPlpCWU=
X-Received: by 2002:adf:e19e:0:b0:4a2:dae8:ca5f with SMTP id ffacd0b85a97d-4abb2ece9cbmr76705596f8f.36.1796245095104;
        Wed, 02 Dec 2026 12:58:15 -0800 (PST)
Received: from localhost (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm81720856f8f.16.2026.12.02.12.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:58:14 -0800 (PST)
From: =?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	kees@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>
Subject: [PATCH RFC v4] riscv: Synchronize instructions written to ESP32-P4 PSRAM
Date: Wed,  2 Dec 2026 20:58:04 +0000
Message-ID: <20261202205804.435026-1-vitorhg20080@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130122328.280061-1-vitorhg20080@gmail.com>
References: <20261130122328.280061-1-vitorhg20080@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ESP32-P4, loads can observe updated instruction bytes in the data
cache while instruction fetch still sees stale bytes. During boot,
runtime constant patching can then use an invalid address.

Write back L1D and L2 for the affected PSRAM range, invalidate L1I
and issue fence.i. Use 32 KiB chunks so interrupts can run between
chunks. Bound polling per command and stop issuing commands after a
timeout. Treat failure to synchronize patched kernel text as fatal
and exclude the synchronization helpers from kprobes.

Use checked synchronization for executable loading, signal return
trampolines, the first executable NOMMU mapping of a region and
growth of the NOMMU program break. A failed mmap synchronization
discards the new mapping. A failed brk synchronization returns the
current break.

Synchronize remote writes to executable NOMMU mappings as well.
This covers ptrace and /proc/pid/mem, whose writes previously used
copy_to_user_page() and only issued fence.i. Report synchronization
failure through their byte-count interface. Keep the existing copy
operation for other platforms.

On ESP32-P4, honor nonempty intervals in riscv_flush_icache(). Check
that the requested interval is covered by the calling process's
mappings under mmap_lock. Return -EINVAL for reversed intervals and
-EFAULT for gaps. Propagate cache synchronization errors. Keep the
existing whole-cache flush for empty intervals.

An earlier board test reproduced stale instructions after fence.i
alone. On the Waveshare ESP32-P4-Module-DEV-KIT, a userspace probe
received SIGILL at the first instruction written to an executable
mapping with the published v1 patch. With v2, the same probe executes
modified instructions after riscv_flush_icache() with flags 0 and
LOCAL. It also checks return values for unmapped, reversed and empty
ranges and invalid flags. The board boots to a shell, runs bFLT
programs and delivers SIGUSR1 to the shell.

On the Waveshare board, a ptrace probe changed an instruction in an
executable NOMMU mapping after the traced process had executed it once.
The data readback confirmed the new instruction in both builds. Without
remote-write synchronization the process executed the old instruction;
with it, the process executed the replacement.

The syscall also builds with ESP32-P4 support disabled in an RV32
NOMMU configuration.

Detect the ESP32-P4 from the root Device Tree compatible before jump
label initialization. Use that result to gate access to the cache
controller and ESP32-P4 range handling in riscv_flush_icache().

Perform PSRAM synchronization in flush_icache_range() so callers such
as KGDB and the module loader get the required cache maintenance.
Synchronize the two instructions of an RV32 runtime constant together.
Keep checked error handling for userspace.

AI assisted with the cache paths and the test preparation.

Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
Signed-off-by: Vítor Hugo Silva <vitorhg20080@gmail.com>
---
Changes in v4:
- Synchronize ptrace and /proc/pid/mem writes to executable NOMMU
  mappings with the checked ESP32-P4 PSRAM cache helper.
- Preserve the remote-write byte-count contract if synchronization fails.
- On the Waveshare ESP32-P4-Module-DEV-KIT, the same ptrace probe
  executed an old instruction with v3 and the replacement with v4,
  although the data readback saw the replacement in both builds.

v3: https://lore.kernel.org/r/20261130122328.280061-1-vitorhg20080@gmail.com
 arch/riscv/include/asm/cacheflush.h    |  17 ++-
 arch/riscv/include/asm/runtime-const.h |  17 ++-
 arch/riscv/kernel/patch.c              |  22 +++-
 arch/riscv/kernel/setup.c              |   5 +
 arch/riscv/kernel/signal.c             |   6 +-
 arch/riscv/kernel/sys_riscv.c          |  43 ++++++-
 arch/riscv/mm/cacheflush.c             | 149 +++++++++++++++++++++++++
 fs/binfmt_flat.c                       |   6 +-
 fs/exec.c                              |  10 +-
 include/linux/cacheflush.h             |  14 +++
 mm/nommu.c                             |  44 +++++---
 11 files changed, 296 insertions(+), 37 deletions(-)

diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
index c2b0a2928f06..10cf0a105fe1 100644
--- a/arch/riscv/include/asm/cacheflush.h
+++ b/arch/riscv/include/asm/cacheflush.h
@@ -75,15 +75,30 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
 
 #endif /* CONFIG_SMP */
 
+#define flush_icache_range flush_icache_range
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+extern bool riscv_esp32p4_cache_enabled;
+
+void flush_icache_range(unsigned long start, unsigned long end);
+int esp32p4_sync_user_text(unsigned long start, unsigned long end);
+int copy_to_user_page_checked(struct vm_area_struct *vma, struct page *page,
+			      unsigned long addr, void *dst,
+			      const void *src, int len);
+
+#define flush_icache_user_range_checked esp32p4_sync_user_text
+#define copy_to_user_page_checked copy_to_user_page_checked
+#else
+#define riscv_esp32p4_cache_enabled false
+
 /*
  * RISC-V doesn't have an instruction to flush parts of the instruction cache,
  * so instead we just flush the whole thing.
  */
-#define flush_icache_range flush_icache_range
 static inline void flush_icache_range(unsigned long start, unsigned long end)
 {
 	flush_icache_all();
 }
+#endif
 
 extern unsigned int riscv_cbom_block_size;
 extern unsigned int riscv_cboz_block_size;
diff --git a/arch/riscv/include/asm/runtime-const.h b/arch/riscv/include/asm/runtime-const.h
index ce2008bb5227..7000ced5d758 100644
--- a/arch/riscv/include/asm/runtime-const.h
+++ b/arch/riscv/include/asm/runtime-const.h
@@ -190,8 +190,7 @@
 
 static inline void __runtime_fixup_caches(void *where, unsigned int insns)
 {
-	/* On riscv there are currently only cache-wide flushes so va is ignored. */
-	__always_unused uintptr_t va = (uintptr_t)where;
+	uintptr_t va = (uintptr_t)where;
 
 	flush_icache_range(va, va + 4 * insns);
 }
@@ -243,8 +242,15 @@ static inline void __runtime_fixup_32(__le16 *lui_parcel, __le16 *addi_parcel, u
 	addi_res = cpu_to_le32(addi_insn);
 	lui_res = cpu_to_le32(lui_insn);
 	mutex_lock(&text_mutex);
-	patch_insn_write(addi_parcel, &addi_res, sizeof(addi_res));
-	patch_insn_write(lui_parcel, &lui_res, sizeof(lui_res));
+	if (IS_ENABLED(CONFIG_32BIT) && riscv_esp32p4_cache_enabled) {
+		/* The RV32 pair is contiguous and can share one cache sync. */
+		__le32 insns[] = { lui_res, addi_res };
+
+		patch_text_nosync(lui_parcel, insns, sizeof(insns));
+	} else {
+		patch_insn_write(addi_parcel, &addi_res, sizeof(addi_res));
+		patch_insn_write(lui_parcel, &lui_res, sizeof(lui_res));
+	}
 	mutex_unlock(&text_mutex);
 }
 
@@ -252,7 +258,8 @@ static inline void __runtime_fixup_ptr(void *where, unsigned long val)
 {
 #ifdef CONFIG_32BIT
 		__runtime_fixup_32(where, where + 4, val);
-		__runtime_fixup_caches(where, 2);
+			if (!riscv_esp32p4_cache_enabled)
+				__runtime_fixup_caches(where, 2);
 #else
 		__runtime_fixup_32(where, where + 8, val);
 		__runtime_fixup_32(where + 4, where + 12, val >> 32);
diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
index 2b5adf01c550..a10b91a445c9 100644
--- a/arch/riscv/kernel/patch.c
+++ b/arch/riscv/kernel/patch.c
@@ -208,14 +208,15 @@ int patch_text_set_nosync(void *addr, u8 c, size_t len)
 	int ret;
 
 	ret = patch_insn_set(addr, c, len);
-	if (!ret)
-		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	if (ret)
+		return ret;
 
-	return ret;
+	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	return 0;
 }
 NOKPROBE_SYMBOL(patch_text_set_nosync);
 
-int patch_insn_write(void *addr, const void *insn, size_t len)
+static int patch_insn_copy(void *addr, const void *insn, size_t len)
 {
 	size_t size;
 	int ret;
@@ -237,13 +238,24 @@ int patch_insn_write(void *addr, const void *insn, size_t len)
 
 	return 0;
 }
+NOKPROBE_SYMBOL(patch_insn_copy);
+
+int patch_insn_write(void *addr, const void *insn, size_t len)
+{
+	int ret = patch_insn_copy(addr, insn, len);
+
+	if (!ret && riscv_esp32p4_cache_enabled)
+		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+
+	return ret;
+}
 NOKPROBE_SYMBOL(patch_insn_write);
 
 int patch_text_nosync(void *addr, const void *insns, size_t len)
 {
 	int ret;
 
-	ret = patch_insn_write(addr, insns, len);
+	ret = patch_insn_copy(addr, insns, len);
 	if (!ret)
 		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
 
diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index d79f99b86033..f99c8dc33601 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -258,6 +258,11 @@ static void __init parse_dtb(void)
 	if (early_init_dt_scan(dtb_early_va, dtb_early_pa)) {
 		const char *name = of_flat_dt_get_machine_name();
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+		/* Identify the cache hardware before jump label patching. */
+		riscv_esp32p4_cache_enabled =
+			of_flat_dt_is_compatible(of_get_flat_dt_root(), "esp,esp32p4");
+#endif
 		if (name) {
 			pr_info("Machine model: %s\n", name);
 			dump_stack_set_arch_desc("%s (DT)", name);
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 59784dc117e4..05266d7c1466 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/compat.h>
+#include <linux/cacheflush.h>
 #include <linux/signal.h>
 #include <linux/uaccess.h>
 #include <linux/syscalls.h>
@@ -21,7 +22,6 @@
 #include <asm/switch_to.h>
 #include <asm/vector.h>
 #include <asm/csr.h>
-#include <asm/cacheflush.h>
 #include <asm/usercfi.h>
 
 unsigned long signal_minsigstksz __ro_after_init;
@@ -453,7 +453,9 @@ static int setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 
 	addr = (unsigned long)&frame->sigreturn_code;
 	/* Make sure the two instructions are pushed to icache. */
-	flush_icache_range(addr, addr + sizeof(frame->sigreturn_code));
+	err = flush_icache_user_range_checked(addr, addr + sizeof(frame->sigreturn_code));
+	if (err)
+		return err;
 
 	regs->ra = addr;
 #endif /* CONFIG_MMU */
diff --git a/arch/riscv/kernel/sys_riscv.c b/arch/riscv/kernel/sys_riscv.c
index 22fc9b3268be..36bdfdedf116 100644
--- a/arch/riscv/kernel/sys_riscv.c
+++ b/arch/riscv/kernel/sys_riscv.c
@@ -5,8 +5,9 @@
  * Copyright (C) 2017 SiFive
  */
 
+#include <linux/cacheflush.h>
+#include <linux/mm.h>
 #include <linux/syscalls.h>
-#include <asm/cacheflush.h>
 #include <asm-generic/mman-common.h>
 
 static long riscv_sys_mmap(unsigned long addr, unsigned long len,
@@ -52,6 +53,33 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len,
 }
 #endif
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+static int esp32p4_flush_icache_mapped_range(unsigned long start,
+					   unsigned long end)
+{
+	struct mm_struct *mm = current->mm;
+	struct vm_area_struct *vma;
+	unsigned long covered = start;
+	int ret = -EFAULT;
+
+	VMA_ITERATOR(vmi, mm, start);
+
+	mmap_read_lock(mm);
+	for_each_vma_range(vmi, vma, end) {
+		if (vma->vm_start > covered)
+			break;
+		covered = vma->vm_end;
+		if (covered >= end) {
+			ret = flush_icache_user_range_checked(start, end);
+			break;
+		}
+	}
+	mmap_read_unlock(mm);
+
+	return ret;
+}
+#endif
+
 /*
  * Allows the instruction cache to be flushed from userspace.  Despite RISC-V
  * having a direct 'fence.i' instruction available to userspace (which we
@@ -63,8 +91,8 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len,
  *
  * sys_riscv_flush_icache() is defined to flush the instruction cache over an
  * address range, with the flush applying to either all threads or just the
- * caller.  We don't currently do anything with the address range, that's just
- * in there for forwards compatibility.
+ * caller. The generic implementation uses a whole-cache flush. ESP32-P4
+ * also synchronizes mapped PSRAM in the requested range.
  */
 SYSCALL_DEFINE3(riscv_flush_icache, uintptr_t, start, uintptr_t, end,
 	uintptr_t, flags)
@@ -73,6 +101,15 @@ SYSCALL_DEFINE3(riscv_flush_icache, uintptr_t, start, uintptr_t, end,
 	if (unlikely(flags & ~SYS_RISCV_FLUSH_ICACHE_ALL))
 		return -EINVAL;
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+	if (riscv_esp32p4_cache_enabled) {
+		if (end < start)
+			return -EINVAL;
+		if (end > start)
+			return esp32p4_flush_icache_mapped_range(start, end);
+	}
+#endif
+
 	flush_icache_mm(current->mm, flags & SYS_RISCV_FLUSH_ICACHE_LOCAL);
 
 	return 0;
diff --git a/arch/riscv/mm/cacheflush.c b/arch/riscv/mm/cacheflush.c
index f8ead7cb7c7d..52a1e02684c4 100644
--- a/arch/riscv/mm/cacheflush.c
+++ b/arch/riscv/mm/cacheflush.c
@@ -4,10 +4,159 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/align.h>
+#include <linux/export.h>
+#include <linux/io.h>
+#include <linux/irqflags.h>
 #include <linux/of.h>
+#include <linux/panic.h>
 #include <linux/prctl.h>
+#include <linux/sizes.h>
 #include <asm/acpi.h>
 #include <asm/cacheflush.h>
+#include <asm/kprobes.h>
+
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+bool riscv_esp32p4_cache_enabled __ro_after_init;
+
+#define ESP32P4_CACHE_BASE		0x3ff10000
+#define ESP32P4_CACHE_SYNC_CTRL		0x98
+#define ESP32P4_CACHE_SYNC_MAP		0x9c
+#define ESP32P4_CACHE_SYNC_ADDR		0xa0
+#define ESP32P4_CACHE_SYNC_SIZE		0xa4
+
+#define ESP32P4_CACHE_INVALIDATE	BIT(0)
+#define ESP32P4_CACHE_WRITEBACK		BIT(2)
+#define ESP32P4_CACHE_SYNC_DONE		BIT(4)
+#define ESP32P4_CACHE_SYNC_MAX_POLLS	1000000
+
+#define ESP32P4_CACHE_L1_I0		BIT(0)
+#define ESP32P4_CACHE_L1_D		BIT(4)
+#define ESP32P4_CACHE_L2		BIT(5)
+
+#define ESP32P4_PSRAM_START		0x48000000UL
+#define ESP32P4_PSRAM_END		0x4c000000UL
+#define ESP32P4_CACHE_MAX_LINE		128
+
+static int esp32p4_cache_sync(u32 map, u32 start, u32 size, u32 op,
+			       unsigned int count)
+{
+	/* The caller holds local IRQs disabled on the single supported hart. */
+	static bool sync_failed;
+	void __iomem *base = (void __iomem *)ESP32P4_CACHE_BASE;
+	unsigned int polls;
+
+	if (sync_failed)
+		return -EIO;
+
+	writel(map, base + ESP32P4_CACHE_SYNC_MAP);
+	writel(start, base + ESP32P4_CACHE_SYNC_ADDR);
+	writel(size, base + ESP32P4_CACHE_SYNC_SIZE);
+
+	while (count--) {
+		writel(op, base + ESP32P4_CACHE_SYNC_CTRL);
+		/* Order the sync command before reading its completion status. */
+		mb();
+		for (polls = 0; polls < ESP32P4_CACHE_SYNC_MAX_POLLS; polls++) {
+			if (readl(base + ESP32P4_CACHE_SYNC_CTRL) & ESP32P4_CACHE_SYNC_DONE)
+				break;
+			cpu_relax();
+		}
+		if (polls == ESP32P4_CACHE_SYNC_MAX_POLLS) {
+			sync_failed = true;
+			return -ETIMEDOUT;
+		}
+	}
+
+	return 0;
+}
+NOKPROBE_SYMBOL(esp32p4_cache_sync);
+
+static int esp32p4_cache_writeback(u32 start, u32 size)
+{
+	int ret;
+
+	/* Repeat writeback to avoid losing a sync with conflicting writes. */
+	ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_D, start, size, ESP32P4_CACHE_WRITEBACK, 2);
+	if (ret)
+		return ret;
+
+	return esp32p4_cache_sync(ESP32P4_CACHE_L2, start, size, ESP32P4_CACHE_WRITEBACK, 2);
+}
+NOKPROBE_SYMBOL(esp32p4_cache_writeback);
+
+static int esp32p4_sync_text(unsigned long start, unsigned long end, bool fatal)
+{
+	unsigned long flags;
+
+	if (!riscv_esp32p4_cache_enabled)
+		return 0;
+
+	start = max(start, ESP32P4_PSRAM_START);
+	end = min(end, ESP32P4_PSRAM_END);
+	if (start >= end)
+		return 0;
+
+	start = ALIGN_DOWN(start, ESP32P4_CACHE_MAX_LINE);
+	end = ALIGN(end, ESP32P4_CACHE_MAX_LINE);
+
+	/* Allow interrupts between chunks if they were enabled on entry. */
+	while (start < end) {
+		u32 size = min_t(u32, end - start, SZ_32K);
+		int ret;
+
+		local_irq_save(flags);
+		ret = esp32p4_cache_writeback(start, size);
+		if (!ret)
+			ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_I0, start, size,
+						 ESP32P4_CACHE_INVALIDATE, 1);
+		if (ret) {
+			if (fatal)
+				panic("ESP32-P4 text cache sync failed: %d\n", ret);
+			local_irq_restore(flags);
+			return ret;
+		}
+
+		local_flush_icache_all();
+		local_irq_restore(flags);
+		start += size;
+	}
+
+	return 0;
+}
+NOKPROBE_SYMBOL(esp32p4_sync_text);
+
+void flush_icache_range(unsigned long start, unsigned long end)
+{
+	esp32p4_sync_text(start, end, true);
+	flush_icache_all();
+}
+EXPORT_SYMBOL(flush_icache_range);
+NOKPROBE_SYMBOL(flush_icache_range);
+
+int esp32p4_sync_user_text(unsigned long start, unsigned long end)
+{
+	int ret = esp32p4_sync_text(start, end, false);
+
+	if (!ret)
+		flush_icache_all();
+
+	return ret;
+}
+NOKPROBE_SYMBOL(esp32p4_sync_user_text);
+
+int copy_to_user_page_checked(struct vm_area_struct *vma, struct page *page,
+			      unsigned long addr, void *dst,
+			      const void *src, int len)
+{
+	instrument_copy_to_user((void __user *)dst, src, len);
+	memcpy(dst, src, len);
+	if (vma->vm_flags & VM_EXEC)
+		return esp32p4_sync_user_text(addr, addr + len);
+
+	return 0;
+}
+#endif
 
 #ifdef CONFIG_SMP
 
diff --git a/fs/binfmt_flat.c b/fs/binfmt_flat.c
index b5b5ca1a44f7..890a81d805dc 100644
--- a/fs/binfmt_flat.c
+++ b/fs/binfmt_flat.c
@@ -32,6 +32,7 @@
 #include <linux/user.h>
 #include <linux/slab.h>
 #include <linux/binfmts.h>
+#include <linux/cacheflush.h>
 #include <linux/personality.h>
 #include <linux/init.h>
 #include <linux/flat.h>
@@ -40,7 +41,6 @@
 
 #include <asm/byteorder.h>
 #include <linux/unaligned.h>
-#include <asm/cacheflush.h>
 #include <asm/page.h>
 #include <asm/flat.h>
 
@@ -830,7 +830,9 @@ static int load_flat_file(struct linux_binprm *bprm,
 #endif /* CONFIG_BINFMT_FLAT_OLD */
 	}
 
-	flush_icache_user_range(start_code, end_code);
+	ret = flush_icache_user_range_checked(start_code, end_code);
+	if (ret)
+		return ret;
 
 	/* zero the BSS,  BRK and stack areas */
 	if (clear_user((void __user *)(datapos + data_len), bss_len +
diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..9066d2bebd1a 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -23,6 +23,7 @@
  * formats.
  */
 
+#include <linux/cacheflush.h>
 #include <linux/kernel_read_file.h>
 #include <linux/slab.h>
 #include <linux/file.h>
@@ -827,8 +828,13 @@ EXPORT_SYMBOL(open_exec);
 ssize_t read_code(struct file *file, unsigned long addr, loff_t pos, size_t len)
 {
 	ssize_t res = vfs_read(file, (void __user *)addr, len, &pos);
-	if (res > 0)
-		flush_icache_user_range(addr, addr + len);
+
+	if (res > 0) {
+		int ret = flush_icache_user_range_checked(addr, addr + len);
+
+		if (ret)
+			return ret;
+	}
 	return res;
 }
 EXPORT_SYMBOL(read_code);
diff --git a/include/linux/cacheflush.h b/include/linux/cacheflush.h
index 55f297b2c23f..162dbded896b 100644
--- a/include/linux/cacheflush.h
+++ b/include/linux/cacheflush.h
@@ -26,4 +26,18 @@ static inline void flush_icache_pages(struct vm_area_struct *vma,
 
 #define flush_icache_page(vma, page)	flush_icache_pages(vma, page, 1)
 
+#ifndef flush_icache_user_range_checked
+#define flush_icache_user_range_checked(start, end) ({	\
+	flush_icache_user_range((start), (end));		\
+	0;						\
+})
+#endif
+
+#ifndef copy_to_user_page_checked
+#define copy_to_user_page_checked(vma, page, addr, dst, src, len) ({	\
+	copy_to_user_page((vma), (page), (addr), (dst), (src), (len));	\
+	0;								\
+})
+#endif
+
 #endif /* _LINUX_CACHEFLUSH_H */
diff --git a/mm/nommu.c b/mm/nommu.c
index 6c6f95329674..d438a856f1f3 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -16,6 +16,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cacheflush.h>
 #include <linux/export.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
@@ -395,10 +396,9 @@ SYSCALL_DEFINE1(brk, unsigned long, brk)
 		return brk;
 	}
 
-	/*
-	 * Ok, looks good - let it rip.
-	 */
-	flush_icache_user_range(mm->brk, brk);
+	if (flush_icache_user_range_checked(mm->brk, brk))
+		return mm->brk;
+
 	return mm->brk = brk;
 }
 
@@ -1193,7 +1193,7 @@ unsigned long do_mmap(struct file *file,
 	/* okay... we have a mapping; now we have to register it */
 	result = vma->vm_start;
 
-	current->mm->total_vm += len >> PAGE_SHIFT;
+
 
 share:
 	BUG_ON(!vma->vm_region);
@@ -1201,6 +1201,19 @@ unsigned long do_mmap(struct file *file,
 	if (vma_iter_prealloc(&vmi, vma))
 		goto error_vma_iter_prealloc;
 
+	/* Flush the region before publishing its first executable mapping. */
+	if (vma->vm_flags & VM_EXEC && !region->vm_icache_flushed) {
+		ret = flush_icache_user_range_checked(region->vm_start,
+						      region->vm_end);
+		if (ret)
+			goto error_free_mapped;
+
+		region->vm_icache_flushed = true;
+	}
+
+	if (region->vm_usage == 1)
+		current->mm->total_vm += len >> PAGE_SHIFT;
+
 	add_nommu_region(region);
 
 	setup_vma_to_mm(vma, current->mm);
@@ -1208,13 +1221,6 @@ unsigned long do_mmap(struct file *file,
 	/* add the VMA to the tree */
 	vma_iter_store_new(&vmi, vma);
 
-	/* we flush the region from the icache only when the first executable
-	 * mapping of it is made  */
-	if (vma->vm_flags & VM_EXEC && !region->vm_icache_flushed) {
-		flush_icache_user_range(region->vm_start, region->vm_end);
-		region->vm_icache_flushed = true;
-	}
-
 	up_write(&nommu_region_sem);
 
 	return result;
@@ -1250,6 +1256,7 @@ unsigned long do_mmap(struct file *file,
 	show_mem();
 	ret = -ENOMEM;
 
+error_free_mapped:
 	/* in case that the region is allocated via do_mmap_private() */
 	if ((region->vm_usage == 1) && (region->vm_flags & VM_MAPPED_COPY))
 		free_page_series(region->vm_start, region->vm_top);
@@ -1688,14 +1695,17 @@ static int __access_remote_vm(struct mm_struct *mm, unsigned long addr,
 			len = vma->vm_end - addr;
 
 		/* only read or write mappings where it is permitted */
-		if (write && vma->vm_flags & VM_MAYWRITE)
-			copy_to_user_page(vma, NULL, addr,
-					 (void *) addr, buf, len);
-		else if (!write && vma->vm_flags & VM_MAYREAD)
+		if (write && vma->vm_flags & VM_MAYWRITE) {
+			/* Report cache sync failures through the bytes copied API. */
+			if (copy_to_user_page_checked(vma, NULL, addr, (void *)addr,
+						      buf, len))
+				len = 0;
+		} else if (!write && vma->vm_flags & VM_MAYREAD) {
 			copy_from_user_page(vma, NULL, addr,
 					    buf, (void *) addr, len);
-		else
+		} else {
 			len = 0;
+		}
 	} else {
 		len = 0;
 	}
