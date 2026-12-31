Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696301;
	b=FIQS0h/WeEEkrYuZOQcDd7Gya/UCrQPOL2Ia9ey1zPVgTy/w2U9o1D8LGNfzVGZ0SPw5
	 dmw1D0JfdYQqpwrG2CdFABOqfA/5SlBhxjyeJaxLPD74tclIUqwmlChbXK2WepVVOVTdC
	 9qh7wc3TmC6IbYIYnk3KAiwWO5cMSr3PBqf2FN3+rnQkWMU/4MkkQe1rKqe4twVImMcMc
	 VqX6QhXeHiPe4EuBKceMdpemcQ5WoMmuE6DRyWLI4EquibXdpVDQIbgOomas/cgKYL4T4
	 Eh/zZgpgEc+799R01FyElGJwJjHa5rGPBZIETTzUWkE/oRmeqZHHdmSEW/UJiGGrEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
	b=kM+yesZJfVPjQGD1U56d/Uy4ze022BF0TRbTpX1PpCuu5PJEGKePJYvoe3QZ5poorK/i
	 2gD6keDWP44fO5RlUOdGvazz0uQZ7pwFmk7YesqyA0HJcSen717IcFtejsgDw4Hk59VbZ
	 GnYMKG0BnBBHHUMsTtRYaHwklgDbqZXIRvq/L6p8+4KaGMdV23jYTgrBFwMwG/glmvQul
	 bbU5bAgmlO+RoYxu9li5ebdp3WmRK11G0Ul0RByK+ZWndDqCmRONpOX8jS0UGeJ6RSlOM
	 9x2RXo3bAFrXmLQlmg/vBWy6HOJ5RNVjif2FACMGblY08kh2LkfeHIqAlO1TSqysJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnFYfEcZ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0E7606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 05:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnFYfEcZ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so13618149eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696300; x=1799301100; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=RnFYfEcZAI34W9FEF8md3hSW0S2DBUE3HOa2bSEXUoKBmnIvWu2yBXDGYjP2JUwJ9K
         8+qywg9CtGW9asxr7Ae2u0yK4RH+tERzRoK4PqUrdX2Vw/fCKlk0NRGpdEfnWm4/44dD
         WO7CRKSt6kvKfHh6MznHGkRCSDla8jXHS2ERBwnYafrudh88vvKVqs1DKx81et75YK5z
         71WVUmB56InHS8s+3wnt9CHyQlfKb9Ahye7gcv0ZcF+VwxO3HDEnGDw8xQzjxGk4SsIJ
         JTyCWuNnnFBavoG4ycy1pVPFaAHHVUceEFvJeHxqCI7cOadpOmC4ckJL0g8lldkx6/g2
         1Xkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696300; x=1799301100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=iylp0nsQh9Agn6tStDvoLzQXDK8iPmXvGxvfBTJD+6EUISnIe/QA8ipJ3Q+VrFd2ri
         4OqlDelySxzNyOooLFAHvLSXlkPh5Z+zTpgc/Knp8P706CQaC/tiBs/Me7X7ywbkbOT7
         4Yy5fbNsII3lTh8cfX2a2pXEt3J/ImXczZeOkEi0+VZ13tMuIdRABAaIPfRoLp35GGjr
         y8Lnsm6PXFVxnOzZuv7J6eubKphJnCcAXlkeboOrV9pxRRC9a49/zbZCGrbQclGXvO4v
         mZeKYRuZ7Dew5VwujMVl5MseugcVx+ZEZWoD/FKK130s2JNnL1l12cP5Io2Xsui2erh0
         0VXg==
X-Gm-Message-State: AB4q+uE5Uz76Lt1n6FPbgw492w6b9vLhydQ2wA9dpkZb12mqmzzjqitI
	tJnQmX5U7q47MMmGon/TbDJbcqz6ySN9R7mx9hr//7g4/PjkamzNbfpqMfSwtbefJ78=
X-Gm-Gg: AZFdTZcTnMYQc63kA9fHy+Ev45zoSXceKszmZxYtNTTO297xLlAk5CZpDmdy2K5xdaJ
	kiMNBktO4YdfAJNab4ymUBDpbpf6EFJoW0Nv48r5DcXChzu9EtfyFWMQEzPcmLMoNhQOtmGj6cv
	ShCWJEe9myosZRtIGEDs2Bk+gviChaLDAEwN2PK8cKwadquMt7LvGZjqoSWiEkJRJzXDc+OzSKD
	hH2QpINon6mwGnAT6oacHzALr5TOmgLUHC21hWz2geqDbXHMiXyG5g6fRFC3P80QgZYTZyrr8Ks
	yxKhTnROqnv73H5WFBuNtTdhH+JwiPtkSoQ6EvhAyXbwC0860MF2n5PSEnXtR1IiR5FhGHy3PrV
	Fp+KOTsbfYZqwZKRdFkQ8VZgN1QPvpECH0+ODwwgEVGAQedMqFdotRKYxpek/GIWRrIqUqA1g+9
	Acu68FOGsFc5s760aMv0PSkAFrcNxLG6VkZOrodAf5mNwavKLRh8veAKZEtrgrDMCtRKFZUchZH
	Hxy6bxSfriNalGL1ngAd9PjDL04m6qWOiULA+lYGuYC+kWq4t01N5eljvjMGtWXz9iQehh+Qy4T
	aIwV7oLfcxnitBa1/MiywMQLG9E4k9TzyIM=
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr42575310eec.15.1798696299472;
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm90318100eec.3.2026.12.30.21.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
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
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Thu, 31 Dec 2026 13:51:32 +0800
Message-ID: <20261231055132.2176587-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292995@kernel.org>
References: <20261230153507.1757728-1-0xbeac@gmail.com> <sashiko-outbox-292995@kernel.org>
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
>   teardown

Agreed. aspeed_hace_unregister() does not drain requests already queued
or executing on crypt_engine_hash and crypt_engine_crypto, and both
engines depend on aspeed_hace_irq() -> done_task to finalize requests
and clear engine->busy. Freeing hace_dev->irq before
crypto_engine_exit() stalls crypto_engine_stop() for 10 seconds per busy
engine, skips kthread_destroy_worker(), and leaks streaming DMA mappings
while devres tears down the buffers and device state.

In v2, I will keep crypto_engine_exit() for both engines before
free_irq(), tasklet_kill(), and clk_disable_unprepare(), and switch
from devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq() since aspeed_hace_remove() always frees the IRQ explicitly.

Thanks,
Yuansheng
