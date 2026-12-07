Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672873;
	b=C52Y6emoaq0KqzlrhFwrUvwrlCUyknHnSdvI45an9rQPMUaBTncynOT7iwwFgAC59r3m
	 28tWv5WkC87nkdVWmet4XYDOixGvU5EZTG6WI3Ikm5Q7WY6/QRTvXqBSjLmh3s/Qyf39y
	 jcmDctGpR5zyUC4fngmsZNPO+4xW9XyAeVoloMigAXV6wOyUOtiHbXBmSEmXYP+8IPuAa
	 7Q6JVobBiIYxnxZUk4UvnM2xE8t0sukKjwtG70veeddwZmXJRR/3YzpYWSBZ07qANVOpM
	 r/Qt2mu2vy1H0MUjDw2sCVBFOUH17qH1E/ZhIkzR0bjVjTxhYREvIkuTJxIrFmIE2Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
	b=LiJVb8XwYmFXFVEZGN3BCmsTVBHp+vUNNWqbQHT3Q6ur+RQQKCxOTyCDn+0CEf9oJvb3
	 EE1wdX8STtiXdWNPo6oSS9utTn1tXYvEt6siKlpfsb42QpSClIOqfDjm7VFePRtVWCHuF
	 jLC8jimhPBR0x7+BArVz0FoyWrzbI5qoxsudxCxJ8PonaghSofgLm2UpvTflUsrr57gxv
	 6a7HmNmyYCtcaBWxD0WEwEKdANcmhoIqCTXnTVQ78nuQzJP//E3wnOnQ1SzYuVa7wdC//
	 s8Z12NqOUFdKITRQY6L/4H7npNRLkjj6qR4Of7aSFnIkI1lPy9aVKiDaCyKyURRaX1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S0/BXjNa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DFF606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0/BXjNa
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921ddd1c983so42634486d6.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 11:47:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672872; cv=none;
        d=google.com; s=arc-20260327;
        b=OLsjuKlQcgwW2PPUO9mI+4r+Ye0jrfpObPADRWS4Ism6ivDgwQ02xXN5M4enITuTOZ
         yxe7Aq+qrhWXiRgaiS2K7WczTLhrVxp5CPPxxKgWNpXAAQyvek/xO5LivnOsyYukEKQL
         UNulKn1LjFK194kDYEPGTqXsB+8CJOSlnG7BmNkcV7PoBcVoEXCO5TkFuD7Sq0r9EL+F
         MfvgtfUXwuXEKeau/aKtjSPrRXRPw6zJur1v4rtzxWY1JC8F8ppC6fiy2np3v9/1s0Ot
         gx/AE5RDpqBKqMHjeJcyLCKeLGSBmKrbtBIAJxHq2rVj3ShAeiOp9q8VDDoHsrC6hkQR
         Rxpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        fh=7XL+Rh0mlD/TKIMpbXid2pQOKOLU8yqGMnUY8+L0QwM=;
        b=Y6Lcmel8Y1OM2eGfrK7XwO07O31fzrW6VVlKCdkVnlCwgcE5QlNxx6Y2PDBZ1kYHHq
         0H87QVrq48SgT0x024GUfxBFhHDQtn2nU4e4HaOoatjhRpJlK0y4H09VatwbqLc3Ugay
         uepURMeKPfgMR4nB4b3UouE5zPSYF6t6icAWNTq4T/+CBhUgo/++7hjVhO/7viRmhcJ1
         xMo7oHWZZBKmD2zxt95ZN9oWXKUmA6cJ0iZzr6EySn+P1wpraYxbnj7b9sbXUUTjlwbr
         z0nq/T8fpSdcEjnzd4EFVxsk2jznNhm4fp4QFKivuSXzktnV9OtQz5nFaDVJ3MLd6OTv
         nKmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672872; x=1797277672; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=S0/BXjNaVGfVfHFKaAEFKrr3W1i0ovpQXJMWrEgWyKBtMSbEkuXhxA1LNCoyXB1ec+
         I4HnNJTf8BUFpsP1YeDSQ0kUFOL6C9EZralgv29DOmwTevPGVh3xZMSPR4UTQECBKIl3
         FOD6+l+8xC+9n9Yc2PkR6zRV3goQ54K+QZN1/RtMZ8lObP6Dz868HIbHKry7oTZw5rJu
         4s2OEbBZLWDdUzZ2AaQhvp4HloflX3qepWV/PxMuG9BLdcyVOXvcT51FHwZP2wqbTF3w
         yw5/DG2jin/5Fc/vJ1pO1WY/HyKJbEvVWtn6AbImwebWBockL3Vr17i9dFA5WkvteeIF
         szLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672872; x=1797277672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=2VzWlwz06cGsDXVV0TIpKjc58YDAo1oiDtAHzU9naR6rHewSXSr/QqCl7I0PkZFI64
         ylruPUYRUnDWHB+oUO+/GlDGfOW2gXqHs/KSVYEErg/ApiA1XTqiDcprmpbdAHZsVfKz
         pnX001vLtby3OvbCBoUj4FohovnvvoGVtXHNArG9Xrw0hf2DY/iWxbR8GUGSrYkd3Dba
         kEa1FV2uWGXPRU3jjhElVpgxbTtB5tMWBraBqTq3ypSr9nvfrWbllvqLCWISDhmmL86D
         rK4D+71RuEf1k1YALmYxrn0C68gE4/z8fbwELsSYpEOfP4FnUNPVT17Ha6gOqqDRjkQW
         IvKg==
X-Gm-Message-State: APuU4Z9ARzsEPTTN4+9Oeuap7g5i86QOBj2rTdv1Za35UYHnjRgl1pK9
	rrHVC7myWWGts3vJLhJoGY606azlr+dSJy1gTEpVlE1xpu7MmRMPndFZBI3DYdWcGmFKekbwvg0
	9Q5IgyX6Wv6pNRyyla8fJepSKso8kSFQj6uaJg7yRpA==
X-Gm-Gg: AZFdTZcaZ0cINlin6OSTOpBh1fYQGmV+38hGr3jbIvcn8DLfj5hvp1oqhQ1Uz9UYEU2
	u2c3vKVa1PYY6e5z55zARMQC4KO5R4y88LaIa/a3oSI1qq6sfL6cQIbKO0s9dKCAm35rD/SaC1R
	9lzG68g04hlEOeEeNQgFHqnPf7qoeE2TZigVwDMnW0vWCO/v6ZFjGU8nnT6zPbIMdmPfDVOjb1/
	YnStXOIuet1zS57QKUKH14CUcKd846dyX3SA32YTe6G7xXiBlX171muXCM9mcJKK5YmBEy56dAL
	mjHBVipbd0WVmszxKscUP9pMpy6yMyGyXBAk7lJ68TgMIyD9Lb/5V0O6dh+kZpQX2RdtMPsLjIj
	51USSmA/4zIQLw9NnB/Sc44jLYnw3vbLQggIjZw2vXPYLPIFf6BltI9TOT72RiObm3Q9IMifGk4
	/Jr309NVlyj1NTaYXMsLDtmZSeX6OJRROqqKIaUoimeohILbd4AXnQExvlJcMZ8uzX7V60bjy0f
	Bka9DsGbY3Zz1frkM1qohxMlUMEpFrrz1eeMEVQ823EFWFy/iEq2w5ktA==
X-Received: by 2002:a05:6214:29ee:b0:921:e198:ed46 with SMTP id
 6a1803df08f44-921e2471038mr153374446d6.34.1796672871787; Mon, 07 Dec 2026
 11:47:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 20:47:40 +0100
X-Gm-Features: Aa3M54o0EDFdBVK5bnC5-gZa7MxZw4s04xAJcQQLF-_Vwue-sSnLd6H8Jb0AUPY
Message-ID: <CAJVRaEV36sPg866ji3icwVZCzwruOB6GOGzw=+AHKenk-NHy5A@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 11:23, Mateusz Sikora wrote:
> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there.

Done, on an Allwinner A20 board. With 32 urbs close took 14 ms (27 ms
max) on EHCI and 32 ms on OHCI, where each urb waits for a 1 ms frame.
v2 unlinks the read urbs before killing or poisoning them, which brings
it back to 3.3 and 1.1 ms, about what the stock driver takes:
https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/

Mateusz
