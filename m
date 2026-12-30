Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663554;
	b=B5JijYrBMyf3Z8TS1sLY6griQqgrj3MtUywwnKrO0UtLAOMVa98cHzXNW2ggqg0TYzJo
	 pnbo9CZQabZQ/OJ5oEMi/gI9RNnQc1nx6Zgs1mwkyxFZtqG9LSIr62X6oiBnNBQKecIKS
	 6BNLPrXsFssIafQBr6MpOWfLcdpzCoUQuLEVeWbJW7TW7UEjnvtgF1ncam559Sbi2MypM
	 Ed1g4DjDCa/3LdnzGTpKSyK+Q7Cpix1fWGi152ZRdyRdpmMBGWj+F35skc+f47ds5O/2G
	 +NGnd0ZN0ZTSXtC2tenVHq2Et3zINTeZ7nJvP/eKQz6bwI2eoYl1Us2n/vpZ/z08f2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rebM25P69RDfDTZOY8H4qLALRpA1cQLzewvxMx1z7qM=;
	b=ppkKDez2Dyth3O/0Kv/2BJeB3aOTBwfQMnLWGX6ZK9I25n1oeEGhszL5jTwDo0F2o2V/
	 ebnMJIvdO+U5NEKQSGXTGJlElCC/kKHHIoBVZuk2AqWiMUcPsMDKpremaXi16ijyEEsil
	 0kNiefBVxCgb8iK0iMM1g71J46tXoPdDTsaZUY6KXRprWI7gN1lBBK04WkcxvCP89XXak
	 aw/rYDCv3PYnnkWvXlaiSioQJOrG+S1Ega7SbcHqCI7v5NY/FiwXaVyQnhZfsZ2G9IGjB
	 y6KuEpl07WI/5breQuQpiiu9U8GJSScm1feauVWccqb45++lQGgi9Xl5tjc9iSvepQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=M617lWjk;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D42606A68A;
	Wed, 30 Dec 2026 20:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D42606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=M617lWjk
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 9E295E8351A;
	Wed, 30 Dec 2026 21:45:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798663552;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rebM25P69RDfDTZOY8H4qLALRpA1cQLzewvxMx1z7qM=;
	b=M617lWjk6I85yHj6SS7bjSgaZ37dhAAvG9K/sQYND39LiK3FqqtavWYgCw+OyUqP7r5mpW
	LwH+kY5C57FLHqtPqxh0zOcPu0CgwWuY0vSMrBJw2NDoXAAA0JzixO4yaD9as6LkEp9NIs
	FFmV8KzIJSabKMA0vkO+fqxdVJe7zYAZq6yFeSHRcTDw7ZLVfJBJnujcn/gq4Ex+Pp8aHG
	hAqjDfoakDaCxbM2O4p7BxkufC5LE0PpJ5vFPSkzP1YRUAkIdZu2hXrGxYjZW0rRQfREUe
	c6Bkb1RpvjKrqW2GpgoIvDkqq72FxrYHtJP7xeX6hBwWoOXPdPiW3M0d4/haEQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id LqThK8MEWwE7; Wed, 30 Dec 2026 21:45:52 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:45:52 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] hwmon: Add driver for the Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:45:43 +0100
Message-ID: <20261230204543.1926422-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-293273@kernel.org>
References: <sashiko-outbox-293273@kernel.org>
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

On Wed, 30 Dec 2026 20:09:20 +0000, sashiko-bot@kernel.org wrote:
> - [Low] hwmon: hasivo-mcu-hwmon: unused array_size.h and indirect
>   bitops.h includes

Right. Will fix in v2: drop array_size.h and include bits.h instead of
bitops.h.

Carlo
