Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104938;
	b=dWowXac2CAYj84xWD5vEf4Z8db9/O9BUJJa7JWRz0fTLrNBFozqmUcC0r1GyBvnUAPnK
	 U98TKxegxjuZIpry1s6JZjZQxvVaziQ311IZEd6d957ZRwEn67ZyIbZ3Qa0KxxPQVWsrj
	 haTYfBivSajFUQTItRU7TVa7vNeioA1GS2eti2nucirt+tAKk7hoLq3HP02neoC2LWL6G
	 CQatgWOL2kZYSRD/+KPfVSmg3y8B6vvwWMUHIgiBR5y1GMEmTFLmW8eOKnKtY0rP9333p
	 Qhwxf8hPwMrm0ZRGHrUxsNjZX42f/O8iQbKX06mrnUwOqBRsialEV4xSWLs8PpcwHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104938;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=40sponzbQIlqpiuUYhvulfFMpo07TbiY0koElqoq6Jw=;
	b=sUw134d0S/GufQVUOxttXpCyG5eVYq84WviUDv5QT11Eqii4KcVZS4igAK3LekApX4cO
	 ecvC2gynm67Xra8VddHQMWqZZYEaFUP98Zm9VU/r8n2mI0yBQ8ZmIIzDrpOKXgSxd6fsX
	 3xnDvcR+0p+LewmfQKFxt3Cy801OlAlAvsImyxDARwWKL06wjHb/9Ajc8zIZvw8kxn0Mb
	 S3t2h0bhEtjuOE2TKSK8bbBp98QQlLiciByjkrquwKkXoOTNDbG1dEfJEBibtnrhZ4dx2
	 p5G0/Zve0mgm/2rUvzvTc/yaNXx1FPB2i7UZj0+nDKvNTTEXvKF/GW8tRotNbyPK7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=UB4eGxeY;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825DB606A329
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 19:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=UB4eGxeY
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id cQvZxxjRVAR1icT5VxEBZT; Sat, 12 Dec 2026 19:48:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cT5UxIlKJdTimcT5Vx1vQd; Sat, 12 Dec 2026 19:48:57 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1da529
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=VwQbUJbxAAAA:8 a=RW233cgQyt9mRvBOZSIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=40sponzbQIlqpiuUYhvulfFMpo07TbiY0koElqoq6Jw=; b=UB4eGxeYo/81
	4i5Nq1nXvD7ZTMeL14J7J8p2mpvHHA/25bFaRqbEoV11Smt/Mes68I7QZX+JYn++T5pZ+fvjlM7qj
	CZYOi9UM9Ki1IGbrUJA54FRDOE5MO+zzQyESnqA/PJtCxT3JEez1V6cIBduT5dg6ALPcdCNWbazOX
	Z+lnfk/hEE4jRiML2j100lrDMkg5WI5ajj9MF4iG+tIkzOdOGLnFeaXgeNEe6ogC8OMm0sbNbnNVu
	+zHD41YyNZaGY/OEzq29GqiOcw+kgnEe3B5LlJ1j/aZvswOO9Eav3WOpdXKdbEJJDOBCgcA4GqfxF
	owh8LssYqYqiEO5LcWu6xg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33204)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcT5U-00000002T4B-2snc;
	Sun, 13 Dec 2026 01:18:56 +0530
Message-ID: <22b52b80-4a95-478d-8f09-879093a33a53@roeck-us.net>
Date: Sat, 12 Dec 2026 11:48:55 -0800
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
Subject: Re: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog driver
To: David Yang <mmyangfl@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-3-mmyangfl@gmail.com>
 <sashiko-outbox-264713@kernel.org>
 <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
 <CAAXyoMOgxv8=kVjs8v0KFT-nDiF3aTWYyjKnR=H1rbzm4Y91fw@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CAAXyoMOgxv8=kVjs8v0KFT-nDiF3aTWYyjKnR=H1rbzm4Y91fw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcT5U-00000002T4B-2snc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:33204
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEJc6vH9Af+0YtPVC+XGmZrYmNhgnxc9gssS6fkaQ1rvLWX80Rx2isF7HW/u6qxG3zJlD/jKyryDEntgnjYN47I8ke7N5axa4H7rkWH36sQcJ294f1XA
 p731O1wMcCCwLaP2XKIArI503dkvoyTxz+IATYtQ43mfJIlOfYnLD6GosmL5+OQ8/L+RM6G8VsrPWbi+PRA8gUDq6o4MlRm7NpvI4zGhVj2WjPJnq9qnKz80

On 12/12/26 11:35, David Yang wrote:
> On Sun, Dec 13, 2026 at 2:33 AM Guenter Roeck <linux@roeck-us.net> wrote:
>>
>> On 12/11/26 15:00, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 5 potential
>>> issues to consider:
>>> - [Medium] watchdog: histb: rollover race in histb_wdt_get_timeleft()
>>> - [Medium] watchdog: histb: clk_enable() in atomic histb_wdt_restart()
>>>     risks deadlock
>>> - [Medium] watchdog: histb: clk_unprepare() on enabled clock during
>>>     nowayout unbind
>>> - [Medium] watchdog: histb: double clk_disable() in histb_wdt_stop()
>>>     during reboot
>>> - [Medium] watchdog: histb: TOCTOU race re-arms watchdog in
>>>     histb_wdt_set_timeout()
>>> --
>>>
>>
>> Too many issues reported by Sashiko for me to even look at details.
>> Please evaluate and fix, or explain as comments in the code why the
>> problems don't apply.
>>
>> Also, please consider using a less generic name for the series.
>> "STB" is way too generic, and the devicetree patches suggest that this
>> applies to a specific Hisilicon chip, not to all Set-Top-Boxes (assuming
>> that is what "STB" is supposed to mean).
>>
>> Thanks,
>> Guenter
>>
> 
> It actually applies to all Set-Top-Boxes, only the devicetree is
> trimmed to one chip per request.


Please consider the same request made for the watchdog driver.
Driver names should reflect chips, not a generic group of devices.

Thanks,
Guenter

