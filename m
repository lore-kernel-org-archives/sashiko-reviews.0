Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272873;
	b=AstsBYmzgwzMICmT5xwnpNs9UVwasy4AUI2uTqkrSzOejQ43FQz/rIfLtPRlVp/FvlVF
	 602KtxoKuUoq/FRIePpsLuXvogE7wFf8oOUkE9J+2DmoXlSMPmYTv5rE2LoQcUtFERD2J
	 kbnH4VQ+7uq3sq2EIzGXMerGc+dD/8yIMJI9qNEllyRDuQr/xIwXtTHBsXMXO6A2Dtcrs
	 Wy/7c+lFvCIOzJ9mwmnERZ1KwDOVEZJVDP2INwV/mez/bQ/IeJwBVz1PT3AszoN+mCNCL
	 TbTYy3a25Ygn/So1rk37kwrupjBe1AKjq/uuqiwubeWOoecsttYUoeYNOds8di6YHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
	b=SEOb9VlzUN7UQSNKzcouYwmjaozO3N02Uyl/9mB3lsFUdJEeTotwQEahm51Dn7wR/XzD
	 PYLfXzNV5WrJ9n0qD3eF41crpjMs1380ZGjK9cyCkUCnavwrJp/wRSzzG7hEYUN0YkY8C
	 +7ezrNrzakilaeaLIu5sYZYBd+9LoLJUEkWNfJF8R1EHFOBzsA1BEiSDL91j50OQc39mp
	 AEL8jYnkzgVZdSyis0gbo8heQWe2VAswxa7dNpciPLHy0d2CS0+ajclaJkE7gVNSY7je8
	 7Z8bpeX0VUNIeN8sab/0QiWqp36nXqpx4xYXThGcsfwf9261fKdh33TLP0ZrFp0VzLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvuhzTKN;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F31C606A321
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F31C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvuhzTKN
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso35752025ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272873; x=1797877673; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=SvuhzTKNhbCkfqhaD174yFaNhuxpJ7m2QtqpKU2nUYEcLwtO5WjjoyFEBdCBk6y/dT
         YTDcW7OZezWGx2dsm++8xPa4j2Ag+hZ2U/tczVuLS9mzGor8mMjWqZXbAQfTsQrZ3FE6
         PYyiAEYOXkLZF0BTm6QhvjVFIuuj4zaYVZZBjTeIA9ZRgZdXqHyBhbaUym2hCdD+fwy3
         Z/IApFYDjSl9SDjDB08JpSnecqJqF+aJFe4bpQw3VOB9eAqvTaDbPmAkJRYmuv3ovGpw
         Y6cPUlUcpVgedkHixq68yv5/MF5X1Tymf6Y+2+lYwVmdn1pJQ10VMoEjahbamfQ/5kKG
         yL1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272873; x=1797877673;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=A9mxlu2M4Qhslr/MOaR46fxE1iruaF4DlCu9frJB/TUxeeQRYonZsTCUeU8SwTfFWy
         R6Gw7FgjZK7k2+2sYHe0OgNJeIHS2g4+FxaDdBojmrqidhv8PsyWm0x4BmqcVou+eTyo
         vC5FXH0kfDN2zxxKw3kjGjgIXeWFzCtetnKozUPA9T48GUuzmSA4OyVc7qzhhTFWOpky
         KuswHJj77no6UvLHn+/B9ku43jU3/VYw2M3X6yiLzXI6+/qsZm9UWPM3H/yOW2NASove
         djyh/Q+2hVLZcYjs/9nDXTXCiJG0cZKOLSmxTvubwTtNOxGdSBRyI7I2yWj3XNdajypX
         9+vQ==
X-Forwarded-Encrypted: i=1; AL+hErG6F7J5EIvqxMKyH3zer8UBcBAoUxZ0R/9cXI/5NALF8MNR+8KLC7cJ2C7aXUzDZTN4LX6R1j7bSU36RX3lHCA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9RBDy9xvvmXZWn/y5jY0XUiWNybZUwW8mIUPoJ0XW6MhsXH0Jz
	1tp2X3+J5XlWEi70536L9y9cSrkqOyvd6OweSa2ccoYQxzL1EOei2DKlXCgngkzy5QNicMkGozQ
	=
X-Gm-Gg: AZFdTZfEdJKgp8qOkvgAyYpQ7iPdtLUwKvUaoO7+uyeY/b6mFmVrwwO77PgLJygzcTm
	NewKbBCWglEwm+2yc9F4p8eAnl6SRoKoh/ILIYGMSYwYcApSCS+H/vEcC3r1DLDm8P5Wev55nLG
	tglZqaXAkJ6WUwzgkAbr7rAsHVaegbwovds3Nm+zVlTKAHHtmQfKYyEHtXeJfI2QGh0JISgVknu
	WybcmSbi3aYyGqlgIkuYedDnwxBZ5DnLne8C9uLuO/58FOECv8/TkkdhotI0IzBuwEMSTCYSL4S
	LGYnvy1uixh3RzYhSrzIq6AWI61GZedCIyVtTjlxkP26LZ+vbWp/X2VWjgnzLo+IYSOjmCrIFzw
	V4jfCbbd0J8jjfCqYCD0NGNORocLcR81N7oNuSiQaag77zzMxEPTTNQAdA6UjGSi2M0+hWe9PKO
	G4aXK6DWMdXbjPQdSpheqdT6Vt+7KZGvKwoI8dosx4OjnPzG/AYOYla5Cdx1Jino+SUq6nOcSVv
	3RzCMSG0IcVsVRdVImrIE5QREiNCNW24YABMjuYT6FIX/k0GYP1CEQPI9gVIj1RawMfshbZwdrF
	EhE6g/1LwmRq3RBmbJQuVGx2pW+k5PxG/AjKAg0Xl+Q2fQUk9O1jGNLnIJ8RSNoxuyv+nK+482e
	JKSdi4Hk8SMaInJJIkzFAAyVtUPdHy0DgIn55h82pcagkpaGqVa/ERU5wwbd0rsE=
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7302091637.12.1797272872494;
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156988.109.16599159984299142050.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Enze,

On Thu, 03 Dec 2026 07:32:13 -0800 SJ Park wrote:

> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
