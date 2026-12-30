Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622968;
	b=LzOW5BMPVKxE7cCkko+RU6Sp7StxUNDtQ2FQy7ixwlDS4hi751pQp5bs/zaSrzbk2ah6
	 UgG2S6tZEocV3jLMZe7/N+Pu3I9BrWdX3qZHCy63MHak4rk44KGHhNdW2bXoY9U/ngHck
	 EVto/jABcLzVYtVjsZLeVqPaeDn0AfJl0pIlNwJiLIDPQ8EY8ffKtjSLj+59ckn8nSpDy
	 oHn1hLstKx7LJfGzABNQRxgIF+zozEGsna6a9Ff9e4Vbenhu9cevCXWK87zkgBLJR3sbI
	 ERZQc9tk+XFeqXv8xvGai6YbyseL6DDUke9aq9Z2qzPNGSW1H5z2B3f5WzasJa2LmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
	b=0xp4Ma95boIV/WTUdfmxt3QDy07fUlQMHtliEZo7BgfusOVvNI7NlE+vGxCdHVELn6eq
	 zKg6IU1+8UvN7Y0ps6Ubcbr/wvSWd05AA/mNuuoShjC0inFKJxzKIGcMoqTEpWSA0+7O0
	 qiTvzLN+L14XSEJ51HAzXSwc8Hu4rSoWqgHLMpRC7o359vl09Hn3go7vvTO/Lhu6dqume
	 LlzV13mkueDJFpqAIu9OaP6BwtbOR0XJJTVWaH6sSxv57a7cbU8OyvUwIQdbEoB/7aE3r
	 SzAscLjZbleT0HmdUYica/kuZpO4YOtFkpcnFmch02sbMjY7+lQTD1iXsrebq3KEHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqBLbuvx;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F3F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqBLbuvx
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71bcc2762so38644795ad.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622967; x=1799227767; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
        b=KqBLbuvxunTztYO1O/pVwEn277n7nO2OoUTXrZQbadFok2w4y0VnxodwuYOFljKng0
         JvF8M1fxxd+jUd06quRD5X2q7ISgDxqTuYQB/X++RutD7p1U921ZmCQLKtZsaevhIqXE
         3rENy2gp8KGqCqgfMOCPyBVYTdqESGDT0KL/dxDp8n9s+070JzADuYrEM7h8Z8BtaA3x
         4+1oKD+QIbrKA05iMV3XFvx/02yAvVoPCzGPkKL7OoHgr1EBr+zLgchqTFHjIXUnA38+
         R1nfa36j3MmiguTZ7KHQ4cIW7iJna+28ZKCKA8ZQtOQ31ENT8Hb496+fU4CMyZVp8JI1
         aXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622967; x=1799227767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
        b=CCideK7VBNQsYjfxqdTtUL4Q3YHaTetm/RkiHXURsPMAFLqS/A7aWivmBftCwhUGlq
         H0PP9FZ+UZUSST/UiYsarueZTpOdtuzTAm5Y3cXGYQn7JXnBBVBTQhqlnOQRROs7DZ6m
         5rD/G7PXt2JHoMUZzl8iJEG1ShczQZftvybnp/fi2J6XEsL58kBoYwds1o31A3u/s6e+
         uA3NcaaJzLI8yMV50TAgzF5QTwT5WQvZ1ZlV4TtnrMc2cKJXsrUsszfGwd8ZlX/kV0oB
         VVPLweZavIvkm7rFmoOulCwi4sikX9ASfYMOXDko+u5ZdEHgoq7iyRG35TQSoy8BpewT
         iWFw==
X-Gm-Message-State: AB4q+uF6zJvriLbmT2GT3vWrwnaNfA30bmXqbF2U3JpboWkflurY2HcT
	igh+40A9yJINtzXe2KnYL/YuNrKBhBQBWvfeQ4ryl0NQgHlRH0OodtzVcviHg0QMaUE=
X-Gm-Gg: AZFdTZcG++b7cTgcn4d3T/D0cpeTDPYOLzQZK7s93RvNxmelGBjq3LIwYQUsbgwPagS
	VvhhgO+tUbrIsnh+GWtJ0RiYCmyFnAt/01qj4N2t4hIjas3ntHf5/6GIpfy/QWTqF/hRULl/bH/
	whgVLxJBT3sURPT6i9XN0srawn+llYOTaf6nLev+216E8QTSkzB4V7JqJPhZ4Yxtfgj0yiurxd+
	AvtyG7DgzUsRuWYy5zxCysrFBMuh7bjhAtiPFWzxJ7DkmoLv69RKLogNnsK4fzCURWQvWO4v5qy
	CwbkUvOe3AGKUuyRZ/eIqZwplxoE2fr1nRrhTN9OqyJNr4pulOFNYSGvtsiANkEpHijd2VCgNjl
	OR2/+I17klISktVQfoxumdDIu/27j90en6WKrqXnDoM/u50MBbgCfsBzKAHzNa1ZEG4zw3yvmPd
	eflS4zRRO/JCMeii7mQmzgdYBE9vZdqrUj4HVDIXEiiAKRugqbWlIazGMtzQMvfZ17tzKizRH3j
	QRKSiEd8qxElzFN7rrPSB4x7N9ZvWGs2RCzN7920CgTKQXwquFD4KeEdrg/OsUeGtzywF7C2B7G
	ij3qYv6kJ1ozhjzeN2/0ywEtivu5QH9SxMheskmLLFNwRZyWnT65HR2u
X-Received: by 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id d9443c01a7336-2f7722f9702mr218829625ad.15.1798622967429;
        Wed, 30 Dec 2026 01:29:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm123382715ad.27.2026.12.30.01.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
Date: Wed, 30 Dec 2026 17:29:21 +0800
Message-ID: <20261230092921.1506308-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292404@kernel.org>
References: <20261230064426.1395786-1-0xbeac@gmail.com> <sashiko-outbox-292404@kernel.org>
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

Hi,

Thanks for the review. All five findings are valid and will be
addressed in v4:

1. [High] irq_handler() racing etnaviv_gpu_recover_hang() on
   gpu->event[i].fence:
   Valid. Adding dma_fence_get()/dma_fence_put() on gpu->event[].fence
   introduced a double-put / UAF race with irq_handler() during hang
   recovery because etnaviv_gpu_recover_hang() does not disable gpu->irq
   and irq_handler() does not take event_spinlock. In v4, I drop the
   extra event fence refcounting and leave etnaviv_gpu_submit(),
   irq_handler()'s fence path, and etnaviv_gpu_recover_hang() untouched;
   with the scheduler workqueues stopped before quiesce/abort, pending
   fences stay pinned by s_fence->parent and are signaled/freed by
   etnaviv_sched_cancel_job() during drm_sched_fini().

2. [Medium] etnaviv_gpu_bind() runtime PM cycle corrupting gpu->state:
   Valid. Re-introducing pm_runtime_resume_and_get()/put_autosuspend()
   in etnaviv_gpu_bind() regressed commit 448406eaf6c2 ("drm/etnaviv:
   avoid runtime PM usage in etnaviv_gpu_bind") and could advance
   gpu->state to ETNA_GPU_STATE_IDENTIFIED before etnaviv_gpu_init().
   In v4, I remove runtime PM usage from etnaviv_gpu_bind(), move
   enable_irq(gpu->irq) to the end of etnaviv_gpu_init() (tracked via
   gpu->irq_enabled) where the GPU is already clocked and initialized,
   and reset gpu->state to ETNA_GPU_STATE_UNKNOWN on unbind so rebind
   starts cleanly.

3. [Medium] etnaviv_gpu_unbind() racing event_alloc() before sched fini:
   Valid. An in-flight work_run_job could still be inside
   etnaviv_gpu_submit() -> event_alloc() while etnaviv_gpu_quiesce()
   and etnaviv_gpu_abort_events() ran, causing PM refcount underflow
   and leaks. In v4, etnaviv_gpu_unbind() stops the scheduler first
   (drm_sched_wqueue_stop(), synchronize_irq(),
   cancel_delayed_work_sync(&gpu->sched.work_tdr), and a second
   drm_sched_wqueue_stop() in case an in-flight timeout recovery called
   drm_sched_start()) before quiescing or aborting events. I also keep
   etnaviv_gpu_rpm_suspend()'s idle checks active until gpu->irq_enabled
   is cleared in etnaviv_gpu_quiesce(), and use cancel_work_sync() in
   the suspended fallback path so sync_point_worker() cannot run with
   clocks off.

4. [Medium] etnaviv_gpu_isolate() breaking ETNA_SEC_KERNEL reset and
   rebind:
   Valid. Writing ISOLATE_GPU | SOFT_RESET unconditionally skipped
   VIVS_MMUv2_AHB_CONTROL_RESET on ETNA_SEC_KERNEL cores and left the
   bits latched on platforms without an external reset or power domain,
   breaking rebind. In v4, I drop etnaviv_gpu_isolate() and rely on
   etnaviv_hw_reset() and etnaviv_gpu_hw_suspend().

5. [Low] Unmarked gpu->state write in irq_handler():
   Valid. In v4, irq_handler() uses WRITE_ONCE(gpu->state,
   ETNA_GPU_STATE_FAULT) to pair with READ_ONCE(gpu->state) in
   etnaviv_gpu_quiesce().

Thanks,
Yuansheng
