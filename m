Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796611234;
	b=GZfmHfhf5zVl4ii6CXpeCvjNrABhV8H027s/6oxN2OrjcTKRbLLNqMhsesJteA82XACF
	 Aa/qm8b+B6NQXxNo88syGMqv4lQ3kyY4cNWy2C5Lhkk5dRuxNQtrfebrSxn+I7ydmH2TH
	 VE5IW+bvuuVcwEXoY2V25jR6Xc1iiCDZSzARTmBfSY75TvGXU4GMmN31WG4X2KCIiKbNH
	 msP1iuytbBRxxUJ8Qu35xl/EEid6i/Dgz+nk8KzaoD3Ch0ELMwapaEjJBOy5BzttIs3Ds
	 EvZ8eeiqnuUkplmtlVPKZ9cUDNyLzHMfAZdC3LVxEFXhyEax7zrC8tv0DJdI7NPDSeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
	b=0atpCT4rKQ5YcVqQCbOJa624m6zeFDb3zjZEoeoLIJoXkWW+JTSolQWfZ4Ui2D1mcYyr
	 EiThyjZ0IZfSiyK+8HWWPDGvGitLc5/ETIs3eAyPHEVx5SR25nOF/Xj3/fv/vs7CurhXq
	 iGA4XRYk6bVgwbvLbuSJreCQdkJgIF15i0wVLuDTYdDCNYOpnAXSOsea7ip+/48NVRxTV
	 sRfisP5EpAU4OnyJ5ELwHVtxiA1Pnc+aHSU883oOS/H2eLZEkT85WIgkQDJ/H7NOnAcFP
	 ZdYCV5am5/HgmbMTNqjJQ2wQ1q92/Hnb3vrZ7fgUnk8ej8vxAswWpN+j3PTNLuntKHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsdFUEmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD76B606A326
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 02:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD76B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsdFUEmG
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso2413841fa.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 18:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796611232; cv=none;
        d=google.com; s=arc-20260327;
        b=Li0jYRdpij8cOXsDs8GJqtPnGnop69v3eCF1bDVwY9Rhu5/ELbrXPLBmvM2lxmPGNu
         ljKPeyNh+r9jRQafFvMmDsM81pkWyDIa5ce9GUsLndD6v3ZU2FtCg9xNj764edQ/J9gZ
         WDKabxFl5yfkE/cFjW1ySjfAikCKSsQvGWRLRaPCPM1aB+odDxHwlxZ7qUwwY6NOr1S/
         PpEuOKGuTWOOaWSEzdKcK7X5/SIrkzK3Gn+3zeskavqKbxOYfLwpayT62rdIqssg14oJ
         LpQpV6z5kh/H+xCWYjzdU6alPVy5hpRZ3W00dFtIoeuYkBQpXuy+dB/uIUBo2Q+QNLda
         1VQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        fh=5ux7T0aiHT26CKLHAzK6rTs4ODbmgbsxqxKCtlAQh2E=;
        b=V6OC+94Mnqjd5+Cw96cY/jNYGsNXsYSD3WyI3LE0kx3tAkCQpgqi/Y5qpES65tFbxz
         gJeUif9xZYatFPNPIURvPMzTEkokurVEwWdsTF+f+XshE2co5I3OVi2GBJeszTwyhF6C
         ImNjOF8osQhw+5Z8oiqRR12S6aWsSY41xk7xPvnsKi8zjBbIuyOjndQexWGENH07eiys
         ytvo0fMwabnHC7jEYX8UxDrMpN6HZ/GgknMtPVUnYkFH7qBMAOst/14v/XpdkuuMKPWK
         q/WoEhe8mEZnC8MwoAH0z0knQoBAClXWOwX/x/b9XilAicsH49NjCYtnRFi/+qf96G3e
         Rxbw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611232; x=1797216032; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=WsdFUEmGt9id0b+nxPCGvkkhdJYOwMLh8Oi117S4QGoqe8xKtEFeHyf5yCfqzz5NTR
         ZV0DTNvMLyB2zACQJTpvae/A+S+uq93sJZk0DKFDz+rlj85ISI7ktyOr6rTuR+jbZzFq
         pBbM5LLMm4rtKh0zkCM6ajIjIHyJONzGW+x1oZSMpP8hP2fUIuk2O/P9r79YYFrtGhX3
         9AjFRGAUwn2d3amVvmqCEGmNgmB7j2YaLgcWUjDnhnfwR2Xvum+/0wNEwNV11/Iboo+H
         6iTJh7eo3UsWJsEBx91mXmOyOZTZT+Jvy5fG8kG4SXG2SJ6fMkUD/8PsAG3SdCotj7Ow
         y9Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611232; x=1797216032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=Q2tAS0bv8aR3P2ccAOXRyBPiXz2zvTAJ+rfhlVvpssb3JHY217VrJ3WN9ueyS6CCip
         MA2nGcUVaFhODLLvAug9BuyAyuLLeQII/u6XxcLOzavjz5PT9B33SBVqGVi3qwgy+7TP
         ZHfXX92CCu/y/kV8f4uZt0BXAGp4k3wFXv5hvUB7eSI8jWSlx5/NIyB3ivFgxjdfK9BP
         ZycVFjtA4FNq0ewU8aZXgvxx97Om6wND7lTlMSnSDMWIVXFtK70oXL9hpcGDLzbrUYi/
         gyjpku3cmA+nvrE9xz8ljyY0m6PyK4PRotUfhuAMLd3EGhuhbZKvJIv6Y7elKEMrbjx1
         WW3w==
X-Gm-Message-State: AB4q+uHpIfX7zlDLRzvtLi4x2lPlANmq4F4oFfckhSDfTYk3B2wxkrBI
	ForRrT/MCBQvH1XZ9TkOwAgP1WQO9H3jvBWZaHg+qWZPJBCGPD+K338mTCP2Mse3IaiM/wIFOAK
	3BILqq9Hea5+as6HFs0l50TB1bz1v8GTSHJG1exyiHg==
X-Gm-Gg: AZFdTZc7pHkikb2FHhFouOG+EFQXnY533mbbdkzaYzO5I6/mE1MpN9k98Mz8nF/1jy3
	kexYzXRBK9DTUY63CJgyDm/okaBxuVJFGLNfpc/QdoCbJbymPKJ4jHDij++ZiBOHz8yrclkAMK1
	Nid93VbLYyN6YW6e+wmb9NoaKutacYdm7zF+nSyEnoVO3nlb3GRkYTzzSRmHSldHXmHe4fs7pZJ
	KDceWFp3H96R8cFNd0Q+ZzVyH/WmdCJSAzCP49KfHg7V6ZBSLCVlT697h5F0B4uhkSJlp65a+De
	/1MknUpz3rtMuW3xRjpGGQkhGcasGpyeWuQYZ/zPqr0MQoA/inx90AW8/MlauoIxlY9N9/dgN5r
	uREMeQFUR9AmVnfSrwWzfkD1ZZG/dXvXl7X3IMQ==
X-Received: by 2002:a2e:9245:0:b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b019ed32a5mr8757821fa.1.1796611231823; Sun, 06 Dec 2026
 18:40:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com> <sashiko-outbox-251025@kernel.org>
In-Reply-To: <sashiko-outbox-251025@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:40:19 +0800
X-Gm-Features: Aa3M54oiEhkW6bC-XrXn8NvfkrNR265p40r6F1bZMTcY4odsmUb5_PVQDBugzVM
Message-ID: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can vma_start_read() still run synchronous mmdrop() while the caller's
> RCU read lock is held?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

--=20
Thanks,
Chuanhua
