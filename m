Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552908;
	b=2qBVmSC36bhshoLhwuWls2cJ/txZevzJelGK04wKfcHd/yv17Ras9uNOYA9w6v8OtVNv
	 Apu0Az8kyFK/KHjMQUP5tYn5FfmC9yj3eNBggZY0UZOrDwDVuc0CaBM2RC7fetktGuitR
	 4acOYWLX1dITWolGkFgqL/a/mFhytWwy04XRwjEUoJS1Hc8F22bjxNDFzX5izpgG7laW0
	 4d7mpdkD6vZrMIPJZBBNE60Lbl9i8p6zozkPUB77h92GHT2isAIfTNKpReqjsPZcltKAM
	 w9XvGJQL2fJqMoHxz3gkLvy7qPEmncAnScTyEQtPmaG+TkTomYJ2X9dslc9OUbimHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
	b=y3jZ//kuLT2nc6E3Asc99Or+fz0hYWb/zdGsVqSALHJh+V3Ld/vyX5QCEmWpHTTsT27I
	 ObGlx3ZXp1RwOGvWhcooYFEu6yONcNnswtTOlJAlTUajLYy0RPXbLO9pq00Gbg/XFH7S2
	 FSZO4v00e5VvzP9RsunEsarbB9oDN2m6mC+sWwWQoAPtMjMFBvW50/bjzS3m3b7CJEvso
	 kilxIVukf91nF+KKERTZhDbRc1ftWsNLfbTaBOWQOCDSS3U62kMRO4cArPkSvXd8aqTcD
	 4IHglAAojofVGrHLywgzJh8bSqkphCfvOmETVrnwJ0UkjGUDzI+I6t4QOP/e4ldYIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qrq0DW2X;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B072606A693
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B072606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qrq0DW2X
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2814077a91.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 06:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552907; x=1799157707; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=Qrq0DW2XQKnTVs1V9TJzVskNOxCIQfO1rx0XSrjBzNEghMBpV1SihYs+c2broZ7p2n
         ywmSHcsWcv/PgQdj31MqMuLmdULaxNTeEHHOdDYnUcbX+bb7VOatD7YnQXa2Q6Ho8MoP
         rOGlLqhONbjPxI/qoEE3laKYTi2+ECKd1Gga4X6uLJUQsB1IwhgbjaRcfoBXz0BOKPmM
         wouCWyI8G08VVX6NmXiz25753t0LRwEVcNEd5+k+SBOxTpAxLIElJr1rF4LzaJd5kftM
         jswBvp2mICUgCj1ZaXHyxU4AI5U5ZS6Xa3H3iX+uG77AOgFPlEK0IGxFvtpaVcToEXzS
         vv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552907; x=1799157707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCK6ckEyDFApQFqc6Ze1a0qfuRILJMvApzYfrf50g/0=;
        b=tKN5zOlUvCA1pB2J9nI7VZZJkjQ2l2UfbwVHIRsvgwPxjg1RKhYiEORdwsYE1yEe81
         /kdjdx4Z3A/LkZPMyKied4Tsq9lJA1PSayZeCegdh11K2RKTWZXwazwrp6yBwY5DG1C9
         ALugJiXPTz0QUldYRnMxx3CDNAWY/JJDZkN+mo8lNo1m/rKvExpc6f+ltzgZvixayy+s
         JhuXE/8VDoTd0USz2lDigAzlkP3Cj/DlqXM4n5//N+jwpyB1NWpZKp6JzANOf2s8aFdl
         F2g7kFEwVaJz80sS80ocMSGIckbPA+/L8qpWbiTEB+FjqAkW6xT0kJZNQplurhHUPPSZ
         vKyg==
X-Gm-Message-State: AB4q+uHJ1pYYVNSNMLU9jwYOlRs4pR0xTqkPJIOaNhFxcCfJhizRGiv6
	I6CudyYfIqDxEpZm5akIdvJCSalX8B6NvamhGLXrF38VNyjMCcYOdj1S3nZJgA==
X-Gm-Gg: AZFdTZewN4MYtQQPiL+CE34xjkWAXmyQDCYNJL8q89q3NUiLdx60QoPO71fkZzyKt0Y
	hG1dDkaN5kGb0BzZO8+1CS2RV7gWahhMXTRLQvmWWt9tmawIm6se8+I///e/Qo/0/+Onj648BRh
	WjOHGp59J4ZHewB3bGtLszDuRM6CtXWZfxFsWsJ44HMB9COuo/LpAp5CFlwmWFaoiEmeNSPPK52
	jeXtgA2vZLB3I4xAStC/cTLM+74f0zESqXoPZWQwdDj81mRgIoyLVJLDIzHTktS8FJZDaKDsFlK
	17+HLW+az1F0QTFwRC/LJ10cu9Jmxfj1zOLRTLPA3pmPZbNoet6fgb2SsJNEN4DD8WhTfbhNfZX
	c4Nrycti+MCm1d+C7LXG8W+ZslAhFLcsgyUHQzYYh7dgheRta9wZ+jmrV891Mei8rihBvUkhy/l
	hERhxDJvOpJUAoKqSnmw/NdZIC8tO5KrcQ+nf1eSYwziJh3JVr6A8qElZkwMU4Xwzb+j5xlKmA1
	5qlofTsbM5hDOjfsP3DiMD1jP0s7H66VYJsqQHCUmHBThv7uk6L0RsL+1DyjGBJfLD7gENWC73a
	T2ad24ZXG0YkeMjkQVrkMOQKtkzOMG/EeaAOK/Pw9Lf7PrO6FZhx8RPaMWfdxTf8ig==
X-Received: by 2002:a17:90b:448c:b0:3bb:f583:be05 with SMTP id 98e67ed59e1d1-3bbf583ce0bmr13820995a91.40.1798552907386;
        Tue, 29 Dec 2026 06:01:47 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm54299221a91.10.2026.12.29.06.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:46 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Tue, 29 Dec 2026 23:01:40 +0900
Message-ID: <20261229140140.755-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <sashiko-outbox-291283@kernel.org>
References: <sashiko-outbox-291283@kernel.org>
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

On Tue, 29 Dec 2026 sashiko-bot@kernel.org wrote:
> Does including qdisc_nest in dev_recursion_level() leak qdisc nesting into
> xmit.recursion for lapbether?

> Does returning qdisc_nest from dev_recursion_level() also break IPv6 PMTUD
> and IPV6_MTU on VRF devices with a non-default qdisc?

Yes to both, from reading the code. v2 leaves dev_recursion_level() alone and
adds a separate helper, which only the tunnels use.

> Does raising IP_TUNNEL_RECURSION_LIMIT to 8 on non-KASAN builds break
> tools/testing/selftests/net/nsh_gso.sh and loosen software GSO recursion
> limits?

Yes. v2 keeps the limit at 5. 8 was also too much for the tunnels: with netem
and bridges, only 1.6K of the 16K stack were left. The test cases of
nsh_gso.sh pass with v2.

> Should net_tx_action() also update qdisc_nest around qdisc_run(q)?

Yes, v2 does that. The number of tunnels that can be nested is now the same
with a qdisc that defers the packet.

v2 is "[PATCH net v2] net: count qdisc transmits in the tunnel recursion
level".

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
