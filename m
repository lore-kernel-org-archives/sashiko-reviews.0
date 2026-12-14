Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209386;
	b=LcgGP+8iau50xy09PUfNVzQYsv4vBqdCv3tCOqaxiEj5iYmgCKc7FducNUzrrrO3ryo8
	 ic12KEGwzu6/F+ar7ujH8d2HK6gPmmkeD9QFkBrtt34cWXiT5P8cODU90e9aLFdJUzAgZ
	 oz3T3pSwApXy5QTYRimGrUT5J6uLetbor6d2KnnS00OtYpSdBOj2vrLow4uoScpMbBg0L
	 oBfkXGVlA4RQfeN4rS8Cansm1RSywFBe+uMbuHtCp5RE/Lhr3nzbJW3yK2KnCNG2N4axC
	 UMZaTkgUzEYXOQvnviTw/K2w50YiELTzPR7MsRskcePQw8Xuxmdpw7O+LWgQeYa8FXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
	b=DdzkJjB1rc2Jiz5/MEDtRolSAYAivKpNKYraHlsI5U5GwVu4ve1qHqeXYUHPwBwJGR4A
	 xATAy8yAeyQPefo/naUFHWPZAQMCa5sDmY0SVkcHgEuFeJQ9Sogkqxpc89esaJ7iE09/u
	 C53X9/Tmjo2qv7/cbstMrRp5f12kr8Hp7zXHXT0XBglWgpcWAGQKpPDQMVqeTpRr+kZGd
	 hJS+ErrsPZ1+T70zmV2wlcmyhUklFCpNU+zyCx6OEGWVct55g1N2JGhRHoLz9vu13ukyR
	 b8CtB5rlVJ09mb9RKlZBmAsMqg2XPQoyJ3dUoJgtge1zZnwFpV3GpOOoDra1As9THdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2AHq97d;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435AC606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 00:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435AC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2AHq97d
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso14763475ad.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 16:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209385; x=1797814185; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
        b=A2AHq97daNWM6/mLZQYh0qVmblhZFHgHoisRsuImStwyciR9q/KsbCJDDeTJxdU0XX
         gxDyyqowRrdlk21lGiwHxuNg4aevbKjvjatGzNO2TqyPOZmhmINB1OmlQEvIAxg5KPo/
         qSlv9eusez1I03L5ZaBIacB5OI/G6ykrj59zGxHekrsgZOwNtO+86aBulO7NeolkyjUt
         bGGBpniTlU/LcUCEHpE7noWSV9FqLAAAaDaIY5U2YMQlHGO5dk7BbGXTchlmFau0CTqU
         CKnJOjPRlJGuoetYQ8EY3IJ7nFLTnLg2D1WvtFJJNIY2cwYyL8oQJ/F401Xt8p6Rm2DO
         mzGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209385; x=1797814185;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
        b=nRLuUW3qHNR/a0D7Xhm3bj4jMqW/gIT/QqH1cM4dAaQz7hlqcjv0WstT5a4FDVASOU
         do5mcOOyrDZjUs52accRamedTUwcDjdc+jzpReufTuEp+mEyBVWNvSoADzULHFDnkpNn
         U9cx1VtoexyRFYDQFCZI7oLhkOziWeZ2GFfHygIlFzTTB2Mnr/0vJ8l9eSYo22ELYrjH
         MJf8Z5RXKtRsCnBIDfPrnRQq+awK4Rnzq3jT/iTXx9FMzXhBUKUxMSqCigzn4WFlMKro
         6rZ9St18XnjkD6fSEYN+60iQdxPqG8vZbKMQ/ej8LvKlH1XTLMSJ1NE0CvdVJdGCzp2J
         nAOg==
X-Gm-Message-State: AB4q+uFNfDA0mR06wFcTJz616gBd2lnRbqmjdKremm3w0nP34a+2gz8V
	ufdL+/9yJfeqcXH+odPDapm+Tv8DqWsGCLKVqRtBXZptg79XkyM/oYflt13CIITba/I=
X-Gm-Gg: AZFdTZci9Wyn9VRxuptjs16JpgnlCk+0OAWB6I7To+YbAiC0LpsMy9ISi+MuckbK62m
	u1EY1ZqJnOJgYuu1So2bDCiPXpOEKewuQC5erTBd2i8go5Lcas2fF++7U5QL3XqkMr9z7jMUt2M
	iz3pN8voZHoxm51ATIAkRFr3unNr9zlQE/T7LQRIgOrDo1pwSMZLh8Rwxx3cyFinpn01X6urpWP
	uR2Ss/uCEEj38zlTb+KVllqoVIxL0Zw/CO7AVPFlU0zkTQDpZt9rxMAlaTq2r3TTc2ai8ZOcD3+
	hF0UGocEmhHVBo0Cc2HVOW4yledRy3RAOwl4JcNiTTFV4G8ukFqxKBMnrpn2kC3qPGexyaQ2naD
	qBXwW+3vkKaVC/d97rAY7+8HyH09oQpueAUME3w3XLf6f6zdaHdDHkqEnB54YzEbUuHBws2IUHi
	ATN178Fmh0LX/sqUmTywzQPXqsEncbWR7dh3Xobby7zxqP8h5QPEfYdlSZzpwzGi7fwYy1yp/F5
	KfMB7tG/R+k6igY5lYG3AKjVMS49aUR6lRt3GMThLYZH4D3iasFQ0yLmirv4+cU/MmOV0uqjinA
	+I1RuGMCMSF7/Mkyt3SxnNxrbMGoDS/dpOW2LX18ez1rAKI3wSqotdOMRymxWQwh7irIXKamwfv
	Cw2kgeLJyIcUHmSaopmekHzP1wacsIe8lLveM45QLAeHRfhff48V1QRzE
X-Received: by 2002:a17:902:e552:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f49acc3196mr36781885ad.24.1797209385401;
        Sun, 13 Dec 2026 16:49:45 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9cf9csm25429775ad.58.2026.12.13.16.49.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:49:45 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: gaokun: Forward HPD low on physical detach
In-Reply-To: <sashiko-outbox-266665@kernel.org>
References: <20261213085321.1636-1-getfeus@gmail.com> <sashiko-outbox-266665@kernel.org>
Date: Mon, 14 Dec 2026 09:49:42 +0900
Message-ID: <179720938258.24928.16748753497935693157@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Yes. I replayed a DP-to-USB transition against v2 with a mock bridge.
After reporting HPD high for DP, the driver received a USB-only
update with CC still attached and HPD low (09 19 -> 05 09 in the
EC's 0xd3 port data). It skipped the disconnect notification and
left hpd_connected set.

On a Huawei MateBook E Go I used an instrumented kernel with v2 and
a separate orientation change. I switched inputs on an LG monitor,
turned it off and on, and unplugged the DP end of the cable with
USB-C still attached. Of 21 right-port updates, only one selected
USB-only mode, before the first DP connection.

Unplugging at the monitor gave 09 09 (DP, HPD low). After reconnecting
and getting video back, unplugging at the laptop gave 02 00 (no CC,
no mux). The bridge received one disconnect in each case.

For v3 I'm looking at handling an explicit switch to USB-only and
checking what happens if a DP HPD-low report follows it. I'd like to
avoid sending a second disconnect for the same transition.

Thanks,
Lee Youngjoon
