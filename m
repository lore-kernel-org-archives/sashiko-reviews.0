Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328477;
	b=14aiu8aL1CtLPpj5Jj0kmT5Ue0m9qFmjOFAW3G6EoKxu5UsD5dj7DoH2cRtbpQKvUisR
	 HNbeEb0oBOGONw8H/2yRAPvOwlpERxD22+gDFEKymbYYqsxIJLPoSmbYsQz9bwdwOk0vF
	 E0v0EDxwNB10zY+U9ktVMQGai8YhjwfKZ/VsRQ7k1IYcdS/GTYzgNfB0GyL2PmDrS8ijW
	 dt8x2Tv7QuUvMbOIIhojvzvKHza0x2PMRNRT75VUHTruw/5DWpfIuWtNMpy4WdsEBvGV3
	 Pxy7xDXthbTghkCOiGyLaEI+0oaLdramuTnYWmxInrPLeaGKKLzldw079yFwF7VOxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
	b=L64igZtK0V/Aj1yRnOs0XJc2MF5vNEc8fIcWOMbD2zq8VGiS3iPb76IpYdMNyS9xBt3G
	 3HPiE8iLYggf3mjrELBygrPyA1UgYbk0D5tdk1Is9JaTaBOQK2X2gBUpUAo/thVAkq6rV
	 WDuKVt91JBVHEHnbY0xAo9QxQmrgneBmzPfv4DHoP1YPynk4wDwd5lajZYPGGRMq5OrY2
	 O+9U8NYn1lipC8rN9BUFkmTKQ9hy17WIkj/jOFNBVavdqIXGBMEdLrrf8BBhxJAR3uE/D
	 QuvBJubx/M+G29D/n2XBFv6PYord56zAy2H2mLHb6hfBNs1sTYx/twdbXRcZtosEu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQs28Q3J;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C188606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C188606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQs28Q3J
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so6545819eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798328477; x=1798933277; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
        b=uQs28Q3JZ8Zw+cp3ZbiQWwMJC0FOvRy8+iiKv5NzI2XlLP7gV3LqvjaB0nILw1/4mo
         4I+DBELHKhadO1mG1S0jBKF+54GqnEBLdeB0ayGzoO02vzqdQ/W4XfDqQdIS1vp/hRfU
         g+GwKpEkeybzl5597tM6BSr2lmqjVM6xa0Zc5n/pm/ma5AkmTwXE/DpFzzMRxZndAUQ9
         P/3Kqo2vOzUzCFBle2S8OsUc3HNkOU8G8JTpdmZyr65n172cjUBFUuyKMC7JX6Gd4MXA
         /D/jkbCx+rZx7y7xI23mC1gg0faRUpH3LkX52TfNzoFIeb52KroU8F1ea5LSP3QDdwFq
         JnGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798328477; x=1798933277;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
        b=ldSzRMQRbs1rpifxOmOYQIdKzRgvbMqUZl1uarEdL5CNCSONFG6KTspOhr41/lZoUQ
         Z6lnyNftbB7vJs6AMW/Aqzf3NOseImsUFaZSsQf104Vu0Wto+1ngkzdGsKc1cMRFMLK+
         itaBSkaGNzlvjEEyaDqHc/hJNm4mxeyAXguJubGBKFZDFnK1vLqU9YTX/dDSCFXX+4hu
         DYeyBPhs2kvsGIA+4rTjfDMADVQ+dL37M+ZB5xLwMQj2WDuuMd8fnxiZAs6A285PFWLb
         NKMs33v01pQSHXhoYEzSTr/uuKJiGCkfNI67LgMEF8PMpBlDVLoNqolnLega3KKxdwi1
         Ev+g==
X-Gm-Message-State: AB4q+uHN1mgt1LtkudQvHJQ6P4jSWBbXPZ004mJqU3Iv1+GXyM5FhUZZ
	dRTU1o+mPb06vgvLTy/YeycA3spklO/egSSJuGc+4dEAuksBDek4Ny7bcaCR1a8Ld/FXfg==
X-Gm-Gg: AZFdTZf5gYj7YtO5IjN1+ujaLwtYlQZO2TRhzmhlmPsujYpwaTMDez429r0Lx8zW/vb
	J34EWkrBI/oPHqLZaXo3kJx48KVficV6P7/z1H2nWMYuX+QD4GmKzOzRSt9xOGlnuJLSWl3zfBU
	mnFuSHtSIVRzGok3dZb8qMoe8tKZ3sWaPs8Ye22Nhs4B3YkSdBfH4p8TEIAGaxkzswyje6loBnS
	+QiGv2SYWxltcUSVUy1XFqC3O1KCj6dLsBs7Rabz5JhXUXLwzUoyyxIah5l3L9ExsMNVsr68UDY
	VqFk+U73JYguRSflXjtvF/nrznzQsxNfH9oy8KN9uvM5iR+FJceUhMEJIvGnCE12OwO800Jt3a+
	Jr1eAWLxWY3UA0NPcRWrTCPgrkQXxans2N62nAXsjVPLEMzUs89dU0LZAMMopw/o1AYMZLqVCGL
	EhraLjnxLac5OWGFXBzPMbKZ8Cj5GQCwX4XUcbNPA53zMU8JYd/q/b+2U/2zqfeB39G9iCNZsJd
	idB9JEGE3lyveLZ+J5ky3tB/VAK/TTURIaRIlbgWCRLIMa47wZ9TBLS6ihXS1tnlYzorQmgtyec
	sWuK5ww7CFrgEc/nD9jj9E+q/CX3rOR9Fvxo009Zsjskae+XdCY4jX/H50O8JNwYPJtgZrrXo35
	ZV5FMIqbh7HEI2Yev/eS1YV5BPTRegfdy/f4ger+fTuR5mZ14Waq61P4/oekpEwsZGl3Pzovz+N
	QdHjySnCZjjLG1hxJhYOKIBoJ3wlYKTeN8ySBgpynwjtUy22ekbYa4wDMn1BA4E7Ebavu1+qW2d
	PGEDZF5M/bmV0aUJpFpTgZDC/uNQW8vk1YbFxycw+o=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr22053718eec.7.1798328476598;
        Sat, 26 Dec 2026 15:41:16 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm29008806eec.27.2026.12.26.15.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:41:16 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Date: Sat, 26 Dec 2026 20:41:13 -0300
Subject: Re: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261226-ff-trigger-rumble-xpad-2@gmail.com>
In-Reply-To: <sashiko-outbox-289293@kernel.org>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com> <20261226-ff-trigger-rumble-xpad-0@gmail.com> <20261226-ff-trigger-rumble-xpad-1@gmail.com> <sashiko-outbox-289293@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [High] input: xpad: build fails with undefined FF_TRIGGER_RUMBLE in
>   xpad.c

Thanks. The build failure is expected without the series this patch
depends on (linked below the "---").

> - [Low] input: xpad: trigger rumble scales to 0..127 instead of 0..100

The range is a valid point: the GIP specification defines the motor
levels as 0-100%. The existing code for the main motors has the same
problem, so v2 will fix that in a separate patch first.

Gabriel
