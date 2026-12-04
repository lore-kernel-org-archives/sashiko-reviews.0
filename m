Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421013;
	b=3e5R4c67O6KzoZKM4ZU6/mC4ZE/X14z8T70sz0J2et0nRzHopFoAR8z4jj15/iPKwNtX
	 0rUi6vA6Wplwhct8T7I218Pfx2DnQ6GZt59CveLNafR5PwcW+0d1KfFvkBwRgnIBXUPyE
	 Sf8eD8hCywz9giC1iRY9dM4FSazbedgD6HaJYJlEhy23i9RafwqT0TNOcxxEP1i07Vhr8
	 G7rRinp2MsU+E4UauBVzoUnOKNCE2001LHrmanLMm4l6p7e52h3QjKSJSn8W8tOZo1SF8
	 Hq8YG9ZrFCAyFpxzMbSkaFQQu+IjIyRdaFT3ClG/yoWykXw0EHz+K11vMnCHhutx1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421013;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=v7+6q2SteZkktWCwpPp4rHw2VuDPWKjk0AhrRoUtYEQ=;
	b=ATQCHYxUJG0yV/rXcK/zZdpgtUaZtr7jj5udO0NTqIeh8bMfIn1K6NAXdl2Iu8/T31rB
	 Y9wKb+18LUmNjESNK6viVhMk62t37aOYzqMwNNN3IAX7FhM+nHVCVOGEINqywgHCkEYiW
	 fggmj+8m5U4d7KOEgO/5Y31Qrw41dy5jsButxVsbBCprD5hCBgnPxrFbbWgJnjOJLIbQ4
	 B8j3n0yZxhpJF3GnyPWUAbZysIVXxsXvXFJwkRRQReQpZLalLTcY81n6v+nU3gCgPF8pG
	 ATbh8Pf5cO72yWtiXWtUCnHh687J6bDEJOe/YRBNy9dDPD7iGV3BkpduwGQdiEOo1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="yA7PrF/j";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B64606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B64606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yA7PrF/j
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B7D401A195E;
	Fri,  4 Dec 2026 21:50:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 83639603C4;
	Fri,  4 Dec 2026 21:50:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 839A911EA17E9;
	Fri, 04 Dec 2026 22:50:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421006; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=v7+6q2SteZkktWCwpPp4rHw2VuDPWKjk0AhrRoUtYEQ=;
	b=yA7PrF/jFxTVjx5qg6UGMQnhPof/MahF+nUsGMAAZYZ+g2toKwFDBgiPzu3OADYfhLZjOE
	yxoe0xpp2a/wlQcjHoI37kGGn5Hxw6GcvGTv2A1oVkRKxVdgQLw+h3isUDS21tpskZHBxD
	1O+B15Zsy2NVdmRL9YOoX2oWjO9k48wpn5EqdgQBoI/KESAtH/jGPzmvHhzBedK11DdxT9
	FjYnS49glIAc64i77bPBqYce6O1GddRhDOv513P2BfXjeT0ytA+JMM/LBMQdtPNBgcfmCr
	GaaUU2S7QkKHTRVLU7TjB/Z8s5Eecozkg5f37XDnY5iwfXeDUQSSREGvCKTnpQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org, Edward Adam Davis <eadavis@sina.com>
Cc: joern@lazybastard.org, linux-mtd@lists.infradead.org, richard@nod.at, 
 sashiko-reviews@lists.linux.dev, 
 syzbot+ee09ee2112d03c35f1f7@syzkaller.appspotmail.com, 
 syzkaller-bugs@googlegroups.com, vigneshr@ti.com
In-Reply-To: <20261123085758.152229-1-eadavis@sina.com>
References: <20261120094434.107278-1-eadavis@sina.com>
 <20261123085758.152229-1-eadavis@sina.com>
Subject: Re: [PATCH v3] mtd: phram: Use I/O memory accessors when in
 uncached mappings
Message-Id: <179642100338.1389060.4702497734715451136.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:03 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 23 Nov 2026 16:57:58 +0800, Edward Adam Davis wrote:
> When registering a phram device via module parameter or sysfs invokes
> register_device() with pdev = NULL, which causes new->cached to be false.
> As a result, phram_map() maps the physical memory region using ioremap()
> (mapped as PROT_DEVICE_nGnRE on arm64) and forces the pointer into mtd->
> priv, yet phram_read(), phram_write(), and phram_erase() access it using
> standard memcpy() and memset() instead of I/O memory accessors (like
> memcpy_fromio()). When scanning partition headers (e.g., ftl_add_mtd()
> reading a 68-byte header via mtd_read()), arm64's memcpy implementation
> issues pair-load (ldp) instructions at unaligned offsets, which triggers
> an alignment fault (FSC = 0x21) on Device memory and crashes the kernel.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: phram: Use I/O memory accessors when in uncached mappings
      commit: 3116772cc3036e7bc50fc4d474d6d3bce5ebcbfa

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

