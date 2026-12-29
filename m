Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545260;
	b=XEoXP5teehk3OSnpXh+O14fLSnjtOkOV19JqfFfDOSSCzzJslFS1lpYKzJ3wVI2CaJ+B
	 +xBIBmffJrI1YOg4I5pPOhsPQO1ZFmbLB3W4uXmYTSEJXJk66qD07PHJaAS8NuPZpolYP
	 fByY+F3egbTy7WqDNFCnX7ZegRzC9HT8niuA/gHfJqlKetILLcy/zSp9Lb3A/vLLng/i+
	 NIt877iMXxIRpS0VbfoHq0CgixHJcI04EvMWgwNc4jkrriu5KbIkjwNdTGlOW0EOzRBMe
	 RnMdeAUVHFhhVsS+ZzhR7Hp8a9LnbiZWjftkGW3uGorpuzdHSztofi7/rh54chobUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
	b=40Ee2zJ/zugSEkHy7hXVEA8hAnThQk7sZkiPSi7GGdSwBiChvHEPFf9k0DdBkhcnZ5zm
	 kTIe9vc5diPXpbWca4jLnrSwX5TqJQhmJQz6bj0rIX8NrjDXUnN2EmclmGQn2EgVl3AKA
	 Q/4epV/ByffcdffqrKYTG09ACUTBHF3tJoF5d53Or4Co5R3gY0XD9kpKleRKcY9I4LBHp
	 kwRlijrW8nIK8PbZ2BeWczt3c5hZ4DwpmwOxmSESC5fbXHlNa2nl/WzbPUUus2VyFmhAu
	 XYUEiqTjCgvPaUoWwAyxFgi3gXjaF7l0rU97/22Z9Pmt/XtP7YJCqhPQBwqCuDwTL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z5W5sniM;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752A6606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z5W5sniM
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2042043f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 03:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798545259; x=1799150059; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=Z5W5sniMYXyN2prU6FpeuMqHhhFJiJQr1JbX2lIWDX5+ZIeUYK/ZFtsWVP9EzEWTu3
         3gclVsM9PBFO+t0L9v1ijD7A4nHyQfxaNB+QouH/JMJ/czU2gUYBKAvzLb1kTt/QwzS2
         2X6uTHv7ZHxp73ct+m+2Gl70XPN/lxHVx03+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545259; x=1799150059;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=aq5KR+GjSBfDbYRo5UEsue7e9WhbLsL6HMLLGn4mikLNNeE16T5NGUba4t2Z6laaYB
         b+sw0ohG201ws1elXAkGzn/7usZTBj9HSGLRPPwozhd7dnsG001TyG1PCXe54nURXd18
         HGsQs+LsM7DvaudxvDTeLUByY0JgQgXzvaCxzJ6YtbXqaq2hS+HuN35rDDkhbz3wdclS
         dUUivewd/tzNXO+l7JF5DSllyAHjWPvRLnohpmU8KwrJsrHRBeZzXap2LZX7CyM25EN+
         9Z82OAK6yt+T1PgW7gBOy6TEa8UUAb0nBuw8TfHbDruA/KZuO4tL5wBnI9Rku/b0+gf5
         v21A==
X-Gm-Message-State: AB4q+uHpTwQvkEoIXUCe4zgh3Kzu6vYB15FkXAWtMuWIpYCT1ve6whLb
	ghr8VqsXXF/N+xhJurdlneAc6rr+cAw3JSUNechxYDqrn3/R9hPEpVdl1S2WDQ/F3UBKub6zwpA
	j14390zc=
X-Gm-Gg: AZFdTZeaoLPrKTu/IDxVoJVk17E8/8jv9OMQnv1Lfs0VmRsS2zZ+DYswNzQ22sUzEGN
	pr9Ik3UQd6YuX+rkTLAJcSzna7x1rXnsDhCQ1uyO9mTjzzjuEjTFKta4ONbzAMtg422hFvUfdWc
	2JVWr33wQJPnvStGOBVf/5y1jmrGRyoKZqzD5MoIdLhsHHocZTCMgYg5TeoKUGQ6Cowl4TqtcFK
	p4Q0I38/+mrQIX5LXQ8AOcsMdQ2g5GAiCbBsrADXd8QLshJSUwXanyDiI04uEbVyoY/hLrAe5Is
	rZAFc1Lf9AtGOUnrH0piGBerd5QOGbCmJy7vPCEPxfggSyVP5jaBE71Y63CWsd0OSTScdSSjpjh
	xonImSKyISUx6CBKgDAzeBS7/GXqtz9DnPFbjyMMFba+82uXna4hqG+PejbJhSTd6zm6xY702ra
	KxFSKBdREDruOE5Er3YcnxJF6r6Js2ZnUbXNDHrmC1kyjJGJXo51HQXwdqZC+tcUA+xOsTrI5c0
	5Nrk8/oqySEoNyp2g+qNjlyycc3OyBs9XQQLK/w3jkFrWZR/Kdy1H37ddCW7BuZ5R04cJ/s6VhY
	c3JdWRAJKhB48ro3S0n/F1KtoN1kgWUV2P+5WJzQZJFRk1WFkKp8FCxiEQUr8MchvAFvAk/wga2
	rSbQk2e9M97KlwiT7UcdducvpmwwhL/VETEKzgoH3PQlLEMKvDtI4SCbNVIyEgHMwbgI+nn0iZ9
	L4AXvYUvr7U8ClVaLCZWKKnTm5IXxGc1bx1wZe9fVd/vCEG47kW8qIXHVK7hjqzTWeoVP9Smwj1
	tSCBLqA5g==
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr369817655e9.26.1798545258386;
        Tue, 29 Dec 2026 03:54:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm778391155e9.5.2026.12.29.03.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:54:17 -0800 (PST)
Date: Tue, 29 Dec 2026 11:54:10 +0000
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: sashiko-reviews@lists.linux.dev,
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
Message-ID: <azOfYkHCSYYqv553@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
 <aymEXRYTH6ON-ZuA@chrisdown.name>
 <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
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
In-Reply-To: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrew,

Andrew Morton writes:
>Minor, but easily avoidable?

Oh yes, I missed that part of the Sashiko report. Would you mind folding
that in?

Thanks!

Chris
