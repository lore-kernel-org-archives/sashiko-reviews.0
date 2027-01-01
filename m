Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782185;
	b=XGwM/u2r9UB2acZtcv4mHsb4AIvtzUTi0AhW3tzrPHRSMVyzJtvn/NYHvfW7K1m6OmmT
	 /sXbjePU7ADEMmTyXcXs0qaVBqoAxjuryBHPMq2ZlUl1E+Tle2Yy3XySPtfBl9tndvc0C
	 SBQGubLSZ6r06i4VVDX6wHZ0Bd7lgR4+YHzVxgZC5zp1zq8MODD8Qy82cssmCILzQr3wF
	 gy84T5zgBVmLG2Sr6KYaUVzTPy6uYhzkP+AkZp+HoJt4v3in1fPb6uy9msnaDj6H6uiMw
	 Fq2J15o4OJMZxywYYIgsbwludpINll6z+6JpNFGJX4xAITHVlnV28dVzYT8jOzUk/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zwOvLP0Q3/z8/QYBZhBndPxwLWYg302Va0aRMFK85wQ=;
	b=Euf3DkoRzUkXTxj132QSjw4PD1fuyx1oQ7+mjoABQavLmocySG5NDZs51h1cp6W0jWGv
	 Tm3bpst6+/3jFIYPN87Nw60VQeBVJ4pNJ8Oy2tKIXYfmSSjPBZYs8xmbTV5+L7UJcNMuQ
	 IoEe59/xkFuEXi3x6Lo255SgdocT4riQiJWgbdoutcBVNGB3WBcVxCRipxIRF/J8TugrO
	 7d3tV98opuDc11tfjT1OexXv8bs7q3eCQNfQHNF1/GVEDmxQqu+HgnKeaiFiQkC2Yt8GO
	 DHSBIJf8gFBH3TiGIXl5D1NTWXSaiU6VN28QUHO4qB9uAc17nkYFeBdOucUYQJ+0Qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0MppMav;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91345606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91345606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0MppMav
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0d66a36d5so14912545ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798782184; x=1799386984; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOvLP0Q3/z8/QYBZhBndPxwLWYg302Va0aRMFK85wQ=;
        b=a0MppMavxQyl3qWQK+h0cvEeYCzrb5skZ55qYKD0Klq4AXgWzpGfv5JAoEFQTxKz+0
         skmsOCJ0+SkDxqRBq1aP06pnC3LUOHzY48cMEpbQa3RGKs9j9QngrxXgVMJuhTXNtnQ2
         Mv5RRo1ornxNwXiXJmDEwD7cgDm4odKHTzo/LEnmRb+56dvjRF+0popGIGMhxS+L3ljo
         XCQ5s7KExQQ72vjWBvtJW21/GFHJvvE5di5FKHkL+luk4DrsxEe6+IsqwPa2cYNzKSKE
         3SGRB1OJIWy7pRVGPIvbdlGXjOlK/334MsPldcIXmwUwZvmECXNDKKVeGlqpnSKOfZsJ
         J75A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782184; x=1799386984;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwOvLP0Q3/z8/QYBZhBndPxwLWYg302Va0aRMFK85wQ=;
        b=q3VamkuN3F+iXfrrVKlrtyw6rSTsJa5XSpiU5LB0lFT6OMulhiR3YL8qq7JaJHCBGk
         KrXPGpZn2k7WzRpxOabJxYM5+EqMqBGLC++3wcUqzEhpzOv5Xopko+cSIAOl0wxS6Uww
         LQTKQ1Kzgx6Z5Ao86cl6TNq8glcvWobet9tY/9Sy219RVOEwIs0BDVqqOtO0pkF+qzks
         Ooo40T/+i7Jha1lb2epnPeA50ibpb0xrPvhpOjWW1b364y2TJodqYjTjSjHcnGQccSVp
         cmOITInDTfgTIU8Mesw2DwAfW1AJtEiKyOlx5xo7JBkecVmSeJEgoW3/pWZdAnFvnR5a
         IQOA==
X-Gm-Message-State: AB4q+uF8rq12FIf8kbVKZa7JmvexLkYS9kNblhocko4BThmnjY13Fzh8
	qJjF4FUZ/Upg7bgFuobYjFCzvs0Hz3AHPx+U5si7oDl1KELSaVJVxGo9ktuuDZGD
X-Gm-Gg: AZFdTZe13I1cYWOp2gdIJy1V+8my/pAWFlaQpivZ/MrG2FT8VRuUVES20F7BzHuLhMe
	lN1ixqOGzqVdIe5QYLY6pDWHkjF7X1bhMSSJi/Rcl1D5YlWlyM4//efIQe3uLrsoYqJOC0nqcNz
	j2cREY1feLVwKM9vi3yd7Kw/QDAdLXJ87oDhu2B0NZs6W/Zv384H+uuvK6UDfahKcnnSPQw2pLX
	VSmr1b7U4J691c+CVsPDraN9XFz6rSUj4UwjDk9DBIkLBmWHqMvwsozm2impraG6sr0bsCRHfhf
	P7DX/8U3LHu0pIf93juNobkoqdcNAVR9Zu6iDGJiwPQ0tgttbHJ5zCFJdGpHVXB/c7E0PRbllLT
	wYo2vGA1urnIWAMnxRaXCtaBqmYRHKJgYySXpejTUVL0EQ+gaNx1esFFVwhCuSYMb8CXzJp9L+6
	Rxhiob5iV+fWnWhkcodp1RgGQT4epFWc1b6PnFrZYt/lWHyNnJ7Yzb7Qq1j24mKo2So+7sgNNmc
	MNZHkZeLY89xiJWwXXdC8+r9UCbV7KVqQiUl7+7qFn/fF9BwiLj11AbEnARA3Hw6heHuzbSev1B
	QchN7Ax0W0FoOdCqlht7O1aOsTZ/6sv95952lw8CDzw9P9d8N/xcYQZoyysg6nkIbVC8EHAHQSY
	YQePHZcV7BF+CpSgprKL7IA==
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr43218199a91.2.1798782183838;
        Thu, 31 Dec 2026 21:43:03 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm11493669a12.13.2026.12.31.21.43.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 21:43:03 -0800 (PST)
Message-ID: <b07f5896-cc76-4f68-846b-43c829468d10@gmail.com>
Date: Fri, 1 Jan 2027 11:13:00 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sashiko-reviews@lists.linux.dev, matthew.brost@intel.com
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <sashiko-outbox-293922@kernel.org>
Subject: Re: [PATCH v2] drm/xe/pagefault: Wake a worker which is asleep for a
 new page fault
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
In-Reply-To: <sashiko-outbox-293922@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Can calling xe_pagefault_wake_worker() from inside a running worker bypass
> flush_workqueue(xe->usm.pagefault_wq) during PCIe FLR preparation?

Yes, but this isn't new. The worker already requeues itself after 20 ms,
and the CT is still enabled here, so new faults can queue work too.

> Does this unconditional xe_pagefault_wake_worker() call cause spurious worker
> wakeups and double-queueing on normal multi-fault bursts?

Yes. The worker then finds the queue empty and returns. Without this
wakeup, requeued faults are serviced one by one: 16 faults of 20 ms take
323 ms instead of 62 ms with 8 workers (on UML).

Rahul
