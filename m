Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209945;
	b=nqIu4t2T1meZ+UQgkwW6iyQIO2520aTbEY3xbvfYzvZ7gMRPjo9LS6jxiUoJki4k20Qj
	 OsmbrnRkXNKLQ+BRfUd/CBucLEW18anmNNqYvqhjWHzV0QG9NFHzFdkS0+yfUR2uFnpT8
	 knUkkGvBVE2lPi9gNGA3Kba0WFKp743EiUsGup94GFR+W2coP1/YSZrJNXSfIqMsTyiV5
	 10WuM4WUNEyPCK2A34Fw9eat97E/OqpYPCnftSI1RFhbru0QBEOW6jQuLIBXE6pGuicNB
	 KYqCmlug2Q9kKPWCxSYgL8OsWFLkRKwzNc1KSEwjSX2An6yfvaL8bnQSNkCgw0OiuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
	b=dqZUFdTzIJw7gvnWbp2CyouX7tdvHnmSnxyxs2Udd43ZAx1Oi7pdICfciPhSKyJWY6qI
	 MJbdTUBQrbcrMsd7UfRSU150FEGR7bPDwskZFaqHQ+TdpaZkNqBS3HQPF8AZPYZknlo/2
	 gFNKAFnuv9bgnwh0koJbbuovEU+XirW2sK++Gp+cAG1ieHEbuiP91sjLXhKOPlpQQlhGs
	 8t3b73RIPv5GjCokUwW6NeWaxcTelS4hVJbjF5P7arHzsuTgx8SuXHE6k2MAs4wuehiGe
	 BIG2bVGNBwTB5BwG0pM8qGLIUEB9IcZD7faa8jL0elF4D+CD8TJPsITTNx+107AWqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=VuJXD1f9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E7D606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=VuJXD1f9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so24363485e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209943; x=1798814743; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
        b=VuJXD1f9i59yZqv7DotilR82qyhqFfW+Df5QD30UyI8TQ3wethdM8YPIWvvAKiDwag
         MK+oj8gBxtE10r+vae0IhQ16RdECvlDvWM6V0j4TTq9Ro8jgZ0Sc2qLVreQ6L7qQbR0G
         ga9TevVxtnktko0jGAKo81644KyQJorp5i4tO1z1V9Q5a2lHVEbalWh5IFRlNv4kS3aN
         Cyb7aAa30lWviLTwzhNaE3saXZHYNZtqGqDhHsg6okH8JBPMyJFiYtgir7IodlgUCUZ6
         FudWi8WYFn3WT6B1gy41SwlTuIQVU1You4mXPTA0N4UwfxwOF8G7STC7Ex68vs/SnQu+
         NTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209943; x=1798814743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
        b=1D9CVYmYKf9/0J2apESViAktZxywNKZU6zMgbjSH3p5QLXSKk5pPXQbmNet9RBbSdT
         8rTxq/cGIdEqq66bUf6rYOEhyWL2lRQSDucPMKtLvJ6ro5yJ2p38fJ2IQVxwF9vn+FHN
         WboIyeUgYFQKek0E9KanItTW8OwOL0NZ9PD6ToU0/q0Y9tolCQ4B91Hi/32wlyJQ7MaX
         DNkpsPrsZWtgR4W+438381qwm3/X1/AjWOBiRQ22iohXpohoVtnPaF0uAb+XckdGJ6dz
         5DhKR/y5zLd4Q4y3ixM/jbRQQFo1qIpZwBoawFvYx6Q7tUafu29kNDL1zT8k0y10AjS/
         HSeQ==
X-Gm-Message-State: AB4q+uEAd4h/5gT7EVs23djwgUagOdspCwOkCsFv1GRa/vGscqgGfOpl
	jtzGZpU/h89L80cFRCslzQxfTK+uyhQWUwZorA+qa0cRbqT3jQwmz2EfP26gCjEr8+EVt0T9ane
	UXVSEL0q607Q=
X-Gm-Gg: AZFdTZfjHl3vCrgJ/UDIRie4R/+m7wU/MKrRD21iyC6eKSSal7MO66kEOoTQlBVJXKj
	TdGxELIBJ50xcHRulQLU9dwFS2MoqfrNjjP5ZtHYLXossnwfu52ctZFWRi3L1CS8GcXobt593bT
	EemsQV9K4eXFqK+IWOXVixaMP09Gbe8ZVLvg9TxA4UgStf3Xd+T9vqF0+0Q2GNfSKZ2X2gDyS0p
	y9uSEuVwrvuBPq0BqeLIbe2XqUga7Dhn4L5Bj6JyefEM0UkGupI4BQqDN8x1y7y4a++7nwNsZb5
	UOtWIc9kwWovFeuCl1NJGvyPQKI6zjd+HhTywno/PZJWp++3fyAU4Qa+8z6EoSHCz9Mw3Zy/0E1
	YeqPh6M3+/orft2vl6aIOJ7g8Vw2RN9M1ZNxnaFp1lkbipvDDbtJ7O41klX+XWYHRQJRboqUp5Q
	MIkvFtdOn677b9TpEpws1vCej+kZWTd/3L7hY82Ve5z5yF/JCeZSTKFgu1ptTzlO/46n9/w7GBb
	SfSZREfNTnRwI4Sfs7QZkaYeTSkKXo7Wd0M2aaARYFTBL6SQFP6SPSt8IoiYJEmkx4+NBtKZizd
	KSsJpMSoMq+0NRoQ/vOaziWuqG5lDSVNqLUVxwOR7xeshQNJQhG8UjtKpqqgVm1/opZns1OCxvw
	S2u8N22djJdly9XoCKyqmPDeoh01fZCkM9jsCcKJC+QLN69WFh7Pi5HacTLItNgQtkXYLRheLWV
	Mm/00rqqmU5EK37tEB3HnacW4eXgHHPMtv1GbY+kr74/Uct39NXS6AHZhd9Q==
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr203416345e9.31.1798209942976;
        Fri, 25 Dec 2026 06:45:42 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm507121675e9.12.2026.12.25.06.45.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:42 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 06/15] bpf: Search the equations for the largest offset of an access
Date: Fri, 25 Dec 2026 15:45:41 +0100
Message-ID: <20261225144541.26551-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288275@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-7-sebastian@sebastiandrazsky.com> <sashiko-outbox-288275@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can max_of_sum() skip link_sym_equations() when none of the terms in
> forms[0].sum is a sym?

Yes, v2 does. It only cost time. Kernel instructions to load a program
with 200 helper calls and 45 unrelated sums:

	without the series	20.7M
	v1			21.8M
	v2			20.9M

> Does each pass with longer > 0 re-evaluate every form already checked in
> the previous pass and charge it against MAX_FORMS?

Yes, and that can refuse a correct program: one with 31 live sums that
share a number was refused, with 30 it loaded. v2 evaluates and counts each
form once. The new selftest many_sums has 32 such sums.

The search still walks the branches that are too short for a new form.
They do not count against the limit any more, so I left that as it is.

> Should mem_end() return map_mem_size(reg->map_ptr) here instead of
> reg->map_ptr->value_size?

Yes. This was a regression: a program that passes a part of a jump table
with one target to a helper was refused. Fixed in v2, with the selftests
read_table_of_1 and read_table_of_3 in verifier_gotox.c.

> Can size_at_max_offset() return early when size_reg is constant, and pass
> reg_smax(mem_reg) + (s64)reg_umin(size_reg) instead of S64_MIN?

Yes, v2 does both. The same measurement, for calls with a constant size:

	without the series	26.8M
	v1			42.5M
	v2			26.7M
