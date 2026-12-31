Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696312;
	b=qQEV3a+0mGpqIZ7ML+J6Zp9g2Zhf5viWao9vapyKprSFJZ8UX5v5P5VSo0UrpLMJRYnW
	 ThUn12nip30NlIztMBNbQa9pH7a4Vaw1P+Z5nLUk/4/R3uMJq7yJu+qPiHm0SgvTKq3mv
	 QL9bx3LOgnMT3CNm4tWpD4TxaLvTPkNbHCOmrYsnU9hYeTmjD09MQzKn4/eg/wpNxrrse
	 Z2I/fDzTVNN+5FXlyTZUkvY/3nAZ+heDazH9hOZI6HytEzDPvb5dNDC0NVQEbbJG6+S7f
	 U4vIPPvQJT3x7VTLMM1yJGvw9+BE8NtImDZa0jfS6rA/jL3vJmwwPI/dPp181sej42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
	b=3vbQXRrGUXOcsCt8DugMbW4kwMCfsP8jqfyirZukSg8qU/hRRJcLce76RbAwB6F0NMHB
	 POk1/Cf/QIH/6eForrf08PseAZ5hPvPTEk47hVkRqCBP03tsHKacOPHJgTP4rNVLuK9OU
	 ShDefz/Ntm+pteTS2w0W72rkiQBghKw1yl7Mbdzrn5WaKS1/H0GIw7RpGlFE4st5xX5rY
	 yQGmmxRxKiPH5C2jwGFKbSFiUOopr02v7HjIkoE2Y2kGB6eQsxA9362+md0c8cszBNBba
	 wm27a8tBrB2O8f2+btLz295NKXT80oggS/ax49kZSSb8Bdi+N7bYxQXMhBYVJOK4u6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKp3tpp;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C5A606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 05:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C5A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKp3tpp
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8483235b3a.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696311; x=1799301111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=ZSKp3tppcaTN/z2Y4qx8WVlFDTc71WKVvOjYdBa23O3WTX+5rg1qsd/uHdd2uFQ7Hy
         1g+l2X1jaHh1/JsYWAthrlgH9aCv5qHPkP3i17p8Gy2Jv6yGsFoDcLYaHU+NMiEvGGs8
         vLzbhw126J3QzOeyfjgvAuQ0ONkm3WMCiAOKR4XExAIv7X7GUjRNa0O9FQgQfcsC5zGP
         JaiyS4zuGVRCNvszmeQHXdleCV28w0t2XRqQ6XTQHfwz7A4j2KLgPwcTid1QY/xYrpas
         6GFVgMgWyj3XHCFiHgX4MaZwc7pWL+4xNudeZayYEuO2IQ+WBsGSRefa12PTyXXdArH3
         qN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696311; x=1799301111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=ZeOMr3tHIe3HRAiSWwxPZ4s9eskAiqTBae8mIdQaXCoGE79s5HycZsGgGeKkhBQWg2
         EwQ1aLxuV4TQ6NVjnuCAxr3Uu7PRbV9m32FGXfYzGfBLOxCMlkiJ2Vw7fDuwa4Njde6P
         unucqb5aVsdB12BZ3SpUk9f/MTstKSP8Ts5ItGpEBepa7W4J+DoDUrFJgK1joN6i129N
         2klMjt7YJQbMVjye3frf347SjFNR2mWIDm/iu1QrTxs3JIIwBlWcu1n4Sk5E62vlddDp
         iturKXBQmFGWrTBloT0pMJeriMDgSBvekioSovySuPdiAaSNV1B570Pr1f4c41vLzFJ2
         wjMA==
X-Gm-Message-State: AB4q+uFl09KmFnVv2dR69Q36hpHOHwHyy7XXCGNunXpEy1WDg3FYbTkU
	XRjT4tzORbbmkbAfa3qWWaHsboX0RyTFQvqnXcF11HWz+UTxvzdZy1sJsF1U6OkXzVM=
X-Gm-Gg: AZFdTZcPM471PPQ+4qz1dRxs09bevFoTkimvsMUpHvSORJxqC8efOi16ZA3dk6Ev9Qd
	2DM4RP3RGZvcC+tZkxVSu7j9bnOP6EyWrxip3KYMT0eCgAFDeMt+kiNew1+2Ufy+ykaDGhVzUjx
	xmFmGI8Li8FdXkCpwo3V9m0PTSf05KVKchloeTJUFixvbdEuPe+B8bG8U0sT8RPxtI0OaMGyijz
	N8Zu/KsODxc/t7f8nXYwPIT62q2FbEUWkUH7S0EMzxiL8ZmSa/ZTkKJj36KQGV+OPPiLwXZFUcW
	rNxC7RgdvS2ixJWBY6CuBzhnIkND02PX5hLlTXq10AOSCB/bhAaJxvpMNlGmsX7jNVjlNrtsgG7
	dM7uZShnHcsk/XY5EFkgFDI+7rSljqPRqZSa1AYDCOJInmpnJ2poPZtgwCgWnEg6dvLD/Vq87Nv
	HZpaYPesf6nXQ2m4FYsUJ7ywgJ3UH0drwAUQ9of1YI9FaFm6uP711s76tGm6FWhWPhS/NnbLcq0
	EewVfD1fMDXZiUyjqOEncMdzHQPwFUnkPXSDGvoiODdz3zCbxA3s8nnKfs7yaceB8Sfdae68rol
	CLI5ybo8gtjwQmU30TL0P6LPdV6DqgM1QE4=
X-Received: by 2002:a17:90a:c097:b0:3bb:b5bc:ef80 with SMTP id 98e67ed59e1d1-3bbbb450b1bmr15362663a91.14.1798696310685;
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm63618791a91.0.2026.12.30.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Thu, 31 Dec 2026 13:51:43 +0800
Message-ID: <20261231055143.2176681-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293000@kernel.org>
References: <20261230153458.1757591-1-0xbeac@gmail.com> <sashiko-outbox-293000@kernel.org>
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

Hi,

Thanks for the review. The finding is valid:

> - [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
>   remove()

Agreed. aspeed_acry_unregister() only stops new algorithm lookups and
does not drain queued or in-flight RSA requests in
acry_dev->crypt_engine_rsa. Freeing acry_dev->irq and killing done_task
before crypto_engine_exit() prevents active requests from calling
crypto_finalize_akcipher_request(), causing crypto_engine_stop() to
stall for 10 seconds, return -EBUSY, and leak engine->kworker across
devres teardown.

In v2, I will keep crypto_engine_exit(acry_dev->crypt_engine_rsa) before
clearing ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER, freeing the IRQ,
and calling tasklet_kill(&acry_dev->done_task), and switch from
devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq().

Thanks,
Yuansheng
