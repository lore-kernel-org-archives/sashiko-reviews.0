Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463694;
	b=li+TLm0RpN8oMM/j2w615PJPVX9ZlXUd7SFJ0PS1BQPyumnosULxH+JrcG7Xpq08GuEl
	 ZoN5uZMOLXeGsXGGOdEKJkXVczwVNe10qyXP8cXJNfhn0oWgeBs6BWu6sox+utO1rSJBq
	 6EMnmUIjtcBnu+D/z9n209GY0B3lsO4oJhnYfWAqiY5VNHPUKtJu6rzIb3XFOJ01lqZZs
	 ECditZ54NpYIe3i9E2DP2KIrL5983d10wMnVr9GElUJbtYkE2HD629PzrgZ4DJxeKa5GN
	 wTgjZBCC95xVvWYPbAQPkFU7fS4+Dz60UeYrKFQV/+xPrkbfTXxne2Mp8j6ZVz35hoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
	b=lj3BOiPDR926qA0ymm0AtGpe1QgTxbz9LFIUuo1rak9+MlKfL5HQR0XuQ9CJNESe3CIH
	 vls4baeJHGHw0OyNYiAjpxPr2jGJnTpBFVbtqwsLvRIQGKLL+4MV1vVOd5A4hNe5UufUN
	 dVTS8MXfsZcmWcPUO3F7jSw2z4TPjVaxNixq9a6eHfD+xd2z0EJ1KA4DHXndWHSGzxRX6
	 NCLT7eqsqUdWhbrJ4NYvqrCHgBAlNPVtYwa8ZPuKWf3iEMtEbivLubPsAo6/YGywPvZhQ
	 7EcTwoPL4BIaBj/9/qTRfbXEkXwRdV0KYgBqkcGrjtWPNXAgjItzNbNL4/w/XYjazJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhABxoYe;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E446606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E446606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhABxoYe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso1485555e9.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463693; x=1798068493; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
        b=OhABxoYe7B84hWCrT6z73aPWj0zUTblG4AYVAxPjjKoN17WzubdjYnL6s5SPK2hjS5
         4TtQKiLLhAMtbgSUo6e1DMB3iZpbOdASVdIc9ZwcwEASo2dcQUJmCG75BHgbjrNDMJDf
         gC0Gr9Wu+XmUL2Hiw0ZwDr3THKI2yHQTmboVfP/rt0bex8yeIeAyNUkNenU0yJLx4Q+N
         O/bCetSCZcimzugk+cIsoPM9vMd7nSpwE7hKmXVtlW9b5SbJXfX9CB+evGnUqeIeZez9
         15Wd/LQCI7VkK/T7euQAyM59Bh9Vi7ckIwksYIiYHMxqimO+HYWZHwD6UtZXCxyJFIrH
         TM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463693; x=1798068493;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
        b=gz7bWswo/UGC0Bm458+MKg1d2Lw5NvqU9UPTxLK6Rl/lILird2I7CK9Yi7u/Zfyxy6
         /XpiySLJXG3n5KvXR6WpBGhAKIEkaHvw/Kwt8zH7KUA+xPPzAf2i0iQBEyMX5p2PNXvC
         JAYFO8Sitddp5YSdrI77AVQRM1SrBUzQQOCyVz1NhT2NrlA4z+UrBhmKlG+/WYrN5CJZ
         113cGx/40j34pD9RZMOdftR2KcfbWI40e3kqks57gADdJ85eYO4zcS/aszMLjlPf+Ldc
         HLk4Nx+FjiQpqBui4xOKgV9oswmtOW5M7n0EiZiJraTmUqR+8bto8MaS1W51OSAAnB5X
         49JQ==
X-Gm-Message-State: AB4q+uFa7EvhXPTvwA9ZCTUJ0Pe3+wYxeCCuh7P3lBxhhSbjqixp6nov
	xF/W5/cYWfjcUP4O7Zar6WsOwgKdc2HeA7SGB3VDa2Pn7rEXRlRQHJkJ
X-Gm-Gg: AZFdTZeKJtO5INMHTASJUYhrGfvM01cZCsrElxyKbhf6Ef3B7KVfR7sTydBztt2bQVz
	rC/DCpaUXiD9oorV1V5MY5asyAyrKyiWD3SYHz+Z+luc6GiMAVxNLl25bSaeaICQ7LePaqbSugB
	q9EEXfbRF4ZB3FIB2JHu0jzJG5kzhTmj+EQiFzvwJOeo/FRV6oA5BjSC4yF2OrsuobB4Nqb1Ifh
	JdIdo/xKLVIln8aOQannOaJKkly/0inaVcRDW5I7rZc/6TlVDL6J+pVfWcXVo9YMdI6tW+ETb25
	4Y4r7dYebFpxpzQFsYfC3lXHOEPYGEqzC4iDKoewqWl0M1xlz0A1XVhZL78q2l4gwzBjSpX686c
	gcMxf9jVYfXztBpcipVjetc247IJXabD11OzY4uhGR82haGRjvuHRPwcLMWnDZu1RncywvqqmqS
	0D7/NfyDSHKBFaCa1EQl269DVzej7SBCZs1OzVVOYre6eK60k2CeAhFyqvEb0Vzard5Iv9jP9NU
	LMXoIU7VJBvi2j8O2qZgzoXOIOIloYzl2djBOlVSRRTlU+tLhJ0F593r1QX68ZPa0hDHQFyRtF/
	Eg7VlY/8eZT/0IMLdfV6nasioZ35wVjunM2cccfLsFYVsWR2Ica5PztRDMeLOnU=
X-Received: by 2002:a05:600d:8:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bd9e0db79cmr78075e9.32.1797463692548;
        Wed, 16 Dec 2026 15:28:12 -0800 (PST)
Received: from foxbook (bfj121.neoplus.adsl.tpnet.pl. [83.28.47.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm231224035e9.4.2026.12.16.15.28.11
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 16 Dec 2026 15:28:12 -0800 (PST)
Date: Thu, 17 Dec 2026 00:28:21 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Charles Yeh <charlesyeh522@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at
 1.5 Mbps
Message-ID: <20261217002821.6c89442a.michal.pecio@gmail.com>
In-Reply-To: <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
References: <20261207115609.384-1-charlesyeh522@gmail.com>
	<sashiko-outbox-253985@kernel.org>
	<CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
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

Hi,

I'm not the pl2303 maintainer, but I think that some information about
the bug and its impact would be in order if you want a change there.

On Wed, 16 Dec 2026 18:48:32 +0800, Charles Yeh wrote:
> The original issue was reported by a customer using PL2303 HXN devices
> at 1500000 baud with certain USB hubs.

Why 1500000 baud? Are other rates known to work properly?

Any chancee you can disclose what are those "certain" hubs?

> Although the bulk-out endpoint has a wMaxPacketSize of 64 bytes,
> occasional abnormal 65-byte USB data packets were observed during
> transmission, resulting in data corruption.
> 
> Both the customer and Prolific independently captured and confirmed
> these individual 65-byte USB data packets on the USB bus using USB
> protocol analyzers.
> 
> Normal packet sequence:
>     64, 64, 64, 64, ...
> 
> Abnormal packet sequence:
>     64, 64, 65, 64, ...
> 
> After limiting the bulk-out payload to 60 bytes:
>     60, 60, 60, 60, ...
> 
> The abnormal 65-byte packets were no longer observed.

At which place are the abnormal packets observed, what is sending them
and in which direction? Is the OUT endpoint causing the device to send
wrong IN packets, or is the host sending them or perhaps the hub?

> This workaround was implemented in the Prolific Windows driver at
> least two years ago and was tested and validated by both the customer
> and Prolific using HXN devices at 1500000 baud.

Is this a silicon erratum acknowledged by Prolific?
Do they believe it to be unique to HXN and 1.5Mbaud specifically?

Has the proposed patch been tested on affected systems?

> Both parties evaluated the throughput before and after the
> modification using USB protocol analyzers and actual data transfer
> time measurements. The results confirmed that the throughput
> reduction was negligible.

It may be OK if enough URBs are submitted in advance, but the Linux
driver only submits two AFAIK, which is less than 1ms worth of queued
data at this line speed and URB size. Seems potentially sensivite.

Regards,
Michal
