Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594165;
	b=lolc+qK0cUo12f/72xZIzT8Nq1xr/51gZn6/KWDdNDXAax2JCIbtinSY+F0wH6M1sMA8
	 N1qU61kNuOWA2gYEdqJ8oSgVlnUouPrblSckvNsYLtft500EYZXxrNIfbFhL24MzBUVxK
	 IsRRUyiOWzn2b2RfAqnSbdiUzVNlyYzURuDcfTNu+TN5xFGvE6tNkyVszNw5cZ7LDSGKt
	 5JaOgc9KLOGH5lRN1rfLiJmADFDvZIPT6nsioHhGiYosesIieKWqEofGtloQ0dbq0llOn
	 qlunlL8YPqeLylWeoTivOO3fHb8BarkKmKzBAREkpLXga/4KIX0qsIZcWSrMTVwFeMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
	b=m9WeAk+na8P035+TgYMNSSXN/sY44nOEmuMdrWMxl110PQ1IPS5PdbxXQ/NjL1X+Zxlh
	 OXzy7KMfudbyfK8gKhU5ZOoUjR0FpDzWaVL1AEQ+rh37dN1dv6LxVJbwap2wgMsTplpUh
	 HS53riUefuBvLME58lRXrCX1/W0DC1ORenqHseyHq5Z2csvvKhAPzdSE+iIfNYK3kAniE
	 cYHtzXKHUtLkkvryM9M+EB0fVkAjQm3YKrSqbZE62lyGKNJnc77T9urawkNws47fcGVi1
	 HDEIbNoo9DAta7642o1iNkt3LCDycTs8iSZpmiaVEFZWEGz1MzZrumKpz6Q5dY4Dk0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsZaRoeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0EE606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsZaRoeb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so41539685e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 17:29:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798594163; cv=none;
        d=google.com; s=arc-20260327;
        b=GajgPLaPOQxbIUoi41Z84DzBaJkisvKzfw7Q8DcCLQ9KO1MqPMYNqAzpwUg9avaoZX
         Yqzlb+xsOpgk5r81zO3yxpk9v+PJrVnUYdbnWQhLSplUAQ4LFs++1Asg836avPCTrqGT
         7RoxkNtENeC5xLEje5YDCzCBGT4fW2KaiagU0kyCoATTm6yEI/OzMk1+Tq0HakgKh11Z
         KiT26pMEcANABpJuDbv0SPLO8Slf/V7CCE9XgY+mdeVIpdwJtVVIJzOH15bedlehyQU7
         WBE9MsjvcjL6xOoMw3vcQFeUWAZU64tr89tAC2ZBYf7uU3gudhrGsZPqqWWggjmcdHqf
         3ytA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
        fh=jWNwy6Wem1sO6YPg8o3OF+daFqsm3EVaS1mbxgBvl0E=;
        b=fd+u3wZ0cAQEtEI6JYtN6mfslutsGsPdkHawTpC05vhXBqqyCYcPJgWio5w13G38iK
         u1TQdW1z5I4kmZYOAgh1F5HwTC6wed1gsQCryIRkX8ssKnRWO7BcJJbGhKhoWGzMptxI
         0kv9hwgBU160yN6zzaU0YEArIHSrzLpe5qGQ7BQPJpqTT/ytbP3cL/IRIp0j3OrH5hQg
         ClWEca4H0xSwGHjKVErgCRdlIpVuuUo5qxwP1kk2Bb7vzmHnl/N9Fh9VvnT3MY3+MuAy
         Ksoslcg3HM4AnCL0DPQLCiDtribkwpa8URGclmAuv/YCX94Lzdvu1p9/+yrpeZ8pMhYI
         d73A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798594163; x=1799198963; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
        b=dsZaRoebx6QHRNWXhLrgGTMKohXp52D7h9aJufjDZ8ehjyiiPTiHbwbnV8Igeqm78W
         AEj4hPuPDbBS8ZKKVmwOD8HrBL2MCQy+Kkk8EwDQWEUMBBUz5S8es0/P9+Cf/TAqKcKg
         r9qDgypGl7qowEEYrO7K8pF1vf6QFvm8jOMvzlAqm0/Pw1TAOIwoyxkMQm/dK8e/8kft
         gXocltA/u3CwXf5ZpRuZusbXaDBL4RfHAI29n5ah1/NB8Sz9rz7cNrPaw0nghV7Eng7p
         pBY1aMg9+Jt4QQ+jJ6e1Cllm0wzx0gw8GSSu4z19sFwyxDRy+n3q4KWd4ZLFjxnQu8Tb
         rjug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798594163; x=1799198963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
        b=kHFAOwFL4GtPHBsVwLwTHQE/5mAVaFdMCApcL0SBLZLtfd6UTwuECcpp7hM8jZkjq4
         JGDRm21l34RvOvQj0EsWMF2XIHvSgeCcdKfVrGlEjc3DFYDk3wMhCYNBDm5B6tcwmuHi
         173JhxBOlo77Tf9K9Ogh/sQaWv9X9a9MzKWru6i6cE9mK6NsP+9+THFSYnaEy2XSoPZS
         cqRpdgQyP7D8cb/hO3azX/O2FfTamThoaidfWJakHllCOWZ3iSv8Ss2K45apU/85Br0z
         SUQU8xS7I64AXhSEzC9qsl2mU3ygXtPig8eAwiPoUtWBAVKkmxvH8LGFotsFJordQK1l
         AvzA==
X-Gm-Message-State: AB4q+uGJqQm6X1Lk8LJzZllNN3rvaf7Zpw+2I2kqjS+t6yvKGVHHy1gs
	IN9L62tYd7p3m0SSswIDh0k9kgf9NQjhug+bcD3PiNxUHNvgTl0G5KhgwgRQaE5vtobt1Vm1KXK
	q2u335VHkyhSkdggf9pqAfMX9disn/kA=
X-Gm-Gg: AZFdTZfdbZeIh1wQcaiOcMuTKtQfavF48eyJ/fRy7lfHNpv+EiWbXYPaPr5R70Ig612
	MfBsXMYMiGSP9YQuXJ9RS0akXf3E3l4hRYbGEy4SP5f73cl4sLegdhj0XOypZeRaYjUikXA5Qzr
	l8UcjY0ZJ3C7hDgtJ+E9e9Ju9DvZ3JXDZCddAMHD/TWGjIOeP5T2bcvQYnDbAd+EFNub92mW1oP
	+SJGwtxhAIEMx797r9CdfY6Lu+4cwRV36TImvBdgfJd0q/58qZXb4tfvi22RPx2QblRHwyf1GKC
	w5qy8i4Qf6NcZSqEUE/v5b+k1RiRDi3XTYj9BniF59H2SpkIUnTQrJG/A8Q5sbpODTm0XioY4N3
	CqC35NuwJZe7oUnsnsLrSblfHv4XE/19jjCH8UTZ9BZj6jUDQQ/wi0H6Wji40UGPs0ClVQC470l
	YiFedL0jBfuvJmsVk=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr373927675e9.14.1798594162914; Tue, 29 Dec 2026
 17:29:22 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com> <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org> <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
 <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com> <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
In-Reply-To: <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 02:29:10 +0100
X-Gm-Features: Aa3M54qwjpdBQc1FMst7a1OtPtE3IXiYJLSi6wcZ4yJKGe3-54SpF8bC5ea9eww
Message-ID: <CADpv5=3AzMaOv+sywV99Q=VXC69-vGWxd7Zm5jTew_EWdKH=WA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Kent Russell <kent.russell@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 2:04 AM Timur Krist=C3=B3f wrote:
> Could offer more information on why it "cannot be properly supported"?

I don't know, sorry. The reviews on amd-gfx don't give a reason either:
https://lists.freedesktop.org/archives/amd-gfx/2026-November/158054.html

Adding Kent and Mukul, who wrote and reviewed that patch. Could one of
you say more? Thanks
