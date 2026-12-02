Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233043;
	b=R8O/iX43oAd+Rjx44olRKjHPoO+BEMLw5AR3opWXdyPcdSYl9I/HX0cHV5UHJ0mOuEw1
	 zAJciVHhk2ayG+9eshHl8vkWMw1bvOhVaHyo9YzU+XMy0Idj8QUFHKwdAZlzIujHl1BKz
	 qkeMSqwSlgZV4Goxh7CKTrWidrEJnDXWDm4r//BXbAxQVMVOg1iHfr5xVQWxSUfrR/FBo
	 GQVDm4rpfr3Lq8LRlE35BiMZG9gsCHF90Wr+ZgLtEYc5au2kAUgaJIYmQ8gE+IPya0eBX
	 t7ZwlDDBGDdoED1XKOYINwWGzGQdiYh8jhtK7n+QCLCTheNnAuFPpnDT9fjrdt4uxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=NYGv0xumUBCwRinQWBaGhsQXzMFlGxTRnP7H8PwcV40=;
	b=sFiEfvTZZHx1fMwU35D5JtYl8vkCZZGh3KIlAnZYJ3gZDFfOU5OYXLtm9ruAOld2hXRC
	 NreSExOjivnnyYegXI4zkxvREYJ/e4CI9zV8c4pYXlLs/TXKUtQCWGJwJBosqCIQfdrca
	 A5Cmu8JglfnqM6fw8jVoV3T6ilJTIM+o+3YxTDUKzsUuCex/B1O+Inm6EZQ2GUzQYGKq/
	 VTO1WDd1Z2dbTxvZdgTlS+MGo3scRKPZHIofvGJ/IkRGkqXoqZemy57QMIVhS7I8556k4
	 y51r0Frtov2110aHqbeKvFBkYGXXEJj2Lrlie1v8uE7rZy3SkDV5bCY5JQ832025rTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=R+KPpuAL;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E1F606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 17:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=R+KPpuAL
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 248A7E83854;
	Wed, 02 Dec 2026 18:37:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796233036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NYGv0xumUBCwRinQWBaGhsQXzMFlGxTRnP7H8PwcV40=;
	b=R+KPpuALu6YOkwCh6M/H6gct9QsmxDA2fEYf1ekQFmh4DaUPSJeBRL+VdHDOjd1rxKaYe3
	bLSttrFAKFduadRVEm+PqoPONuYGgo34fftN7gnuL5MNGSlz8m/cRUGuu8MJGX3Z+Is1AN
	xagKx92EbJrlywI/MM6kYTmIHrEATGVhbiEybPRqyx9hUSEnIQik//x9WrJxR6dpJaQHtO
	cMjnXEQ1v5rcmSF/8wYa6Ihp49cchnJBgnuA3pytjJGT65BgnNkF8Nq/nTUdSfnUDR9cpC
	Ff+Ap+QyEFInD+itMt196LtCEHsi8n11+d24bi0FVbfmyoPi5vWF4QUxA3c5bw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id yBgjyqitB1on; Wed,  2 Dec 2026 18:37:16 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 02 Dec 2026 18:37:15 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] leds: class: Fix the LED name in the debug message after registering
Date: Wed,  2 Dec 2026 18:37:08 +0100
Message-ID: <20261202173708.207875-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239056@kernel.org>
References: <sashiko-outbox-239056@kernel.org>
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

On Sat, 28 Nov 2026 21:56, sashiko-bot@kernel.org wrote:
> This problem wasn't introduced by this patch, but can led_trigger_read()
> call down_read() on led_cdev->trigger_lock before it is initialized [1]?

Right, but this is not from this patch, and it is already fixed in
for-leds-next by c7536e916bb3 ("leds: class: Initialise trigger_lock
before exposing sysfs attributes").

Carlo
