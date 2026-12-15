Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313468;
	b=Usj13HngYI3Lldue2fuI3kIwpEXGi0DQ57bWKq2F9lE/IVmWlZbRkf8VWmitJvZOZRwq
	 /sVC+NBaoTQS+6uOjBKVooIEnCLYtsCHfm4DtOScnx23Kn9QzkmNmFzuEXvTrYfLM2NwE
	 bu8Za59FITJrSxbwAU7QJxUax1qHjV8fpmYxY/pyPtvIcm7PuNyR3Qd45NU0WN16skNjf
	 gRibHOitlIOTSq9QK1I2AK+IZHfp7naCP2dwtlg5rpcaTbSQmxd0uEY8Ua5Iwr3Y4Qyr7
	 TOul45pk5N1cIa4xQGgivgCeQuPO93BOz/Y1fN9mlasuby+Tooh/JGoAyGOIXINLRwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
	b=kwCvtuaV5sRbMq6ZE30sDaNrZtKfxjgOJN7y5yrqloTBLlrviDlLicdr9is4u+O59NC6
	 2yDDMGVQJ3rtsYpaGKrMkyUHFFHDcUxB4kENUlF0f37o1WSL6FU6qlM1xCX68+sR0X8KB
	 JszK27BQJTuuDp2LNbxuM7+1EqC4VIUzpjLsRgdJUkc0AfT0I5f823QE23/MKM2LiT5Ly
	 Ao546aauefIkbqMUuvMSYefaYID/9pIT+ZdwZShz1IuIYpPu4FPxA5oC3t9+MoO9e9JIv
	 J1rfJ7rvjDhGJE+qrmmX5UVlh7EUqb0YcxmKrNnB4ZsXDyb6rG8ECjDDPVHzRgpfKhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JvVbv57/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6907606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 05:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvVbv57/
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e8f515955eso254707b3a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313467; cv=none;
        d=google.com; s=arc-20260327;
        b=YQPQwQs9NV3GNBZ5Go7OVZQXMhnjc5A9FYK3vf4JyQTYqJd4tJ+hrK1ww8NSVsm5hq
         b1iMK/4bfjN7Noh+xQckPt01cBUfDw8z7iryQ9x0Y9Q3WaEdFLn8atVHCrLXQoQn2bqn
         4lKi6rnuFggtF/DueXZscoSsCiebIn5HUoLwvPDUA0wnIQ44pWt/NGanJhcU33QC8L8m
         6/m40V/k6ors1LLBW5+PH3Yn0RUErNP5MdSAPS0Fp3utMF2n/fRszBdUqhbR4ixxLfm9
         1g/2WOXae8d3z7EfWNw0NvU7ECE+HW7O0foqEnbuHKjYkXd5FwAyr7XCR1WJzTlJNG/T
         +cgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=DXJB/2fGIYTg0uI/v7jSRIlhUO79YdH8ZRrU+IY3LGUWPGknfGovVeQle4lZCtQkgD
         Ucvuny7GaaQIMhBYN81iIpDL457hvjYhGIA9bbk6i5OBzeaAbuRG/QVCjiKmoYYjyx7/
         LtRdCKpZqthO+xxS+L80+ge+HlVbTogdOQ56m5chYr1d2+eBsOXDStn93beYRMfgL9Fr
         0ZnsK5W24vd5Fk2lNIwP5nVVAb+INTu8smG5eJ2G+L/wWtKRxWO4b1zYKPusLGhpMiNM
         /sv4L6SrOhcmRADoI3HK1mvJzrSz3Pl+QomoVWB5rSWL9ewrP6e30bh/pjW4IQ7cF6TD
         S32w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313467; x=1797918267; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        b=JvVbv57/VKbHjq3xOKIP+5DrMTU4Wm+0wOQjv3PXKSElKGE7AUI4O6PiuN74xy82vv
         mPO+ZwRhvAQf4twV92ookdpG538mopmMQ4Ae5wlG1LgM26AmjQyI2dxdRou77VoGGENY
         mx0Wcl/JD7sfZv36edDtw8Jdo++dVTZW2XHht3UUGrPxpA76u3+vrCj5IXtcElXw0eCP
         ohM8/YFHcKExYa2QpJNxpifmdn4YVBLr4w+BMpYmM5g2ZzWdJ0yyhUV22eE9MGG6csll
         q5Z+E+NE4UK7+ScyjVbsFs28VcKxAdxh/TvOHYai0eVqBG8oeJCUm7+NS8Ye1NaoRIGq
         68XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313467; x=1797918267;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        b=sBpVqnkNWdRug2SfLhl9yYkp2sqrG+/EJCGq3beIOLPutfp0B4nvMIlulQu2rbK51B
         Cao7w5MO/yZCDIuQkpNYcRgCl0uxZXj3weU7dncVN4wYUmhWOn98tKlP2emPJNe/dd6d
         2gO+oFf2kq2RIG4rg7uT8Z5LvqaPUC1oY5Z6Q7UkCdRarLKiAdYdzvodI5HEp58+C0od
         hYhzK8VHLJeU46LzOzdS+mrM2S8qkU35wV/KkrSw4KNLA/0t3k3wStY8AjdMiLiamQB0
         AFg/pXsxDhynytKAbFJiG6HxlWhUi5LgqHEayyJvl4a3T/OZpQRGhNVHxcd6+c4XexVE
         lr7w==
X-Gm-Message-State: AB4q+uFuIY6zufEKWyv9BGBWXnW1DvcRHOWSPOIoqGg6UVERaOQlZvnb
	l0xjqpmbpQFYXN9QseGcjGGl/s+k0I0aS3E+MrzQSbsv1khPsA8dqDmrQZAIxY1bbEDF7nSqRUw
	QL8D++iyq+EB2N0k9OAFLg/Y2D8Q8/O/CVQrB
X-Gm-Gg: AZFdTZcQpt/fDTWj9E56oByV6sfUgBIkEvtwNJ5/+OfSzer17g/LsV+G+EWEBJ+saaX
	bHKr96mTLC/o6j5qqtlCToQE+qiaQQJgp8Cnwj06tK/BKgFRw4P+NLCDIO4XySX4/z7Qow5ydD+
	olr5+Fn7XHvi+xHbig1KVXEbazWI/VzfFnVlXBNlgbV6zO3Q4fFl9RD8feraYcuZhljkJd6+NNu
	NR3KmFY2gZ90QRaLDX2mNZ7kVxG1+8NL+I/4QI7HNP9aXSO9IMybyOhuR1VHSB2nGtp0w2L6gPv
	ZPif/D1CfnmWNpsLncLYURWGcHQWrIEPVJZ5TOL4kyuRADvIW8ffeezR/xIj/euud4oVJLxzn5r
	qsp8H92XpllxJiq12S24GdqfATzhK7ZDlm2h6SrNqClT8oLwOZyzoBnnVQUdWZcpC5GQ5at0bM+
	bk4AW5hFXCisclaaB7JuFZZ4Kmwoq/+aWX2Oc1IeUptWGjq1N7ZIzEkgR6sZZMcyV2Wfb/9Q==
X-Received: by 2002:a17:90b:53c6:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3b931c359a0mr1004722a91.50.1797313466903; Mon, 14 Dec 2026
 21:44:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-4-phucduc.bui@gmail.com> <sashiko-outbox-268444@kernel.org>
In-Reply-To: <sashiko-outbox-268444@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:44:14 +0700
X-Gm-Features: Aa3M54r7_zocwOTHToPCkpBACTlEzdtT5FRI_jaDFdas7ojkkgiDgFqWZMWPOhs
Message-ID: <CAABR9nE8r=LTewKiRVWfLJBeAOK+qyWxQxWWAbYB2T9kqdGHSw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ
 lookup errors
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should this include:
>
>   Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
>

Agreed, I'll add the Fixes tag in v2.
