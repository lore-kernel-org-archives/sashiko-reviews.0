Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431675;
	b=pVeHuROD+KZ/LXFFAm3LPmZ8zWy6W6Rmet9iiVL9cHpwG85HfryyhbmRiTJt6ubfE1of
	 K2IXsx522uPqrRSW5Tshr9JYsZAwpe5gvbzyZs8u5Ps9T4hstLgaFvTOrBXy/Rb6dOD7X
	 wK2fliDpnYYvr8YSiSgVWcWXwK4e/mBT2DKYhkgLVRhQ3p+Q0Puf8Cem1AgYA7Qqw1GJ6
	 cPHspCRW0qpictfXzB13y57kJKW95NpPNQYypsEl1dRS4Acs5ZnaubDbBw6AjoXqFWdvu
	 8BnD5nAaOYoK/hVcxYen8Ho/RZuhbfOai5VKvNMyk70r/pR/uBA8Kdos8159cdlwgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
	b=J6RW/ldicGKcZTXZNxfig86vUZ+xo5fyyzn7wfH61patNdofI7Cj/5+C8E/6yM7r09oV
	 12aQR1DxohTuqw4RtKTYHU6YEApSsf6/UKeMnsB5pQurzsJA+ajZTt0RtPO9dOd8eMLpK
	 w3UMTiDXKjLkq2dheHBwD4J+cFGuHTCvGOHpj+ZglESRA3VHxoLHQbFlpIOve/Kb4oLsc
	 E8gAr2B5gHWGSIeyfUlQPpp1HBeaPLZYifvy1eVoPfLJ1nuZ0ck34Bql2CRnFpksj4bYB
	 HsX+hDrhzOmDIOnU5Zbda46JczbW/EH4of/maVQfaQM4wq64a2kL+02/zQ63RcsBJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9af9hIN;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAB2606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 04:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9af9hIN
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so33105225ad.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 20:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798431674; x=1799036474; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
        b=X9af9hINqIWKu2qfkTLtTYjECpJpTw0Mq7LpN4xiyJOIWL3woLvi7NPu/RZR02fpnQ
         lTJ8oiHZXlpPTTl+8jI+6uRQ7Lhn/95sm7ersZy2F4H3l2yVs7pgRcRF5sTCY22FOfPh
         gqLmDwb39cubJwms6rDJl7CmEAd3twMfCOxqud7S36kW5Ccdyy55KZjGtSksnvH0/CZB
         L9vtvqjrwf3CDDZnTfhAM0DDG7Wk8X7DvRRChFqYxny/hr2ki38E4oz715+OqVtnTQYW
         7ChkT3r1jc9rNpYBoZ/6Il3+uDwnGUVPQCBuEjVLq+AroI3HeVcgErL3XLJIylbqQavq
         BNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798431674; x=1799036474;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
        b=rbAm14pM3Tpw9JmiyXNhHa6YR1m+OYbbyxiaOCeMUOxOGVLktWlQPkUFtVkLPSUBFg
         EAtxC5MwaWt9Pgj9rv2MQggGMR2wZrDiDvVl/XTkw1d3pKTbB/qwr/2BeSTaCeNvCPc1
         s1E+5I8+3x0TAImo4f2/OVnqyzJkTQ03lxk3Kv65TbPJujR+3Uf858qoYyWvAK3wZ1r/
         EsscziIuA9ys4LoD9M4K5/3DQMh2s6EIUBE6tIoUxw0Z3PoM1av4133+iR7mYfsskoQe
         PLu+jB5sjD8If8vZ+/UXIoGaYZQtqLhKaO6ZGC1E/OmxLq3E4szjYZbMoSFrrIIA2yC/
         Ptnw==
X-Gm-Message-State: AB4q+uGC0EiusCI7bMY099j/NLpplG5soSLo1hBxKQ39wiHuDeNW46Wm
	VYVaHElod040x/J2d0XE+R+f7f/nltxLKl0PJFhe1sabJS4CwYfkPbizfBu9zw==
X-Gm-Gg: AZFdTZeWfgkYnREUS7z/I5VGH7DiyH0L9ZJnTZ+xcbGRsyIT8DGV0rl5M/d0MMoCBGr
	82R/QmGCrFvDGVfmh8SF9S9DTPWQFlv15uJ+iwTc090djzIRVmOYnZxXgf+BfiwwSy+j8ewQIXI
	SJsKXf1D0mLenKhlZ5XYBtQ7SuyEMXfKoxoIJzG5eeLSVOdvkIdgcHkLVCoPs2zUWfgjvwiIuAe
	qq9kEb5hsxXxlgMdzVXLJeKnrYlBC+Ru4QGig4fi1g7dVxe6Mh/jd3pwueJnBHsAOjPOAdJnhdD
	LNFxhXleGTbc16AluvJ8oxpfWzye+IcKamZ4rCAwbdFXinBLqw3+bSn83Lg3WWa3oPEiCU6X4Nh
	CP99k09tOsyqoB4yK3CSpZoCeHwwD3qspZpwHX+urP11RBvBhOq5SBT2CfzhdYRLuxsSf0JFrT5
	2xM7dl2lhs99k0oS4x9aeL7JdYexzmVt/X7AFLKDtG244elM6/flIcxLOaV/KHZrBVsuLiuPGbv
	fmBPsN6Lbvwr7Bw7T0ULIcq7I5HvJW/1FXTxFMjePDuIwedkHGhsvYu0ja8nIlVhkpMFCNW2W5I
	3KtGy7ph6PVEq2ATJHmcnPqSerhXm5yr0bdLPVyiTbgSL5TDeapEHeyHvvtnEUkaHG5ZrYviQCc
	CgGYWyt0=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr15013110a91.21.1798431674107;
        Sun, 27 Dec 2026 20:21:14 -0800 (PST)
Received: from localhost.localdomain ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm37657709a91.5.2026.12.27.20.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:21:13 -0800 (PST)
Date: Mon, 28 Dec 2026 13:21:09 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Message-ID: <azHhU7Vt3s3GpJOc@gmail.com>
References: <20261221112846.17064-1-zirajs7@gmail.com>
 <sashiko-outbox-284196@kernel.org>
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
In-Reply-To: <sashiko-outbox-284196@kernel.org>

On Tue, Dec 22, 2026 at 11:29:08AM +0000, sashiko-bot@kernel.org wrote:
> [...]
> 
> [Severity: Medium]
> Can barn_put_empty_sheaf() now leave pcs->main or pcs->spare dangling in
> __pcs_replace_empty_main()?
> 
> Unlike __pcs_install_empty_sheaf(), which swaps pcs->main before calling
> barn_put_full_sheaf(), __pcs_replace_empty_main() passes pcs->main and
> pcs->spare to barn_put_empty_sheaf() before reassigning them:
> 
> mm/slub.c:__pcs_replace_empty_main() {
> 	...
> 	if (pcs->main->size == 0) {
> 		if (!pcs->spare)
> 			pcs->spare = pcs->main;
> 		else
> 			barn_put_empty_sheaf(barn, pcs->main);
> 		pcs->main = full;
> 		return pcs;
> 	}
> 	...
> 	if (pcs->spare->size == 0) {
> 		barn_put_empty_sheaf(barn, pcs->spare);
> 		pcs->spare = full;
> 		return pcs;
> 	}
> }
> 
> When the barn is at MAX_BARN_SHEAVES, barn_put_empty_sheaf() synchronously
> calls kfree() on the sheaf while pcs->main still points to it.  A remote
> CPU in has_pcs_used() can race and dereference the freed sheaf:
> 
> CPU0                              CPU1
>                                   has_pcs_used()
>                                     pcs->spare == NULL
>                                     pcs->rcu_free == NULL
> __pcs_replace_empty_main()
>   ...
>   barn_put_empty_sheaf(..., pcs->main)
>     kfree(pcs->main)
>                                     pcs->main->size  <-- use-after-free
>   pcs->main = full
> 
> Saving the old pointer locally and updating pcs->main and pcs->spare to
> full before calling barn_put_empty_sheaf() would close this window.
> 

This is a valid point, so I'll address this potential UAF in v3.
I'll wait for further feedback before sending the next revision.

Thanks,
Junseo Lim

