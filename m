Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538008;
	b=Z06GkNhrFLWg3o7CXQ45PB2r/2RQxnfM6F37Uf6fbrbTHKCHTGLT5awHquPhRuMd4OGQ
	 eSOwJcANPVBjPXVDXrM0JJ7V9dW7xKVXY39jUVoSK1N39zJs2JAdNMBJhqodNXSVlmzDg
	 uEquCQJ53aooYqPBkye+2EMWsCuAfCAeOp2rUigsP+CfB/HumJHquq1ndFE4mq/YU8L3K
	 G9ttsGqUjyaNpUnhOtGySNU3uxepwXHInEjVCxUcH0S//Rv1PpeIgIOIfTHPdy2RBwTWm
	 gZc4StaErSVwOP2ITGQXTL/vGm72WvpR6RFX2Js8E7riQ3FANNvGR0PNisfFSaVPYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WaIhILLZDyP2IKLGp5mtIcrt6eau/aWyWjk/U9A3zcY=;
	b=K0L29RjNRmAGHnKNMHfaOiP0mDs4AbcYWo1wrpQul8XTMW6S96y+Qx344nuZbkJd2zlb
	 q9EUfRg9sBIMXBYkJvPbObOTKQN2qSQgsxhKgNEJsEHYILl/6O/ki/D0Mue5sLo8v/Cy0
	 Spj9nX2W61q4GHGBb1Ivq7Qs/j8G/G+SVttXja/RiGeRPR1Lo+STOwTM1FkrJj7+vojk8
	 LDglUwC3a8JgdxnKh6UJZ4zTvrjc38uDdILN57NrVFZdQsNKfbd136rdvqwewpNdjyEU5
	 86jzTCf9LCuWihfoQ7bn7mAr9rydo2Kv3Wa9u2VEDdK3mgak2xXn6Kh+p9WL7JtTEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ss9f0kL3;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E260B606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 09:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E260B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ss9f0kL3
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2776552a12.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 01:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538007; x=1799142807; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WaIhILLZDyP2IKLGp5mtIcrt6eau/aWyWjk/U9A3zcY=;
        b=ss9f0kL321aTr+8bEOPYup9ugW3hBFWNDorpJsUJsdMBokLr+cE+6DeDxOpzsriI93
         m+ZypH5B/hJv48CDgmb4ePYhqQDURtJBaQp6WbH2EELJE+aPmbOeZtyZkeypubsroiAP
         AVOKpozdbcF4lXbrNEoffMZVNPvHTeW9WR4BUWdUw0OEkVE1Te5IpXZJaBsgOQruxMsr
         VaJj1/5XYXyl215f3gmsPgBD1BCw2xevtgAMTso0xMWF+wqqUFWW+04maA0lDxjXhYF0
         KbUW/l+Ucf8OA5DZJPEarNjVR8mC6sTWldj/V5zglcSdMBXLlS6PGwD2L6uDvQvlfjDz
         nF5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538007; x=1799142807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WaIhILLZDyP2IKLGp5mtIcrt6eau/aWyWjk/U9A3zcY=;
        b=WsoqmLJyfVM1sBU98cXT1LEj8z5Y0fp6vj7mXmtsXBDrp/sgjHn0jTJ02Q+NUdf058
         R2fu7MK5tBJOn4NpQGaT9NO5pn+eud6HSJAFtTsIiXjOvggLj0XAokdmMQ3wHOZFcECk
         y1sYU/297MZmh+MgVAG6Kn80Hj4wpckjJr/44jVel2udU5zmAesJKP+U4Us4LSJIUOnF
         aQ7BRDMX25xIIHvaPS4k8Kpce1Q5uK1PHcPTS9Ca79XoXWGvwK4Ffh+ZkFE9bHI+6gxc
         DKTkPZxozND9RQzSRlEAu4S3uf8Ww/pQAm05XiLYFwyQ/t5st+jM2YN0Ur3w2Fqg+0g5
         HZ6g==
X-Gm-Message-State: AB4q+uF6ev4ZdIdXTHPNZ4tVDEe0uQXX3/5Lk0215HQZqZQTckNQfocB
	WRjzo9FXabFpKg25FdoFpz/4o+bsgUPR+/wL/DHtZBs5zdBUEZjGP3xig4UNm1qzS3I=
X-Gm-Gg: AZFdTZdmkT96GubKRYmIrAt8Z9wNQjbszpPf2uQiWGRwcJcWJHTFGXYkV45aY7r5NEG
	aM0Owlj2OgDSO3lFTFs08feDnlSFqBQ4TEAb6N1Df/Ti+VI6MjDeRqE9hmgCxP4pTfidGQX2f3R
	G6+aTHGWN7J+67z3UJ8mdDxPdvSW0vDVNzvZGndoZESD1ZsYqcjQshlvuHjHrEQFoawTVfOdxGH
	iTz1zL2m2XOKzFwR677UymshbPbJyCncyWEEAYbQVpCswTLpmyB2ojuIzPnOuposDaZ4J9dAVfG
	VPdYzD5q+UcNsIOo7Fi/z2Ws3ZLhFofANU9mOQLrfbr2EBVNgSivAM8ly7RMTpIB7zFpssPU+KL
	YxW65OBjTqnqTi6yzQmyTvg6K1XBtPW/nvYBvSIluGgM3rSmuGB4zupxQ0Mru9EgqUi3QS4N+yZ
	LSKtkjYtwKy1nYYN2PHJ0w57AJIuJ6SPJzWx7SE78dgbR9Hd3ezhHFxY//rPNeszrCV3XeUkizc
	EblSQ450O3OaTuS/aQGzcmur8m3poPzHYmsD33ek4d5a6qAOHHfMD5zySIqb/4ZxHKmyWvqcF1H
	jwvlOLewE+d3KNcANEqoVzQtYU2kgwdOllhXU5HpDvWVt462HKxGv+t8sYUDKsg+
X-Received: by 2002:a17:90b:5348:b0:3bb:97a6:1574 with SMTP id 98e67ed59e1d1-3bbbbad0417mr15406053a91.55.1798538007092;
        Tue, 29 Dec 2026 01:53:27 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm53557839a91.0.2026.12.29.01.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in etnaviv_gpu_unbind()
Date: Tue, 29 Dec 2026 17:53:22 +0800
Message-ID: <20261229095322.2923040-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291166@kernel.org>
References: <20261229044906.2618216-1-0xbeac@gmail.com> <sashiko-outbox-291166@kernel.org>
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

On Tue, Dec 29, 2026 at 05:00:40AM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/etnaviv: disable_irq() before suspend prevents GPU halt
>   during unbind

Agreed, this is valid: disabling gpu->irq before in-flight jobs finish
prevents completion IRQs from dropping event_alloc() runtime PM
references and scheduler credits, and draining sync_point_worker() after
disable_irq() can restart the FE with interrupts already masked.

I will send a v2 that:
- stops irq_handler() from re-arming scheduler timeout work via
  drm_sched_fault() once unbind begins, then calls etnaviv_sched_fini();
- waits with gpu->irq still enabled (bounded by a timeout) for
  gpu->event_bitmap to drain so in-flight jobs can finish and release
  their runtime PM references and scheduler credits;
- calls disable_irq(gpu->irq) and flushes gpu->wq before suspending the
  hardware in both CONFIG_PM and !CONFIG_PM builds, and if any events
  remain active after the timeout (or the GPU faulted), resets the GPU
  with etnaviv_hw_reset() and aborts/frees the remaining events
  (signaling their fences with -ECANCELED and dropping submit and
  runtime PM references) so suspend can halt the GPU and disable clocks;
- destroys gpu->wq only after the IRQ is disabled and hardware suspend
  completes.

Thanks,
Yuansheng
