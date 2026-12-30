Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613063;
	b=JMxbjdD5YURYg0kYdxfP7jHzZkCBZf0W9dL4CGo0junBv0zwfD4C9Nl4RbWF2pt+uO3g
	 ZD+nxyLr0UzLUAeTua9PlRLPNtdT1Kmylb6fYi1JwOJpvmvyirmxHCEaHbjHvfLhWYKam
	 fP828m5aOWoukReoulkt8aUSCLXedWHDMjVVpHYXiI+8oF5mh2GQWCp8MUD9B5lELnT72
	 wPrkoiLQHpMUubWY48rnc4NESYx8UGgKz6GS0FWr53EA5v3US3FwhAOkYy4AmqkIDSd4b
	 K4HHcpiypQpmBZxVEAHj4H9X6ewzsxI4V2+tlqRfie/615DkuB4zBTikhSYO3Yh5xKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6gsS1qr1U1Y0quZOAMzT23AnkhnSG34s/VFlWQfCxQ=;
	b=OIm31hGJDrQYsbqP17DPT3e4f5YUDSSt/wm+WSQJ304As9I9FYqq2+WEoU843SWuSYOv
	 dZqZgYEDPzM+TZCKdtBn4X+JCWz5034WLN7f3qh5N74xQzQFMwTe464lN0lrqiBE+GTsX
	 joSisVN89kVmJUSgWHDK4KcE21DozoSovM+p9M3aUFPyC+eYQ9u/nnqyZKoM29I+xKNiT
	 Ydq9qOlHFU+y7ARxGZbjpXZn98MdJgNg+0W6pkyJAv3/5kJR7+BfnA8mfuBu/4ijFkFUv
	 xnFWCrwU/DkJ2qJqDk3iICqVQsthzoXojUNp7mRMLVcbAZJr5vZbZeq2VtqU6Byp3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rD+2ZEkd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAFA606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 06:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rD+2ZEkd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2907587b3a.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613062; x=1799217862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6gsS1qr1U1Y0quZOAMzT23AnkhnSG34s/VFlWQfCxQ=;
        b=rD+2ZEkds05oEEH1NFgF8FrSZAEssP1OxnwHWnQz/Bb6N+uHApn3g14mcKyukv5BvW
         Sl7J+72RkCLxOAEbUmiiSR661lTkZWgVbeg/KkVAjlOXlz4Yl5v9w9d8NVK0t6JXe9a2
         hKgZJc1Yd+L66UauqMjj8GvnJhvUPV3OiSDU3SrQ8NNmI5e/nf+yxETvi+6LosjveMJM
         I33ECKjkXKsc1hetEedIjAEDo22nF3raczwp+vzbX9JxCxys8yv7bGxIRPuELny0WwQy
         dUYi2Sv0tFVi/DrGDGVEnudcsYzGEdabhk25pbVMBkifryt6/yYOrjXXMlgClb1X/q7u
         4gag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613062; x=1799217862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6gsS1qr1U1Y0quZOAMzT23AnkhnSG34s/VFlWQfCxQ=;
        b=OzBNcE6IOKKPZ0SOJg6C9iYkvIZ3y+yp9aNEzqvtEZgYFf3MP6Npu+gLLPMdCGCAua
         UP6+FVGw4FhvJbahkY4aQG77Bdgoh7ndyhXw4vsZFAaj/TMyrDD3xwZnHR7pmdrBYKOy
         GrcsByr4LlToy1A16vrC/fIESriptXTh1VgwpPU+tm3dOjxF+cw3fR8kEtX/UlyOSFRY
         a0mwwWJ9sBT83wVg8mKC/LKCxq9B7typMsZhDn9OlB05AFn9iy4Wehm+B2Vqp50X0B7t
         oTHLw8JH6V1aZegq3/h2TzaGkLWO4hYByqBpw85LG4UjqzARVUEXygVzvH86m+/X1RHj
         ezPA==
X-Gm-Message-State: AB4q+uHvnenRTMIQ2ixoNlFKDXAAdBhkdv+ILlXktv/g+Dc6pOJ+75rJ
	CRHPPj4iP2iuNFMgqIpRNrg18JC65Piqehca2YRdMQeU8OK/MRm5bgV6Py5CHQ==
X-Gm-Gg: AZFdTZc3gdmNN6C1WOlyUG57u5LWC7YGJvgtt2wIlj8ORCQNRxwkGCNA1Q3klXf7cjW
	qGnL0aXnm9wg5DDD7nIMbOQtcDfeTiUfnrIHbpygVj1Yxulm2hiH2Yn4KZDvrSWmb96yZDxDyeQ
	qS1qnaXxTuH4s0W1ZPxxIYnJmrWFCTPE/pQUwRqjSSPMMTvhUOMx6tiR4RQtnwWys1/fcgtdDAA
	lxFDXixA2m4Y+VHcJ5iBQSigYB9zDiKPp0ygPtGHAcdPabW2FsUBD1BpLsPJQDf3wTVDMA6xYfA
	TNENuiE93mzJuWeBfif4Y5f2IaoadU4tD6ReTq/lRYyHo2LBDr5PB7d6myv7udA4ei2p5MJv3Po
	0pGzv6geJ6wvNkyqtngD8kP2/8MAWS+oW6dirbwmvxhpEGW2VSvHj5EsTXUVUrgdmM7O7Us4bV+
	Llff0cOd5+RHAj38g06toQqTSVJB0c49ebXZdZM3x72fTHDwVnQg1xvEUSjDx/zMxbWEvy96u1z
	YSVbHKKrklZhPyxrlGwZ8I3b3BJXyMOhjRhb5hs/i50Q4QdpWgaL5XwFsXxbUPcOrCaDDc/pHQ1
	EnTm3ac+LJ+QDuRGWCXrWQkMB/U/UT8bYd8=
X-Received: by 2002:a17:90b:5344:b0:3bc:97c2:463c with SMTP id 98e67ed59e1d1-3bc97c247e7mr5446399a91.36.1798613062168;
        Tue, 29 Dec 2026 22:44:22 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm54259960a91.9.2026.12.29.22.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
Date: Wed, 30 Dec 2026 14:44:16 +0800
Message-ID: <20261230064416.1395663-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291343@kernel.org>
References: <20261229095335.2923222-1-0xbeac@gmail.com> <sashiko-outbox-291343@kernel.org>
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

On Tue, Dec 29, 2026 at 10:17:20AM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/etnaviv: etnaviv_sched_fini() before quiesce leaks jobs and
>   UAFs submit_wq
> - [Medium] drm/etnaviv: unchecked reset/PM errors in unbind leave GPU
>   active during free
> - [Medium] drm/etnaviv: etnaviv_gpu_abort_events() uses uncounted
>   event->fence pointer
> - [Medium] drm/etnaviv: unclocked MMIO in irq_handler() on rebind via
>   enable_irq()
> - [Low] drm/etnaviv: etnaviv_gpu_quiesce() stalls 1s on already-faulted
>   GPU

Thank you for the detailed review. All five points are valid:

1. Calling etnaviv_sched_fini() before quiescing the GPU stops
   work_free_job without a .cancel_job callback and destroys submit_wq
   while hardware fences and work_tdr can still race with scheduler
   teardown.

2. Enabling gpu->irq in etnaviv_gpu_bind() while runtime-suspended can
   replay a latched interrupt with clocks off, and unbind did not mask
   VIVS_HI_INTR_ENBL or prevent sync_point_worker() from restarting the
   FE after the wait loop.

3. gpu->event[].fence did not hold its own dma_fence reference and
   etnaviv_gpu_abort_events() did not check whether the fence was
   already signaled under fence->lock.

4. A failed etnaviv_hw_reset() left ISOLATE_GPU/SOFT_RESET cleared and
   caused etnaviv_gpu_rpm_suspend() to return -EBUSY, and a
   pm_runtime_resume_and_get() failure with runtime_error set while
   still RPM_ACTIVE skipped hardware quiesce/suspend and clock disable
   on removal.

5. The event wait loop did not exit early on ETNA_GPU_STATE_FAULT.

I will send a v3 that:
- rejects new job pushes/runs (serialized with gpu->sched_lock and
  gpu->lock) and hang-recovery resets once unbinding starts, cancels
  in-flight work_tdr, quiesces the GPU and disables gpu->irq first, and
  only then calls etnaviv_sched_fini() with a .cancel_job callback
  implemented;
- resumes the GPU across enable_irq() in etnaviv_gpu_bind(), masks
  VIVS_HI_INTR_ENBL before disable_irq(), prevents sync_point_worker()
  from restarting the FE once IRQ teardown begins, and drains
  VIVS_HI_INTR_ACKNOWLEDGE after halting/resetting the GPU;
- holds a dma_fence_get() reference in gpu->event[].fence (released in
  irq_handler(), recover_hang(), and abort_events()) and checks
  !dma_fence_is_signaled_locked() under fence->lock before setting
  -ECANCELED;
- isolates the GPU if etnaviv_hw_reset() fails, allows
  etnaviv_gpu_rpm_suspend() to complete during unbind, quiesces/halts
  the GPU whenever !pm_runtime_status_suspended() even if
  pm_runtime_resume_and_get() fails, and disables clocks on platform
  remove if the device remained runtime-active;
- exits the quiesce wait loop immediately on ETNA_GPU_STATE_FAULT.

Thanks,
Yuansheng
