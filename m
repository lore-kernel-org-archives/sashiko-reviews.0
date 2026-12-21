Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882978;
	b=PMu4N8AcOjK1UX/ikRdc/Xq1PUUIE9HKgTsNc9l0G5UJKXDdKdssUSXppkz9AWHiqWpm
	 lxXZ8qFQdtMHAqQpbNgPD88o/1u7VB/6CVabI8yvcpBzD613W8oXym3yG8DfgfIgrpTCy
	 1HE1eGqkxx1CpX2LpwewTG7w9bbQfDcO+QUa8OVtqDkcuMHB9/XMUrKKcLdDpMc6Bw6sW
	 vgHcpSf8iLAZc/5YCHu3XRv2Dm8N9G8CYdsWNqkNLjfaNLC2dDvaKFXyhZYKTSHHaFqBh
	 cB0b2kXu8WAlH2Ezr9N4wxhzyM2QmdOqKBtq1brdU4t+Dn1Uw/ipkhEmJRUSwHtwCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
	b=fJENBbyQ4zcTxqdpG1ORsu19lZWyTOnz9AY+skMvgHwohDejBZd+hRTyULBtwwdjiKhB
	 UNLM7mAaE6wy6SX3VwneSK1O0Vn2YBqlbRP8pEiUZ6AXT0Vn+HnMXN2oK77QJAK2vLOYD
	 z5a1MQd0HrLi0K1NvXpRsuOV5Z+VF1bHJNos0E84DSiM0PA52YjJ7+RQhTmfaopVQf6zV
	 qsWz/CsLExSowOEuHNq17AuwEdDa2ZnflQfiAhmZkBTirnNacpbn9M6BRFE47BOkWygMW
	 JRflGL36GsDf59Ehn+8cI2xWiCBrymvEmj6Ehage6TWANJ1tGJAvG6jRThXBHYNTH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EhTsQPtX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE7606A334
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 19:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFE7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EhTsQPtX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1164385e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 11:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882976; x=1798487776; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=EhTsQPtXe9+ukL5hdOufM3eD53xtpc72NYAFJv1jOwklgcwHSwR3KkFIKI/IrdPntR
         T4UvhmvUwLMU2U3dIMIoVwyfnP0Qd8vcwHHLBctzyL7LDFOhad+5VjEXNS8BGvEJlsIi
         ocMqAp62EPm56nFm70SNipPJpw9ZWD7caVAcg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882976; x=1798487776;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=UK2vcTz+IxWr2+nPtuVLBQ0hzDZQ6GioDa83qxZE6rwW4JXGqKCnwLbgGcqbC/62Og
         2IOjvAlkQZXaFyVizS0X3ywYy44+pEfHn5K9/fk788SFQmE/mbPI1EDxmNfoldjiOnj1
         hS0DUW6XVtRr4jaEm33OFajAL4vAI7hyWi+/+ikL0Y6UgGuuS0h5muXgZN7s48OZcHDT
         nJnUKAx4Ldds4XhROpLdCvEsA6igt9kdtbIv4mUHeMBUSbBf/MJLLQz1Um8f+QgkwG76
         FHbpHmlgtCerVlSUZhNa2gCLPW01nPt49hXh83XIADeVbNdtwhoUlNmTen17f4OMnVqe
         ZQsw==
X-Gm-Message-State: AB4q+uFW0FTrOwZJ8Gsgd8YsKZHMkh8roVk9W/YTRRNEW8Iw49MxEn0G
	Q5dwY7bbJpFrv62FKMq2zltQ9bQhrBItdQyKK/rf2SIuDTKIIqOOsT/6DDLNo1Dlj1vwgyP9d0u
	lUStug54=
X-Gm-Gg: AZFdTZeZzc7JVwhw2qTZNL/dBt9nRrOJ167r/QAfDXBohYHQ25FNM65VaFp1oVKPb9L
	2fEJWSQIyxZqCzzBJxDkzbrph7ArXI6urG1XJdP8AeJ3QZMn8lgSZbHPqupsD/wPaBzo3mLg7mg
	dh1gfr3Jo+cJpunlmlc+XMJ9d5/fT4SkQ/MLi7wMRjZi5ggqctnym32ufaHzZkNXbeBMVNGgJaF
	yGND/17siXQIUduIknMAyZQMKFu1lzZXUbUqE6bFt0VXEpxkwMoTChxGaVkSiBOEv6BsKUTLcrr
	erd27H0hRjxKKedYcnI+uBVfrJ/TNNwY/wKFYpl5XPnznfkkzJwAVrcSW3yumT8Zt0lt1RNPlcy
	FRWxbxWXITjyetgASESfvuqPhtrnHi5Pj/3pgGOd8WdRMj40OtkwbuX8rEEkdlFLcmBLbT9p05U
	w++K2AURjSnTwQ1ZzYtRaoqEkiwj9fjsGv0zc88KrkCSnuj9cfaPYu7esuHE94qeAeclv6fdT4S
	WiZSroQdNcWhAOsea/0SA1rXwcufEFOz2s45vx/mipVhd+A/vIvMm49uWJuAJx9FFKlbIiMZTLw
	Kwb3etf4GHqFnxuzCjBEVWayUdez/GUjOKi8OhxcmkYkFCZ9V8uPvxyuDXRLJ9yQ/aS3Fi/Blbp
	UkYNFW7rynkAPlgXDwDqwUtUUH/xSKcKyP6i2I/H95Kblq/yzNYz4LY0qKUnX014WRzQ1KrjgdA
	7E+8a8SiL5wNbBcaB+wh1xKp6i6Hjm+79hfrIie8/+HJ5H/oYNFZnrQxjK3UfjQLb9GrDfJ/F6Z
	mcPwpNa
X-Received: by 2002:a05:600c:a317:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdb73084e5mr91580525e9.5.1797882976253;
        Mon, 21 Dec 2026 11:56:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm177352625e9.7.2026.12.21.11.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:56:15 -0800 (PST)
Date: Mon, 21 Dec 2026 19:56:13 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <aymEXRYTH6ON-ZuA@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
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
In-Reply-To: <sashiko-outbox-282070@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
>for kernel-buffer callers?

It does add a one byte read and a page allocation per call, but I don't
think it's worth a separate path for.

audit_log_proctitle() caches the title in the audit context until the
next exec, and kstrdup_quotable_cmdline() is only used for Yama and
LoadPin's log messages and GPU hang reports. Neither is a path where an
extra small read and allocation would show up.

The read at arg_end - 1 is also how /proc decides whether the task has set
a title, which is the behaviour get_cmdline() is meant to pick up here.
Copying straight into kvec destinations would bring back a second copy loop
to keep in sync with /proc, which kind of defeats the point of this entire
patchset ;-)
