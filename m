Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723481;
	b=MCT2q0WrDYie/b8qo8U0RJWvSok2xBYoE4Jhn9ecj1DT0/0D+y22sleehxo1D862yM+A
	 jqrln5OP5stc0tJSD7JojJkr8PtVXLgjP0yxOXzucH/fMc1+CacgsjI7eCccdT+TWJD0s
	 oQ4PkJVbIf978G/iP7GigYvCYmn4/vBc1eXjhoKktyOUhnXi7EKoOTruS2smLyRaPnPQV
	 yQ4415ijrr5w14Sm0lbruzPceCcnGDwdj38OcxWSV0PtkatJTbkkRjfPjy7FHFSM/6kDa
	 IjMqs7/VEQaUeyL3sXNkPpArFdm8B1cGvJrP3YOzWy0ZvAI7CSoRnCoT931RXiUFoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723481;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:Autocrypt:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
	b=ktEUpDogBObLD8aTfyd8wMX8FWZFsu7WSgEeN5B3dRRyMZuzfGV99AtjW1FcgL0/9FOP
	 Ux7ewLvMKVQP41HjqhcfRvO+1+VXPzLqm2fni9jCSy6nO/Q8dzvTYbiuPhNgczfPU8ssn
	 wHM+ZNAjFvf+wsUMa+Etn4jaNHk9Y/cnNo7chA1znx0Ql3QdK4OmafROSsJOfIHNMxa4s
	 6bHz3T12OprqPEVN7iVymV2pa/voycWTXhvEFmxOTnhbcpObURV23U21NSH2wknOXX4jm
	 ACM2Af5Nl9zgmaFd27SUwTFbKbtoNS5DmAz4TILOKjeelzJv2TKX5wdF5ngYHQPCX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ui9CvULv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72236606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72236606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ui9CvULv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796723479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
	b=Ui9CvULvYuptUmT9ehdh0mREZGszYnSd8gf0F3wZZYoAspzT1AIFTyd17RTVPsTy2wbs50
	eSJzxNU+OA7UxRmsQZ1xD6Ab36sRrAW1WhIbrf3GHDZ1JekCtfUd4eXEgpCrpdsZgDrjlW
	v4hRLLCfNd4AtfeosmifwWiDWr5UIqM=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-492-8uL2wiiXNrKtOqKOGXGsMA-1; Tue, 8 Dec 2026 09:51:17 +0000
X-MC-Unique: 8uL2wiiXNrKtOqKOGXGsMA-1
X-Mimecast-MFC-AGG-ID: 8uL2wiiXNrKtOqKOGXGsMA_1796723476
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4beee84c431so647403f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 01:51:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723476; x=1797328276;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfG/oGLt0QlZ1mol7xQsqjB0wVWO9V10OBjV0UwXBYA=;
        b=kPyQyqBCfwX6B3nldDt58tj1Gu28USLQ00GXQn9yC0uALL8/TE2GsJikhhNNX8Xj6v
         5ehgr9WnX7DXnyjgrsvZrExL3fRsVXEpsALnX+4iF2RlEz3+1pfvfWqdUh3DAYOt8b2d
         8xbi2M+HujOQb5YiK3pwyq/ks0qIvvlJXhaFJgasgGw2Cibd8JU7GOmKMzdfRyVzbwM1
         vchaKMT5dEyCoQI9Xu6gh54Gr0M529i2XkahLlc9duyycJy6z6CfDi7WqclEk9+NHS7+
         MQLpJlNDGh+VsQaxNgcFSKrzbrVeaIB+PBJ398oS+k5wv8ikv2SFN3VOTboS2BqG6wWa
         casw==
X-Gm-Message-State: AB4q+uFDVkox5MKYg48nTW17cGFtSZN2U7BRI3XdHVOIAIo0OmLYeTMz
	B2Is3oZfguBnZkjufbyt2ZZ1om6I2pYCEyEabDFEH3iLJ9HtWT4Wmf3R7dC3NH+LjsmHv36AYM7
	S70XRS6/OWIqDJl2c8ZdtuH4/GJXfbj1VfqLTBg1yTbeuNpi1Fm3cBC0slvu46h2b/TvtA1vg0k
	sg1X+OR2rrEfxJTrUYiVVpIbZ9MVmITDdhY3A24gpXlN6F9rEz8g==
X-Gm-Gg: AZFdTZd9RpatKeCpETwz+/4QxLUPZ80RtR7pG1adsFkrQcykVy4P30VROELLH7KsHtn
	Exr8hC1bI+q9REfvD1/zq45huIbbr3Y4X1GbPPJ5+V9aXIRNdjjP9Uv6PWWDCABKJtxQ1vG6JEo
	FHzPFkGJyuorS8kLdt4ArslhhhwMzkRXeHgo5quUY27qtWrNiWE7XmMfqoW6RiaZl8st9uJxpFm
	tit2TjKp9UwBtbwuep3ku0dDTJ+jtCdspLJvLfiMYKC3kqoO8KoUYdGqnTmE3uTVSzk/5eKL5Da
	2dWt4c/Y5iLjGGf9yAaIrc2Q8tBQtBJKKJu86Ggr/6kIUMcAqvUoSbsvmUhXRDdB9aFzWIBm2DD
	gjbWMpd01Z29hLwu8guVAIQtvQLv0iD0MzFSYHQJyRwdK
X-Received: by 2002:a5d:6f1a:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4dd7c012b6amr4960393f8f.16.1796723476030;
        Tue, 08 Dec 2026 01:51:16 -0800 (PST)
X-Received: by 2002:a5d:6f1a:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4dd7c012b6amr4960347f8f.16.1796723475580;
        Tue, 08 Dec 2026 01:51:15 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28831737f8f.23.2026.12.08.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:51:14 -0800 (PST)
Message-ID: <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>
Date: Tue, 8 Dec 2026 10:51:13 +0100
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
Subject: Re: [PATCH v2 2/4] crypto: fips - Add back the lost key length check
 to the hmac(sha1) algorithm
To: sashiko-reviews@lists.linux.dev, Herbert Xu
 <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Biggers <ebiggers@kernel.org>
References: <20261203093316.97847-1-thuth@redhat.com>
 <20261203093316.97847-3-thuth@redhat.com> <sashiko-outbox-247502@kernel.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <sashiko-outbox-247502@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: sdq2lF_DyVpR3S7caTe6kGxnqbX1OZZeQTyKgSweo1o_1796723476
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 03.12.26 um 10:50 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] crypto: per-driver FIPS check in crypto_hmac_sha1_setkey()
>    skips HW drivers
> --
> 
> commit d6b7b3a077cba610436db798132876d0dbc2035d
> Author: Thomas Huth <thuth@redhat.com>
> 
> crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
> 
> This commit adds a FIPS minimum key length check to
> crypto_hmac_sha1_setkey() so hmac-sha1-lib rejects keys shorter than
> 112 bits in FIPS mode.
> 
>> diff --git a/crypto/sha1.c b/crypto/sha1.c
>> index 4fbf61cf03709..83eb405f011f0 100644
>> --- a/crypto/sha1.c
>> +++ b/crypto/sha1.c
> 
> [ ... ]
> 
>> @@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
>>   static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
>>   				   const u8 *raw_key, unsigned int keylen)
>>   {
>> +	if (fips_hmac_keylen_disallowed(keylen))
>> +		return -EINVAL;
>> +
>>   	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
>>   	return 0;
>>   }
> 
> [Severity: Medium]
> Does enforcing fips_hmac_keylen_disallowed() only in
> crypto_hmac_sha1_setkey() break hardware hmac(sha1) drivers under
> CONFIG_CRYPTO_SELFTESTS_FULL with fips=1?
> 
> In FIPS mode, generate_random_hash_testvec() fuzzes keys of 1..80 bytes
> against hmac-sha1-lib, which now returns -EINVAL for keys under 14 bytes.
> Hardware drivers without CRYPTO_ALG_NEED_FALLBACK (e.g., caamhash.c) accept
> those keys, causing test_ahash_vec_cfg() to fail and alg_test() to panic.

As far as I can see, my patches restore the behavior that we had in kernels 
before 6.17, so this problem should have been there in the past already, 
shouldn't it? If so, I wonder why nobody has reported this problem in the past?

> Higher-priority hardware hmac(sha1) drivers also continue to accept short
> keys at runtime in FIPS mode.  Enforcing fips_hmac_keylen_disallowed()
> centrally in crypto_shash_setkey() and crypto_ahash_setkey() for hmac(...)
> algorithms would cover software, library, and hardware drivers uniformly.
Herbert, Eric, what do you think of this suggestion? Shall I also prepare a 
patch that checks the key length in the generic crypto_shash_setkey() and 
crypto_ahash_setkey() functions? Or should we check the key length in the 
hardware drivers instead?

  Thomas


