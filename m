Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548878;
	b=XXLW+5FEr8QHhsRaHQ8745ZTd7q0vjAyQ8SXGaKcqKNZstBKO17vELRc2P7h21Aeq6Zs
	 Am3hAQNGVweKfE7x1rHM4OyApyKl/as9WcahbyxJm+33qBo7DuWK40N/1iTYkEpI2ztrg
	 vNfdOl4XnaWyocdqhp940PuWQ4g5J0idfnr1v/6mzGXonDGFWE81VUZwTZiSdviNayFGX
	 ejhNCdYTToBW6gi4ud+Vn3CkB/ElVWYDh1q02zLe6Du9hTZotkNCpYl4sFSk6CO18MkxS
	 GwUKJAHSqG2JH7leYZWJEAnV9SaHnBXngNUC3xHVhBBwy/lwrOVE/BU3A9o8/Zj3Kbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
	b=n/BIuLhV+UIMeLs2YzMqRgG4YpsmzfP86UoRlUAxyu11jFXHQS/s2AFgCMEWZk+5H6wB
	 g4dmbO3MX7vA57N67hsK1ClNPHzjNNN/AjVrQyOuapdYrjrhGonVmTF5v5/tF2jRtof7U
	 P4++lroKDWWW3vJUfj8Dw2pyp8I+3R4yemTAJCHfgCCY+aDQI3Wa7mQow6uc0PB8pqR4M
	 fhyWYaTm991Sanbk8YjUUCE+oY3iCZ9OuA4/cHQeSLh2N0gv/JR7kMhGK0L3Rct2FnqUa
	 iDOXV8ZGrQwnURs5KvFdYiqlg9LP6BF580pNY4U2orspPhbbnTW5LE83qOovx0wAtYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3Cxp1lg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEB9606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 12:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3Cxp1lg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso60461315e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 04:54:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548876; cv=none;
        d=google.com; s=arc-20260327;
        b=B2PhQ3Zj0Et73YrSHCRspbBno1ddx25eQRCGhfGRntILJpmWq3snnNunzgRcH6wZAZ
         SwJWGvXhhfyU2bFc3+K0R30L8JuZh5o5kC4bMo3ZR3zFZS3Era/nCtTctp2JIBqStess
         PMTHZ85579wGPCvnD0fc2UNW1WX1F5LEGnGJPnWcF2JeEomSl6X+4iFlfwgmcH65jbJA
         +/44b35wXVIgMxBOsDHT1LjBd/yQ6YBVrXjZiqqXFqUYpvoIb1UBbArmoaot9AZaC5wn
         ExZuKmrUbxHaBzzCIqNdjmahWHmMDGjEfHCCnNf0bckAsa0fcYUwAPYh/GFVuVOBxnWU
         Ny1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
        fh=1aeryitu/7BlQU6fTtLZCyNIYhno0KJnQCaPKluMTic=;
        b=bojoMZpb1sP+V3OM09E71PbjaSygfzHSbsx0sEODHqdoCYTm5NKvIe6a9MHWrOVpor
         4+62MHDB29pEFmK1srrl1lsAoFDv3aSykz+GvXpkVucwipWow3h89TSLr+3yY3LRdibq
         ewTesocMTag7orKpBh6Vf4POCDbxsa5JG6vXp8xIc+DbCyJGNXJzRhl9fc1/UI+qVBB2
         dyaqYO/SZyMIFg2O7KfSt6jNS64jSFjk2aRIOUGKg/6/XYCpqQS/k8Hqia4fXFqU6SFK
         eMVpy9I2+jtrRm57OfE612+vzMD81ZkdM7+k2QasXUCEx5YyNT0eCHPjRi+6qjDch3c8
         SBkQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548876; x=1799153676; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
        b=o3Cxp1lg2omW3QjkhbpUQt+pFGyIcOwnLtYox/vvjlqv9SI20/tLe8Z9RyR/Q1zE9R
         lJWYC+B87ChNhP6MnySVH2D2Adsry9MSyf8ZHPjVTiEDZJlYLTYH7YtRY+kryNWhP8dv
         iVet4ejjrEdN9YQhk1FjW3sq2+AnJZEBq/7X/lGZo2uuPD+A3djHmU87juCdZCD72VnU
         DBi+RR3dE4eafzcv/2UuLjUYteCLz2nlwhCfUZLvPYLHfZo3NCFh5fQ5m+US32sTU67V
         5ZVfEeUmZnWumYnGUKWjJPpuRr/pk7ZbupShV/A3eu+iNLCGzCVDZY6rK4r+VhDOUyXj
         qLXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548876; x=1799153676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
        b=2oPHUEt5Lf3z/oG96z7vEIyDPVIC+6bhAjN3UHqbe/T2utZDC8faw98qRfp4ps0ob9
         PasRt/mT61FCdW6CyocRoB5aa+7C3XYJk8DiSP9moFe6073E0eyE4yaW1OcFMuu7Ad5z
         7Vk0InQVyr0Q+oOY434DOjKvq3pEiE9cRceW8WeZW7mf4z2HuE+MpTvEn/N1It4vfbYG
         zxZpjO/9nwOljh/yQoAQ1ss6INA5YUnawSXC3B4YJDN86kFO4QTifiJXAzXNMoj5s2tI
         56av5eLj3qUfTAj06VYIt6AgsRMLe64SxAAjYXuVgyaN0/C/mtfplQpZ5qLaBpvis8zl
         uyHA==
X-Gm-Message-State: AB4q+uGFSAewfnbyq3c3ZQVDdvq6M3qGjkgkeOILVVLjSW6pMX7BqRIP
	VQa4w1ZOuBQHlOI04EgKbIBkQn29W6p/9ecEQFgPWSiGnVpwJdm9oEJhkcrQKqI8LBiz6IeLmj6
	kuFbvh/xgWgZFIysj1dXtE7z50UoEYU4=
X-Gm-Gg: AZFdTZfdEv4d9PkkBOXISRS+ch0+sQl/k/0aW9tAJJXn+nqAQh05s3znYdwSiLs5R8k
	SSXNLzbw10wR2WlBRvZg3vGAYjup7Z/4EoLvsM3hedwJNzuavl6VnaLQEfL1yJZhb5t+p7cF++2
	hhfpybDo5q1iWM8Y+MKnfeXYfFzBIo5RAcg8PooKwK/4PGOTXlofsk8NZbJN7iecjn9HUOtxSoZ
	hKft3/sLVgftKTxUsN8UDSWDfvMG5fscF5rPEAeM0zGNONeSQhEfys+yKT+QlEIyJ8sNyCl7B5r
	KvUcdQ4OTiL+oZjjE3fXzTgbFe1/W4hV+eN1KkrR6QEwGVytSeKpiJq+HkZa2EYen7NIfn0A7+t
	yWxh3sNmCqf5OTBNbwlQxr9ro8iQTtyCaRQiJ/i7mlfMAaF+5lpiGIf4jehsSSTIkRZLbJvRms2
	R1M7iYRHxI70HLDZQ=
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id
 5b1f17b1804b1-4bdcf85eba8mr315328465e9.3.1798548876426; Tue, 29 Dec 2026
 04:54:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com> <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org> <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
In-Reply-To: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 13:54:25 +0100
X-Gm-Features: Aa3M54rxLeJmdawuyfHkvtyZ1L8-J5Ky8lNefrzM43-r7uvkTMqxiwJChC1Htcc
Message-ID: <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"

> Can you give more details why? As far as I remember, retry faults used
> to be enabled by default on GFX12.1 a while ago. They seem to be
> working fine on GFX12.0 at least, so I'm very surprised to hear they
> are broken on 12.1.

You're right, it used to be on, so "always" was wrong. What I had in
mind is f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1") from
7.4-rc5, which forces noretry=1 on GC 12.1.0. Its commit message just
says it "cannot be properly supported", nothing more.

> Unfortunately the bot can't reply to your response.

Right, so I went ahead with the v2 I offered there. It drops the system
bit for doorbells too, so the entry looks like a cleared one:
https://lore.kernel.org/all/20261229124042.63203-1-gyula.sbk@gmail.com/
