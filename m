Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344838;
	b=IojodZac8Gy8DOhfvJ+TjmT8MkKh1UNEhjgS6m0Z9Wfzmjiw9WxNexNK0csMZIxmUkAm
	 B1wkknyarLuZEFnj2XD5n2j08l2ZpWT2ROxSODKm3PjSvccaqqSxO6H++PARtNCUxHGvY
	 78HcdY2yRPFpTK1DLuYMqlDIJe969ZR7JXAweH7jKAUGO1CNGlD5Ts6PJk6hjfWlGRpgt
	 hfzggC1RwWyWsmuW+5uON2W70xyKqlh6Etj4He6iNHahE4cOkKGRE9N2rQ0xLsh/A8a+Y
	 DJ7dX+FT6z4xTyoh18dm/baq0m9HAdmulz9A+HExCNhxl5EQcGqdO8ffhbPKFo/7eUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
	b=AQ8GZf4yXYhBU0iaO+XFY+3r6x5gml7a5RaOkx5v9BVybso5hmsKRf+NFomheYBiwm4t
	 C5oGTzhu2U+Kv9fA6PVUNXbVAzwDJrqtWpBdz1RHJ8uwbkfVKqoZw1QLLXNB9PWjzkUJ1
	 HbuvjFOWdwvGJlHmD2sMN725S8MXApNVJcReHc0vDcedJrRXwZQfxtcy0Rfk++8OmXDNm
	 ux6pnuLQN+Xlv3MHPnGTT8dHD9WKYlINglzQxaKbejm0u1JPBDTiR0TqaCcDqqYwCOr4E
	 6TTIgf1aBQ0Ic9nEBT1S6LNb9ttv9ekRQk8VWeW33v/pUAXgf0DmOJYpLiy1hh7EHRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVlMImCR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FA5606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FA5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVlMImCR
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0dba37a7fso8259077b3.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344837; cv=none;
        d=google.com; s=arc-20260327;
        b=reO+Q6M69L4i//qJ3H5uwktabqG+/qO486LBwIUu1srQ3Wi8VOd8eh8HUlikczRmzH
         J5rWdibPcIN6NKrbhy8gSivNCm748rwjCKM+PVwzRDpu2a7OKUmf9pg477uZMNH+GDQZ
         IZFe/BB/57ZiJH8DwpSbfwyWl7SpmKgmQKrGXa1c/Kn5KNGRtBbiFqSRx6nGbia1eegR
         iiUkrvtvKnb3oHVKVQO35AqdDa19hBlJryE3KZUhrGBoqKKeSa/sHZnp9C/YPvKM/ANf
         rOwWgFZ9WRBFJXp7ys+S2z72pHlV2/A0ns2SXMQV49slD2ZVmQGASfzeCLXhHOIsJ0IT
         Ql6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=jOzca8Iw8Zubb1yvEQjOkHCb1eB5PYngvfwxczh1eAqSZTw7sh5lLI9M/iB1BMf+IW
         7H1DorGlduXpoAI6JNeW/dDwngcjFr0a+3R6vsLrdaFX+ixZpPBlb6rcq7Ak2ZVrMLs2
         GwxvwuMmpgk5ejUZlQ77sIFKwKXQMDyYU+Bs77z9IRFO319fz8v1JviZbpLtJUXdPuBD
         bgQsrNQVnlni6JsfuUthwH9hae0tS8+gtW6xoSaJEN+a6bo4Q3VWfKaZ20rmzUylMJb0
         JE0d1K9nBjZ2qGbuUSK2+ZjTvnGCF5cnycv1ec6YLNn/AAuTkZoifP17XGsZJWBoN5hV
         xS7g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344837; x=1797949637; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=IVlMImCRK6H8p2SOCY7eZxvWDfWMQigT3CrpZLpiodpbh7O1t814dpKyULmTdZ9Hcp
         +SP/+Adq/YbJ2B4TJOIXvtT7s9iEbVcAu9ERA8RzbE2nYHUrkwp5lvqfsIV+pKe/08AQ
         eGbKvgk+e27x1knspe4ILapJR1fbvShAb5F+rlrKkbZZyiQbrXevR3pWE9RLRT6JxxsU
         ETtWFyDXotiGaQCh2ptduR9ilowHdWLJ6vm7hztLiv2b4ejPX1Df4OcTL/YY1cD16QBD
         MwoNhHWrWaCQwDYerc6I8v+q+ArMEYjEAg4EkO4mzzwn8pILNKdx5dP7DbVegajMRmHa
         B+CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344837; x=1797949637;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=vYI2xkmykKndrG7Y4lIj98HVOoN2LTqnFmFoTvdYaIqpUi3ceHTDu73sx66vbX1DB8
         7rBAWlEcqf0VP7xHNb240iwXXLOdvJN5EbGWcbYydZ/o5jU0Ey4RNgz8zru2CEQeh5h3
         +PdYRa07tZTJRsca+chAmQkJZWH056PEM5meugKJzqPryqeul4XwtliStv0td3BrmmgE
         rBNJWM3CsaaBRh68cA3P5vC/4wv0YCcZz3RwHmfW5LpQJnnyb6DCa8fjPq1x8wr4lXED
         38INrAO/XDmRQmVzIdUHgAzocbuWoAr/yyUUHe+18/lSXtKbZoP4u/opmc5T66Ga5/ui
         WRBg==
X-Gm-Message-State: AB4q+uHQefo7a/bDLJetFDPJ5iHroSrZCTnA8jgLaRZqsTrQA5la9PGT
	d3hJYV8ozhNGC+xFgdhjmzk1pxNYxqtKCexrfJezmEV29VGdNPOCWbV1LFIuXJsOvL5Y7kFBge/
	xFLMLIMRL7Roza3AYYWJk5NXk7EwMQjODpCo=
X-Gm-Gg: AZFdTZc3+ot7NiBFMAg6g6rOyfP0hf6v0DHYxFXFCwbgsk9VzRBABX1zzUY8R7Smiks
	RDXxSB81y5DedPI6U/noQBel8c3FNavfbgHNqmNdl1uBHuA1bJaz2s7Sgm1D7A2CVKPdOVYlspa
	Hf+YC6gDYw/IAxonUHYVe/zZKHgiLUYBiyNYh442z6zCQtPVlgOZRn+wum0HWBsvjVMXo65m5+i
	P4UgSHL3UgCzGYij13bc76UGDnq88XuHIOyQlSdvEN7JtNApOKqZeJSvrjGr4JhrtHAJtfuPKjl
	u5MYPEb+bEU4Nsr/U5SuSPPa3RpmtSxiRvDUDk/pQIe/MSlD9jIKFxVBptYLuMSmeCI9oUBVbpf
	AE+7nqLdN6g9Gx4oTc03/qtFnrVGYDKAwEasJe4oGH24ad6w6pwaQnWEFF4ByVFuF2HUfa8AXEs
	6h67wKb6CycKLh4Nl182rorFPCVewBhaGv4JKj
X-Received: by 2002:a05:690e:4147:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-68093bf56b4mr818810d50.40.1797344837148; Tue, 15 Dec 2026
 06:27:17 -0800 (PST)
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
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
In-Reply-To: <sashiko-outbox-270100@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:27:05 -0600
X-Gm-Features: Aa3M54qZTCVDnJvahOvvx_VRGhQgizU3bq4YFQ4txmdwAD8ZhfCCIMA0RGkvKeQ
Message-ID: <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add support
> for the Allwinner sunxi musb controller") instead?

The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
(v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
reference, so unbinding the glue did not hit this use-after-free.
498dbd9aea20 removed that, and a bisect lands on it.

You are right that the probe error path is older: it has had the wrong
order since 744543c599c4. If there is a v4, I will add a second Fixes
tag for it. The maintained stable trees have both commits, so they get
the patch either way.

> Can the usb_phy field now be removed from struct sunxi_glue?

Yes, it is only used in probe now. I kept it so this stable fix stays
small, like the mediatek fix 9e849380e3f8, which also kept its field.
It can be removed in a later cleanup.

Thanks,
Rajan Y.
