Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653586;
	b=uoaEcbupfvqmFYOg+xH/DCnkZEb+vuWKAhkdk/OIyzxN5oM+ZUtbBbkLkPTKfoN+rQxV
	 1oCzbT22pK3pPeIva6oBL2KOXW2A9rZvpgHzYI1wV8ix5mghf+uaFs+Xa9egieEMhyiK8
	 OU1hDmYJgHhzQIbItVb9apD7YhDnsqNRxuqolbqrm4FBFf8nuNV/kk0BtZPyfWP4ZsLiz
	 snGSq68bxgU0jLJDBUWxZ9MZPjVwLTVFJ4lC7OkW+2EAAcwvf73Q8vfs6lSBG0/J1DIvI
	 H/W1XzO3NHn/LYhdhIRGBdcv6g8TCCKnmaaOe61xHQcYCEXerPepegwWdpd1YH87tpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653586;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=;
	b=rYCMsoS2wi716AfVnNOcqG0ZRK13buGm23z4+zbe9yHGMC51V3xkwnhrMNkTQFaBWcHn
	 RfbHtUIVzn8kr0+Js0wnWX9y34aoQIy7RP7uWYQHR87H5hTWCOghy2kWPOUXqX+GDn3K3
	 4d86wQ0BUVowwwnPxxTJbvlD9xaEbuXVvk8+DSM8Zd1t4NGum2elKgVV/FMK0xp8iwciS
	 XjxjPtXN87IQWQ9DCrG0qviFzIf0H0dalpPSU4J/jMjHcUjQL7eIISHoGoFkssYjuaSD0
	 1XrVBurIj8zsCDZDg40pQks8/SMPVoYD9mHeLVQge+QW7hSlG5tHtE/wMZ25N7jscKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="Z/0noYLT";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=279bEnbu;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE63606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 17:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=Z/0noYLT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=279bEnbu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 60F88EC042A
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 12:59:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 12:59:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798653585; x=
	1798739985; bh=sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=; b=Z
	/0noYLTIFsRGiJzwo1sn5GLVaRfygAjNRFLPJ88Y9xzxtVe702CEetN39YdShovS
	I1zzgXiGri3JuWbHY7+4DSQf3giOhYPbOG+gV4HXXfWUfd0WBt49mCLr6/ViyZTI
	L6cux66bCDgNrWmj/fuOIh91J64cbMMQfKCIT0terC2hU5hS7EQf5BgDbU0zYjRo
	ETR0xeM2tSMO3ajN3ugHEzWgtwglKq/dC8a0pgnCZA6cikspqa9mclgJliJ4WPwP
	ieDPP601L7DmKBc61adHGU4D0s4/ToLFkVkaMWujsPRPynPG7Yrv+ZyduvLSEN9y
	hj6b4XiyCTYDCh20mGkEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798653585; x=1798739985; bh=s
	QUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=; b=279bEnbuV9Sq67LqV
	++fdYCbne+IDe7stS84NHtlVXOLOiHY/pSI83hWn19PW6S2GzCSiH0ZTLPVNydq4
	76QBJjbsN77tZsGLYumc2G0d7cWC9cJAAA7RDrClxq/rY32Kb4IWYo4fQj8d9YAg
	o5htLipq1FlvZSsns0Fnsgli0lk00iTHHHcx8t2W+6wnLYh1sJJ3Ck7QSLCH/qn+
	URPFf6k33iNgyuYlMmPJM9pwsG+AJY2viRQmsIMCLsmHr8s9iwbc4s6AyTJWV5BR
	gWhDi+CSX0gSB8xbWSZvFsm3P+OpwRNd5UcnJaG8KwIKBHc07sqhDduDZygKlgXY
	YIcWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798653585; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:LBA5OHccfYoaAik0mIb72NiUSSGB58uqEcytXsBsoEPJRYM
	f1j3YxcR0vAcAQx1jQGQomKx2a10T659kVnS9+2k9ZpL0wwmctiIX+dziEsQHQQP
	v4n1P89q9VqW2LBJ6mwnY/SXrvz4eNtIiIyHeunoexo1ZgtZjtff+zwbydX1adpp
	aJnMlnEekeW8wl9YlgkitYrbhcnL8gJ+dnN8vp2PTiGVK+PsgH49H1D23U/o1aDZ
	nV7G+zsGP0mbRIJCEVUIcyZpObfRe7EVMxABEhRtHA/52To3vu3/AAFFYOINrfmQ
	bzbgN6HQNLlHcF3nNgoR+uuk+1CMu//h86P8syQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qq5JPYWBU3ikMCJbS0eiKUhdUFoRXrVgoedcwVGhkcc=:sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=;
X-ME-Sender: <xms:kEY1a75aOp9flcNbQDL7OYDcVKWdauGY0ipbOQD9Fho0cL4t8GH2gg>
    <xme:kEY1a6PGdIjbVD78hSSx8RbDJn6otkfF_3TUB8010Db1YX7c9fYCkWCLFx2b7q6ru
    PG8vrUgLF_EoZS5EUbMA8ZFIT__pYL4BuaILERhXrZEwQD-B_T5YxE>
X-ME-Received: <xmr:kEY1a5vU6OK5OVv-gc6dVPMAYjRXyrDhh3vHwC3lcycSkb-VT6QmO4XNdY6OcRnh>
X-ME-Proxy-Cause: dmFkZTGEkj6fKpMB2JmxFBEuDdug8p0UBst2Zgt6fgz7n2I4pCT4euBdM1piD0292yGvsS
    pTRZ40kCwGNGU/QCyY37AbemI9isGY6zudsnDgM0OYDJsIlJ0SPrfYM/EXeq1fYmXSlv8Q
    OVIqxbsviZMo80SdY5b4IYro5cxFRrAZIrsvKuJxeYNFiXoc1xJzVnGjJgpW14XMRn/lQG
    bheW7pizeEV5hXhX0U9MrMF5eHybFc6QiOAB+lvy3WMA6+jYS/gE0aOsxLXC6ao/YmZ1qL
    kye3SwYqg1tY6RzP+17K2671wfnACCSq7P4++ZXFjeGY6TKdAk9nP2xmgVvo1OEmfsWkI3
    jtpuq735VEdkU9UFd1QglevOeqLOViwD397aOvjOhf5/U9o+d/x8qHAIKZoupgDvwWOd0L
    BDZeQmhraYe3OxJRVmOOkBVOjWnrYUJeVoZZd3ylpGk/BDPHZb5nZgS2iXAjMKyOYMO8FN
    OpynULRA10pD0iwPf/BeynXrDwcreElKEcreYy9o07e6r2bj5pmcnN0B/OBVxZWU2h5rDs
    +OJSS+Upr+hgiPw39T7FlqAYG5cZdyozphZHsuF7xHbhu+d1NP4N+PCebP/jw8OZxsUVlk
    kme68mmFX4HrO9IhfelDkSJ0bQ9ZmRJRfTLANVXab+akJB7AcBN28DV9AinA
X-ME-Proxy: <xmx:kEY1a9bmOcSJQyVxbB6vdujYwMGhQ2DLbWQfVxcPUbY6Rrcc_q9PWA>
    <xmx:kEY1a7wDXAGxPNxpM9EU__eBxPBagnVvPFsyKONKfBvfc04mRsWx7g>
    <xmx:kEY1a1iDprel3qVldjn2VLJjIElxdBu_VoZsWR1uAnH5B4glnAnOFQ>
    <xmx:kEY1a3nYShy0Tga9B34FHpc2yEh5gBarqycpujsCwplM77O-OBI9bg>
    <xmx:kUY1a8XSKs2AuJlPk_wTthHgfl85Sahj9GdEWeN19gnOlCMwDZWvZ-Ge>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 12:59:43 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: sashiko-reviews@lists.linux.dev
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] ksmbd: report whether a named stream was created
Date: Wed, 30 Dec 2026 11:59:37 -0600
Message-ID: <20261230175937.869878-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-293124@kernel.org>
References: <sashiko-outbox-293124@kernel.org>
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

> Can file_info still stay FILE_CREATED when a concurrent open wins creation of
> the named stream?

The finding is correct. I'll send a v2 shortly.

Ian
