Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496228;
	b=ny9n2QnZFpv8EDZmKHtE+mCemUKE/Gdum7MfS/icMzRjv9/XhQjtfbSjAYwY83RiZudd
	 OBX6zRLE7QyvS7JiqHciED5aokJGkoxOtwS9jV9Gx4FEPJWBAFB9Jgt/AI8oHazoD6N4V
	 0EJBvhciqJpWxCIGW9hAySD1o49L87TS5mijw/RtHQQ63Es5w73GeQtV7b2n+D4oOfgwc
	 QAVIc1dI17e/hrA5bqkbaVsRB95n/1KCB9pT+XeSqKXc7DhX4ZQVGM3ayY7vPbsCAn2lK
	 Oz2JKJVwRL3nJC82x0zYOcy7XAWeDFZqwBEf/vyrmWdS9qFZOhRsxYBrKKCkP4GltGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
	b=wgzG8ucninaND3eskiufmS9r8yKlVDyLXfarxvNz1t2IM6+emKZhDdr5LaMFKjlGgGuA
	 LIqUOr2EjNC6PoKGTA6OvTh5AeAMd6yfYrq2C56f8OIllfJ6/2E2pkZbz23NFOCVo2DGZ
	 7R/Sqyzn7ukHGt/dMMKleNapOQV1VYaByxZyLDDEkQcUUc0F3+HwDNh1xWc3FT5oMU1Lh
	 nka1M6jn/HPDQuu7D4dC6+qo54yKmaRP5St+9tmvi75DIcAMylWPgY/qpiZ6FXG7fn5yS
	 Q7jDT0cyEWxMLDV8o+jmX5NBgYBlrazZaRTyRTlMko3XXUrhDY6ljxqlluVDBYuiXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+vFyqXc;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFFA606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+vFyqXc
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso513310a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 00:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496227; x=1798101027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=U+vFyqXcYnBJeEBbTBDFpSHXQwxhASrsl9E9PW1f9n5tM7hQytRF/LEqQ4sIxddd1U
         OmtrLyOJSZRuPAZUKdcvh7rd3tea2/BbGLEdTfNuFrsbibllcPyy5QgY/co1nOvjlCRt
         mhazPHh6CptBaeGzqMjRsnqGTpSQvlHTPAMRoEkTLBiDETifzi/klTALg5ZWMMX6CRFS
         nWZOZw5qXSdqwjKzGQL4J+q9xgIt3vHUNBlnFHvYZvlDyCXduR52jiREHaMYOCqWmDTC
         MREXQszRfpNFiWO0XpuocToWT6+wYa3eN1d7tOpKGS3xYy9DNvgkXsT8h+Lp/jXXkCGt
         Wu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496227; x=1798101027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=axiIZy63N8zxA4IExsuoP8LlQkUKCDW50Nmt8JKgMDxKiw+m/3/2IJ6b5DLBkyCP4m
         wdz6229SNDU0Fplt4lsQoA3B0g/gfoKw3RaRou/hw/N66mQ4mDL3J5j6S2379MZDXK81
         4y+RPodzMYzLUMGJnlCofFRG2jmMiSmgUdLrmVw/WZ8EuNuOXLFqfzzcN8M9WL1t2x4+
         o18oQKDbPdEa7BwyVGa+C8DYHyDarLOsQ9xY/KgHQOsh1y6GN1jo7tZ+dqX0joM2Y9gO
         ZkRCfzg/JpkEqg78uCzAp/w/HWqDDQpzDHW6MTQCgY4HQ2IuHRVcQUkIexvIImjNEHZD
         VCUQ==
X-Gm-Message-State: AB4q+uFSXVUYmeMj0McLTYmi3d79vWbDPzNLoS9hqgmv7PIwB0X9+bLP
	b7kygLBk1D1l/3iP0tmBKa46hoWDY4sWPIGhneKvu7z9hCit9OPXdVwx+yE3XpyIoms=
X-Gm-Gg: AZFdTZdbp/dNRtTAUwQNCDTIk6NIylSEyR2ffobZb5t4qt9qe/T6N2i6a1TtbfyGaPt
	yNZ5GSmDYOY62YKJBkRc0BJAtGuCd/0W/DB8hXQ8B17bk5yWbSxPZUGt9mDormaWPSSEK0icAZ3
	bUvRsNoG3RrpcbUnkx4duWZXmQuPSSblhjZQEOpYMiM7Uckemhd50U1V6qQEI/nEwrFpJcX9m0O
	07z4yRceku6Hqsg1QAqSay2WyfFZWGhT9NeOs5bExfWi3agNhuYGayVyzLv3Pd0pIIJTSqeJR25
	ZNQN30j6Rh72W+gaPmPPoH+33TPMr33SGiAR8GE+EyrNR7pQ63P75/KcmBU1It/SxXex3Q0F3U9
	sq5drs1dEQZkLPIJrZr2mwc/Xg+a6KlseHTIjiSB0UTJyaM57LotlPC8Yw21sYU1DNuL3Vu1PFv
	0Z11m7Gfbu3t5FT5fEWzwMXsxsUsDRh3VN4082B7z9KVtFe/6gChhBTETPr6S5IknbiqN4Dl+PR
	NCIC/+fMl+l6noFjJoQDnKdJx128LSKtNJ7eT1A0kZAj6Agc/WcJV3JmasRbscDSUfJtxUjlMqP
	KMtZib6zfKts5kfI6dDbG34CrFIm0aV3zrgt/Z/Li8AYZtsMy9lXHrHHnbnwmrcZhXXofw/vCnB
	+3wdwiXDJKyFmqBFFPdTibahTHol/lk8SNGKkz+ES17Q=
X-Received: by 2002:a05:6a20:c914:b0:3de:71c4:a22b with SMTP id adf61e73a8af0-429e5fd5972mr981222637.1.1797496226714;
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3974407a12.6.2026.12.17.00.30.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Message-ID: <dcb33d4f-b541-46a6-887d-a12c0fd89ec2@gmail.com>
Date: Thu, 17 Dec 2026 15:30:21 +0700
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
Subject: Re: [PATCH 3/4] crypto: sun8i-ce - enable hmac(sha1) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-3-c8228105579b@gmail.com>
 <sashiko-outbox-272921@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272921@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: sun8i-ce: uncleared HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 462249e006569ecb47b915c67c434a9063694f60
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha1) on H6/H616
> 
> This commit adds hardware-accelerated hmac(sha1) support for the Allwinner
> H6 and H616 Crypto Engine, passing the inner padded key in the first SG
> entry and the block-sized key via t_ctr.
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> index e7f8cbbd6d867..af14445410880 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> 
> [ ... ]
> 
>> @@ -403,6 +438,34 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>>  	byte_count = areq->nbytes;
>>  	j = 0;
>>  
>> +	if (hmac) {
>> +		memcpy(rctx->ipad, tfmctx->ipad, bs);
>> +		memcpy(rctx->key, tfmctx->key, bs);
>> +
>> +		rctx->ipad_len = bs;
>> +		rctx->addr_ipad = dma_map_single(ce->dev, rctx->ipad, rctx->ipad_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_src[0].addr = desc_addr_val_le32(ce, rctx->addr_ipad);
>> +		cet->t_src[0].len = cpu_to_le32(rctx->ipad_len / 4);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_ipad)) {
>> +			dev_err(ce->dev, "DMA error on ipad\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_result;
>> +		}
>> +
>> +		byte_count += rctx->ipad_len;
>> +
>> +		rctx->key_len = bs;
>> +		rctx->addr_key = dma_map_single(ce->dev, rctx->key, rctx->key_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_ctr = desc_addr_val_le32(ce, rctx->addr_key);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_key)) {
>> +			dev_err(ce->dev, "DMA error on key\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_ipad;
>> +		}
>> +	}
> 
> [ ... ]
> 
>> +err_unmap_key:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->key, rctx->key_len);
>> +	}
>> +
>> +err_unmap_ipad:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->ipad, rctx->ipad_len);
>> +	}
>> +
>>  err_unmap_result:
> 
> [Severity: Low]
> Can rctx->ipad or rctx->key be left uncleared on a DMA mapping error?
> 
> Both buffers are copied from tfmctx before either is mapped.  If
> dma_map_single() fails for rctx->ipad, the jump to err_unmap_result
> skips memzero_explicit() on both buffers; if it fails for rctx->key,
> err_unmap_ipad leaves rctx->key uncleared.
> 
> Since sun8i_ce_hash_run() returns immediately on prepare errors and
> ahash_request_free() frees the request with kfree(), the key material
> remains in the freed buffer.  Moving the memzero_explicit() calls to
> err_unmap_result would cover both error paths.
> 
I think moving the memzero_explicit() calls to err_unmap_result make sense.
It still needs to check hmac flag.
