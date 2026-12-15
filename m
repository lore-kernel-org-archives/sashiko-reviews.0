Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344978;
	b=pWbG1tEF06rlgYqS4FjE/r0cHvdw79xafTOTAMi3aCD9tWTO0lMaabIdslHtAdjYxdQ0
	 HfiLgIo4GUt/7DGesR05KFw6IgyUdosDRW7Me79/7j28CxGIq6vecklTpiO5HC+RFJwOj
	 LqGntQeEzPSyhJ3s9L4EdcGsRu1ofLzPSBfyfSq0eSGgpxURzYZUo9NWRW8rGHrxKrl9Y
	 Ab9wJ99Izfg7pE4eXPvi/QrcyH4mnEkVrVepv4dS8JO7U8KfHHB0OfLtaHq3MtRy7+o0N
	 tlWJOdC80Nkcym02Wz23MQ9G6shHs7Kms0z8hdf3GZdTkK+2UA78gev74YLz6/Mnmqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
	b=mupx/Epe+nb9kRXzm1KsSZ2/sZZsKsjtD1wivnXrZ+azcks3GnyDHAz5B+nQWK28HT7G
	 TcEZHRE13YChR/LKjZDYowaadzuSHFEpb/DJ8bpkimfTPm7den0a3kuxIQ6nYh/WbaRoD
	 X0Wn0N+AaU5Vuntyfg05/4hAu2AHV510QIQ2G/tIFg5VQhn46i6edxIIHK3MADpUv5DoX
	 ni2KnUXE54Ot7UIG7oYUTTiZ0b0yrXpSGUr1hex+QrYQelydqsqEyGdjwlL3RxJdQqAm7
	 8KU/6X2Tbczl1rx6G9cEvOAZA9HDEdlhgv7Y62u0tYv4ifX6P5IUZXMQepqHerhF6FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzEzgm6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48726606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48726606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzEzgm6O
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d5e645d1so6070477b3.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:29:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344977; cv=none;
        d=google.com; s=arc-20260327;
        b=r+y2iha9uni+uFzP4E/6IlyvwEftaO4jFcEhSc8Ov8x0cxMyGT8voLzyUbPfBbCw7Z
         hi+VMI4o1GZZ+3/tLXCMKhdP2jvqrvlFKaSR+TrCxUXEpI7oQMxV11YaTG7Ni/eiyPMy
         6yHJEsgC/LknJow217Ml4yW8W/zp44XO0/WUpGQcvbJ/KN0+BQGA/pWIyiQvOxzi2cKE
         V2zgrNjuvRBpjGt6eD9xiQyC3rC5GQfQFEkrD7PkUNVMqveBBa1YrksgjiuyxNtVNj+1
         +fUo7MGz9cozIR5D+iDfMbNo4EA4sdyZi/2J1HZHcAycKaQX6S0um7nk1uIIzdkpW223
         neBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=i0Dpk++gamEjocUWEzQRluuqZHKPgF5141HIS5Gw1AbgHWDIjD7bBn1Q2WVWYChBDy
         9ciO2ZImJgWh61a1NOynXktKb9BjD80692ZRzJdAwfTBBhkFlwJg+wNNU+12ZY8+8GaJ
         mNKovrjloUUXHcgA69ULK4BEl+dU/kT2fFcEZt+AF2WEfU+3bbbc2WQiuvoRgRuxYLOJ
         qMAPtnddMJvHhcQ0jQKbNk1ns/PmS2GmjnugmMYdh6kGohb2YyQJOQzSnKLMULHfSgBw
         oZ9hv/BhJFaTHioJzAgxtaQoTfm7CIlOGOjkMHirSv7ODERSj6Jo7TwpfrdmHwp9+ffF
         WDeg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344977; x=1797949777; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=KzEzgm6OpFr14N4dSvmrTCyPsuoCDWDOwoTNL3N9NKJQk5uL4KFMqwwBNRLXSJQ8BI
         2MkLYyiMw+RpQtH9rSfFYQXZYxTPAMeSnJA+gQPB65xYjsmRDXB/7aCSsWDKtRNGsPPg
         4IYtphUWpJusK+EACOrEEy0WLSWJkflLJaKkqOjQufFMXxl6BBcsEwdvCMsaYUZlnigH
         s6azX02pdv5pZ55bk5CmGbC31gEhRRbr+hp6gBs6NTvoZLC9TCBlR/ylYJnW+vVz3jG0
         E9jMwTLai2t98PxSUDjFs1eC3ysv6QrdsuI9NNfqo6uHeBOlk5t//QlXHksOwN1Qi5km
         sS2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344977; x=1797949777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=L0Oq1vKMB2k99QZ+bTzub9i8f7VYWyXU6TKmA4jfF5pFhgKlFJqJYwKqYqrUzbHfJA
         a8CMPrbOP3vTSip8nxgijcjI17fD7nF4cZ16uAON6h1sAyKY8M8POAXMDg++OcIWaKJg
         84dUG486V204d4I9zKFx6xJHF3H6Y4DLKilm8PZc16RhH9yiQBCgnTlt6rFc7lAsT0Z4
         gwZnb0pcwG0ZPs4BMcs6AWdLREe0n4E31fu8IP45JOsUD5Sbmf3rCyiE+VVVtleUNIeP
         rCjquPCllPTh7fupIcXSwcGOcAATcAsuzfn6HR5uHSq5GpT7jNVJ8wdRDmFDvWbflC8L
         ee2A==
X-Gm-Message-State: AB4q+uEP10bJBI3d7+TPdpHWY+jJyOQtUk2KLgEkeDR5cge2wBY9yszI
	GQjq6ZGYoVCWKJhRhIvaurQ32qpNLsO0TJfvMbwa93g/trXC6teAHYp9LRkiS6KtOcB282c2XeI
	jXZI0DzjgzAKx5RzBFqQrmjns+zC4RLcyzJXsaA==
X-Gm-Gg: AZFdTZdQ32FZNeNdYipQ31YvxWop1cOKqdyzGawhKFXb1YqX+4xbUsIJX8RJ0k8bdw7
	x1lORKtuA77um1w327OkkbDn4OZsDb7Al2MQs8Qz2n3sBIszoFG3RR+iluuLZHNYu5/Mv04hI3d
	/1APAXY6PgfWVMznblKPi7rboBBJDFNtzfgSe/Oly6Ykx6MqjmqFkJHJxD9BlaXRTYHrHneBU56
	aVgtbqDc+ljTLiOQkwmOvf1jiW6SZnwgFg7xU1Y3BLPTC9/oo1QQdZ9DLYnsDB3H65DK5S3DgxI
	huYKR/TT/KCpFV21nGnZ/od/yrwKY5jZRHl8Hs5nLtsqWge2pr9jmvDAW/2ABmS/CQdelFD71rw
	XFA97gNTC8NqUIyxfs+Bxi1WcXaN13PcgmwIwmOTLOf9uUnlbD4zsltZ17K1Uxj6LoOoWC9LEFs
	KVnAJEqpXs54iuMMpVkqHJAQgro14gus+RoSxG
X-Received: by 2002:a05:690e:c45:b0:67d:e4c3:d835 with SMTP id
 956f58d0204a3-68093bf7b30mr833417d50.38.1797344977273; Tue, 15 Dec 2026
 06:29:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com> <sashiko-outbox-270112@kernel.org>
In-Reply-To: <sashiko-outbox-270112@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:29:25 -0600
X-Gm-Features: Aa3M54qdHl1RliTo4Tkw9hXB3kgjinU3HJc-FP190HBroiXW1RBzIIjVBRjC6Xs
Message-ID: <CANxy8ySJ6QMkxQcMx3pwYKRwj79m-XfDRzOmAuRywMmjomqEXA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] usb: musb: sunxi: Clear the PHY_ON flag in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can leaving SUNXI_MUSB_FL_VBUS_ON set in glue->flags cause a spurious
> phy_power_on() on rebind?

Yes, if the port left host mode while the child was unbound:
VBUS_ON is not cleared when the child unbinds. It has the same cause
as your review of patch 3, so please see my reply there.

This patch fixes the stale PHY_ON flag, which drove the PHY power count
to -1, so host mode never powered the PHY on again. With it, the glue's
PHY reference stays balanced.

Thanks,
Rajan Y.
