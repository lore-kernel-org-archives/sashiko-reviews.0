Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699880;
	b=JlbBiMcBMGpwy9Aq1TUR+Cg73UjHX4NMtQD21n327/XPizm+IZV/DtyArP/8v9PZw/GN
	 5XQLsvWMVHMMC4u1Yd8PK1ORLyh1T8uvLFPysPRNs2MpcuC3+GNK/AVlSfcQu3pXDKrjz
	 V+DNePHZAL7mup0IHq6/dN3rOysfWj3Qu/e3rFp/udAGesqC1EgY2fu9WThzjPPdEPcXz
	 M9ie1IwiLmuRhH++3jPQKP/xHHtwLj0GeeEILg2coBy0y36DqPHILQL7/Vinr2LRkIHOl
	 wk1G2UjHY/ohwjF97dVihJJfBE8ySCeJ/cIgqKwvzLqra9S9EpnG6Js0QXv2nYvGhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
	b=2p6dGC0iqlzg+e6Q+CLs2Yv1ZxlV+BvAGhriuZwKzlXciAchMoRgznp+MeLOdAVxftBm
	 kSxtieqjqMErKnlMvdZdlW+gOOuxExoivuzmsKWm2qJKkIwBHTjD5beDRIDVdh9gUIXDi
	 PMZ0W/OUPKrG0yb3EMduoLB36VMFzC/lPu4Fs38n3hiD9Y2QJbSvkTn8G2aljmH6YMqmK
	 2Na2Z1WyYqYxhaM6WdVxSht5osnru62Hi4zg2ZCg9lcXvPNpOmr/U3Cav0mMJ9Rkqwm1O
	 qdKk0VQEfSpD3pGqsF4ZViCtdMmr8NkVmIVQrUFfkHMxwgrJVTldzaGLrNnT0exxdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sh5V5rr8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EFA606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sh5V5rr8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so2924439f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699879; x=1797304679; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
        b=Sh5V5rr8jXve3ywSNia5dM+a9Xc9MSUkQCE2bQQgm6ThrcGQzoWC1AL2RodHXQ/MSg
         BBymd9rKH7S47naOoqVu/aCcZ7NnTa0Cnrr+4emHM8KBClZnwAmOb50+AImTC1WNKC0I
         PV4X4j8FOlu14U0kYZXrIOwCPoBM7vvNQVG6c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699879; x=1797304679;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
        b=lg0Sugz9FzfTjD0yV9jZ0z8sqSJnSODEUQkjzpE0aBc5r9OfNrteXEy64lqEW9O60/
         TkVtujIT95L2c/hfXqhUwWis2+OZ9ab6zF3dfNesetc/LOaR1R4LcW0i27fLas0wlIfK
         t/3nQZIyfT2F19PMr/LiVdtLXWdm0W8UCSxM2UlBf6gZGbPjtLaT1TrrOunyj64Cdl38
         O74rpxPtM2NAFkooDDDigceL5Tl/0HqP1okeE6HHLvAqFS1vmmgMddzYALdGuUVjV5Zr
         XzEP/Mhalhn+ACjUsZmDWJw6/VZs5KVMLNKZUq98V4SXcT9xaMLOrsuVmpO1Id8U6Mg1
         wqGg==
X-Gm-Message-State: AB4q+uE5PRMA2oDjCLWp+tRrWbYAWHldfp5qOqYcNFpT367V7RyYiOfv
	/fU/kvpp7wswARRBgErhoVAvE4FfJSeWscilotzGc5xF2ziPqsEixJ3DAYsKkasJNXtuTZrawp0
	Z067zQFnVG5NKf8U=
X-Gm-Gg: AZFdTZdfUC/zVzpdEOkPAucgk577cxY3DfvjaLBNl5wQ4zSDOOJwiBxJd/7IRE51PrN
	K/VUXHQBaTOHOC9lRIvUoPbUC60mhAlpRN9vXTspn3kL/dVhajT0cFIco8pfzxkxCx+ffpQyYjM
	p3x4aGXEmT2reiIV4QHB1ktmDl8Uk53d9BGVLxUnwN0YsvGY8PMXNgJbeqsj+jkfmzdbpZ+ew0d
	F+SVxPx4cAyBXtp0ElRNiE6rGaPn6MHbVMGM3c2MZR4NnLEcS/30AvLoYqlZRMQqRtZFvzOc/Hw
	hxjyaSkCfIQRsSRBuQYVQvSANhehb2eKhZrWx6ofOs11eb7vHUHy+Gl3E3CETePt+A2neuR3Onc
	eTDzWsxPEl16kJFYRSG3a/bkECacTAHlodXnIMKRaIFG2IJ90QdOZmdPfU1fsMn3JgS3Hwj4XLu
	nMYqE+fsw9CxW9A0LC2NuPy3WzvLpXjn588A5XcN5smDeIGWilp00jQRlynFNjzEhE6qWEHblZ2
	IPB9NuFtoc4ot9RVs1WP2oNxpr4Me4aPFHVYY4vFg+bDVsyCaHQnh1zPmA074rBgEBPIM4Fm8WN
	AL9b50GLSuzdut0qPO3rBiqOUMHQhgD93v59wT9Ju4ZiPIZcQ+eC3sqTyLiTDNRJIZebUOrPdOR
	HXX6nGewJJWkLbTiyNpDPuH1AtrkK2wvb3Q+qUSWmhj2recs1x0ThiyEzBU/9OCkEzPQ7X4GOGv
	QJb/xIzeprB5hKdI8wJo2za7SI6Swn3lf7KdRMTjw874jC/Ka5Y5TxXmAliLQJ
X-Received: by 2002:a5d:42c8:0:b0:4b3:e605:1654 with SMTP id ffacd0b85a97d-4d1ead4fa73mr19982511f8f.52.1796699878616;
        Mon, 07 Dec 2026 19:17:58 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm28712510f8f.18.2026.12.07.19.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:17:58 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:55 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 2/4] scsi: sd: Don't use WRITE SAME(10) on devices
	requiring 64-bit addressing
In-Reply-To: <sashiko-outbox-253136@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<f682ea7c8e3da2665b4d2e8d84d43fe6e05fa136.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253136@kernel.org>
Message-ID: <axd247vcTs3qk6rl@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Can logical_to_sectors() perform an undefined negative shift here when
>sdp->sector_size is still 0?

It can, but only because sd_probe() adds the scsi_disk device before it has
set up what the attributes use, and that isn't anything specific to this
series. So if that needs fixing, it shouldn't be in this series.

>Could a concurrent sd_disable_write_same() bypass the max_ws_blocks check
>and leave stale write-zeroes limits committed?

This is the race from the report on patch 1, which I've answered there.
For the check to be bypassed, sd_disable_write_same() has to run between
queue_limits_start_update() and the check, and the requests that don't
fit are then failed by patch 4.
