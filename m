Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588336;
	b=DAwkPA3HSbzVj6JYyT4b2qONWTOzRvotpfepCU1+IkqC6g0nv+PholQbA2aR0q/ZrjsL
	 YOokBlIo0FTbPTWQNceMRZmP5PI8g2MxsdMvpJJds2Bu39NwW+Cg+Nj3//G/YFuaQjnjE
	 Kq7rBBre091KyqK9T2RcJFn3vWwnt8mK37BM0UJ3MWZfQZTVWen4GuJ4eBGeis8R2hFvV
	 o4tQ4FfUUz6ai5diEd9W8LwXAWjvKTjFCFQG5tAev/DRZfgsPlLxR43VpVeSDW2yh5E3t
	 YOJ1evXfFu35etSnomZ8iSKZnWXNBOqFOfr6VXIsnLMAYU3sUji3y7FluvBKTsy/YZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
	b=R1DpGATepYISaWy5IEIEnj19aYDnwywUSwuYGMnHEShDZKRCt3RKXLfl78ozWmQE5rry
	 0vMfIQgw7q3W5uWB0WbjUiPHPmbAc1K0GkwDx9n+GRht95ddwXkfE7zqMkaDf05Lo1+Hn
	 8sJdUKxsz2ghOOPJwR0fnUNoZ/5XATIGTcJ5vFmrixhHuSsH6kSJ4M85EokYQxigoUHVW
	 KxgEACDP4PfWOzK2SZrX4RWu98v0z9teZjLlmsKjD2NtkJMKTEIOSeeE+3mkcAa0z6kMg
	 KDxci9I54GuwiD1y+4ihznupxL3Ls43B0/fWnsWJMT/Eoru+2yXoqM0dD+YqxkL+F2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF+4yfqh;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD08606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 10:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD08606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF+4yfqh
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so13804945e9.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588334; x=1798193134; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
        b=wF+4yfqhJSIR4eBfcjygdnh7KUW1pwPL4f574exl//VK4yct6Kaaen3UZN1vW2OyIW
         8TBI3jbflDHc54QzLDn/RqmNennziqtaMHMvCmXlnE5VxlGBcCk/1gnEKsWNPrMvbEzm
         BAEng2ZNnsTY986Ii1mpEwqu1pl6bHSZ+DZ9rlzV5pYo4iMfJyOFKCSSV7cya0GVtgME
         l2Mh/YbbcL8tdobg4y6PP/Vyj2TvpNOQ8tLXC349ruGRqhmSWszfHtZD3xvQB3+HflUy
         piP48fwsRXLiroov49WxfF/+T5KgLtijJrQV6IioBxHBGr5Kc0FHWne73Bdvtiafa4Y3
         Rzbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588334; x=1798193134;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
        b=HVH/GN3i3hd9wQtMiE6ojKLJzJJwZoeccqY7fJl5+5P30kokDVXFNllLFGS5Y6+SmS
         pmCMyvsS4C3Co26Fh4fUAcTEgsbvXfP2Mz13Lhlm8SuGZh7X5Al1UKoDy9T8GrIR8KLF
         TCN6TZzg+YI9B9TTivmY1BI3Dn4cclMMo1cyrCHBRUAV5/Eem9VagXs1C1Ts6YRbtqLW
         rYY6gLLysRn0Cqi0g3K4f7seSwxWI3Qsn0hGCqPlz9rSDwN+scb5Nosd8LvCf8L1y3vn
         l6RpLF1aUFcUa3WzrKvHcyep94/qiieFSNLajRvKM3zKJcc70s/NAdjn7Cpc8sLhuXhX
         0U7g==
X-Forwarded-Encrypted: i=1; AL+hErFe6tuRnzRjo4Cgkj2Pglx4jA7+aXEDjyYsrdat9Z18L+GqltJ/ZvD97DX7ULVs0dwXh3vVfbdEToQdif12Rgs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGyxqfeiCLyDTFqLcN1RxoAZf1dAjNDsIQ73qYwUQkcPoWqZVcA
	JdXMnAlOvEkvv77W6OCYMBh002TWQnL+YujjcxD5K6Bcl2QzvfUyLAJ4
X-Gm-Gg: AZFdTZf3Fu8NQykqPqRn4B7cQPRiblUuJWML8MUM8cpPmdSqnImyMv9doswRrJK/B7L
	6F9589gyaXuCfYFSg1laitMT/7y4oijPDmRjb8QEjbJv8SraLKN+F/jKBiPBsZhQdo/K2IgQRYj
	d73Kt4HTTMF3oIKKoKCaDFpZss5FzQ1CFfwOvsTNJ+V3ACKHBUOz5bhTTCo1ZC1Lzh1btxdBy4D
	29TXY+2poUdhzOxGsVOolDTseZnL/7TuGwRwKIqcyAdgUwJV3DzqDXJiF7hfm4fF0283Er5xdPi
	dXYyvXVALHiYfFWttQdXZClaCDi1siZpka1TC9KaLWQL8d/L9jsi60tZLKuGIToiWycJHI2GnZd
	oQEBWGAVp8uouUGuCTazhaUJ8OmcmEP5OShXS5DWMlsl+mi2QHUf7sN8HQSS0Yw+LmGp0DAPDHO
	LKAm9SMrleHX+9WpoNQcqsT2826lymfr1ykyrPYlBiCx2SiIYOfyNRFOqUCmCRMr7LPrUPs83Cy
	RnPTlkyC9fXK/mXm0fvDtGhaKhJibomadnJPctMH6C4L2S4+bjATh2of4Nq46anCHTJoI8AsidR
	ulpXZKQGsGxSdsMi0l+92fH0NTG0ZkKSicbP8CpyuFrfpXjkQyOXRWvc7JEO2UvNsHWVW40ja7z
	4+RV5eTM=
X-Received: by 2002:a05:600c:3b93:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd9e1267c3mr66024655e9.32.1797588334307;
        Fri, 18 Dec 2026 02:05:34 -0800 (PST)
Received: from foxbook (bey248.neoplus.adsl.tpnet.pl. [83.28.36.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm42032365e9.2.2026.12.18.02.05.33
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 02:05:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:05:41 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Charles Yeh <charlesyeh522@gmail.com>, johan@kernel.org,
 gregkh@linuxfoundation.org
Cc: "Yeh.Charles =?UTF-8?B?W+iRieamrumRq10=?="
 <charles-yeh@prolific.com.tw>, sashiko-reviews@lists.linux.dev,
 linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at
 1.5 Mbps
Message-ID: <20261218110541.143cc6ec.michal.pecio@gmail.com>
In-Reply-To: <CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
References: <20261207115609.384-1-charlesyeh522@gmail.com>
	<sashiko-outbox-253985@kernel.org>
	<CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
	<20261217002821.6c89442a.michal.pecio@gmail.com>
	<CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 12:29:17 +0800, Charles Yeh wrote:
> First, I would like to clarify that I am an R&D engineer at Prolific
> Technology.

Thank you, that's good to know.

> Reproducing this issue requires a specific MCU, a specific USB hub
> (VID: 05E3, PID: 0610), and a specific firmware update application
> running at 1500000 baud. The issue is only observed after 2-3 days
> of continuous stress testing.
> 
> The stress test procedure is as follows:
> 
> 1. Open the serial port and set the baud rate to 1500000.
> 2. Update the MCU with a test firmware image of approximately 2 MB.
> 3. Wait for the firmware update to complete.
> 4. Close the serial port.
> 5. Wait for 60 seconds.
> 6. Repeat steps 1 through 5.

That's very specific, but considering the nature of the issue (below)
I suspect other workloads could be affected, we just don't konw.

0503:0610 appears to be a popular USB 3.0 hub IC from Genesys Logic:

http://linux-hardware.org/?id=usb:05e3-0610

> During step 2, a USB protocol analyzer is placed between the USB hub
> and the HXN device.
> 
> The following USB bulk-out (host -> device) DATA packet payload sizes
> are normally observed:
> 
>     64, 64, 64, 64, 64, 64, ...
> 
> When the issue occurs, the USB protocol analyzer shows an abnormal
> bulk-out (host -> device) DATA packet with a payload of 65 bytes
> among the normal 64-byte DATA packets, for example:
> 
>     64, 64, 64, 64, 65, 64, 64, 64, 64, 64, ...

If this anomaly isn't preceded by some USB 2.0 spec violation by the
PL2303HXN device, it looks like there is a bug in the hub's transaction
translator (which directly originates those packets) or the host.

You make no mention of host controllers involved, but I suspect that
common desktop controllers have been used, possibly several different
types, which would point to the hub.

This can be confirmed by placing another analyzer upstream of the hub
and observing no bad packets (see USB 2.0 spec 11.17 - there is 1:1
relation between high-speed and full-speed packets). And honestly, if
that's the case, affected customers should blame Genesys not Prolific
and notify their Genesys support if possible.

> The following test results are currently known:
> 
> A: Specific firmware update application (1500000 baud)
>    + specific USB hub
>    + specific MCU
>    Result: The issue was observed.
> 
> B: Specific firmware update application at baud rates other than
>    1500000 (e.g. 1000000, 1400000, 1600000, 2000000, 6000000,
>    or 12000000 baud)
>    + specific USB hub
>    + specific MCU
>    Result: The issue was not observed.
> 
> C: Specific firmware update application (1500000 baud)
>    + a different USB hub
>    + specific MCU
>    Result: The issue was not observed.
> 
> D: Similar general-purpose application (1500000 baud)
>    + specific USB hub
>    Result: The issue was not observed.
> 
> E: Specific firmware update application (1500000 baud)
>    + specific USB hub
>    + a different MCU
>    Result: The issue was not observed.
> 
> As shown by the above test results, using the specific USB hub
> (VID: 05E3, PID: 0610) at 1500000 baud alone is not sufficient
> to reproduce the issue. The issue was not observed even after
> one month of continuous stress testing without the full set of
> reproduction conditions.

Hmm, what about other Prolific devices under the same conditions?

> The issue was first reported by the customer approximately two years
> ago in their Windows application.
> 
> After modifying the Windows driver to reduce the maximum bulk-out
> payload size from 64 bytes to 60 bytes, the customer performed
> continuous stress testing for one month without observing the
> issue again.
> 
> Furthermore, the customer's customers have not reported any related
> issues during the past two years.
> 
> The customer and their customers have now encountered the same issue
> on Linux. The customer therefore requested that the same workaround
> used in the Windows driver be applied to the Linux driver, reducing
> the maximum bulk-out payload size from 64 bytes to 60 bytes.
> 
> Before submitting this patch, we provided the same patch to the
> customer for validation. The customer performed continuous stress
> testing on Linux for one month without observing the issue again.
> 
> Regarding the potential reduction in throughput, both the customer
> and Prolific evaluated the transfer performance before and after
> the modification, on Windows two years ago and on Linux recently.
> 
> The evaluations were performed using USB protocol analyzers and
> statistical comparisons of the time required to complete each
> firmware update cycle (steps 1 through 4 of the stress test
> procedure).
> 
> The results showed that the reduction in transfer performance
> was negligible.

Well, putting this in the kernel is for Johan and Greg to decide.
I have readded them now, becaues it seems the review bot has dropped
them from this subthread.

Regards,
Michal
