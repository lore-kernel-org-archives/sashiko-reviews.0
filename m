Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799293;
	b=npf9ia9oOFhuV7ALcY7jtLYQASfpdcyicZ2IbuTbyU2iKO/+pH1hJXGikSZhJG3QhNE1
	 zWsdC77O03r8H/mEh2PTPYwMC3YhO+KFYH5+dJrot5xqT2LYif+lY7OpGjbm2WLe4KPan
	 PMfvZY2HUZdqY7amXv5rRGB4/lQRrrIEYBR+Z50BTX4pc0FzFMBR5+Gdc/imz7ylLs3FJ
	 d2j6BytS+1rEKmgzkl6Fcyv/C+zhaa3ne7vpTmghv5/wtKnSS3Qgo67hzXU+mgZ3bxiiJ
	 chDVSt2SamxLz87UYAFS3NDH//2qoI2lrIrn9Mn69zECK2VvCEb5ZXZfyH9XARb6CWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799293;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:Autocrypt:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
	b=C9RYkPew6Qlr4AFgR49EcfEOHM2X71nRgFKu354dNSCBrP05v+cCiAQxlXOpFWpL0kdY
	 WeMIt/QOCfpFTHQ1M62PO625YzBhVnPeI3A4vO1j3MygGJMZXznHU4XKfaZYnjEeM6l9z
	 A2DYviRHUO8kMeu7XC1ujEuOxneJZ3CEZmRFQNP2XiYsoZCGYxY9aMRWQkUYijgtImSPb
	 1F7sFgPW5XvYRtorJpRSlIUcHj5zJ5t8j0esn0EZ/sdldgtMfYTQaYrATzSpc3ueW0Sj2
	 evGTG4o9phalRY3pQyyLlhsKqg8xDfmGdcqw1wnN6SvJXOy7jhoTEWDqg/sNzpelFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bvTTpuun;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A04606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 06:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bvTTpuun
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796799292;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
	b=bvTTpuunuOj1Ccj/Yt2L0X7EDYPdkwE6qnvkB9UrBIbP4qhMFEp/U3/TrJGx1k5h33AOBL
	aQkU1OxdenWmB5ZqMincsto2xs1ltmPECTV5c/kjzreHQiW0MoMIel9Gsium6zyCeUE78N
	y2RhpZkQ3IsWcfHX+RpV0hy7n/oSLh4=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-IcQJgkFDNPmylrRtoxc5BA-1; Wed, 9 Dec 2026 06:54:48 +0000
X-MC-Unique: IcQJgkFDNPmylrRtoxc5BA-1
X-Mimecast-MFC-AGG-ID: IcQJgkFDNPmylrRtoxc5BA_1796799287
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso190409f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 22:54:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799287; x=1797404087;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/36DKAdS/2QFuzxDVTAQkQf8pms6EWCFmIHwZGffnTw=;
        b=N5vUVGKrX93m1PO7hbg980daLKHWY0DJ52zVEawMouJqoKxAQbpgAVVJxm/7L6j3Yo
         DSG135CDwkkH3RXB6dZZnE0IxDWR6r+7MOdTyHv1pw271LdQrJWSnsC4R8qfBqlqF+ig
         1TeL7aaOS6/N9Nv71TEsrAo9xUeEosRtQJxqkfZuXVoaXvuzhstWE4zpZ7n4tVnv9Iy3
         ooH3BqvjASuBXAiYtR4bGcZUuhKt0Q818UjLk6UMbKkPcyCAQsa5P3iF2MJvLQuexcFc
         sQarjCUI5Be6xyLLzIAZmNTGYI4r0xtaAXQL8QZMzSQ1a6EJxgXWDXzkSK1PHQjpG6pZ
         gZQA==
X-Gm-Message-State: AB4q+uEAQrAIk3PzJW3nFLMbhulM5lKFAXHgWVL3oMk8gCuJyxMrUBf7
	KMujDp4gNWImMEohWu24qbWWvj/gQK3QZg9wMjqsk2r8EVaBQ3eB8z999TSf60Xl2MfIEh8jmdS
	+9UkPQAZWWnY4k/VwgvXmwkh1iUbnehqKnAvX+npzksv/xoDvG0OBXtB1SAx3oh/BvA4olw==
X-Gm-Gg: AZFdTZeyKlEOREz0eJ+NY9uUZxfsduXOxjJa5S/MfkdtOe9073gwz2+2bJPecILgq48
	YvYLWuFCAFhWZgc/C00gHhz3oGHIdq8hWVw4IgUvtnpFOroICfgmuhOEWuyqHTZhtvjrmiqhls+
	2IObc8PPoKLpGlt4QUS9Qwczb5UnsINALcnT7TT3YY5KREBg3xlqSxOblnasAp2olMe4z9uS8IS
	4Cc7UZwGWF2yne/WZT5VyNgp97Yy7bHGxmMXFNZjJ3TEgTc2zyahcK/wss4Lg2M8q+sGpCEo35s
	gR/yWkZi7WlrY3nyj/URitaV9pMUxl97otS2tLm2gn0DIjvaPqMQgQ/0vJF/jXiztW+Umv0UgYF
	BbRgUXxjl7H+ylXYjR5+t98N9tSXBESBr4vqhLrlBiV9P
X-Received: by 2002:a05:6000:2b8e:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4e03fba2dc5mr1967024f8f.4.1796799286915;
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
X-Received: by 2002:a05:6000:2b8e:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4e03fba2dc5mr1967001f8f.4.1796799286553;
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm4304803f8f.7.2026.12.08.22.54.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:54:46 -0800 (PST)
Message-ID: <c3ca5d41-d25f-4a61-903c-7060ceaf6a79@redhat.com>
Date: Wed, 9 Dec 2026 07:54:45 +0100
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
To: Eric Biggers <ebiggers@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Herbert Xu
 <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>
References: <20261203093316.97847-1-thuth@redhat.com>
 <20261203093316.97847-3-thuth@redhat.com> <sashiko-outbox-247502@kernel.org>
 <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>
 <20261208182708.GA2884396@google.com>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261208182708.GA2884396@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TShpARoENMjxSQ4kUYrX45_7Pqp2NzGUlU8ul3OCeJU_1796799287
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 08.12.26 um 19:27 schrieb Eric Biggers:
> On Tue, Dec 08, 2026 at 10:51:13AM +0100, Thomas Huth wrote:
>> Am 03.12.26 um 10:50 schrieb sashiko-bot@kernel.org:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] crypto: per-driver FIPS check in crypto_hmac_sha1_setkey()
>>>     skips HW drivers
>>> --
>>>
>>> commit d6b7b3a077cba610436db798132876d0dbc2035d
>>> Author: Thomas Huth <thuth@redhat.com>
>>>
>>> crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
>>>
>>> This commit adds a FIPS minimum key length check to
>>> crypto_hmac_sha1_setkey() so hmac-sha1-lib rejects keys shorter than
>>> 112 bits in FIPS mode.
>>>
>>>> diff --git a/crypto/sha1.c b/crypto/sha1.c
>>>> index 4fbf61cf03709..83eb405f011f0 100644
>>>> --- a/crypto/sha1.c
>>>> +++ b/crypto/sha1.c
>>>
>>> [ ... ]
>>>
>>>> @@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
>>>>    static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
>>>>    				   const u8 *raw_key, unsigned int keylen)
>>>>    {
>>>> +	if (fips_hmac_keylen_disallowed(keylen))
>>>> +		return -EINVAL;
>>>> +
>>>>    	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
>>>>    	return 0;
>>>>    }
>>>
>>> [Severity: Medium]
>>> Does enforcing fips_hmac_keylen_disallowed() only in
>>> crypto_hmac_sha1_setkey() break hardware hmac(sha1) drivers under
>>> CONFIG_CRYPTO_SELFTESTS_FULL with fips=1?
>>>
>>> In FIPS mode, generate_random_hash_testvec() fuzzes keys of 1..80 bytes
>>> against hmac-sha1-lib, which now returns -EINVAL for keys under 14 bytes.
>>> Hardware drivers without CRYPTO_ALG_NEED_FALLBACK (e.g., caamhash.c) accept
>>> those keys, causing test_ahash_vec_cfg() to fail and alg_test() to panic.
>>
>> As far as I can see, my patches restore the behavior that we had in kernels
>> before 6.17, so this problem should have been there in the past already,
>> shouldn't it? If so, I wonder why nobody has reported this problem in the
>> past?
> 
> It apparently required booting the kernel with fips=1, loading a
> hardware offload driver implementing a HMAC algorithm, *and* having
> CONFIG_CRYPTO_SELFTESTS_FULL=y in the kconfig.  fips=1 and hardware
> offload drivers are each their own niches, and each of those niches
> tends not to bother enabling the full self-tests.  Some of the offload
> drivers are not even tested or used at all.  So the intersection of all
> those is quite tiny.
> 
>>> Higher-priority hardware hmac(sha1) drivers also continue to accept short
>>> keys at runtime in FIPS mode.  Enforcing fips_hmac_keylen_disallowed()
>>> centrally in crypto_shash_setkey() and crypto_ahash_setkey() for hmac(...)
>>> algorithms would cover software, library, and hardware drivers uniformly.
>> Herbert, Eric, what do you think of this suggestion? Shall I also prepare a
>> patch that checks the key length in the generic crypto_shash_setkey() and
>> crypto_ahash_setkey() functions? Or should we check the key length in the
>> hardware drivers instead?
> 
> If your FIPS lab is fine with this patchset, let's just go with this
> patchset for now.  It at least avoids adding even more overhead to
> crypto_shash for algorithms that don't need it.
Ok, then let's keep this patch set as it currently is. If someone runs into 
the described scenario, we can still add more patches on top later.

  Thanks,
   Thomas

