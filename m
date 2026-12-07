Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613814;
	b=x/q+XHGPDVok5n1THNMHh71+yNETdbwk2NA0g+x9qO6uVC7nCa56bFYQcIc2WNQWzKyU
	 MhFzG96S9ECTzcXyV3O3BUsySKd972EyX8H0UFTgxTE3rLQ4gC7P1J5MW2CcR4EKXMfsx
	 md6qwhVT216B5oHZUnj61mpdaV3N+GoQt33WJ3AU4eSQg260ADcfm7vtKW7xgY8sKkh2+
	 mxMB2g6GT9odGLw28E+H4xWGkIixPgpqfI3HRWZ2cEIDVb/I7mqvR9xet4XCLzHxHU8Ax
	 2x6l5p2JYbzZTceiWHhEw12AtZAp91PnBPHG6oynAUH41h54qKxpt1D0u80rEfuwDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
	b=CtA/zZjKrN6RVHeUJvyPoV6Cqwi3vrlXQHoUGGJ2GkpxbwCTbU0Sukai3Y702Kp+ROZj
	 TCoXDpg/8sfZpV0GvcAd4USTKR6HVD3OpJ8xqUprcIcbQyCWXOiX71oKsjlTZqqS/9E8V
	 WGwV7JWKHgXHn0+I5opZ9m7rt1eJ/j7oH5Tw6DcSa3lJQ4H2YeNDjoHr81Gqz6wM0O29E
	 GKa66e6mSc0ROfMI9xwliGPlM3NcEJTG3/v83uE58XlIu7PcUSsjCae40qH8DikAgb17B
	 eIdIBcIFsCrDSBrTx8us9xqDtcEQTULH0XiD8P0Bg8q+bCoHW0l4vlMFt1gR17sRDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1zLyTru;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B51606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 03:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1zLyTru
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14634f546so275894a12.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 19:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613814; x=1797218614; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=O1zLyTrudeW6db6OAffsjtPmpYidZPnWSMPIY9aducP1h5xutnKzEDdvN7l+jq0x2L
         Y8muj78R4SewTomAAEjz+2zDIgojDJy4tBwF33784wSDC20CTOWTxv5c0x+2ZZJ/IwYy
         UHlmzUz0DNJ2AsKZ/5rFQ4wu6t0o1zQ4zCbyLrQKTYFkz5ZxoqTv7H3N3VJ8hes5+AhC
         WnKRTSCK2lqzGx1NYzRQaA0YlAaCu4dt8qPFDuIJ9FkmstWAwAFj2Joh48wso3JGjLWq
         wTYzWOzpubwA8uRaKhUu4f+kW1ufJ3WoU0OJ8SMtd/x9CUt/jSdnD0pZywM2ZVE2p3N1
         nHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613814; x=1797218614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcC+QNzXCqB10RoxXFIhth3p58rWpR1pqdJqAGLPUww=;
        b=ROdIHqD8cqBJwCf7e4UmAOKE/y2g+eKT5Oc0s+DeY9JgrgpTbjH0OmdwDCAuBO8uIX
         tNxasf0jqblPnrTzABr1T/lHEx5BDnpa2ZHNapsTarOUhHcMWXqBEpROdsozKwY752H3
         wpipMsxH4Ylfc7ZCjkax2xosCJxAC+bRo19Ke6GIYOFrswChqw7ysg5/o9BFdnH+N3QK
         09JEM++TTkXX59QwF5DFSMUZ6W4ipmVICK4yeIYu/YbYja0qA7B4YnL6zPqybh5tYYZL
         WutApnrd4qiBwS7ZIMUNai9iiYR3TjHFPXRzPOjbfmhAynsES5fbXev8UEHo0tgir2Cw
         60hg==
X-Forwarded-Encrypted: i=1; AL+hErGWfOvb/+4O27EFvtfBeZ31RoxKDcd/dlb4UtjCeDBK+vJOh4JIvN4CZPjVxe20xbY1YwcOT8h0ZZ1LWvb53HE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+FBf9ecZ3sYnNdmhSDQSevKTxGJN6RzQy1tyNOaW2GO56nmIZw
	9fg7ltb0MY0aRb7+OuuBSUaBGi8mztwk2ep/D1WyGkLigFk0Td8mMuQD
X-Gm-Gg: AZFdTZdCA8Exp42S8XrJv1RlcNyepGYEuFlNY1/qPJ8eNuTncWmlXy5Pyuz/uRCO0js
	f+vS5rTBp7ncS36podjk8l/QgRVrEa0ZcWKA85Ix3RWIy2DwQNrrZz2h7WwLMGgPtk+T4Kiuty3
	kHaV+RDHpE59oPe8pPV95AlQlBiXng4u6iOSMtB2pQ7kOu9yBUfYQHk2gKo0xD8DFcsCVxKX8hj
	1lvz3lJsgxXi+hvLl2LSdFhEIsh55QvtuyEAAu9EJztZd7A61ITXos6M1o/bqecHCV6PcYiIrBC
	eVAbcj9v4wX7gUybCyJoKvlm6r99XD1WvQ97FylHjOUvOvGWI+OYWJZ5XIDUdhcz+IG4/0LEGoS
	olufqJEhPiYPZS4C+a4FldDJvKdw/QSs+oP6LpTKw05WauBxrQawzX3ZyiB1xFcw1eVze8pC+Ae
	vGB6cxUxxOsvB2woBDaJULPrbrBXAwa2ozMH5zUWU1RRBCMb3vkI7MGkjnlMj/TB4rhvH863Ebd
	7SQXCVhwrwphSKWwYnN6nFPwU8R75Z4POcE2Ro9//zLNImGuEkUpipyczxrB+sOi6aofqFcP6MT
	WqqgH62wKwTC3hzBDI5sNPfp9HPlxCN1PQ==
X-Received: by 2002:a05:6a20:748b:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-4156261e0a1mr8951682637.59.1796613813589;
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12336d2cbsm4479254a12.0.2026.12.06.19.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:23:33 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: sashiko-bot@kernel.org,
	miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v5 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Mon,  7 Dec 2026 11:23:28 +0800
Message-Id: <20261207032328.1846420-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-253154@kernel.org>
References: <sashiko-outbox-253154@kernel.org>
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

Hi Sashiko, Miquel,

Thank you for the three reviews of this revision.

On the uncapped bounce buffer size, the history of this bound
is: v4 clamped the request to KMALLOC_MAX_SIZE, mirroring what
mtd_kmalloc_up_to() does.  Sashiko's v4 review pointed out that
this value is page-size dependent (4 MiB with 4 KiB pages, up
to 512 MiB with 64 KiB pages), which made the clamp both
unpredictable and ineffective where it mattered, and it
silently shrank large requests, contradicting the series'
no-degradation contract -- so I removed it in v5.  The new
review correctly points out that fully uncapped is not a good
place to land either: a userspace read() can now pin a
device-sized, unaccounted vmalloc buffer per syscall.

I do not have a good idea for where this bound should sit, if
anywhere, so I would like to hear your advice here, Miquel.

On the remaining findings: the missing size backoff and the
sub-page __GFP_NORETRY behaviour are the design agreed during
the RFC rounds -- an allocation failure is reported as -ENOMEM
rather than silently shrinking the buffer, and __GFP_NORETRY
keeps a trivial read() from invoking the OOM killer -- and I
intend to keep them.

The __GFP_ACCOUNT suggestion is a good one and will be folded
into the next revision: with it, the bounce buffer is charged
to the requesting cgroup.

Ping
