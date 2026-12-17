Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507724;
	b=BWUW1sgQeWwiJbixAvU9YD4ifLx/B72drNstjznTowSsbQsDoTGlnKshO1esr0ooi+rq
	 XE/ONWeAe8LvH/fpxGTdHvjApEjjfNKHclDoKXTdmMfecjKCydpwN7q6Yv0eVT5BSkNls
	 o4wasbE2NLL5GIaq5nFJ012H03he5tOiqytR5tVRr/CfG+6cbpxhBNtAv0Df/fP7s+iHn
	 odrxKke8U9OpURW4U92lVssoUkjVGFfFdQUBDD4mhjbd6I8wCWUJ+hro8MLDMAzLIPKaE
	 5bHAjSK/wbgowQmkdHJ6hIahR+PfF1D8aAds/vCCfNLM8JlN3+rLwFQ4qrTIqSbIyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
	b=JVrKFROsgdWiSkQt8rqdG1AsnA20ILgXO81eL+TBYbselrNC8dkL1hg27C38wzAAiiAz
	 Msmk1RfghUnl4aXhRsZq09LFLNk4aWLn5PNMBcUT5lkZT8L5X3CzeXuan8CfON/Bgp1Za
	 7Y128szLuleZt6a43sADXwj/6f3QW3j2MZeC2yCza+SkcWeBLZV8mnVYKhw90x1oIrrMy
	 SKehn010sv1vQ1Wqjo/2m1Ik51nt9X5e6W4RbViicMnSkZRq7SPLWL6qPZzgnaf7sOewY
	 H5jZkQdQZwfb9UkvhpzGNRRa/oiQzkG4qZwQe1GjSEZP4frAKHiQArzyWH2/kjWCXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAOuwDc9;
	arc=none smtp.remote-ip=74.125.230.136
Received: from mail-qv2-f8.google.com (mail-qv2-f8.google.com [74.125.230.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F668606A339
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F668606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAOuwDc9
Received: by mail-qv2-f8.google.com with SMTP id 6a1803df08f44-920fb2f0db0so3060466d6.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 03:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507723; x=1798112523; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=LAOuwDc9FdF75VsqiBhczVlIcn/MuQwFXJ0zL35uePoInbRyqn5Rn7LLhAcJgIN7ke
         3uVwo9ApRbtc2+zBn61ULrxHqG0b+L0rHlcbiS7Cm6v9+jU0XC10og4MUjEoFJgkq7BM
         4NPFux48gmLny8jUAb0Dvdc57PtKRWWCEO3PJTyBW+Vxc1XF3FlSWFgKtpGcSmZViZdL
         1xD/trlREdDKBt+jpDp1G5ac3C6XczcHYzLPJJ0+YhGveyABXWYzt8wkXMd/lyP8L00z
         RKCOcFWXG9FzS2XVbz8ie7Yj0idMRuCEwxxCVenvD8Llvczcs5ga2QJlU/qMBh/YXsDs
         m2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507723; x=1798112523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=NhCdGiLeuMno1chIydHkUzUu2rFHOpDi6ygcZ2QE/PMAib1MBs725HchUTumHdBraU
         S19xyhccrs0bMi2rkPVFtggO0sbaYMLw3jMgVgWslComJrNL3+Y8BmoUkXnYiE0ijNkP
         SdLZa0UhDTZiuuGYguXFOb6zF+P7vun+AfbBdC2O22ieAt5haZpjTCiiz02SmI7XwARy
         pmWVAbBaFvgpp9XVeWmEhApRlkERw2IXPSG9dlsrVDGOccfSESSBUR98OqguQlvOYcvo
         gmtRdJXdFM+Gm0muY96GinByG/P1iXcHwZA5eHiDkIQKUXGt/N5EnPiEAeTCd4A46rQC
         50aw==
X-Forwarded-Encrypted: i=1; AL+hErEsGMqY7yqqM9zwy3Yrg2apP9Q8ogURabmhhD8W8wZnpjyEAu9iVWyBzgKtknI0IYNYl698NWl/nqnoTS+VTD8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbc7rEIBU0UTBM0BnaGLqhlxwPp+Ygw9WIY5Lf0UnK0CI54BYa
	/2xcge/2AnbAJwOuHTt+cRjRWZ+TnQmzeN3sOz0oLRWNW5lPR8nh9VnB
X-Gm-Gg: AZFdTZdxmKdU3shhYW+CIIRVGr12/ND2+PNQTWOP9pG4w7lEpjSo3WGoaPONNaX19mv
	3YcpQgm+kVeCdTE5bAEzUA92IPk7W7tucUHDN1MCf3uQpsCXidyFd9tMxLXWcN/sERMI0z1+kVf
	SBrY1ASHVuRLWBzkeF1Zv9ce2Y4iD9uSNEUQgQbTYgFA2gFRFKMOy1LrhNp5GO/p0/kWT1z1Gan
	G0i91fOfBOEFdJ2j5ew08p4OuFC9JSH7Ljbr7hooCcDC4QpQ/7XVxyIM0Y+MijHCPP+firxLYC/
	bE4J4YTP2pQVM68dpuyJmUVC0oLgHRyuvd7OnVg4/tzoiL9T33H8xsYkZRJFGv+AQEpiRcxMQ4K
	VBeKpcSNA3gxfXj7OP2mvHLxE1o8J3LxU/Z3ohecjdD/3uq1LZza4mHlfFTB0lf2wVAHsdXZRoP
	xz6GHgmwLoZ8PjsZekRcTooKVDcRVp+Tq7JlFvCidB/f8+iF7dndC3TuXA47wnZEbo1okghfDDE
	NKq0CMVhOIvYcXmXPtSBBRkA51EzT5y4dXlgGkFzF08xAw/psUoNZb6vZ8Al83y7ISOGOhM6Jhe
	rSipdO9zZ7ZOV+g4rHJ7pUl+dGY4C3B97oETUvN6ctBzc3SkNy87tbrr
X-Received: by 2002:a05:6214:4610:b0:924:54c7:9e6 with SMTP id 6a1803df08f44-92454c70a9cmr18967536d6.20.1797507723468;
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm42390216d6.13.2026.12.17.03.42.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Message-ID: <91f707b5-8328-4ba3-b3d5-0f8ecc19e841@gmail.com>
Date: Thu, 17 Dec 2026 06:42:01 -0500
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
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
To: Hannes Reinecke <hare@suse.de>, sashiko-reviews@lists.linux.dev,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273536@kernel.org>
 <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 05:29, Hannes Reinecke wrote:
> Obviously. Dropped 'user_revoke()' as it'll interfere with the intended
> key usage.

I tested this on v10. Without user_revoke(), a revoked key still
authenticates: connect with kxchap_host_key=, revoke the key, reset the
controller, and the authentication succeeds. The same happens with an
expired key and with an invalidated key.

The reason is that nvme_auth_transform_key() only checks
key_is_negative(), which is false in these three cases.

I think these keys should be refused. An administrator who revokes a key
expects that it is no longer used.

I then kept user_revoke() and added this to nvme_auth_transform_key():

                up_read(&key->sem);
                return -ENOKEY;
        }
+       ret = key_validate(key);
+       if (ret) {
+               pr_warn("%s: key %08x not valid: error %d\n",
+                       __func__, key_serial(key), ret);
+               up_read(&key->sem);
+               return ret;
+       }
        key_len = user_read(key, NULL, 0);

All three keys are refused at the next reset, and the crash is gone. A
valid key works as before.

Could v11 do it this way?

For the test I removed the key_get()/key_put() calls in
nvmet_auth_sq_init() and nvmet_auth_sq_free(), because of the problems
that Sashiko reported on 11/11.

Martin
