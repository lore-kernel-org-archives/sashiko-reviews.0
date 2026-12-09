Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858099;
	b=M7W8x2cPXF3UKpcw0I8u8z4kcAGlr2FqkFDkEgCMeFbEc+rM3cEWvhbyH3+De/x0knwu
	 yuxNtZGXWPkB1lsXBMQaGQnUC4oqFer/+TJNZLNo+VtWV+Ij4jkoJ6IYo2+U/KZOu3/Po
	 CW2B+u+9yUy3v1FgW/zkUmNeHU77c/HBOtfZZwkSlXj0VORimtwsCMAruI1Xvkg6E0InB
	 VM80dPgviXjNqAmQtRrF6snRWxBvVtyICre9WKInCR0MFbXj8+aHM970wp98OwVt3zm9O
	 I5swpxNqwOCv58cdejb7aIiAWLr6DEhBL6jKnjJeKBDDDLeE0upN+3bPlbcsEi8ivwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
	b=yNIq0zkPPeaeDWN5DPxZ5fu5dFppoIibthhh2iCF0txos7rNnBbL/jHD4hu3OkHy7trS
	 78v8sH5/8d7i4h2jHH2rW7aESL0aijZhH72xPOb6mQBo7ZF/RSMjX139syDB9uAiQH6cx
	 TByiuKHBbU/UjwHtg93uIBKkXy0SOaxemqSHGkcO8HCOOMmTOWSPzEL+gQNe/5gEcvQMj
	 w0sIGquKA+9XXAPilmVRgmknsG0fcmLh0DUsA3TbJYoQHfIASRWkC3KWvZopNX1kTUchR
	 Vt1B+yZ3/7Z4GZW0dx3lgv0ksDSHYXLP04I/LfBr4UqacVZYh4dS1SuZT0kBxW2v4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iU+Dz9sW;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA2D606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iU+Dz9sW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so2619994c88.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858098; x=1797462898; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
        b=iU+Dz9sW686Cz0Nu9gMcpcWMncVq+1OEoG+qPshjN8r6RwfTFZVg0CkGuD5GDRBHPq
         oXCsE4OMsFts3kHO5CbS30cwRDZYiGz1FV3budMtmiKZpSb2XO606bXbfVu9oc1aGi8T
         UN2KLiU5bb+uWtfmvA+6z6ug3UHduNfnBE2bpgOcZCr/tQUGmzxUXKSf/e+y3+5gkAA6
         lXeH8pOC3gBK1LF3wp/jhn+kiHq4vZahlxncPsjkSgdHgXyW2zjtHSlPz3aL7iAEJkSZ
         ik0Sy23d0EMeY0n+nmg/l/+dQsQ4cG9+6HafcxJGkVG3xfloGhKvXya+u39DYVLhqwl8
         w3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858098; x=1797462898;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+5iLvAe/NbYrK6VmjZwXrFAlVdAHUhhnslhNYRqP5g=;
        b=Shvsm4kelkHZGsYaa7Jm/XZYWQbedvSZSdtj7OCrq5CLxGHioagkRKtRkxyaqkixLW
         TPDHVA+bxwSqQNv1IPWpr/bpkjaK0qs5otkFgC1x3ENMaKzJhy9QXeA7P1FODsmS2qs4
         dEJNWohtHV6YFeGsKnIYGDlM5KtidhJJBgQu47jm6+wxxXULpaL8T3obYUlbDleNXzUQ
         JJYIi4jZQBaZp9QpcbJkSS0kS03kl5VNm3GoC1BueGdRexnvVcZPeD/vns1k/qL9n+Yd
         m7ia/fr+W0BTEs84f0EAqro7WyAlSnkMTT9FwLveZYZkd9IBiwYJVKh52WtP6hkbfq3+
         4uww==
X-Gm-Message-State: APuU4Z/GgWmPdvAI15ijBF4hG+AJcZIycbjsjCyt42N0+dwaV6Z3byDT
	L5JHKoUTtx9bOvVrpk1IlweKqFExHJR3/WcmNP52ofqBhRjMkDqqQ5y384hkMYvtk6YWphYcMmu
	sXhfw5T0=
X-Gm-Gg: AZFdTZcDIhBf+Dz6IxXsjhgnHWi/ipLUWeiVan/ruwkFPtMDGvX2j7cSU3YbzCh34SS
	a+XNu9tGtWgBnq7FfEzEPHu5AtgVRu6knzf88tvCu2DTu7zJKh4OGuKK2FRXiOanw5C0lT5XcXu
	KvymmpSWqvLCq+BND4PZ9QXZV51tdAFJkLe8eeJQjlg+tQHHU/lkuwiPU//K8dy2muuy+wW/7Cp
	zAXpV3H+68xDI9bNM7eyEgGJJN2d+wwBXU0GqRLkJZaaq8K7a3fPKvTIAGL+sudViRaVnZwAznb
	m1g7Yp4mx//Jup2uJexTXYA/3c33FQl7poQerwAXoGrfYTN9TNgCCyxl9aJwKwMzgdCmZO2cM5e
	w5N9LyEoLV76YuYV5auwbvWEvbuvG/X37ok/p88g6sV2IMEfw1I7/2CpC6VuytIfvPgIPfME9iR
	dH1j6WRXsJ79lr+QhAjcOtNk2yXHTLnCH0GC+bW5bZ+owB3sN5JJKGHb6k4sfiTqftzCRJd6MsU
	bS9Kgg9YbrRliAkoCDyNvWzujw/bQeFnxCMhzzao2Vk4ZVFRpaxajOALHvtSKro30YimtoTrlkg
	XYqFg7+rktfl4fNpKNEcQxicrgXapnzPlhUU87Qh+EvZoIrqgJn0U35E7f5AK34+Vkg8l+GXLQR
	N5jYMOehyekBIBNPOWgAjnYjwK2vMXqFxtKvNaZ7GL+cfnEo=
X-Received: by 2002:a05:7022:1507:b0:1b2:60ab:1e9d with SMTP id a92af1059eb24-1b5fe89297bmr4047391c88.37.1796858097757;
        Wed, 09 Dec 2026 15:14:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm12895147c88.2.2026.12.09.15.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:14:57 -0800 (PST)
Message-ID: <5159590d-585c-426b-b10b-d537b8a8d105@kernel.dk>
Date: Wed, 9 Dec 2026 16:14:56 -0700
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
Subject: Re: [PATCH v2 1/2] HID: uhid: convert read and write to iter based
 ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-1-6e2d6e83abfb@kernel.dk>
 <sashiko-outbox-259406@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259406@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can returning -EAGAIN from uhid_lock() lose wakeups for
> IORING_OP_READ_MULTISHOT?

Hmm yes. devlock is also held over device teardown, which can
potentially wait for a while, so trylock is the best approach here. I'll
change it so that the waitqueue is woken when devlock is dropped with
events left to read, which will retry a read that got -EAGAIN.

> [Severity: High]
> Does uhid_per_segment() split ITER_BVEC and ITER_FOLIOQ buffers at physical
> page or folio boundaries?

I'll change it to handle everything else as one buffer.

-- 
Jens Axboe
