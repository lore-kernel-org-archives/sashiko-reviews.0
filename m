Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326425;
	b=mtG1w+/GKK25W+oXTQDNXSblP2JM/wF7YH4tBqQ9Qo9F8eTFFwEyxqMC4iI0Hdp0+sVB
	 czoEd/4vcR5evtpnf3LvhJQHSFTBulSBl5l9JSzZOPu6WTkaof5gzAyIwnN8fcH6WuaeK
	 qCR9L9yZXfkYPIQOF0UKEUvcIqEBnUjvNaTv389I41Fd1DYsgKK8LkfI7YMM7zDayfHNZ
	 BABN1ndnpPVlBnFad7mJkkjYlCUFmP8fhP82zGfGHWu0o3UXXumBfGIsnWCBd/ed3vVzn
	 TJMzfYEWUJ+2RCCYRGrWE0y8elJ1D7MMkSk/Q5jr/ejSyF4afBrhD2BnPTlIzpCnqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
	b=lBB9Gl5Zrf+FeAk1w0ojd/nIblgEQEZjOkWM/zloBF9awnH7OstXxfsB4eI0CWhIegoQ
	 qEpfEelsBvtmfyYF83BfbpH9hmO4n1uzNVM22cQ8nKqp8FEZha2w1/LiE2Em8lvxAQyNI
	 6AI9Y8yfa6TEE+hFl/6m/Aau6L+QlA5QpnNKTt6ij0r3CLT8YEGGaYp6TLqxGgEcLFfvM
	 /2z/ZNNmKB/zq31h5GtjxIZGWvfHPVSDivFeMNx6DZMdibndMjDZm5MyTMlnrIVr8rn/q
	 ugl6iK9cu6qVGiS6pkArO4Lvta/KmX/oyGPuMEcyLPcCT3jIbOhixTTp46w3Y1UavZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=OnCZrQyS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB328606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB328606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=OnCZrQyS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso42196205e9.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326423; x=1798931223; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
        b=OnCZrQySLy7eS0dsTrJPFFGuFcz/2rPPjJ8a9Sla5q+d5eQ37w6SK3fNGizOgusAG9
         TpdMV4Mj5x3FMMCR7hAE3FrexVpIvm8m730o/xJXuInmoFCM+KP3aPJC78MT4MUJvfOr
         Xe9Q/Q4G70Gd9cbUmQqHXHSt+QRSLRusRwxtnOEWVDXobxmcwO8SN5xD+rquqc4X8C6b
         1AQlZfKl16BLjqpTQ0UrLujcRnB9GzuwQk79E9tGsi+PTG6hoylqsBR3kChpzi8NWNdG
         1vgcWiyPZZ+pStbOgmLFAnk1kQz5ewrFB3Rds7kQlPIMplb9FhuKtNhnCsQTWe95PH3P
         jxKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326423; x=1798931223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mU4Ppm4oRpHjTWK9HMUMdIlFtddwZx/A05IMGQwdMVA=;
        b=EQhAMUm9o1hpfIQ0pdZPe7DhkxyV75txgV8ec8zht6SW+y3sYdXhWyrkULe8j/0p2/
         mWOQsq20R8VXq5taC8+x119iC5klUU3f6m8llJ0gPv7AQFM05c8bke2FaEDaPNG5LYN8
         VTIUwPbzfWyrrjGaMug/aTDg8kAhVbc8da6gjvOzH5pRSjpz+0Jw7ZBUmXLgFNOoWtQR
         trJbUhAsys2hKpK1D4InTSlx05LCDLHGxPPARHcjGAI+feyEIwRjt/ETIAZb8lrs+IcQ
         af/VX+5ouSR7N2ZVf2Jig5w3/xsTDYGxrSrQ5EJ34T+Vrckv+ID0CgyRPB3eG79aWTkL
         QbDg==
X-Gm-Message-State: AB4q+uEo3GHn0AIPyW8lS+RFzG0W8u0yFXtCjImot6TXzzOXrV43qpNL
	wBu52INXSZlwpo5vNdfUVg4UFssNBr2XqIBfu0IFDExERNODJq7kPAKjpduEzC7QzOouepgAcZL
	7Agn50n0U3fY=
X-Gm-Gg: AZFdTZfqcZf78UfsNBtEU1KJ8M6F7s4X2Qq7WBPyHq7R7DPcYpAeMn17kxb5NyrX28x
	lTeTkJwjCfJr0br8WatCtCi21RZwSIxhLXpfl1Yef2RV2BMIkmXgR90kENx50kUsmPUSMDBKtQS
	K517Uxx3LBypf+uQCnVHxvukvtYviV1p6ogU9SUav8n+cG/6KXCfycITqYAClVL92zhYnVk7MQb
	0MGlto2Lr8VDoCKkeBPtymnAF8xS3sCDc42XU4pyeXOUigku4bm2yeGnDzGFK+TWU3OVlZ1JGoE
	6FVdrHlmztoW8eBNcCnrX0k7qJja7k2tL1ceXfEGZexGr41jLmBCPQ1e5ws4KmaT6u4VsSAuXhK
	IYCeGT4R7Hx6n7hKBzCT+BFkSBqONKyyk/UW5tudnD3YtNL6H3EIJi3BhqrLfIiYtmRV4Mq7iPE
	nB6mOPion+/2Svi8XVzZaqozGLWuwADydaBWn5waEmuHQthpn6TJVt3THp2XT/3SvIwX3vkxbtT
	JYfUBndOsRNljICPdaJuUknNrbXYAv4UG8idhfbG+hms1kOI3QwVJNjPQZ0Sf+1KfirdlJGguTH
	UwFawYM65XEOUCV/yjJ8mBfO/YcfO6rIk3FHeGyKvjGPp/o2c3DlPCwspCC907HhT5s5DUQTiLR
	CS3UufjfQgx7A453rAGIgRnKOqXNu+nElRkNBMy/jEhXKf1qgbg06lbWEtGjbwiWtjoJ97+yvB1
	YbrMBoZagbzGrHY5vT0IP8WyNaP2Cp3srJ0Ss23UYhI/3Icfxri+B74fIyOUf48NEgxeonxi28z
	RBUGWFSwaSprZ6wTh3fiFqtcm4OMcJRTm1UxFWu51zT0JGZ
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bdcf8cf2e5mr257257135e9.23.1798326423114;
        Sat, 26 Dec 2026 15:07:03 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm420634345e9.1.2026.12.26.15.07.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:02 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 06/15] bpf: Search the equations for the largest offset of an access
Date: Sun, 27 Dec 2026 00:07:00 +0100
Message-ID: <20261226230700.41796-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288983@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-7-sebastian@sebastiandrazsky.com> <sashiko-outbox-288983@kernel.org>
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
> Can setting end to max_off + min_size here force an exhaustive equation
> search on common stack and map-value calls?

Yes. In real programs it does not matter: in 4136 loads of bcc, cilium,
sched_ext and tetragon the search never found a second form, and it took at
most 0.02% of the cost of a load. But a program that I made for this, with
55 live sums that have the size in them and 50000 such calls, loads with
bpf-next and gets -E2BIG with v2.

> skipping the search when mem_reg is constant would avoid the regression.

That would refuse programs that v2 loads, for example with __u8 off, len
and i, and a buf of 64 bytes:

	if (off + len > 64 || i >= len)
		return 0;
	bpf_probe_read_kernel(buf, off + i, p);

Here buf is constant, and only the search shows that the size fits. So v3
will look at the ranges first. If they show that the largest size fits, the
search only takes steps that make the sum shorter. The size alone is one
number and gets no shorter, so there is no search then for a constant
pointer. The same holds for a map value with a lock, a timer or a kptr, so
v3 does not look for the offset of the field.

Some programs that v2 loads are refused then, as in bpf-next: the largest
size fits, and only the search shows that the call does not reach a spilled
register or a lock behind buf.

The program with 50000 calls loads with v3, at about the same cost as in
bpf-next. The example above becomes a selftest.
