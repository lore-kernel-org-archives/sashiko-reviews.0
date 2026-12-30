Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657852;
	b=iIn/07f8nYASW1xVDfOd5+uh9fINIY+oCZvTiMhKklhRMCIPEM3YS7uRYyuIRdceDViE
	 b41NuGaeX+a21Hz41oaA66YvWfHIcjshdu+QCJM0UvJqhXtndHAviON/KX1mxmMvn3naJ
	 C3w1EKMVRmrsDECKapNBsihq3HUQC34mZnYUWHvVb32tTGM56/Zbmsqd30z4WCWVWAfOu
	 J9aod3TtCsgb0w6rs7/fTwwz6TDJRwgEf0kldkN5QDFMrYnj/AniqyV6M1+1BBXE4kgNU
	 8xVXhHpAjqqJHQpBkVC6Un9yPqgTgWYByBclIZW5Nexv/wL1AMiL6LFhh/4PD1ME9DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
	b=mEEO6NekyJGLaiU71QkMvYtTW8LNs/3ooErrA62eB9P3FYZPSgJ5xUjpd0fdlePnnfYo
	 jXG6wRWAXjXm1D2NJBrx+P+7sUMKzu/fXYKcUJEaujIo0D+NwITHOz0FNgzwRDYLsEjYP
	 IoxreFCv/2pcCDNT6SeULpDMUqaPxoEeyRmt0gfyizAvGmNSt/h8pi/4I2oa62Ponco1R
	 1wsdF8307jtdppfJlZcTthMV1n7TTW3lYWaXZhLLtJl8L24I5mbSv9W0Fj5ldvmU5cAzq
	 nDywHTuxF3y6Ep8IY7ALC1T6heqb1h8rhb621WQ8biI10qtwhM5m8U5VDOX0MS771wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="JvZ/LOhV";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E602606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E602606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvZ/LOhV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f75a56b914so422435ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798657852; x=1799262652; darn=lists.linux.dev;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
        b=JvZ/LOhVGDTjGuyFcvtEoASalxdqhKvmSVYpN7SoG9x0xhSIpL4oZNtH9xfEk94Bpy
         T/ZuK5xeNWpXMwkBoNk5TVOnLeX+EfelHws2WCHgLYHaBfvOmgbAR7e8bXdAUvn7edi3
         vmPcC0DSzjUcnBcer/kp7BlE9ItX/ugqKGtKmzvTaqfo4ndUrtdruoOFgjCsjx9mfkJ4
         bWW5IEO/8pxPVLGAXULLOTEl+3ZndMwT5uyH8Dvjw35VbhdC+HbLuO5ZBiJVZtwJLOYY
         xUqQv5owxruIIxIRlQlseBQzam/QgERQnx2vda/JuM4Ldr57RuUk76ezqiJ52VJp0C02
         fn9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657852; x=1799262652;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
        b=q0p0GxMdKoniKAX7Z4cOZSgHgjnPkvmZRbvOnqW9RTBjBzSHiuvPT5mcXeUUKuJMkG
         Yr/KqcEbL14ud4zSEaEHy2l7C0DYg9su00ccnIU0hNSqpcDHzc+iWsBngZF2YBmQfYvt
         tbKK4kQyXGfoe5nRVx6Bv1d4TGtPcBPnh4mMpLJtQlfYpGTLmsFs8rJjK1udv6MGJwFz
         1tWT7a7vG70hDT7jEBs2BWpZCvJ3d3Kwg8Pr+iAkUgD1VRqDQEOdi1wzZilpYc4TaZA8
         JC8L8Q8MhXYFjphcdzOhSGD33eSLBJMnKDGPyPICukKXUpClvqCBkXOnJYhVKFJY6KoB
         Q7bw==
X-Gm-Message-State: AB4q+uFO9YjeqVDUsTcBViGnqINFmw/xaXKQRMfjVrwbQAtTm6cRBA18
	ZBbxuglwEltJqjAuHRCU/iXmviqxkRamBKms9a3fJz/xAzfMXPaLS8x1HIM96DVwm4Gezb/JseM
	FtaPwCl8B
X-Gm-Gg: AZFdTZcXt8OqK7n0JILlNLzB3cGNU1iDfblkHmR2hT2ZMhc1qboI9ImvtXcM5+Q64xt
	yuRj5iBniaoJwJfohI4ROdf8YscBhq8D+mnE5V4wzBHQlUGQfmnfXlMGaIuxGaOkiuwE1c6OliA
	foLfqQ7aK4OhzTMVVOsjQhT4n/0L2POieTqMbBSLmAMVxS07RSFTeiy8UJvMZyFBCMwBejRU5MK
	Cl4RBJG+TGJQJoee3CXqDLDggHXP3W5TuzudCs0kdNunZysQd1Cofn1BLsCWboGn/fSyWqGiWkl
	yXrQWGfVd8kkPMfEv+rg7VatGhZvwzXA+WoQWcAh98rn6EqYSidaG9P2VFb5rpCbYsoCxjimQtN
	nFoA2LMdo1OouF1OwudYtG0YoXTNr4LLr4WiOJFuPz0FpSm+kTRd3wXHZd/iRXt9K65vsNBDzA8
	xpgVjvwIKTMv4wTz1UcISHDNon5xOyRkEpvT67I8X+T8hpVBTK5jtOc/S5i3/Jn6C7dnrs+XoEQ
	xq9gn8TELV9ugkEgKxUCpwWAUUluW0lkpxhMS0ArJqUOJ9oYu2cJL+S/O4xLIC8s4ITTo3pZHVS
	cjDPaqYhYa8iNIUVS/KX4tXF8FstiHwwAlco63sb06ZtEzByqhl+1+ENZdR95qTWAU6sAFSqPtC
	cfIQ9ZQShxbWyFjttx8Fwr/WZ4DLsZfMr7CVMaKmLiDxn18B3Wg1tTfOlUwJWnFQ3kqwdG6NsM1
	RLiN1Du6jFjfZbrzJjN4s+D68P5HOsUsX8ZpZFgvqzjrkx4pUZnsqeglOpC2x0EcaS7+k=
X-Received: by 2002:a17:902:da8d:b0:2f7:56c5:ba89 with SMTP id d9443c01a7336-2f76bdee9c1mr21286795ad.17.1798657851199;
        Wed, 30 Dec 2026 11:10:51 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea] ([2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm234844425ad.60.2026.12.30.11.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:10:50 -0800 (PST)
Date: Wed, 30 Dec 2026 11:10:49 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
    Christoph Lameter <christoph.lameter@sifive.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v5 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
In-Reply-To: <sashiko-outbox-292334@kernel.org>
Message-ID: <c1fcd6d2-a1d9-cddd-7a78-509f25fb4972@google.com>
References: <20261229060111.4114083-1-rientjes@google.com> <20261229060111.4114083-3-rientjes@google.com> <sashiko-outbox-292334@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm: unbounded spin-wait without cond_resched() in
>   alloc_n_free_consume()
> - [Low] mm: costly contiguous kunit_kcalloc() in
>   slab_test_kmalloc_then_kfree()
> - [Low] mm: duplicate benchmark timing and kthread harness in
>   slab_bench.c

This is all good feedback, will include in a v6 to be posted shortly.
