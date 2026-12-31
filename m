Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730298;
	b=N52N2WP+TRtiAZBarHKACZvLaaChjukLd+aUclwgqWrRUjW4YF3mg2L3JltsAOryvW0Q
	 cBSQxWkhRNa93I+ffXUY8pLjsljJxWxc9xpn5wrKhP0ubcY8EM7Sioyr/XuAa7LOXYUd1
	 pPuxFG8Pk21YnUU1sFxM4DxQxKhRDhZ7B2C5/pobjvSfH5Zn8XxHfmYLi2E+Wlx2PcqgQ
	 J9IdqRyJDSaJcFwYo9li3pg/H9J4fFWvRosMu7kgUy1CT6ySlaI1J2bOGCLL+lRohTf6P
	 Wtf1w28c3LDiMvKWyBNegS1pHqDfoT9YJzVx5xzHl+YR7DEjoX+wM1ebYIG9//17ugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730298;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0o7+L2ZMGeVB4CKt85wd8nQIuiEYwe8Hbr3clgf6a/c=;
	b=aKwdQxVAwFJEBtpHtvLO8XHUxC/U8fNq5gimaarjDtIR5B50RDr7q0K4B5CdGeSy4RET
	 Bv/+EHC/GA9aQoaWR+bL4bCFrI0ExDDqFmYI84MloGUjy40nZrUv96dfoUrODXHgUtCPq
	 QS7Dam6G8i1BwjwofTAzHZRIWO/9z58uNBdo2jcWZISsUf5jQyYMzeM9zP0nP04PLgmK8
	 UEXiGD39wVALFply9rRbHW4vIaBP2t5rNHqKQFXlTqac273v6qODJfDHrF3Cv6NotLh7S
	 wAPWjiKk7YM/P501+HUnQ22v+byYLhF1zdz2P8qIVC1UeRUXdDIQ+5y0LouF6hGX8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soheyb.dev;
	spf=pass smtp.mailfrom=cf-bounce.soheyb.dev;
	dkim=pass header.d=soheyb.dev header.i=@soheyb.dev header.a=rsa-sha256 header.s=cf-bounce header.b=ZB0uxlqf;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hWdzcL5I;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010CF606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 15:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soheyb.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.soheyb.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soheyb.dev header.i=@soheyb.dev header.a=rsa-sha256 header.s=cf-bounce header.b=ZB0uxlqf;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hWdzcL5I
DKIM2-Signature: i=1; m=1; t=1798730297; d=soheyb.dev; mf=PGIxYXVrc29ibWFn
	Nnd1amxpZzNhZHY1amlsbjdnanNxaXJnNmd2eTI0dWdqZzRtcHNtbXFAY2YtYm91bmNlLnNv
	aGV5Yi5kZXY+; rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+; s=cf-bounce:
	rsa-sha256:ISbXtUr7CasmJyqA+ZSJGVf8WULbAAp7QZ8Wld2QtI5/ITZyUb9s5P3PdDlNvpC5
	b07kTMA4B8KNu7b6dvkaCTfP29t9ak2Y7qLEGYvVIoVxwkXC1zg3xXz2a64EzjV5D6e5kEX3
	bV+JVsEeug6jwXM6aVcUWHtlTHcd+JOw/yafnFvKI6ngCbStwODRB96NHrW3vve9fTA91X5Z
	kWYv/Egt0Z068hc/bTma7zMpXkaXyvP1XjjgHFq8aPmpEWZEyz674hxB4TmxLvFCAQliUBZz
	93mqYmnKWqhD4fwevYc7BdeL+785OW+0JGDKrhDg6U4p5RBI2nzKavyghsQnvA==;
Message-Instance: m=1; h=sha256:2i9q67mDF6IeQW0w8dyNTsS3ZyKziezG9aXRtec+
	3Wg=:fTb28BXnmH4lK3qRLi6UTNRPRj8SZ8jKqex891q7ddI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=soheyb.dev; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730297; x=1799335097; bh=
	0o7+L2ZMGeVB4CKt85wd8nQIuiEYwe8Hbr3clgf6a/c=; b=ZB0uxlqfHhoUcUEYsFen8SKTYZG
	cS7SoQ5N/nFSiJ0gweNL75WjB7FOfWIyyzh4fulz+ZG7YmuvtA6jY3F0g42OnLQT8KkSh414tYw
	C6q0JzB9tW8pmwRyKrxphiEZblljLFU/ZbL2pgoo4MFp8E6se016bcbeTRxiLRpoHmRURwAN+5a
	F561eNWM+ZzP1c3noagWxUbdKHb0rgOgb1ZOt/p5dm6G+sf3+aY6hbcfEreF5DABGIZ/7mv6n8L
	uHxaSTXszmxj4AhxXt6GL/qmIum4lXrFgM8HuUBpucEvo+R+/Tk+hFW8KWaEZbcuL6e/n1K/38b
	tvJGZjxE57G4UoQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730297; x=1799335097; bh=
	0o7+L2ZMGeVB4CKt85wd8nQIuiEYwe8Hbr3clgf6a/c=; b=hWdzcL5ITn5kHWrj70it4qgVn9z
	bMGCRYh8hJEkjuJyFA8FJKVx1dQAP3jrR+wWdcMPXzrOe3Da+r7GsFcLmgwMWOr0hqPWsjbxZvb
	x72AkE56ABhxmal4BCvQGWCb2kBITM0LoCNSicQxowDaAmNtdfjjmYcrogo+HJ+fUp9xR2j9MdS
	usTmRAZmvT8SF7qJkF00t5BY/7sn4VM0EaRoD+HX4ir0Qhpdc6CorxCgJnpJzzj6fArrOVi5cgn
	bVJI6kDYFD79nr3rtSAEj28c8ZFqz0Nx8oGRuRGuoAO2z3u2TyWmfMUt+I72NbIUDPFQsmmmL3x
	NJsFhrPZs6K4Rlg==;
Feedback-ID: soheyb.dev:5:5:Cloudflare
From: "Soheyb Boulaa" <commits@soheyb.dev>
Message-ID: <RKe9qX7eGd665XFKRlmgEVB1NgaGgXZaQ1gD@soheyb.dev>
Date: Thu, 31 Dec 2026 15:18:07 +0000
Subject: Re: [PATCH v4 2/3] phy: exynos5-usbdrd: return the Exynos2200
 high-speed phy init error
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <sashiko-outbox-294033@kernel.org>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
 <20261231-phy-exynos2200-init-v4-2-c70b649173f1@soheyb.dev>
 <sashiko-outbox-294033@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

> Does this error path leave the link controller out of reset when
> inst->phy_cfg->phy_init() fails?

Yes, those bits stay set after a failed init, and the next init sets them
again. The gs101 path unwinds the same way since commit 2ef1e78ef722
("phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures"): it isolates
the phy and disables the supplies, and leaves its register writes.

Vinod, Mani: I would leave this series as it is. Would you like the
cleanup as a separate patch?

-- 
Soheyb Boulaa
https://soheyb.dev
