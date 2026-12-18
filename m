Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594563;
	b=phUFdOpp2NaTShdp/MbguhzUPM5RthmmVga4bRh7BQcXc5+ZraLCfABEkpNkQ775N8QN
	 cHsSQTLVXkdXbIGdVBK2lSJvADfs7uFbRv9OH/CbjsQgsZwybYH+4BUanzpMuowwUCy0y
	 j6D/saXlfN60nfZgkqdj/18kLtIM8RZ/i9hjRFqw8V/H0qWy6/saXliYycS6fXMrL56fk
	 e6J4+exRqqMvlWtmFfT9+sXaI5yHah4HZTxifL4cAaisN0hCPlgu3MFH/TvJRDEdiAL3e
	 XiLfhjnssDJYVXsXfSI1XQhKD9dGBtAZ4+GlvoLJ0YZYN6fQerWMGtybZqLzJM7H1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594563;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=InB0ZLMZ4770ji8UMNJq5JIWWkCGGojI2A7ryYQ8ymY=;
	b=pWe2kjFUep1OCAMTGYe9QDO608JmxlFtLKiEzgmqFiCde0HoOP0snnwOsxM4K4CGum4+
	 259DvTh9XssEkqg3zo589kHAizpMmNxV18lo4DZ+vsFcAE1UBrSoMDtaw5k7zKi6bVvr0
	 1O42G9YWKs/wSSZNf4oho8RkC5u42pte4+d3JI4YyAuLUFRZNc4Ab64Mk+Hp0DZKlME3C
	 fq7mgD0vNcAttXQ/aeQaCBWfoxXK5GBGypw7rRSccnNy/pxwrcg95qc9XM4qbTkjBs2cS
	 qoNrsUr/a/p9eBDJbnOWljnFAvSTPar6wHpF0RrzRnWz72q1nGdx2m4puYXucrsEwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=F53HSI1G;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3914606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 11:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3914606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=F53HSI1G
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xeWSe-0006NU-OJ; Fri, 18 Dec 2026 06:49:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=InB0ZLMZ4770ji8UMNJq5JIWWkCGGojI2A7ryYQ8ymY=; b=F53HSI1Gkxmh1W0HrUK0
	tErNBGbdSungX+6Ta3A6reslJyYWvEKNodOXMxgEQigNSZMBUcSFdHy3HawCtPD7oIqILxDUxjOly
	9SCEVjlsXDAeCGHhikR+q/h8+E/KlLVK08hc8ztWkuzVU43B4OHcgwEuMGR6q+KPATtL3G6Yfb6Xw
	jaX5qI/rGV5c0OtGvTEO4y+GxM9FWE+X0HmnSP5lVBXulEGh4UOuckMbApdse6aZpjc54q1LZkRA2
	XL2Af9yK6wf9dqK0ePcKAOubJ7Y4QMjVlBdlB81UzBNAv9EJLf0vnTTsFbFz73NhNW6qZA39EVG/F
	q81YUfzmcisWnw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v5 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
In-Reply-To: <sashiko-outbox-277414@kernel.org>
Date: Fri, 18 Dec 2026 17:18:45 +0530
Message-ID: <874icaajxe.fsf@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
	<70c1e3d40cb8a88a1df81b41bd9b3366c6242e62.1797587418.git.j@gnu.org>
	<sashiko-outbox-277414@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

> From: sashiko-bot@kernel.org
> Date: Fri, 18 Dec 2026 11:10:01 +0000
>
> [Severity: High]
> Can this leak backlight_device.use_count across framebuffer
> unregistration?

Yes, and it comes from reading fb_info's blank: register_framebuffer()
marks a framebuffer with an fb_blank powered down, so fbcon_switch()
unblanks it when fbcon takes it over, which fbcon didn't do before. The
ep93xx-fb, ssd1307fb and au1200fb findings and the extra commit come from
the same call, and recording the unblank before fb_blank() succeeds
leaves the two states out of step when it fails.

I'll rework this patch for v6 so that a takeover calls no fb_blank(), and
fbcon's state follows fb_blank()'s result.

Anush
