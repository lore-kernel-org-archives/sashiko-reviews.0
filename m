Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209949;
	b=nyTSzjqRAPjxE7WR1vnAv3PMkeqBfwURmDy8cjxDEBfWVlenhqd4wT4vmk/HGSry870M
	 2mhII+96RqTzB3gHMEOU1Lw/LKVcy+r0uJWw3KjjT8EIPOSyfbo93Y9llkr6fzvf9TUdY
	 nUkqi1Of8/POYkODWeuhelqHKpV9bTPnV6qWubr5J53rbAc+uJYIyMo+v8W/VYVgUuCZ3
	 y6DB8mSG9SmGPZ4LqGgNk1Qi+n2yNBDpEa+mtKI2DAxQV64JXCLoL7mYfWpsf1p9DWZwE
	 xwxat4D3KYiPy7hy+dWrps42S13sTsT/hfYrGIzT/b83H4kYsWx5hDAcfJzHY2NbsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
	b=Q67jnIZmFNQx4M/DxBwyg/ELV61avWJID5qzzWASuHsO8VOpBFdTX9bcrbHSOT1td0cR
	 Vha1K9IGMODuHOicLu0mAqNFejWC67fBOakauemPC19ptGMApSAP9mXeU4J0FArcYZz7q
	 ZMTW3cd9XMARt2qpTOjPFzM4QicgCaHtI6tBEfvECAFOkgnYN1D2AXVzTvf04drXSGilF
	 RE6Y0vmesSp+ISfHbwnKRe4FS0nMRZGcQlnpfkRA6MuRLVzwxGKWbluLMFKfLn+9EWdwD
	 wxGPoAHUEuX/Le9LCbYZAi/wdxqXk578GFyllAXsPlPZEr61KXbOTSpwmqEAvUm5JCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Z5TJRipL;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4C9606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Z5TJRipL
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so25564625e9.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209948; x=1798814748; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
        b=Z5TJRipLnIrKSOn8Wjv06O08IL3hjT26rXXLnEJaOSA47d4erCXZdS9eEgR5V4NG6b
         E5cga4SWPbnvVqIB6PirCqcVeTrGuXghx2OsIfu+eG8HjkYst5nR+vBop6qPT5cX9f+H
         AR0GXCL2/3Ur2Rqn5ExYdxY+YkJI9ZAoB6pW6/33D4h4xVNBsARpx64n4rEuGTjmCDBL
         RUT8oNR6CQmAK90E3FGZZvm+dEBbK6+2od15OMFjLhRjdmk8c3KD5GvykHPD2P5wPyHl
         95MDPlON405VTRxYIY2wh5FflFJobKC5DFYyAW2926N4dO6ANjsIlXFbjv7+rJhJ/1vh
         T6FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209948; x=1798814748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uPa6SDfu6BLDg2/y+mLjtGNxSAO4L+X9IZVZpTC4+bc=;
        b=iTQP66bdbBzeMZ2Rv9lBFIciyR8K5Z6MFs7crGC+Su7Hz41+WWbrvJHnqZj2KgXI07
         K6gLazdriU467R0hAurM1DLDjOUM0SGhiN+ljNBPNc1TzAp5xNWntTqVSS9QBOzpslnu
         P0ygok41v/hraeZ+BZgMraOe/p+JgRJ4+PC3hXIpGygJknO4plb2YTHxUDZJ1r5ZTsk9
         CrjVknJ4xQBygvrI9rIN4pf5DiZTu6CLPW3hoJbyiyYpDtv/fmdqMpYRcW8PfFeWEZgZ
         Eysqb7hs9sXPxaYTWs4LBGaKJoMMusj7huSQmo4pFlfbiJHGKJ4tN8VK93tYoVBOeXXI
         XwSQ==
X-Gm-Message-State: AB4q+uHZ+4COT9+S/p+8Im51pyfn2UlMqraQOtB/R7AQrfpiVxQrU6QH
	WJeKASMoAHSnvsMSToNjZW5oGoAJeDN8LmzBsGAGu1mb1MoCfgP7TbwdIgkpZaQJV/vyMI3G7v0
	WTiaus96VuqM=
X-Gm-Gg: AZFdTZfH121A8t5BE+catpPydbO13/jAsgfEKlESkLHXXAx60UiPwpv1JdkHF4vmpou
	kLEjTvjjYm0vE+d6Vxvf4nKcreU//vP6QwDApKv9gK1qkH1g6T4/XaBtVtrpNPnWFAUcSk9a+m4
	QOnwtpI82ro0geqJfWG2uNlrQ40Rkza3MEdxgWVYA1HqVWg/xLPmlxsHSn9MQ2q+dvl6qAXkoiP
	RwyEICV5WGo226E+175ra7biCQHv78+sRATsKjD6O/VmI9swqYmBycUrtrN7am9WYHVhj4ujmwL
	L6LHFxJbwEf0xwI5Fp35bZQXvdfwh4+5ZOeR9d251+4ui/nZCIswwH7ckMctFqq+ypzoYu93lVS
	fUDGFPLviFn3BEjw5x3XDs7apyJUzw/QoKhuZk5IAkMF5kXF4UNME/kVB6GWO83W7u6X+n08d/e
	JGAE+Ztz2DUaM96ISe65n4trLP4cGD5WZeUeyAujfa3KJRCDQMtxC99868dOAEXGHpwJ71bR2t9
	C0aj3TjydNiuPaLLuGYsQ8CBj9ejQ7FiG6iH1dvEV06lr1Q2YDCr+HbSQhuBiImaiYMdVfD2Aw8
	6LX/nGG0TD7dZukGMVuBAl9qTg5k2qalcLxW/QrVfM7iWSQq5y5kwXiLYS0dBLwZY5iekJMk2s8
	W15Ug9gAXlBjIsHVQfbqZwQjsYXdGL8ts+N9TSMLsa0xkBZ16vSJReaW/G06FlQZTDL+TQExO6Q
	9mWqcEVbGZJ64sK0Q5w2W4uKgkwuIRvtKSx7CT99SC+hDzgeffwXwvEBf3hA==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr206621115e9.35.1798209947685;
        Fri, 25 Dec 2026 06:45:47 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm458667425e9.9.2026.12.25.06.45.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:47 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 13/15] bpf: Bound the pointers of a loop that only data_end stops
Date: Fri, 25 Dec 2026 15:45:46 +0100
Message-ID: <20261225144546.26585-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288283@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-14-sebastian@sebastiandrazsky.com> <sashiko-outbox-288283@kernel.org>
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
> Returning early when env->precision->live_types_over is set, saving and
> restoring those four fields around the lookup, and skipping the scan when
> s->hash is unchanged would avoid both the redundant rescan and the third
> flow_find().

The extra work is there, but two of the three proposals refuse correct
programs. I tried them:

- Skip the scan if the hash is unchanged: the selftest crc32 loads with
  3491 insns now, and is refused after 2 million insns then. The first
  search leaves out states that must not be joined, see
  bpf_must_keep_apart(). They have the same hash and can still subsume the
  new state. About half of the hits in my test programs were of this kind.

- Return early if live_types_over is set: three correct programs that load
  with 81000 insns are refused.

Saving and restoring the four fields is correct. It saves the last
flow_find(), which was at most 0.05% of the verifier's cost units in each
of my sets of programs. The scan and that search together were at most 0.6%
in each set. I found no program that this cost pushes over the limit for
live types. So v2 keeps the code, and its comment now names both cases.
