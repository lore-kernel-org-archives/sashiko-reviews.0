Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437506;
	b=1F/9yuYcN04baNLN5f7TbeSYPMREBhNbIkphKQa7zjKEwXFU2nzMoLqsx85dJapTcacJ
	 AaV6Mox/syGa1M+1NwpwDJMuuzQlgOFe9VfNj/KxDmma3+oI6DpDN6+hw7qU+wnmqx8xs
	 AZWM66hpBQ/Nm7mXPJV01Nct9UnMHii1+zmsfjKEdV2+/4sH3NR09W/G2yQURCEUBALzP
	 AxFaC6YtJ+i+DjzmfTHwhutAe7lYGNTSOlJ2B9yhsbw2XCaUFnZZmu84IcF0zml7KnGVO
	 8JQy+zKAdrT3dY+pG5UupozzcH4WUIx2EPFnijNXm64Br6894KWqInLdYYUZwMKHBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437506;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lYHgWeMApqlXk7lu1Bt0APZgM3vTZn4aQ/XEc7wcc3U=;
	b=vx5PRdksIIlHtZ4FTUR9wOebbpzsYIJKBRmMUC8dG2RZuM0X/MsFisGS2yaTd0kBhkxQ
	 uvhSYQKpwlvVydY4POxKAiH9cwCROCWnZghjnRFUGRIaaXnkT47nmLxMCFtdmTHjw1o4h
	 fdYiZzpUuX53MnGcvuGC3/aSoc6woQSPZ7FnViI155/8VV0zquUuiCW3B/37JIu+MQ5uE
	 fL3GwEO7MxyHxtomhm80rljakSwH36KSq/7Q26jACs9N/v5OuC//QAzW83pv2vuUClD18
	 eTuNSQbu4fM47dEjA6sj2GNzV4ECGIqPI+9GUax+VOW6oqr/HB4IEbrGmTY9e67UV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQsRqeq4;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E0B606A321
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQsRqeq4
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=KNgDh3Gtb8dTMV6v54XrP+KIlXv0PcN4jvnwV0X8xv0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797437502; v=1; x=1798042302;
 b=DQsRqeq4/IXyqqcuh4hrUMDRxi1tcjaNqWmSf8eLZFcHkyTCcrx+C3ZsmOKdJYks0YK6KKpY
 YPFIWqR7p/P+o+Ou6nnJuM9/sM6rrB2FK4ywqQMghflb3tLMyUabOgmeKBg/XI8i7jTogwJpQHI
 n9Pb9V50T9MACFgORVwuxmNA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4a75c5efcec6cab6;
	Wed, 16 Dec 2026 16:11:42 +0000
X-Mizu-Trace-ID: 4a75c5efcec6cab6
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 00:11:37 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v3 0/4] Add Raspberry Pi RP1 ADC support
Message-ID: <20261216235855.9f16@ccyhp.duckdns.org>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <sashiko-outbox-269111@kernel.org>
 <b28c77bd-973f-4f9e-9c16-0e84e3836c15@roeck-us.net>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b28c77bd-973f-4f9e-9c16-0e84e3836c15@roeck-us.net>

Hi Guenter,

On Mon, Dec 14, 2026 at 10:14:03AM -0800, Guenter Roeck wrote:
> On 12/14/26 09:07, sashiko-bot@kernel.org wrote:
> > Sashiko has finished reviewing this 4-patch series:
> > 
> > - Patches 3 and 4: no issues found.
> > - Patch 1 ("dt-bindings: hwmon: Add Raspberry Pi RP1 ADC"): 1 potential
> >    issue (1 Low)
> > - Patch 2 ("hwmon: Add Raspberry Pi RP1 ADC driver"): 1 potential issue
> >    (1 Low)
> > 
> > Detailed reviews have been sent as separate replies to patches 1 and 2.
> > 
> Both issues seem real to me. For the driver concern, if the current
> divisor is correct, please add a comment into te code explaining it.

Sashiko is right, the divisor is not correct. One LSB of a 12-bit ADC
is vref / 4096, and the RPi examples for the RP2040 ADC, which has the
same registers and temperature formula, also scale by 3.3 V / 4096 [1].

Will fix both in v4, thanks.

[1] https://github.com/raspberrypi/pico-examples/blob/master/adc/onboard_temperature/onboard_temperature.c

-- 
Cheers,
Cheng-Yang
