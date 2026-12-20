Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743322;
	b=d8U2gJ/Yz1xENFot0GLEtW59fz0bYKQWIzzp0wMtRbaG3qH/OR2wH3rMDLvXkabFdkfY
	 JDvb78j8zTNzaJv6axYzLxGK6/fmJHqTjUA0iCz9EQkYnmG1s9hzCsxLUtgVZ0z0U8Ss1
	 /KvHNRlG+IKiGyhpU2U7z2HTas1uDStIQImrvPLHKoaDv3p8NiyCAofxGUtaDfQbeesYM
	 Z9EkOHbpZUVharXN7S5HKzuQ7zcSLf4hhjjdcTqjxoIOXd63gzClwt7Gu+AClVlUoKlCk
	 Pr4uszXY+fRVB14Rk490ROFhhCU/RiAAAMhDOHRivhQFoJTMviKm+xeoyu37J6/7WNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Qyzbkh37f0FbejR6/S4rXSH7xox1e0/Alm079s5N4DQ=;
	b=WsJqvq8eiPaqo0StLaGUuIS/ZTrRH+6q5TmP6FH4lSlImNyeXkfDy1nhDTEx2HZb1Ei0
	 2ZkgsFkZbrTskWmFsYfLkRNj6V7xiNGCNYFSeVQRm/wLq+GMH9gQFnYZFh6bw5O5nEtDv
	 nYxUOFoPOgA3g9YZN7avD1pVozClJ7Gt/oZXmD+ZRn9ZP57ZYWwStTEgjMJFB7wAX2Bki
	 PVEcxTZY31Iw5CJPoCOI9IIeNjQkfgbtbSrFfpb9m4u8fHwx+PHqC7132r62KhF/h8pcT
	 ztK4YSpl79OfUfeAYjewtJ8TX3YvsRUraCXbR2hre1b59y09v9nzuArzDahsLtk0zxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozUYSqa7;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F029A606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 05:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F029A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozUYSqa7
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39d5028deso2169699e87.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 21:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743320; x=1798348120; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qyzbkh37f0FbejR6/S4rXSH7xox1e0/Alm079s5N4DQ=;
        b=ozUYSqa7UjLD6cwKaB79YDrtadb+BQ+Jn9OeuL8bj+My2yLYmEaWgE/AKWClei9BXX
         zjHZg+6aFV6Q3US6AefaUiGnM2UVRQqp5PkbJEqjXMLT5YuCErheMrVE880L17Ai32a+
         czU4+4avXbl6/hmGE7vh8U75NpZ9nrNnki18h3Oe419K6HORfIEY3bWX+EchWmPEyXUu
         2Uq7bfTIfejQ2EaEUe8hA3KQSL23bPVEzOwWIbxCdG++r+NOQjXt2mMMjr8SOwOzg3ws
         yYsgswXgg7aGyFo6qFrTpum2YII4ukx/NHJ4U9IIOC6F1kk6SuGGHtRw18B9GBqAPp3J
         Pd4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743320; x=1798348120;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qyzbkh37f0FbejR6/S4rXSH7xox1e0/Alm079s5N4DQ=;
        b=PPIVL5l0CeEp3H7Zp6WawkVV88Ye54O4PYPvi3NxEVzRXXl4b2DtesWFATzNhY/0Ut
         r6lClHFBTJMHru36QsaEY6zmEMW3b3HTw9OWp1UG9j2FGJ7f0svIVTI4o9m56M4fHoP2
         Pc/hX3P0WbNXLLf6bZnI56KXFOGipqwqxNXqs1ILDMUHBqAt1M455Ozln7c0vXCA3IBM
         AiIrpLyVpCcfjGR3nXdSvds6WD97pK4k59qNRBGRvzR+J1xZlkdo8RCV5A01McNOF6NC
         WfEyv35PPKWj1RRhbBoVrH3R8Hm5pXTngnYpaTkC8Uu78ixrmoglwya/oZyDm+io/0Cl
         YETg==
X-Gm-Message-State: AB4q+uEUv0dM9thTADVWTvhtIVT4ymYZh2ZmluO3c7+9IQjC1M10LSwT
	3v5yaCe/JPWEh0DVxO1PPI5Nr5BpiyA3TCtlXo/53UfY6dLDXC1v8mavRK7fXp8g
X-Gm-Gg: AZFdTZf3FzWbPOHyZSTjgu5fLlsgR7zDQiDsb44tjiWGbOrvjlUa7o9mncxY8mBUyq7
	4413UoswqM9b3JhI0aTA+avAbLOYD4UqMnHnHCWH6SsGO/aOFzOIIYBn9t5N0oeR8rJ2LuxhFZq
	JRFDG5KJ21NNAWzaPr+Wg+1ASv/PWqA5LFGIB87WJvyaPSHLGZc1z0AvDI2IAXweS4jfaQykusN
	2dnuSE4n51+yRaqzermEL8yLPAW49Tvqb+HqTUL07JPxI8VTUGetvtf2Krufk0OWqc37aucV7uC
	7GDGGI1R3RpXbKGSHV5rY+wpiwmdA4d0vl28/orekbtH3It/yHG06xJIIaSMVcxe35orVEdH4YP
	yFBGs0PsfIZp9SF+bXVEdDviO09rqP1evqLMU3B7F7yJEmB06DaGpTefbxJr8QkTN3QgIwkZR+x
	p1v+UiP5IHsPpXg1BUJsd27djqedpoyclbLlJUbVZEsz7Gr8bn7roImxiApaVZQ73L7vh9astRh
	GLya+5KtqvSnY0DxOh0MtmD5qfBDzO7px7U+pppDrb9I/uXFW7LL1o5pdA6lm5iPZoUlumEPb93
	oB7ucUDRP6XMrxBJtWS4hrotQXGLokKBB4aNCSZXrqhcxrY4xYKnQxGjRBoynwMlR5iT8D0YLBe
	X
X-Received: by 2002:a05:6512:224f:b0:5b7:f75a:ea68 with SMTP id 2adb3069b0e04-5c580a3f2fdmr644909e87.35.1797743319906;
        Sat, 19 Dec 2026 21:08:39 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea09e6fsm724513e87.54.2026.12.19.21.08.39
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:39 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
In-Reply-To: <sashiko-outbox-269206@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
 <sashiko-outbox-269206@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309437.12.1652257143102056196@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

> Does this brand-new binding need the 3-interrupt fallback?

No. I was trying to accommodate an out-of-tree DT that needs other
changes to use this binding anyway. I've dropped the fallback locally.
Both interrupts and interrupt-names now require all 14 entries. I also
checked that the schema rejects the shortened lists.

Thanks,
Fil
