Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865263;
	b=tuCyUog2NTPUoNu4vXOAz9MExya/vQ5c2nVgWd3L4IaywJRw/htWzBKwDlqnlQh+YJpZ
	 OotFAtElPEysqzU7Cy/4FKvXAKfT1tjGGamcUQQW9fYcS48/vEoy9XH19dGcTfLseusPS
	 qw7bZ1+mE4M+oLlPd7afP6yrhF7zsNk5TQEajC3G36L+/z8IFbNjMls1yLgoVR0H0Sfh8
	 HUyAS+RDgVCkibIEAZ96lACrjHE0bZ9nA+n92+HxXmG8Q3ZZjOcW5ptZNwW4vVdPwauSY
	 0TjkULtQiHdkONbhtc5hEZTAqIhjCLdgiv2Hlwq4/tD4BcvIGvJKAulk0p4EqxGQYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
	b=o2vV4wt1fcT8JzZB8mqVWQgHzgAprQd0U3BLZWMyH/8tiFw2pHiNX9lWBP4G15ERaFC6
	 PdPLPioVsPC19A/Jf7qcXqhzJXfzx9CFeE0Mk4s/ohugA29qIcQoiZALfUBUqcO7a6Gzq
	 GN3PCngkGnr1kuuP15VGaIp4ZR9ME1k2LAMOfGcwd/75IPXgvd0WhRRn0u6aS7ahNLnNH
	 Fnaa8z2uFc3DT/bGwO2Mxs2BNsHq4PG+6LJL72WgCEMBEAkOStOj6f2Dy43/8QeG2xoW7
	 00gDRcGILRtDhDrLl7AzoIv8CewfJH29m91OGW72NgDdO6iNt9Q3fpiMRi/e23h5SDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aLfEu15M;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42245606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aLfEu15M
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce28383aso791544f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865262; x=1798470062; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
        b=aLfEu15MwaHW2d5jVR9z4bJbBctk+k311peCIHDlXlvwQNpw91S/JW7wUbg+cbJldb
         GbYjSyL92Jv2Mce981Sp+H3a0LIZgV1Omdp8RT9Q+jIBk9akQGlIouHvSJ2dGDFG8Frj
         vq/4YN9/xhd5+o2GxfcyR/2BJjfzpEsdhgQZc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865262; x=1798470062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
        b=RkTsu7qEPCv536g7tiU9dMzNewv3kumenNWBgyMW99FUixEjs1+AqdESJsIkOb01fu
         ZI8cQ+Kez6vmGUBQLz7cz5Jb/E+qr62j79fPLwhV9an3Q5OaoCD4QqoLPR19CkWDYQrE
         apYREWQ4WGSPqeuu+XGw4sf2D4+xzcDhTY5IjeM5ZDXopZzqTjDfsdFEmfIpGNXrpaZW
         MOvzfu1FmCiQBmpeGzCCNCkZMyrNEqGk58inZQJLTw9iJp6oGCL5wJEyOoeWpF2f9w6f
         gHB3ayio8qSnnrn0jI55k/emAAUX6i3OxsxB1+f/AE2nuyH9oG/yJ3FNI99x/bEArdIm
         HPvg==
X-Gm-Message-State: AB4q+uF58CF9pl8cHSdefhlnztuWujoykl8UU0k7D8Fa0vTOVoJ11lF4
	HujQovrfqNlA1H3K+u1n1RSjviY+GRlfQDfnFZ+fk+WrQvAffw7xYxPkdds2tuQlG2bBzWW8mna
	9FoeL+jk=
X-Gm-Gg: AZFdTZdt5j1chMMUV6wvawagDNa7a6YzKa+Ng0hVpE3NfEUXxi4fCTKQgV2UO6uUuQT
	vtGCxPOPtsnd+lxwic5Zg79GFtbJIqDj9lUPomDWGEvYcyBDUsf7bOVkp6fMPO3ySWPMYZN4DI2
	IpdEZtgmBlvpOjQAA01xVC2WzzaCwwKclMFagsgQGz4OIqSARdV7CaLhtDVfe/KeidGYvgbHnDS
	vW/tGPBkxuD2AII2flhjB2KaD1oxFQQbPpTpwduxtl0sxSeswmzQRdfQ7S71IwdpZVt3Ch/Aual
	828fjRsqkrhptXAamDkh2YSmSADO1/MGEf/N/XQ0dU998U67ZYiNOQYSszm2uEUQa65yadQ9b4N
	42ZZvhYzwiVyJghUVJ5TkcknLSEl5/K41RtXhl+RdFDDGQD7Tq/15aWRqfWZqgAKtfGrLMQBloQ
	McPchkCiX6EylflFM8XgFoofzhhjuiQsOk5fm176QP2Iwj0JC03cgjGOiEzM1Uk5bRjawue81DI
	Y+mOuCBNn0s9BsMz3IyW8kMa5gzxGNU3r2hyM40hgS2cnU0q9Q+2gBEEPFFRMKX+YfB0U4wwVKI
	2NYyz4R+GEgW4akLWCOkDPpxHdkF081vP1jA1axQLEPfYZBlOJJfTyd2HWe/LHnFMx7E79aCBnn
	GhNcQ5IZNr8fuC83Tv/qckJ/fOgjFuFsBPUw0uYD4I9tgUm3AZbwmEckWoMjXRw6mijkQUg5mn9
	30rZmHWRPCdtgDU76r3CGB/3pJXqnfqvHuvar3NARHJjPVVv7mgF2y+jkO3jYOUWl24U21KQJvq
	49iZK9y9A==
X-Received: by 2002:a05:6000:460f:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4eff30f31acmr2768737f8f.26.1797865261597;
        Mon, 21 Dec 2026 07:01:01 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm17790393f8f.16.2026.12.21.07.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:59 -0800 (PST)
Date: Mon, 21 Dec 2026 15:00:56 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
Message-ID: <ayk_KB8stwHjFyfg@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257841@kernel.org>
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
In-Reply-To: <sashiko-outbox-257841@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can this deadlock in NMI context when called from free_pages_nolock()?

This and others are the same reports as on v1, and it still isn't new with
this series, see [0].

Perhaps I will indeed start preempting Sashiko in commit messages as
Shakeel suggested...

>Should __memcg_kmem_uncharge_page() bypass obj_cgroup_uncharge() when
>percpu_ref_is_dying(&objcg->refcnt) is true?

kfree() already puts the objcg of an offline cgroup into a slot, so this
isn't new. obj_stock_flush_required() doesn't skip such a slot either,
since with no pages in it the scan goes on to the memcg check as before. I
don't think that's worth a branch in the uncharge path tbh.

[0]: https://lore.kernel.org/r/axiqdCa5_GN-jlMz@chrisdown.name
