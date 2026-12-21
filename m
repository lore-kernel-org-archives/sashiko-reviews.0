Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864525;
	b=E05RP+hpBGg/qVsdb5NJDtyv9gHH0KF874yUsrxazdUfOWzRDt5IVby5GWChlUSjCcF7
	 88l/RwDCOKkfl54NKsfiwDjB4L/ZNDTxeZL0k2pTe+yOn/DkZZHsazDqiPmO6ujRKAIaF
	 e9vsXKg9wR/iDIuj3i/CxotGUbt2Nzcedszj3YGyEDFlX9v0jZtP7nWOwnxNqoKZQe8PB
	 UjbgkXryMjegOnhIii181ylvvLLREzztPrN8vcDTL0sIw+hkgQGPDUAuN2ggM0wan4Nz/
	 toVSegeV5xzO9vY5Nxxu+epvI8T+7vSVTnsJv7tr7QM22MYpsIIa8NJHWf2jBJMwrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
	b=GPjEsLqfUTs+55AUWnnaOy4nTpS4TbgMouhLcm1/zelX5Hw9cswWNnAaYsf+Fk8k8bju
	 +95kE7U5SHXeLhsVuP1klVUL8r/+zct9DE+8RvU1gt9O2vKLF/QUQl+6Yx4tDqUBZLCrp
	 sagwuH75druHGhOEhvUwh8xzVqt2oUPK4hi2TazHm4QCF47v59ZTATRXKnjyyPdOxIFpt
	 6FPG2TOC56IKN4IluoW4m3143uOrKau82EHUBT9feD/eE6zI1Oh9Ip+P7kZ/p1Uz176Or
	 wIIp4Ku6Xh+sKPpkaVh9fHwA9hztyfn0BVKvcqe8Pd6YA9oeDZXS3ItwJ1NXLIHY6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z0D0GaOf;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1772C606A68C
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 14:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1772C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z0D0GaOf
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso9922025e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864523; x=1798469323; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
        b=Z0D0GaOfYAPFqqWIq7/uZ1KYVCPlUls4FMZPhBW6fnZlOHINmGeebuTkfF4WyiSFxN
         4RqaBr23/MNZ2M2JUJV0IP9y5SEJ9VZdjoxrlbp2AZrWOxqow3p4FMxC86XAmK6PBn07
         /cNiSdzHXynY+Duzh697zfUrHhjn1ReEkwtqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864523; x=1798469323;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
        b=nTMz7uGw7sLe+zo6jrcq59zD4xW8mYrnFZZKqMNvDMYQniQsmwZNtnl7PnYBRbs5dc
         ujYn7VWTZ6HoW5b5C779QqhGE0/aNvfTv/yYua7FVpIBKwWIbTTmq/uLXVM008P3kWfd
         yzWjOOJb7S31FK/0HJRTC8P3ELe+OaP2JWcUDagcpuB93gUahdKt+NgYNgqRRX7JdRjs
         ZGS9yihfJYa+mKhgkf4O3AY/G6xnOjH1D5q76MtfcCLVXwQPbCdUjMnfFFYukp4Mksh+
         cscTBI6mzgOYT/iMz90jDbsVxE2fX3DtB8ZCdsP1JdZFIVuNFzlU254kBTLZddxKoZcu
         o28Q==
X-Gm-Message-State: AB4q+uE0ZyOmzKvK2qSUuDzgnQNnm05L1gzySNBBaunyrSSxnpDXCW+h
	QB2FxzRmSC8MVmq+EFhUD0zTkgCslBiAGT9dwqIX+F/BMzs9U5b5v6WnjJrRzYni2kOMUqwf0mp
	Cm3BuZJM=
X-Gm-Gg: AZFdTZejLLeO44wMz39K1IX9YPeqAr1kb7Vm6ZY3FtKDW1IdYKt1WxbLfOkxG3IZcHj
	dpX5ewsNzJw4T9HQ30ymSUDTng+X8Pg8BRNk3j15JulpOg6iRx8EKN26EHr9fo529h6AQG44T15
	eQsA3vYfHI7pjSMt1TFBvgRu9JI/rq9XvvP/ngDp58MrBML7vYkL8YJHDVvX9IVKJmz/3wTzcdB
	iAD8zfYrwMgZEZJoh3P2FZ45XPf+38PDNdezvdItfQeG7x+lpCfTYZxQcFYLBi2hgn8wWZ6+qXs
	pWlLQjWJPOwINBw9MEFE8nLyBIvn2KssUvNjg3jcwao9feMBAEuqQOpGpza2rVBIYLK3YDFxLSN
	I4qo9G/L6W5KVJJp21TWglXylfLd3UFjfbPUR3ZRM2nlP5EviafaiSohclmGYLnfIvs+u8oXifR
	j8mypMjnp1wfK7SQ1JZWVVRk66vGb6JMAvqSxX47zEZ0TFf9f20Ixgl4vqZeZR98C48p0CU+kKF
	AIlWzJ3LC7qa0oN8M8lH2jm3dXcvXpw4IZ1JnE7Rey1UDLUjan05s+6VArlj0PLbg38T1YA4Z8h
	xbe4Ptfj4Tzc1MnOE/cgIz9lAH+V4gCvcG1mXTtiJB0aQ2V9j2TIE3LU+IvbbQ6XRH4CQrGXH2Z
	silwr1CKZYx7Ta6f6H63/92RG1hifmW1QQW0eLDtkA1JrvTSI9GjW8eHoiNr6WmrdxqonpO2122
	MugdzHa2rvqNen6ZGvj48nLgJhVCk7NE3ypJMUewqaXDKYCLLAUtb4ZvzKlRoss1K7BrH8h+4mU
	x69hysDLg==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr111245845e9.6.1797864523396;
        Mon, 21 Dec 2026 06:48:43 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm62805235e9.13.2026.12.21.06.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:42 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:40 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8SKwOcO-WvZNK@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <sashiko-outbox-272687@kernel.org>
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
In-Reply-To: <sashiko-outbox-272687@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>[Severity: High]
>Can this unbounded GFP_NOFS | __GFP_NOFAIL loop deadlock the guest under
>OOM?

This isn't really new, without the patch it's made with the same flags by
whoever evicts the inode, which may well be kswapd.

The loop being unbounded is a fair point though, and Li Wang raised that as
well. In v2 the worker will allocate one request at a time as it sends
them, so it stops when the virtqueue is full.

>[Severity: Medium]
>Should deferred_forgets be converted lazily instead of all upfront before
>checking fsvq->connected or draining queued_reqs?

Yes, this is what Li Wang pointed out too. I'll fix that in v2.

>[Severity: Low]
>Could the forget allocations here and in virtio_fs_hiprio_dispatch_work()
>use scoped memalloc_nofs_save()/memalloc_nofs_restore() with GFP_KERNEL
>instead of passing GFP_NOFS directly?

This allocation already passes GFP_NOFS directly, and since the patch is
meant for stable I'd rather it only took __GFP_NOFAIL away.
