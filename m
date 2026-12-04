Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402615;
	b=sBdxaLHSfcpV9GOyIct49FQeoqNPlB4+IoYqKsgOvBNphz0MzdJusCdafZa3jgi3m5xX
	 dk4j0Bf7b5RKWJdTMmROQrukewU4+fX1AWvedN1KMsOkp+Y6A4FZlJ6EQ5Rh9eVpqQ7It
	 yXwYviDJY5kl11dbU6mM7QAdkI1Ib9hhisr7Q12LB5269mMQ4iarP5EbU7IhMfoadsGLG
	 6CxBdH79k8rGgf8VavXFJg0Zcv0TBYrDQtYnUt3lRFoYIWuYl+7/ZpXm8QP0palAt61rf
	 kLqxpmcQGaOuJYW/JIaqrL4pdwylZtxJt+h3Cuti4c7zw8osc5xWG4YrhWZW7OPnPOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
	b=Y0mwdTmWR+UTXBV0PDQF7MbQ1wcACF75yo0JM90wEkZzZy2Ka6zMcqsJwos72YzJxE6S
	 5etHt8FYW59AOTIGu7apcj2ZqiNs9Eqnldbgvrb4iIWjeXQsKWP6dAKL8bAT34PTAsLl7
	 9amqARPDyl+IiDmmZIoqfxKlo3ss41Y9Su+EQapxAPph07qYNVNkIzls2Nw4mPyx/3va/
	 dxDZaRj5hTsA1L6icp6ZDDRqba9DmJ5OqEvjdak189KGma/dJyDPFuhnMrjyS+gvNcL2v
	 pK7+073wKTE/b2qu7VjPo91L3Kg1mqiJsgvmNwr3HKYRu/pxnMTiVfqDws172iBkwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAkxWPPW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14308606A336
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14308606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAkxWPPW
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so245945eaf.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402614; cv=none;
        d=google.com; s=arc-20260327;
        b=EYv/eFYIjOtpxhJxnMTGg2v3/E9CXimbaRIhkatFNVGObLNMoIcp83JBFFH31dqd81
         i5+6k2xntETuiAx8Az91G93Yck5UR7IMhQAmiI/4E7Rl1SZeMYgsBWP/HlrlGAMKnGgX
         jxKG2kqSJj8oWrDWKi7W9oQ2JYI5P5FcXxxGiQV3e5Z2hKgLicqOqThy9mtGL+oqgSJX
         FaJMpFlShK/DZr1WvJQc37O9VwQA+HsmqNFRJUdAhY7Z8iG2h2RrVSdFdkgo4fNaZxyP
         ZXnZ7K2RLh+m8V8PGeD9QefwWLVkZqq5/Q7rKr2+v4MVWUV71f8iUQmXYD/JleHx1TGX
         eHZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        fh=YlXtCs9AnDzERAajrljAMpcQ/5/rpMtLcroIQ8heLOI=;
        b=F3PwiEx9xsgD9r50xCQGP1mCgQnrL1rsPo3M8wOp/eN69L42VdeluZOtxOAK6S1EJO
         HwGdGwTxVTQr0wBa7R4tecOE0l255ezopxu2ebNd+ExV6u7N3ryWWN/DhHpdrvY7l1Me
         o3XHQKgfoFzfm4RcYdasClmgcv/IMjU349lKx28JReDlMMHugOEhMqKzXwt/AGxPZ8jH
         dSYHZV3EJDYpf+HJ2gODmEoDajI5jY9vAaK4X79NHd+E7NqIEnHsBr3hfueoXjTpbErk
         xcoCtbqmBuxecjLkJUhOWi5mMjkPMfObKvAAr2JlIHNYReI5TX5/+OAUF7XSdMswV4+g
         qHOg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402614; x=1797007414; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        b=aAkxWPPWZSjZ6vV6OKNDmMEMbJBJsosUfMT30+ngPSBRCy8pf9lC6CEiKK/rCjabKd
         K+gvWbi7Ce3usrhTZirn3alA3sz+nXb4i5wnhzZm9bxAwmWuMxytL2djyDGWqYVxSuiN
         60E1CMyQwh/+1BXRHl2ZetwvsB+5ahVcpn2mMKl6epKsnHwxkRDqU/FYtudTMx9/Snm5
         zn3Fssbohiq8N0eTb7wFsCOuLrKULIZDnZhkOTcC4xWIS+hRFyPZeTEmo59Hhy30ED2R
         9Y9bRoPFl8+zpMmp+zUIl/BqEaTx5rjoouudq7oNqRmJDaqHSxQJnG+SpJ40XYTpIcqn
         mbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402614; x=1797007414;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        b=MBNsOA2FZqj6R43C6rC5M9glZH9F1LNmqmgn3mWGYYro+3leGYsycwOPNXfCkDMkBg
         C29UpnKFC9k7TfzbLELxhOQ1GZL48+Ai2s7GfDV/6ZTeP48slly+SB7uesxdT947bvfZ
         gv6+i/KWoNEF6IiWrh1WHejX6xa8a8jXv18cDMgsjClMJR7vpY2j4i4Nw1yL1z5wy+86
         5Exd7R+DnSly1i2VBSH1nC0OZdXuoSOBM3rAhSvxlpBn2uSaoUdLHlxmsiN+UF4TqQ+l
         /fxgQi0/zgA96Xoo5xAISxVz3P3MhmNbWOCtvbiL3wWk3USRhdrR5am7mJcFOf7B7k5P
         v2qA==
X-Forwarded-Encrypted: i=1; AL+hErEJiDfBsJ5tO/2RnTe9ovEoAXSlT8/b6hSS667sc2MvjALyahotu56/3HtjE23l8iD9UA7MywKVWpMaeimygeM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9h/3hANk7JHE/OETBjCQqDlweWERfVwut0Q+IP/tvXuqbecbUD
	QpGrvnFRM3TJs9iSfQ99ySBdqDgcl+kYp5C8QBj893t6KsnZBX27dGzUWlTR8l8hnMJhR/3YzKB
	XO5v41nBLE4WIcV3rE2GqP+sDIdXde/U=
X-Gm-Gg: AZFdTZezbv2nZVVcx8T8TglNLmPLB4mc/9IuIesNG39RyXHgHGva/4vkRBpFuIgcA+V
	Q3CrTCRupoaz835rhIuPonzN1SwcXq0nIDledo65Lt/dBqFcNVDT19l+3V+mKuW6Rti9RhP2kjN
	Vwh8ZMAemmDAD/ByvF3KyZZxc1EAkcsij6vcNB4kGfjjkgtogkTZd/e0zHNXPWUlwAMb8eICHWG
	0yH2DwzgZtKRJn8LFKA8GAfyC4S2mhsLkfq7PqRAWcCkRoYqzDbhY7JpBZHdSKxRxXlvUF2yLYR
	iINZTk5Gy+Nc8oJ2W8Vec8efqnWd4KSRJib6wvXyddzzX/+q0PrmV9w91gOvu/XPTrlALcGVkiY
	mM9Lfsj0rWbJCRDfW63F82e+jm+97whmRllslGNcBy0818q/FCtizMxA5w31jbCrU3kh9hQjEMq
	NfndV5r12whu97bRcG2fR3tzN7xOk=
X-Received: by 2002:a05:6820:821:b0:716:f300:6482 with SMTP id
 006d021491bc7-71bf204ddd4mr2215788eaf.34.1796402613699; Fri, 04 Dec 2026
 08:43:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <20261204155342.59512-1-asafbertizlioglu@gmail.com> <179640028245.321593.15348754128136494597.b4-reply@b4>
 <20261204163014.194618-1-asafbertizlioglu@gmail.com>
In-Reply-To: <20261204163014.194618-1-asafbertizlioglu@gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 5 Dec 2026 03:43:22 +1100
X-Gm-Features: Aa3M54po9k_-QNuUKCe80ODE-HZa-_rsyvZwmnzN7WUcaPWcN8hFk66XRczOQZA
Message-ID: <CANOyQmHu1gRCNsHN_Z5y_AKc6FTyx0kCz_C=oin3x90uqBxRvA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core counts
To: =?UTF-8?Q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: linux@roeck-us.net, linux-hwmon@vger.kernel.org, 
	bakshansky.lists@gmail.com, sashiko-reviews@lists.linux.dev, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks Asaf :)
