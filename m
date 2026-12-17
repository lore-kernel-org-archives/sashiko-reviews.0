Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498776;
	b=M6j0jq9FOQtggJgdxgt5dTIG22HEow35s2TQgS1hUzhWHNLCKm30OhwdJgOsXQNVglCM
	 09zrzJoTcRxW5AhtGZtsY60+KXBI2Jl+3e1mkrt78XYOZuexOgc3Y4gKbzKBmZ+9Cj8Rb
	 uPL2FRhaBBuqpKDcHNjtp/py/OEtk3Wxg9nL+ZDGxfx3GE0UqetqqVR9pvkoObJTVwSgv
	 vWZRxAmPZ1TWB4ySRkrx9Gw4QkPbJnYfTNnvgsixl2jXcPAbLWskGwNdlYc0KB7lWTuFH
	 1ZmkYTiHJH3TCV7qU3xzmWe6zb+U9RaWSCpmEM+oV/pPRO5MTZO57sLXeC09bBr1PZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
	b=fkWfIktCvl69eOJsOoOd04/zhtYdKKhS1sDi7s2DiewvJK1kiYJdoaMTK7iXXDERQFEw
	 wMxGt/tjVXm5RlupgP0TQdy5z92O3kG4yIDh0QGAPg9q4e+j36swAoMJWObGtye7srbB5
	 t5xWJXVdae0Y61Dqi9xmKtbdCYa6DzJW1aO9aU2X+aGavlybJcQw5xIWvUU5DdWJBnt1V
	 Z0a5sEuJf7M8a1RUstKur4b65YE+ot4+XDC3vFqTvPdPf5BSbro8iiCBC8MMddXZR0vsI
	 LLCvgxAumKUJ1ymDpt4XWIZvjEdSNqTPjDCGjWC8PbQLAhbkmDmFPiqri+Wur4nKa2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3pQ2WSf;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217E6606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3pQ2WSf
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso3079375ad.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498775; x=1798103575; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=R3pQ2WSfx/yglW3VsUPpDb3enFjryAEXKd80cQi7ZMd3a8cN/edpzukJigFvUnGcLS
         ui2V7yWYMp2TXAStquTyQFLM2Ic8e9kCeJJ4UUwFnK7DPVA5cVgajFmY9cRmWj7cizy0
         JwN8yBZaFlqHUM849B9iZa89pHTn9gdmdzBGSVheX/JjCvLEkpc8TBfbsh8OuUL2n9+2
         444+2rq1JjeU/+mA0sGguTfN1578sZ/oGaMyw6fmcyxewKnEgbbArCujnmW8dscJiblT
         yM5Jg5uRzrhkB5D87QgZBYLKokNhZYXC5/M+CeDF7y4hUi5YokbSpvRjaNTeiWA4OA5J
         Jp+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498775; x=1798103575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=GhWmBX710WWAkbgB6pNlquwqbCHWdR38AH2plWsBPt9hyFVPRjcM8h0Ix57YVg67BX
         esKnuZqkRxQ9/yUCWlHBBLTA93S5ywOnQ+xucbXHfnb+iKMcCuPG4nsfBdTxp5rwHVk1
         v/bXWNHXIvAl1ClD5pVZ/+nu0DdY7f4yeOOqPgRCFntL5+u9VXeDPu+lYt8H44NVt/lu
         8luyvJBc7oyWsacegkFZuyz//L7ph0fpkLyN8L1Wmwym8QRG2LGm7v3Rwg3B1P+CBsyZ
         hHcx8UL8tUWkFf0xIgSSYuntvnc48NAusoHevgIk3Ca0JszkL6ceAJlL5pBgTx/DUvJw
         0HpA==
X-Gm-Message-State: AB4q+uEeJjfUAGexBqVGYC4UjnuOi+lM31DTbHzZbkZzGlX1gAfGHS08
	pkc1crqSb6x+t9TQ2B+5HJcEJAJ/TXfzRRsbqPc31/aQqS7+MkHoa9HxRUAutiyESyg=
X-Gm-Gg: AZFdTZfaKDtE6PmVgBTCHFfJCERMSKKa1/S2NxasMKGgeTnjztmtWAjrXZWHADT+mfF
	YDm9VW2q2IfQWdGBz93YBMsyB8V+KsagEEn1KfUDt2ntgUgo0MLmLVF55OiWODq2/zwU71T7x7o
	FyBZ3NW2CZ8/3ABGkN0NOKc/WXOPbXFSigiFV3pZnWyf8sbkfehPgTrDLYO1oY8yCPk+f+mwLXn
	BrJbMsqmlp579cqVlaesXo0sl6jYcZbZ8KdsZiZA72no4sGPG2yIpej6ECPLaWljRWr4d09n4o+
	LEIWUYqifSMJmJ5Za9d2Z0Aq5SbHS93nsaZGovHr3YhOx9wdLU20++LAu0mbQ7P2LYXQdDWJmJJ
	LtyC0OBRNR2HH5cH8IsCkZJMT/CNeV2dHTvbyxSF9XpaKu5u2pRW/ErcKPxPlKSg7hawcf/Aci7
	2DMseBfMC4FjHrf3QyHeCNL6XY6cefX3KEXx3iQx4VxHvKimxeMuUCbeT0DX1TwCeYtkAn6ZVi0
	IirrFKxdSOLUS+AnH/JbsaVFwHyXfXdivw/m3Y5JjQTjCAEU4q9HGeWeenIdraw7GxdQpXMKh4d
	5ybW0nAUeK+7F1xpuoi5A9Zk26b0NYi7fxwG9B4KxFUjk9dMJNw2lHRPzoePPCNYteO+z7cpNF6
	zjo9M4Y/g+POc2buEyYGs2ycSfURNBPjLIzAeaVi2LYE=
X-Received: by 2002:a17:90a:e7cc:b0:3b3:cb3b:1965 with SMTP id 98e67ed59e1d1-3b9701f85fbmr861994a91.16.1797498775343;
        Thu, 17 Dec 2026 01:12:55 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm15203840a91.4.2026.12.17.01.12.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:12:54 -0800 (PST)
Message-ID: <5bca3fb8-d1da-44d5-a895-fa9fc2660cc9@gmail.com>
Date: Thu, 17 Dec 2026 16:12:50 +0700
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
Subject: Re: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-4-c8228105579b@gmail.com>
 <sashiko-outbox-272922@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272922@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] crypto: sun8i-ce: hmac(sha256) priority 300 shadows SIMD
>   hmac-sha256-lib
> - [Low] crypto: sun8i-ce: commit message compares HMAC-SHA256 to itself
> - [Low] crypto: sun8i-ce: missing HMAC_SHA256 case in
>   sun8i_ce_hash_prepare()
> - [Low] crypto: sun8i-ce: unzeroed HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 463861702cec7e7fd1e0b851062a952ff53f44f6
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha256) on H6/H616
> 
> This commit enables hardware-accelerated hmac(sha256) support for the
> Allwinner H6 and H616 Crypto Engine variants.
> 
>> The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
>> HMAC-SHA256.
> 
> [Severity: Low]
> This sentence compares HMAC-SHA256 to itself; should the second
> occurrence be HMAC-SHA1?

> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> index 41d58982e03f2..380a6a2deb344 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> 
> [ ... ]
> 
>> @@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
>>  		.do_one_request = sun8i_ce_hash_run,
>>  	},
>>  },
>> +{	.type = CRYPTO_ALG_TYPE_AHASH,
>> +	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
>> +	.alg.hash.base = {
>> +		.init = sun8i_ce_hash_init,
>> +		.update = sun8i_ce_hash_update,
>> +		.final = sun8i_ce_hash_final,
>> +		.finup = sun8i_ce_hash_finup,
>> +		.digest = sun8i_ce_hash_digest,
>> +		.export = sun8i_ce_hash_export,
>> +		.import = sun8i_ce_hash_import,
>> +		.init_tfm = sun8i_ce_hash_init_tfm,
>> +		.exit_tfm = sun8i_ce_hash_exit_tfm,
>> +		.setkey = sun8i_ce_hmac_setkey,
>> +		.halg = {
>> +			.digestsize = SHA256_DIGEST_SIZE,
>> +			.statesize = sizeof(struct sha256_state),
>> +			.base = {
>> +				.cra_name = "hmac(sha256)",
>> +				.cra_driver_name = "hmac-sha256-sun8i-ce",
>> +				.cra_priority = 300,
> 
> [Severity: Medium]
> Does setting cra_priority to 300 shadow the arch-accelerated
> hmac-sha256-lib implementation from crypto/sha256.c?
> 
> Because CONFIG_CRYPTO_DEV_SUN8I_CE_HASH selects CRYPTO_SHA256,
> hmac-sha256-lib (also priority 300) registers first.
> __crypto_register_alg() prepends newer entries and __crypto_alg_lookup()
> requires a strictly higher priority, so hmac-sha256-sun8i-ce wins the tie.
> 

Yes, /proc/crypto reports that both hmac-sha256-lib and hmac-sha256-sun8i-ce 
have the same priority (300), and since hmac-sha256-sun8i-ce register later
it would shadow hmac-sha256-lib for ahash callers. I tested it by running
tcrypt (mode=400 alg="hmac(sha256)" klen=64). The result showed that sun8i-ce 
was selected.

Given that benchmark results showing hmac-sha256-sun8i-ce is slower than
hmac-sha256-lib, I plan to drop this.

Just curious, do the algorithm already supports by sun8i-ce (such as md5, sha1, 
sha256, etc) face the same priority shadowing issue against the *-lib 
implementations? If so, would it make sense to look to adjust its cra_priority 
in a separate patch?
> On H6/H616 this demotes ahash hmac(sha256) callers such as IPsec from
> inline ARM64 SIMD.  Incremental callers fall back to hmac-sha256-lib
> while paying a full memset() per init and holding CE runtime PM active,
> and digest() calls incur kthread wakeup, ce->mlock, DMA mapping, and IRQ.
> 
> [ ... ]
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> index c438cdb6af71b..b8311f24744bc 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> 
> [ ... ]
> 
>> @@ -76,7 +77,8 @@
>>  #define CE_ID_HASH_SHA384	4
>>  #define CE_ID_HASH_SHA512	5
>>  #define CE_ID_HASH_HMAC_SHA1	6
>> -#define CE_ID_HASH_MAX		7
>> +#define CE_ID_HASH_HMAC_SHA256	7
>> +#define CE_ID_HASH_MAX		8
> 
> [Severity: Low]
> Should CE_ID_HASH_HMAC_SHA256 also be handled in the software-padding
> switch in sun8i_ce_hash_prepare()?
> 
> drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c:sun8i_ce_hash_prepare() {
> 	...
> 		case CE_ID_HASH_SHA256:
> 		case CE_ID_HASH_HMAC_SHA1:
> 			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> 			break;
> 	...
> }
> 
> Current H6 and H616 variants set hash_hardware_padding, so this path is
> not hit today, but sun8i_ce_register_algs() only rejects software-padded
> HMAC on ESR_H6.  Any other variant without hardware padding enabling
> CE_ALG_HMAC_SHA256 would leave j at 0 and fail every request with -EINVAL.
> 
> [ ... ]
> 
>> @@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
>>  {
>>  	switch (ce_algo_id) {
>>  	case CE_ID_HASH_HMAC_SHA1:
>> +	case CE_ID_HASH_HMAC_SHA256:
>>  		return true;
>>  	default:
>>  		return false;
> 
> [Severity: Low]
> Can sun8i_ce_hash_prepare() leave HMAC key material unzeroed in rctx on
> DMA mapping failure?
> 
> When sun8i_ce_hash_is_hmac() is true, sun8i_ce_hash_prepare() copies
> tfmctx->ipad and tfmctx->key into rctx before dma_map_single().  If
> mapping ipad fails it jumps to err_unmap_result, skipping memzero_explicit()
> on both; if mapping key fails it jumps to err_unmap_ipad, skipping key.
>

I think it is the same as https://sashiko.dev/#/patchset/20261216-hmac-v1-0-c8228105579b@gmail.com?part=3.

> Callers such as algif_hash free the request via sock_kfree_s() without
> zeroing it, leaving up to 64 bytes of copied key material in freed slab
> memory.  Zeroing rctx->key and rctx->ipad unconditionally on the error
> path would close this gap.
> 

