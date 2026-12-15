Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348343;
	b=Jp3LM1VXJOPU6ykBj4j2KWrJBfS2ZO9MRb32mQKqWBMldPcuWySiR40gMlVg17EESuQy
	 hnBgJv9olG+eHexLFDDZRmsL64v9nlWnserieHFRBQIMpmOh4phcfWu4vATu2TZpxGcVq
	 jG9n6p5ZTKU1Zx1WcWJy4JYeGt8VNIGEoD17BaJ2i1kEEbYrv4quVUSJ0B7wYmgzmrKyG
	 yLc+xK7NvPrzeqQFnwmSRFdxyFTQNN+lVQf8SypayfpL1D/FyxhIL+40vXeAnkG+adsiN
	 1FaWdl5e+ZN4K0qhlPK16P/i8u1hMbW9omKwX8dXya4W3wqRGitsT8LsR7h5yhuEB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
	b=Q2aBSAOzG+QtmXMzr6gPfSBLdbFVw7P67bzJGUxEep6wJy0guyC5A+ec2pvVHVLwxRgQ
	 AFgbB2epaFgW7EW7Xg+j/kUz27JIO55YC601JoFpqj30hulo1eomQGotsj8ibgSUSNeEw
	 DQpKARQXR7CEmc/eNyJZ2SKKup9BpgajlSDb8a7JyEMUvYR3tON2tUQ67RgPUfucusC3b
	 1A8njs5oqeea7xqo/7462NOwXANSG0do3BINKZSdUjYu8fARjuorgO/vMo1lRpWf8tdaQ
	 ASTKgAtDDpsujSVUTLkKby55MgjsDjoQ8cqRCSl6uYFhJqlvL788m5dO62J7eZz4HJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eItVwLAb;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F57606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F57606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eItVwLAb
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f269e335eso84082385a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348342; x=1797953142; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
        b=eItVwLAbKHM+x3jzUh7YKhOs8lARa9q7vfbwqLO4whP95g6wbU4T8XiKqHtDe43dU+
         OId7LlyonXDCAddyChLEbW4Ubv15Vq7lVRz6NBi0h/P+hsbylx/Ogo4BR+9Js7Mj4C+7
         dplK7rj6CcrJk0oBILVQOs6oKQpbTopUAMqfWtf3VgDg+tGtaoBv521SZ/81gOgg5tGC
         dPf5AHMem9qO72Z9cY/5IHa+xNvlJWPrefk58SshDVQoJ81U+OCX7Y9QvcW1aUSGzKr1
         2bmInB7US2ygCN1c9zDQo4XaujKZLvghcO4E9RbyEX1yjkQ0yP81kBtBOpuwY3t+4mX4
         QTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348342; x=1797953142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
        b=p74x8EEHEVDgNj4EaZuq7nXgS9Tj7lw0Jg7ZbUSD8jwl9hWAt2EIajHAtYPpbsxxMZ
         P9Ybki1dsTQiSXIWCodoDhSyivkPPh5fR8t8bnzh8bZtpDgAW4E7K1ETVWvkl7QjNJLB
         SlXLAx3wBoYOocIRx2QRPhSCtI7UW82TasalF5mULxE5XQlvh19lDa/gUiy82Y6viosf
         m1nNa42Ly7dN1KZ9W4CMUbTysRrYCozoOJN6qOAE3HlPVYSSZHuNsV+FB40SqVxzx8bP
         VNi/QhzdiBdgaFb12XIgVBQbg2yYzmzNrkvQK/WmamjYRR7vJTE8tJ8x4Wlilu7WPiem
         6MaQ==
X-Forwarded-Encrypted: i=1; AL+hErGlePzqtqd3N/WVGtGJz8oRPtxuBX/c/V6TunTRTo+H7nj+I1veQj9+BOq0UzQa2/y0iY1HO7hZrVIi2U7VmYM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEs2n9/HCSo+0XN/RMV6qMdDE21PK5RMinwIe1QN3e/OIY3ZlE3
	L3Fymm9/KVhugzXSNTm2T8mzx2KYNcA4/h86D4ghhnRTSimPEAGBJDOy
X-Gm-Gg: AZFdTZeYkE8HpcVVhsk4udHceVX29GFqNvoNpxK6PV96+vnhj5WBrFKdJ8Z7IrQ4Eg2
	fGgBSfIPLnZBiWGGNqaez1FWMORz1WEUS3q7KsRIEOsfTPcMcqm5METhZTHPBhLjzAQyTtJNUOr
	MR7jDRAteYu8KMfO5rqb3hMVRWk0pBJHQEvKRffY9Q+F/QN6BCfZIi5vc8Vm7fRB8dL+6TMtYew
	By2+7D189cPOvd5TDatwhKlr+Oik4o8+uHRedr+EZ6oOWdygfP4sQWyTjWG0wX4Mx0w0/0v8pR4
	lx4YklPtbScr5NXyQgplwPklyYlBeidJCylbU2Tm+K9VIpTWw0BTOocYmc2TXJNKbzE57A0OmLS
	VJwlhKLeNELw83RJGOWhh4AV8j2u2KHyXGFsrA8vbLeAEGYVij5pSgSVdD+i2UU7r0zugzuwPu2
	pPBJxKvNiz6oW3EL5z6By+DNwXnikX//AGMbNet+KLbnnarSHooP+X+q/OeyWO9EKhmenAqNbgD
	k3m8AF7dbz38I2RfjC5drsafDoquE3FdIgVJSSKNhUuXC+rosrTyk+zB6srBP6hAU1LA3eMRCoO
	Nr26ZFA93cV11CmoGPj5WiTlwr2OkexvzJ0JlLxUq0N7w5foKS2PG5kmeqp3Hc3nbTmBXWdaGBh
	543gK13Jj1xefx4OFHaOwt3GGmzLj/jRuwm/oQim48hvkJauC1c/Ksr3GTzGboY9d2S/BPQFpc0
	ktX4qdUgo=
X-Received: by 2002:a05:620a:4142:b0:949:7774:9824 with SMTP id af79cd13be357-94b0018f709mr1783589785a.9.1797348341578;
        Tue, 15 Dec 2026 07:25:41 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net. [24.101.237.33])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:25:41 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 1/3] drm/i915/hdmi: Write the fastset infoframes under vblank evasion
Date: Tue, 15 Dec 2026 10:25:37 -0500
Message-ID: <20261215152539.1736889-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269991@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com> <20261215012727.785000-2-alexandre.bury@gmail.com> <sashiko-outbox-269991@kernel.org>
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

> Does vblank evasion actually keep non-double-buffered HDMI DIP writes
> synchronized with the double-buffered pipe registers?

Not entirely, where the DIP data isn't double buffered. The pipe
registers latch at the start of vblank, and the DIPs go out a line or
two after vsync. A commit whose critical section starts between the two
misses the latch, but its infoframe writes still make this frame's
DIPs, so the new infoframe goes out one frame before the rest of the
commit. With the mode that I tested (1024x600 at 60 Hz: vblank at line
600, vsync at 603, 26.7 us per line), that is a commit that reaches the
evasion between lines ~596 and ~604: those that arrive in the evasion
window (596-599) normally resume at line 600. Before this patch the HDR
infoframe was written before the evasion, so it could go out early in
more cases, and more than one frame early.

I don't know if this happens on the machine that I tested (Alder Lake-N,
display 13). The ACM PRM, also display 13, marks the DIP data registers
and the VIDEO_DIP_CTL enable bits as double buffered (Vol 2c), and says
"HDR (GMP) metadata, VSC and AVI are double buffered. Most recent update
at DB point will be used by HW" (Vol 12). Vol 12 gives the delayed
vblank as the double-buffer update point, so if that applies to the
DIPs, they latch with the rest of the commit. In the TGL and DG1 PRMs,
the DIP data registers are plain R/W.

For the older platforms, the TGL PRM (Vol 12) gives a sequence for
"MMIO programming of dynamic DIPs" that starts with "Wait to be outside
the VBlank region". Should a fastset that writes DIPs on those platforms
also avoid the vblank?

On a torn infoframe: the same section says "Partial DIPs are never sent
out while the port is enabled. Disabling the DIP at the same time it is
being transferred will result in the DIP being completed before the
function is disabled", and that a DIP enabled when it would have been
sent goes out on the following frame. It doesn't say whether rewriting
the data during the transfer is safe, so I can only say that the driver
disables the DIP before writing it. Where the data is double buffered,
the hardware takes the data at the update point, so it shouldn't tear.

> Should this include:
>   Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR infoframe")

I left it out, since the patch narrows the window but doesn't close it.
I can add it if you prefer.
