Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602772;
	b=uuhTMF5muDOCBqIFHvj0dTldR+aFsAMq+4pDUs+pYkmDa8hnb3HcUJniZTwjBDCftIVY
	 HSZDxtJDAni44upnMiGzV9x5ahdA+9Y8WoEdIGXxece/UeD1cvKeHaWLycRYm+v53lrGb
	 AaOjT0Q3CvLNHjuBYPp/6tRLPpHAn9R4Wr9Bd+mBc8EglLTPzvSVOJMhd41GYpxlMNGVR
	 YT7+RDkMgBr/RlZOEIfKabIRtiyJ8A6aOkEzqFMs6HHtGBM3idPlqalfGLczh2B/rHbYN
	 um1GQr24taFPwBIYHkjwb3Y+Ko/2jC13sr9PebOxPVf7wFtWLrZ0zxVByH0XtVT5MDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
	b=IBXGceLxiSCr3bNFRo+tlMhkD+VcLlXKeHVN8hxZSBMjLuJg7LDr88h7UT45TXcUCri7
	 A3eh5PZt/BKOkFHqUqcIEAmkwXKj0thHcAbnkol/JeLbAPmL23lbP5oF6RpgVoatXlCx3
	 AIxJl6MjdJQcjwsV6TMxZQr6ry3CWTfIkW/aauGst7bYcnBXnd3t0mYpOPdgM4kJ4BjXa
	 8tN4CN2EjqZH0LkVGPxt4Jwx5u2u0slTgAYoapI2JC93ttLAZnWf2QFRHesRMWmgbfZBw
	 NIGaIuzQb5C6OzUuwLo0+BzvdGXJeAGqhna6bWl4k38cMwQlWbEWxqzxOfais6BFTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOlV1z3n;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6868606A331
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6868606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOlV1z3n
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7f2d4fe24so2393757b3.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602771; x=1798207571; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=fOlV1z3nIO2qWZPX5fJ4Npjj/kWv4uigBDhGOBvcTeLkN6ldjcC4egw9lj+/KXDINp
         ZIdHAHBMmymY1R6pSQkzWTgXmk9z6oTbATr71R8PvZzv7OKq+wbKaeDzyXzBSwxBS/8x
         ZJxGy6kzdIWCLfhg+OyEG0wjSGSJ5xb0fmSAtbPiDQwFR9woOFPOMI1eYw9Siar8SEVD
         fnT+Lnd4DYKGOXIezfccMinkO9rj+qKvGCGKY9z2zokVlv5KrxyhNkOSS2AxDAXjruk1
         P+lezp4rASWFJWh/HmaA5yuK3PNS/D7lwk00xbxChIlkBcfFNHjdmGoZjAKcraaZsxYy
         FIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602771; x=1798207571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=bXrfJ9JGXl1FgyDj8mGPDNDYmVcATMmu9Y2j244nkwz4ag2/vtZI7bu1eTlUA1+p4y
         GxhErfjPEvCylT2JEWTOr3LYEQ+oyslFscbokJ76jQlAdZDktGKNU7NuHsX8MVWWGJDe
         nM4QvjbEqKnYAMDxwsvNmTV5bcY4Olc3igUIEPCvf7Ajbp4Jke/W8jQPzWv1z246Mf/Z
         iAja7qhuxujBUIlhgh4BCVibQvFW4ojZrtEZ6ALU6a9uy++VzxejnklEoCzlhGSg9KxB
         R1J3ye5j32jmeMtoiWa1IuzyeLPWSvb02L8rXJEPPnvqYTbrkURtFP0POB6aJ1isx3e1
         5kEg==
X-Gm-Message-State: AB4q+uFa2p261nYMmtx9ciw1N0fkOTxsInbnz6nOPngmj7LBVyu1K+dE
	RURWL6yG7wOsyEM0HoP79gJr4lnsYN5oP5BV6MpzbUazTwBK8sRv1k+oJF1KUPxMetU=
X-Gm-Gg: AZFdTZfG4k2FcE84bPXcx1PB9A/FbScQibLMDvkVA6BZKB38zK2OEER0AW2Q1UOKdFM
	7WEaeahgj9IaIMW0VxohZoKrge2gXh606vbD0wsVs2otUKB5a/FYZrgXktUt8hzLOoyebA0H3sU
	UIEND30C+9WAvkuT87Q8Cw/SCwRuS6KxQmzh2fmH7QhGvGsnhz8K6Mc2dc+PlZ4xmz5CiE8FuQh
	VFjj5n1uc/cj/5EwT7+nZqh9tBumTxzdt3khlT+rgIa+p1ib1i8pCQhamWBFpePNWxBasNOp7cQ
	SAUl4s+QN45sRLXdM5/UoO3cIUW9oDqIK94mfJfBqU3i7K1valOVrLRPUy63ApkFFAcr1MGseJO
	L6IIRNf4l4uMaYFa+RvrVBIoH20uTBeRuS5lt5sNnsshpM/szaF0MysBUFy5PeZ0QIsEkdYPO/P
	In38uPld+GpkO+iD6/WDXhvFIM9huDO0P35LXonKtpOZmbeHHfLDa95BZgBi2R1JpMWT4hoamiA
	r42CrEGBG8620Yhou13hCedqw1lFkVQgcJb7iVDzX5b6Q7vKok6Bl72VmHfRg+/f0OUIKVMQ+7o
	QsjhPWk4gr1qYQDLaJMMMAe6H4jiV9RZURE499mFeYbB7iia4ItHR3WUyANsNm1WPUwOCI8k+IU
	s8g==
X-Received: by 2002:a05:690c:e155:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7d8a177dcmr10971747b3.79.1797602770809;
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430cb7sm54575407b3.10.2026.12.18.06.06.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Message-ID: <65823af1-620a-4dc6-b704-2f38ea5f758a@gmail.com>
Date: Fri, 18 Dec 2026 09:06:09 -0500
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
Subject: Re: [PATCH RFC net-next v3 4/4] handshake: perform TLS 1.3 KeyUpdate
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-4-e45efc101fde@gmail.com>
 <sashiko-outbox-277786@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277786@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Does hs_ku_rx_record() handle coalesced or fragmented TLS 1.3
> handshake records?

No. The cover letter lists this as an open point. Mainline
tls_check_pending_rekey() also looks only at the first byte of a
handshake record. GnuTLS and OpenSSL send a KeyUpdate in a record of
its own.

> Can handshake_keyupdate_attach() wedge RX if a peer KeyUpdate was
> already received before HANDSHAKE_CMD_DONE runs?

Yes. v4 will refuse to attach when key_update_pending is set.

> Can READ_ONCE(keyupdate_records) race with sysfs updates to the
> module parameter?

Yes. All limits that the parameter can lower are at most 2^24, so v4
will make it a uint.
