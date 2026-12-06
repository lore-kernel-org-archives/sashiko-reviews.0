Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591975;
	b=j+JgV8NRFc/fbYPLbxF6Ccc1qgIv9WHb6zBEkL7TXAzZRGUEtZWDaVYvk9DBl57bzcfw
	 6kcnC9KBBFZ3465YB+KBwkmOF2vMiW3UGXHZCVoFyKNi2QOl97IXJsMUV24KnbuWzH90G
	 +p3xE/7Wub9f6IGZ6Z7PhrhbxpIhaKiiMh7D/O52CD5gh7gaALL91+ioFcRfIEptyMtz/
	 nNLAcyFfI415RFJLRcEjjockfOQGUhZDmawKRfzsIeWl3fs2SQRk916CUAAvf9ir045Mq
	 bZKA28shNH3HoZSIRP1asx1m8d6vSgyRUY0Jg+d/effGSwC+O5pd8v8XlMMbWFv2/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591975;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=SoTNmxiLaT7IriHmZZeF20IAvxWBuYWdkkbmpLa03l0=;
	b=EDpzMqWlFG/JAOjiztCrwZz8aXhh+HRHSehEzAZezO0k2vkU8BByGIpnFRSbblP7p67C
	 3Mqlz7GfwAQF3VDyo9Ci8fRARUWsubfc+EkrT7/DtNCWQnCfMI4r5PC+tZpBKQSSvSluZ
	 E3o6VghY/Gn9FjVrXezGDBMCmy3DxaRC1rJe6PtFSe4C9Pggn1KQusZlAmsP2AwXpsYQm
	 ODxTjvgn5s/TSwY9I01QyyI26OwHK4QN0EKO6JU4o9A3mc60R6NAHjE8ia5zYgHyacsIP
	 NMysb9434nIoabxYL3KmFgs7mWv0pm/xVNPTXMUP7O61N65Nm4TNDaqfH5c3v6FPnBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=uIUYttPE;
	arc=none smtp.remote-ip=217.72.192.75
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA42606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 21:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=uIUYttPE
DKIM2-Signature:  i=1; m=1; t=1796591965;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:c/kBYfJV9rTBcqOe1U63p0MxS2sK
   gPONY+UdF6PYoW3m8JhtPCZLaifcYkAhP5nrb+tOFSRh0uaFQnHrylUrTy5pb37GjeVxWsKmcH3
   jUNhWuBrJ8JCKDWSv9c1H6/8RFhmmDsMxUG37H9Da9oJ4jX1E3+lRcUjskPKeXmyvqLnd+rKkbX
   sSufuZfFBz2aDNyWT8+pRU2Eg7nDO/13oJNMvvmfSmQoqy95AGmRDqdyZCyBxasJYCMngwqVtmh
   fgDP/tCd1ts2vBXIKmQIWGwLygP9reFXsMhZPrfC+egXxjQes3E0oi3Y2VNbuBjMo3xvUrEXJw4
   Nidy9oK4EOnJlw==;
Message-Instance:  m=1;
 h=sha256:
   UyYAeBqAQdeM4kT0MoZHt7rgk6HgKRfRkva1pnk6rVw=:
   SoTNmxiLaT7IriHmZZeF20IAvxWBuYWdkkbmpLa03l0=,
  sha512:
   NIoy2k7wam8vK8ZE/oqI6dvuiukbeaVAbSe7t6k9QgCssdo5/ka3l+ShVCUPqMNbZ9l95A8TcEFuWbsF6iKFMQ==:
   s/eVFuysl1OuvlGQQft3Y6yUEXFEBDaM41VPCT+ATOE3OAd/hknsNitr53HP3RSkbYEVAdy4LuocptDenf1pcA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796591965; x=1797196765;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=SoTNmxiLaT7IriHmZZeF20IAvxWBuYWdkkbmpLa03l0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=uIUYttPEVpIPbjtsRx//De9rZo9nR858/kqg+NUTVR7Hn08Ie2ZAqSKwlXkbRfkB
	 ON0mf/pkQzlOfM4F5nhGsEunGuj0Gcq8/xC22zrZPQVECtJY6CZ63LHhS8dKmd3cM
	 tbA6f9Ad90OasXKmIeIcuTSc+9KfmOfdfMZ66QzPvaJ5QdEZqcaq5ksVy3aG05ifB
	 ZVX7wpsHw+h3/N5AA2CEqGHMEpEqilgEBO0sXvvv02Asc7pAeF2tAK2nF6AV3WAHO
	 N4y0cGtOUtVEnP1SWjY/udsUjPsLeHxl3qF8QIr3Uv+Ii8+KVFwNSKbHRc/9CCxeM
	 xeFXyWNVZlodlX01+A==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1N94qX-1yUVIZ383r-00rBf0; Sun, 06
 Dec 2026 22:19:24 +0100
Message-ID: <8f70f73c-2b9d-45e2-adf7-640eac24367f@oldschoolsolutions.biz>
Date: Sun, 6 Dec 2026 22:19:23 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: gcc-sc8280xp: Allow PCIe GDSCs to power off
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org
References: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
 <sashiko-outbox-252859@kernel.org>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <sashiko-outbox-252859@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:cdRX10cXQVuMFm2pxsmpFSUbFO6SPQm+bYnD1qwY3ziithIKpIh
 De99vV1jPgoHeJYewi4J7K+V5hju9nlMANPf9YDUCRi0Qzg3A60dbHSbL4LhzWUoJXgPQ8y
 81Ubs8IPd0L7tyC87oZGwX5+MEAkwZp2StMuwIUAzfifgMldx/USAmgDOzpn+jRSuzL1wcU
 8KluOpSR/TZJ2RkUl8FKg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OSRJ+qbMkho=;to8LxB3/VCpe7+IFM2xQggNOsRq
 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

Hi Sashiko,

On 12/6/26 22:02, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Can switching the five SC8280XP PCIe GDSCs to PWRSTS_OFF_ON power off an
> active PCIe host and QMP PHY during system suspend?

Of course it can. But that would be quite the bug. That's where the=20
whole power management engine comes in. Bug-free, of course. This patch=20
is part of a series, split out by subsystem. [1] The purpose is to=20
suspend s2idle sleep on sc8280xp, tested on X13s.

[1]:=20
https://github.com/jglathe/linux_ms_dev_kit/commits/jg/sc8280xp_sleep_audi=
t

with best regards

Jens





