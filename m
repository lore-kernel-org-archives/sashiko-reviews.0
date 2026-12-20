Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743326;
	b=OcURBxu7emujL8ZRlbf7oQX8ZMo4JjaVC4LrS5RPpwHKA9XfQmTaReHYvxyFtUy2myBN
	 U6NvBksB4eswL0/YBCl/ibZZcFyXD607deOxJZvEYJPTgkw6ZJ6r+y3PWo8Ge/oo8Gbor
	 j+6trUjpd0kkTysIMXXNinJ1yyvyuOrLFoaeqFKHcTf8I+GiVdal8PrW7xhoNkN4gDPAj
	 Zs/c0mndnvwdqwufr5H5i7CKqBTnKiXnY3VYCo6ag6L25AWVRKsJZ/md6Am9Rj5JEsu6U
	 JIITCgCKdNLgz68Xblan0u+epUK1r3ZL2+Mvr4IdSBVEmbGL0QW6NNA0fgsN+KWDARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
	b=5dt7FWF38B8GkrBw7i9u7ibDANcnNtrl3+TYkKrccUUS4kVVyWxCMPsdkc64702aP0xt
	 3AkhD/ZP5+qlow6nicbtO25KDou3PVAOZAJelkVx1zwVrOiBpGNAsJEkytFfurSNGH45N
	 5/gZbJiMmbW4juXVO/6+6enjvceQuE86hVMVmYrheC2xexP6YXpNvjiW1QvawgwGjkWl6
	 QyxXHzyAmp64Msgrn1CPSdrd5Rnj3RU8/ETqwYnmMvhAzIEoYk39L4xiK+guIu9i79k49
	 dlKj9c8rBuOxy7svgoejPKHydFZVJaTYKZBNw40jpDXyZbCL8hGFtscJpjuSASHUz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/EF2A78";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C5E606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 05:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/EF2A78
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso1802222e87.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 21:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743324; x=1798348124; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
        b=b/EF2A78hRhbGnzG51RcYdu/Smb0sD81oOYbhsj1wJFre0ejTcN7EBLXgXsRfTHOQ/
         9DAr8revOU6A7fstIZ/aXf96kSG1BAyXA0TowYenbW4u17WHniycXCu14gxQwmjY+8mI
         SZQlQG90T8Jf3qkbhmmy9s0jULMom1rT30oDTdZookC4Hiexx54+6Qy9PbckI1GMru72
         w4CvgQV6Isx+cijHu2rPq/LsHbTRrA0aCygcqovRG4FdcworCyK294BHL0r8v5qMYbeF
         St/3sAxFLX6y+nXqGhhVdDL4ktPbtJIpDgxZBDybEZctYNCrRMoeIf73ZzZTh8M4v7Ws
         QBLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743324; x=1798348124;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
        b=WqO7P+NTvZJ7E3vXE/DKChzJ2cpDwBRGB0dXMDMrwBMdFR+FbAWSh2vTKAMyi8kMmi
         kcpGx7xOu0YaMV9ZJq6xJd/nsYgaNKbJ81IMz2Qm91+Xd1+LTS6t5sZ6wsYaH9PqlDm+
         F7dr892nbCiOtqBrKJJqToj8CmGTOQIsCUOX7rporvctM6goMjyhr/UgrJIpqHFAMhPV
         cW0XxrlF9Orkco2IOfgkFIrG1pGbe8YJ904D4HPkfKIHbOFoz5hN8fKKlLs6Uv9QIUL8
         S0WLDBGPanSe2jfME5NxLS/5M61Kd53MNFHLILl9+Tacgqwgvuk9Xa+rKHVuJ+ainrk/
         0gTQ==
X-Gm-Message-State: AB4q+uHbMzVLhdV2d4Ydpsx88In+qMfFG2JEwssRnF5V22XNLVKTgCgb
	Ye0/s71f3UV5NJD1ERSljI9A5Lu1aNrsbyE3re8wdc/Yp9KcwnPHyBQUXA9b7ZPg
X-Gm-Gg: AZFdTZcs0Gvn0lecCaoBpVQ47rUi5FHFSh3INK7vEVc+izmuSAcyBbBdT0Biq3UqoIs
	AfP1mEawAJmYFQfjGuzv3+ODnMKEgT3AyZqCRLAJKm3QNyDooEDRUBVFq76zdVuaq6UZ+0atbp4
	+wzzRB2zFFlr71jXMN+OMCdkyPtiF33zAQvZIUY9ecbnL4SZbR8kAZ1acnT0oPuQ9DHYpfbdajB
	BEq/zx/BHVhlLP69A1vny1Y7zddhzDu6NM5IWVFxXlrS4vRhFbLvIEQLb9Fn0JzGqobjAk3pTjX
	euxm/4Xk6WkempelGBT3MK8padcjPTnUDpsON8GcCOW5I51jFAk8bzA+QhTFb1mjuraKEf9GC8M
	jFUB8/tvUnJqogYcA5Qa2pMa2RTxzUzKWO9TuA2waXYScUwMq6zW5bZmYqT2JFXjN3vKl+VFMP/
	sxTgdtlkc5KS8NBwYNGG/6sHNEfbW+XjjUJfZ4tDX5pY+UqHYTLtwfJWWTcAn3U1HAillzyQxmH
	atDjCQkWs+T0yxzAT/0LNE+KhpjWiDNsW5v8qsZlw4XlYRDsAEnVrCixIaJXAyVpnCG3KDdAaxv
	FtuELCSkF9oeLjFGNZWCMeJopqGA+EJeNem43/Y/jLWOHdpRaBjQe1Dz4xdoCe8MUC22Bb+WYYv
	G
X-Received: by 2002:a05:6512:124d:b0:5c3:9601:55fd with SMTP id 2adb3069b0e04-5c580a504bamr602619e87.41.1797743324195;
        Sat, 19 Dec 2026 21:08:44 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a7c5sm688532e87.74.2026.12.19.21.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:43 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <sashiko-outbox-269207@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <sashiko-outbox-269207@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12927310064670094418@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

> Can setting NI_CPUXRAM_PKT_DIS_MASK here block the subsequent
> DMA_LSO_TXQ drain?

I've changed the order locally. I disable CPUXRAM RX first, leave TX
enabled while waiting for the queues to drain, then disable TX.

> Does dma_map_page() with DMA_FROM_DEVICE discard the zeroes written by
> __GFP_ZERO on non-coherent ARMv7?

Yes, I can't rely on those stores reaching RAM with DMA_FROM_DEVICE.
I've switched the mappings and syncs to DMA_BIDIRECTIONAL and clear
the used range before handing the buffer back to the device.

> Can cs_ne_rx_poll() avoid calling ktime_get() on every packet in an
> already-settled batch, as well as twice back-to-back when arming a new
> rx_batch_due?

Yes. The poll loop remembers when the snapshot has settled. Arming
the deadline no longer immediately reads the clock again. On an
ownership retry I reuse the retry deadline for the same snapshot.

> Does calling napi_complete_done() on every 16 us settling break defeat
> GRO and create an hrtimer storm at 1 Gbps?

I've reduced the number of waits. The current code processes a frame
if the following descriptor is already CPU-owned, and waits at the
tail when there is no such successor. This follows the vendor driver.
I still need to establish the DMA completion guarantee and measure
the effect on GRO. A positive-budget poll that makes no RX progress
no longer takes the TX lock to reap completions.

I also moved the pending lists next to rx_lock and now return up to
eight buffers per pool under one lock acquisition. The Kconfig
dependency is now ARM || COMPILE_TEST.

Thanks,
Fil
