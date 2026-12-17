Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542216;
	b=b0t/JAhKroPJFHSpwr/+dNNdodkMfleHWHJN9x0yOyYpUy0NKeevwOgcvxzvi12uiia1
	 IUat1XQmumnztA9vMFuzNvYOaiGb07CPmIovToZGhxriOeYMFww3hWJo/QUYNDPaNjWmq
	 x9NP13mq7uIEXoVLZRhGQ/nYTAAde33PbktG5eqPECdRg+El/tcbGVcwPCetoRcgwqBfh
	 au+8SxZeoUfs5D7RvTP8jTT4n8PLQ7COjtl0wbReumFay8YDoFfE01DQVwn5cTxJdqxmo
	 AVBABpFLiOjvNRE8Rm3Os7T5abuJjeYlM7n+7diUA5Z6NR9jXSup0pN82HjzDZ/hHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
	b=DzbA3Oo3wtZW5ROQLRcCo2HVDFMjsNLcx637Tuu2bcGLKa0mMbHC7u60wvCJHwusZSxv
	 LnQq9+tvKI4hbQaeU07Ytkj6BiCBRNpqcI3r8sUDZHBDQfhno711xjhewArerpCR8OT0v
	 1h650MWCo4tRP1MpM0fZ4WOfZmg8tVg1z9hFPT/R67wskFXoa2iQY1k9RAwwshJ+HzTOE
	 ZopEs1+5vbmxFOdXtdsB77eJqz6x+9jpUuv2E8Cfav2pyqG5qSvuiVDhGl7eTLPBMYbOZ
	 jZ9R0u2+jKPRd4mg1kj3lzMIxRXf+BA0Soupx19bUTgIbKJjLz/+Pbw1aTqm0OFG7nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqpQ5+Is;
	arc=none smtp.remote-ip=74.125.230.199
Received: from mail-qk2-f7.google.com (mail-qk2-f7.google.com [74.125.230.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC73606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC73606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqpQ5+Is
Received: by mail-qk2-f7.google.com with SMTP id af79cd13be357-945f95a738bso69641585a.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542215; x=1798147015; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
        b=NqpQ5+IskW0R1QQu9jw4DsjMcWtKdiJJy4ao8QPdUufxwKX2/J35cIYwSl3HnVLegh
         hXQW332/jwYBfwaowZg9EiBomqZkI4AmDjMR53gVj0zhc1t1vEAI/Z7w2RGxmV0bEshN
         Qo+tYGVfAhdweNtknvUjyYTW/L13wjuVzu/BjzUdFOqaNYJ9kD390fk3QuSDlPVZwZ/w
         t4X6FvnMjv56v/vpP/5JXaxH/BaBWVwZ99YxLWSZCTQ3vHuqn4uwG1Ghpjc5rEOnYqmJ
         rBQX1Y+M2E7meC8RgQmU5bVuDFmtswSWNwDrEvz7bCxuqiKnzm+wF0+C1IUiLzYgA2Kd
         5vTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542215; x=1798147015;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
        b=ccwPr5QzjVHOoIsl3KEmEtrX4HMwo0+E/ZEFMqf9DKG/82Llw32BwKFgITgNthTCO0
         e5pkf+Zb+GPDxXkKK3QH7SLktm6Dat+GP4fWB1dBNeOXNKCvG2sznTjsxVPXyvktXEbF
         4JGLXJWIwWlExotU6HHuAAvu7GImrKm4Q49y95p47G/vQkWNIm4k/s1btFUURhn2ma0i
         s1xj/F2dV/oIIPlrsPmD4Dn9qcXfO5W6HoY1XTH96aGTpX3BDzeh7sVzt8fKVZKCpjx3
         7KOff1EbonGXeNUP7H3wkTTCAQSqST7xSfc1dNUv29dbjDQD7OFOpqs/uqVNQfgXcFsZ
         AFVg==
X-Gm-Message-State: AB4q+uHR/CaqCFkTsK40+dI68L1TuKIY7n9uIZF/Db8Y4O4KlhLi07x9
	hJmi+hX3K4DbkL5ccF+OI8gwtdLVq9F8tJh1nYIgjAau1u0ywcVEgU06lAYHdM9pNjc=
X-Gm-Gg: AZFdTZeyVOJdj/clCAGPPQ7EkjiClfJgmX25plBIly0TYRh3EaThH2GrLWyNkQk5HNk
	V5ikaAx/QEd3hNq16RYRKaDtRUw1w/mTvYi+WWLWmBapPXYPvp0NMk1BOztVp53pcLXhAQR6fHy
	75bbBV4hvAQEyGXpNaBxrNSC1jNmt+vP8HNBmCcxKoOwjRhx3O746WT001bnGgqhwaz+HVzuMDl
	stKfyeOBwGMEO5pxe3EBedCepIq54yRmhW476MDVOVPNVAfPvjQgAX6zhoOLyHiY3iSI0T6+Q2y
	59f40xeC9wxd8lLWNNVMUXDuQdcJ2kXYxvBYCA9/JGHffsxcyksfDkqzo1a520uvrf9IrV7Wk7L
	6bU8kLeuEaM/zgtraPLQm8cJauhCAuSnQa9boWu/MpJlJajDmZ34QZktFybEmYBNhZXXj8t3V0g
	k4OkqxCZR7EtzO6ZMuU3Oj+d8DN52tOxezuNLrbQM/W5+yMMjHRj1YDdBSyGP6mEFJ93k/Vk3jt
	javXZ2MBDf0MOYqW+YZD6Zp6rZMJqgBw5+48tiERgZX0w1IIgt8/9ZCLBo4mdA9A9c/Tp4zL0/e
	jCqH1qmSdRuLM3f78cI2u0Zd98I2W+K80moRQ+xeqZTFeihKR49w4D/P9UJ4Zqn1v7MYQSjtIMB
	teOTVlApJTN1m7pa2d+FrRbA56cpjXdoySq2qOIvlsltFkDN22qKZKzsOeGM=
X-Received: by 2002:a05:620a:bd4:b0:949:9cf0:badd with SMTP id af79cd13be357-9504ec57144mr21741585a.73.1797542214922;
        Thu, 17 Dec 2026 13:16:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm453898285a.39.2026.12.17.13.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:54 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 33/36] bpf: Allow timers, workqueues and task work in typed arena objects
Date: Thu, 17 Dec 2026 22:16:53 +0100
Message-ID: <20261217211653.3274108-10-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275815@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <b3254f187e16f836c2b3840a8f299b3a48f7d292.1797527076.git.memxor@gmail.com> <sashiko-outbox-275815@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:47 PM CET, sashiko-bot wrote:
> [...]
> Should arena_release_uref() hold arena->lock across the entire chunk scan
> and cond_resched()?

This is a cost, not a bug: the walk runs when the last user reference
to the map goes away, and only over the chunks that are allocated. I
will leave it for now.

> [...]
> Can an already-armed timer, workqueue, or task work callback still fire
> after synchronize_rcu_mult() and run against an unmapped or reallocated
> chunk?

It can fire, but it does not reach freed memory. The callback gets the
address of the object in the typed arena, like a program that kept a
pointer to it. After the free that address is either unmapped, and an
access by the callback cancels it, or it holds a new object of the same
struct, since the layout at an address never changes. That is the stale
pointer that typed arenas allow by design, and the same as a callback
that runs while its hash map element is reused.

The pages are freed only after the unmap and the TLB flush, so nothing
reaches them through the old mapping, and the async state itself is a
separate allocation that is freed after a grace period.

A helper that the callback calls on the unmapped slot gets scratch
memory. A chunk with scratch memory is not allocated again until the
region is destroyed; the log of the page kfunc patch describes this.

> [...]
