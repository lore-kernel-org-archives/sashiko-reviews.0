Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326436;
	b=CTNc7RqXOOqEK493wQMMJMgjqyGBoearaJNrPURwH/qidtZcrIRxbqc2a4rioMozntBw
	 Hjbe2sSBvXzHYq/pWhdSFcQoq35CzgWVbgpUfBqgQBPBVl/E1yrr76bqda/5+cK9mx0Y4
	 oMSblQlU+HOqm1/DoxQgP06IXCJgedOQi2cwGaP/gxM3AkvZy0VAjADCXbwbLhnZXJ41K
	 IA08/RrhPC5W7KJV2p/QnhxpQZdch7Bkp1MzXPQ07/RtV40A1Yj1WitzJnedYIxUSNG90
	 XXDY/ASWkWGPxLntuvbnPgZcDwk4MemBA/QtjzcbP8P0XoPlLzU96FSLrJCauQcWTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
	b=R7iLjhCPQBIcZXUwmI+Be8Q6qehk0ym5ZhYr7Efik9/ybF1GT2fRP35LF2U5Nk/Grkav
	 yBuzNlZcRC66QZ8t04xK/Qh613AZTwgPOayNzeF+ATohx44K0gYaq3N9RluN4aXFZ7CXf
	 a/DYko5TwcEt4tEgyKToT2uD3qAAjGew/s4qnnsgB8/32sC+WFB6LuDs8auPFVjGXLNUp
	 KZWsySJk0u3900sS4ULPl7bSkBidd6H0IcEVR7QesiUF2Xz2MPtXXoUVVEPmSKmRlGMMe
	 p0Y2zlXP16Ccb0x0zl+f70cIV6AzkIs7REwuqp9YCuUKnzCgcdsecTo7+KgPCe3c61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=C7WPUByg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59253606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59253606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=C7WPUByg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso39760125e9.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326435; x=1798931235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
        b=C7WPUBygGAsLe5t8+JW6BLGzkFBTx8FTpr+dCbgdI9bV1Yv7600fyEtsqCMhYC+9i2
         1NYyrNEYdbumFIrkzSogv5K+VTxh7STF9cdWIBxmreqUMrDObg7pF0lNYNNlgVjbCPlI
         l7jPUh6ql8zvB4pDAiwHDy6Bqdal6S9s32lAHhDx9raJkJ7D7f4k9KsuvqdKWu2mLJK2
         wW89d7EqAQmwaSqPUZ6fzm/XicU456ZxdjgQ4DXLVQ+bTi1O/YWv+9Kuw8PkKevappT1
         /gdpitEVWOxZpSRYHy8gtqZeuks+kD6Nx/jR/rM0oIvJW8X4q4VQkNzmGiTe5Jq00lX9
         hN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326435; x=1798931235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YYZK80bTnsCI5O5YaB+W0VO3foABbuEl15YX0vy+Z5g=;
        b=r2GJQAdmoNtXmfhKDn6wY5FQ35/7ZMnREjQOTRTZOkPwaHGc4Gx5+2kqFaNYP0LhuU
         7zenBTnP/hg1Cjls+ovFjMt9TijQtS5oL/GOD5ekU1sGIVpsdjm8jJ3wsvlwJONjzr9J
         ntX3FqBWA4eazb5ZFPBpAddLrTiPEymNAYv1Vt2O2EJ5cozBdX4u7Rfvv2s+UknIxmvk
         SkAKrKtfFruYD9c+u2jEVuA/Dfo/nk2et87G5ptAyTm8FqWxgI063i4lzYewWmFA+0HI
         UmtBqPKVT+2z5jrQ/OW6/Lpw5QzaNaJYJDq2loUMEIjdjVDhZRRAi7omlj4jP3wXE70m
         iFAA==
X-Gm-Message-State: AB4q+uE5A82xiBtOTpjkFbYKAXDX7/bfJl1A4NWWvhV5hgwVW41o/Slu
	tHjo0U4vPK1N84obOO28XqMzipkvKDz0shUtgC5Wc5ngtB8eYO+jdhRl7y5B82tNq6eWGxUZm9L
	/8+5fO35kSj0=
X-Gm-Gg: AZFdTZehhS8rqxe7Xu3Ev5gQsiGgkSM6dnA8TZI/LXuLWQZNA9SuxrPvNk/bOqjyKS9
	ALfUMJ0yqUklHNTPCnDIDO5B6fuDICL5LqOq5ABT+VGwSJ8q4SzxUT0Su3cM5mTBThc4c/mmVL+
	qQf0tpzU3Ta6VjuQYQY8WCXs147hk5byGwUr5buiCr+OCuyzAJELLOxfoPHboGV4wBo/nWs5ivH
	lICLn492SrydZTWrE6FPmXxnceJy3oT9gNUWPIodentIkE+s03+l24ppVEoWtL6WMDJ6xZaPUtN
	+4fsv4VNWIx9MRLwQu+yujpkXr6dYUhfKkt7QNCwVNGFK+qnGRjz7/H4A0n2QcvepavjkBaBGFZ
	6IcdMkZ1zeoxnKEXPTLFhCakj4TbyEkpf1JACYgXPkJ2hcxeG7fbG89i+1d3V3ZKZjXGJCnQZR5
	Y6Ujr2q/fXItrTD/XRCnxu38VlZLmouWvGedKVNaJD2vg1qxJe3h9xBkkriHcFIXw2mUhns1Zqn
	nFf/JJN3ZxqlVzcbu5lqiLii06WxmysUSN3FienTbGeLidmZqdBGpQlmgbbMuK58IiXSNfyEmF4
	DFZCmx2v1ffky7duCia1q6uPTE1nPQbVsyS3iX5wrwetUoR57rIBjyhW55N3Z1Cyi9RU9ggWq1p
	gFvAfvI+toaZm1G7/aty3A7O4CZUFr7I9PO1B8RGIyhW4aEhDXxjbukMpTSxIkqgRDDn/P+Zrdv
	2/UTaVtEZq4zQqLQy9Fh+tJIVpzj+k5Lixhz+PTyIYtCGy4S1xSQMtJ0KOhh3KVYUyNVsEMZcYE
	VlvhK7Z5nw+BjL1ZLqR2NGGBFzEb5nbU/ciZCu2+xxpiDSR
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr241487715e9.32.1798326434322;
        Sat, 26 Dec 2026 15:07:14 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm474431305e9.2.2026.12.26.15.07.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:13 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 08/15] bpf: Keep the difference of two pointers into one object
Date: Sun, 27 Dec 2026 00:07:12 +0100
Message-ID: <20261226230712.41896-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288981@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-9-sebastian@sebastiandrazsky.com> <sashiko-outbox-288981@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Can pkt_bytes_left(src) underflow s64 here when src->range is negative?

Yes. The result is not used then, and the kernel is built with
-fno-strict-overflow, so nothing goes wrong. v3 will subtract after the
check. v2 returns early, as I wrote in my answer to the review of v1, but
only after the subtraction.

> Should old->range < 0 be old->range <= 0 so unchecked packet pointers do
> not count toward top->pkt_falls?

They must not count for the others, that is right. I made a loop that
bpf-next loads with 2641 insns, and v2 refuses it after 2672014 because of a
second pointer that is not checked in the loop.

"<= 0" is not enough. After a join such a pointer can have a range above 0
and still no byte left behind its largest offset, and a similar loop is
refused then too. Without any count for them, the selftest range_falls needs
1618992 insns instead of 781. So v3 will have a second count, for the
pointers that have no checked byte to lose, also not in front of them. Both
loops need 2635 insns with it. Two loops of this kind become selftests.
