Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344444;
	b=5cz6qzr6OG4bsuRk1hrtpqz5E1qbANNgWSYqiObo/75J5Cv7d1UrebnGbWJtSTngqNvh
	 73mJMnWJ4PxChvxEpU9eElhjNvCHzmlRfxBCUfkL6PsoYZi7TP50woHx1KfWIhwxkvqXY
	 TS/ulLPLrd3t0N88Ot/uToOnn9YPtYRzvem9yCKUJNQ8/ThWF89jlEpyT7OF5Ajkpjdlu
	 CXCvAFdAp9r8JNasOMzkQzjaxMUjGFUvPYTJLTFzHdWgDGu/2cEyAOST0xEM0BUQUtlUb
	 60em5d4G1sqGX+3QC7YdSFa1DrjeOXcRjC5Uyzkrp3/KSpYo+d1wOynf2Xa2QFQOi6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
	b=EIwgswhYTRoZLjALPPwhrMPXwxCBHhlMOW/AmxODWZ7b61Bp1dBmT8wmQhWavk9jbi4O
	 W9brmvqz5iMtMlS8ftcsVs+T2EYdaK8aM3R4p+bSF5hvOkXZcoIDuqtxhaNAhnWAf4Sc1
	 KBYnzccSsoIGoC7IbZuwRAGbold7SdW80ais7hId1rbp+IYJ2DtuCl51Rykb3ecDUjWIf
	 UxxaDs6a11oG4LUw0JhD8wO75DeSOnotmk72/V3dUd4krw+ocBxtALUGvPmx/MfTlWIXv
	 BzzumdIZbHj3XO/pHmB9mSB12cFo1GgAA8rJ7jgkVOkfIu7Djh3ZcFfXg8K7yDBvOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCc2SYHw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C3B606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCc2SYHw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5610285e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797344442; x=1797949242; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=SCc2SYHwKiFt8Xl/X+e+bIyTH1XrnZbpXguw9+TB9e8yN9X8YUuE3jsh1LZAaVX3w+
         liXeLrnZSE3+3ejv5rYsxRTYMx7FJzL7zptQqnmW+FL5Pktgm6sGQXRtGSUYG+cY1mKW
         qiK1aHKvNdp6D64jlZuu+2aj9R3Vb5iiTRra/NkhVO2NXyH9CGbqupzwVzmeGoE5R56c
         LnlQuIGUCad2hZ7FWLgqud9O3DfwrJPdq/kjorWrilr1zZPVaTbjtCLHZdlPEhXxyRcU
         9Tmt22FdbF/u2iUj9yTs+NBEaI4fjIurjmtcdGYsqeDYbQV3uguNMxDvapbnHwaCHZMe
         VcTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344442; x=1797949242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=HV/3UcRj/xr03DziPJKdb2t6YkDcmnZomKwHuHTi4NZy3o3mfFt+02qF4j2fIvPPj4
         /s9llFLmSD+vfj+NN0I2ETTYK+lCMmeLdl75nIfXWSB8LiM8m3iLVFNUtL/4oYv1Pto1
         56DTDhjnjRbtVBPq541HBbpTsziuy/WjqTVSX7/WOz/AjJlwmV+TXLDN96i+zSEXa+6e
         kjJ6dnFHcS6Ec6qfsCRfo/rGxomvoFv38uynNlgZcvuGloTLrGN0zpQD98DorFYutmsR
         jBq2+Wci54/BVI/PFuMUIhvkzwHHsVlx72Mpm883mW5nVIsaIi6xcEeis/545z7WHKHC
         nrwA==
X-Gm-Message-State: AB4q+uHj0hLnLnSiSB7GZEEEdwIUlDudhOARunft5BU1I2vDIUPjb5r6
	wimewoaGatQ7TEqz02e5iJP2ucU/4tiZgQroo7kyBwfY/1saZODe6MsUIS6VE6gHu+mhBFdFPfX
	w7ZiLkso=
X-Gm-Gg: AZFdTZcUjapLRwjrrcxI2DSlruv4BNlKKkcfsEl4OoBwZu7lDXQv5iWudFElZn4A9Yx
	Ot8zi9UeoqCk7BWlZQ1YltZBY06PVsLIEmOZ5D37u/jOWjrRwI1yMOE0jitjKOHk7fHOQORpCXf
	OXKtGfH1PDJ9kFj2mj2yxHADDq5Qa+RbxI4C3JOUTfFxEhIbzPlMdB7Wyl0mNO4DXHTWVPV9CAf
	TL0MMwcqCN1cnsI7ToHkRdsI3DN1CIFg2K7ZTaUVzKe7E/IN5BGrfhwmeGOYrGlmukVv4PZyDfz
	XfHw+qiAkdBG6FBW4Yr59ZhyFpTdMvrERdrbeYuaBJn+5HrVh9yEIPZYACSZC4o1jfQzaENDxsG
	nzU0/6JfRrZ1OupiUPueVpjBIQoEegd2GHU6iSN1ya4HpUphj5bxzB6detzgEAP6lMj188yZYVJ
	c8NW5yZlAErqjw8yHA5MMcyI3Kxs5Ob5fkcNqNgK+AgkOuaiccx3hd5t8nuPvevm/a3MBYxLSaW
	+1wapU1huiuUe1Cb9zF/aqVizelXMa5BkOLnRU22RReI+t1S8TAhSYVbnZFH3cFI/btKQxywZR2
	aDYVlfCzXA4m/4zw94yNdJD7jL9BtqoHKQLV6dc/QQ==
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd8377c3c6mr117859265e9.3.1797344441851;
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm56818155e9.11.2026.12.15.06.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Date: Tue, 15 Dec 2026 17:20:37 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
Message-ID: <ayFMtRG7m8iAv48T@stanley.mountain>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
 <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
 <sashiko-outbox-270569@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270569@kernel.org>

A lot of good points.  I'm not going to fix issue about the global
mmu_invalidate_seq counter, but the rest is valid...

regards,
dan carpenter

