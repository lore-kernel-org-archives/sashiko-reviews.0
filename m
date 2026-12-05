Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468391;
	b=j+u9qjsuLXLf5RB5md5jc7W4OK75fwZZZvDGtxI58gR+3Ym/P51a7GD+PafA2OKjQMKM
	 ninGvlaErFKLO9px7AdeKx+Yz7QyMc7IFnHQViRgSj7FJ9AMz3LAJ0U5N5vZbE1Va7CBt
	 rICKgEJ2gLYgq6VDZk1ab4+OOLgDieCzlX2Mt4oSrSCxO/G0/6Eqi1Mht9EZlG04SNf7A
	 RxEb6TBpxEFnanNVQSIVWZQyNlDt1y169H5uT2GI3sMtj8jY0POJGYVEcse2+A9B5FDRz
	 4dgsDQC/vNph4WAsrzZqp5ua+2pfr2kqVGp4cezI3SMGi6WAm9ywZcEDDn8nqoba1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
	b=xp2rYrfIVTL55MOmuZBNVfETTqucReaFOnnLPfyQpIJplnqlOuxxkyMdAf+x+Nh0yTPS
	 W1AcRSwX+TlC4POf9zrMz0miNzIybwo8w2ugj5pWssd0bGRCkETARhYh4n1VCR69gLRut
	 Pf43NJf2hk5l+4vB77SDEn/3iU5JdK6s7BONdCBe/1uRL11N7Fe0mMbUIbMilBktrKimP
	 iRSAaO+aA+sjcfV0BlXxef1PcEqe0njyg6z1/gOpVP10Xxl1yTx9+5V7KL9B5spD5yRfG
	 ATuFrhnsG/BrWE8mstILhpbjl1Oidlr6GxHJGErX9nLhv8SjyrV0TU6NFvylq/pOJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSjyQbbz;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E08606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSjyQbbz
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so270332666b.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 02:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468389; x=1797073189; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
        b=ZSjyQbbzprFIcS2/FU7HOIOc3crUIXjjDaS9rzemqBKMV5wHHJjGsuCn0HVXXLqVUR
         3a/29Dp1OrOfWfGiw6Wu2fUO65q3QB2uvEBmQZUhMrahLnzCc1kagrBGwWP6u2OAtwU2
         60wc435+Onw85adES85QI5cmEKTAAoQLXZ/2rzrWn42tBLSkIXWNeaGwmmY+C6N2AI73
         voimvbtmXUSrA7qCkvw6ONA+0JSYRLh3KStQXj/09Se4lCDwxJgnTtqjhh/1jxeQHe8B
         dH1aPz0MkIGmPkepsTXs7/gTD7WA0796qUGqAzT3U0oYX6qEbUUQGlONcS1wXW42MnBs
         R2gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468389; x=1797073189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T+FmTJpu065OhnLLT09JQgO9VrZDe1M553HSRu6lWYU=;
        b=kMaYXlC1mSJRhjUsoMxls/FLaFLWe9KOWi/ig9ldQynv72BFV3O7BSg/ZrkmVAXExD
         vKFqcgmcuOa8wUGPew53Br7WBa1HdrOczGUniecDijlJ0oRaWeKkhenKqR8l/X4m6GAO
         Gc3iI8XnhlyC3wQgNyHwh13gyGLvgaBmUyk4cuVLwBfhIoyYvEeMkDnZcB6TjS/YsNAj
         u0NX2Eii3UgcKNwkDoRz9MWB1VNcemgl8T8jR+/aMTPanZY6OTw90WTyQRECH4fCrNyt
         nRglytRntPF80e+HP1uspTAYkfmYePjxw6v1fMqLK7Zg3Y1dX7+9SSy/WW34YIA/q3U8
         UBWA==
X-Gm-Message-State: APuU4Z/nhQHmjglCLWxuoBIDgDxlV8Dp89BQzDBUqHZA6Guquxo4pIpL
	FZjE50XWnViCN3T/uqDAGgrHYDQOr2qKcr1ceqciUpfjyaW9bTuERq08LvtLr7IL
X-Gm-Gg: AZFdTZfqDiGRtuXdWSqK5Odj+EJmCcDz6ldFOGYhMmvmptQ8Z2zB2uBinX/JBZSbyrh
	tocX6gandmq2AN/+12IYHbwd6zXsRjqgN46QdbqA8sN3NzbZmTmgAXfSoQWUdfTut/ltKoFwiHU
	Hs0GxPNS9cLJvCeDHn+UIbRH6di/SgCtTWAxtiaRCBUx8dVmu7Qesht1OjA1cgNAR5EUM0OHhkC
	B8upv1G940nNM/NsJBbgqUb95s6P8dZnBve0XKW/pVuJaSvI+swZfrF7RaOw6CqyhNuF8hpcDYi
	Mbr1I6rpWv7jqXx3lFvZEFiA3jPrFVnEMPJrnDU718E2OT9BxarYe2e9wyD/2yQP1MKsST5FB/2
	3l9yh9JZ3kDOGJTp+bUbX06Ko03LHZ2l3s8rPJX0Oq4EFcmleQH3vTr4D3gdV87GZSf7TiclfIx
	hINd/cXgVQQXUK2PV2F1UDOdxSiwpY6p6hKdZVAVz55LrEDgrtrQb8X9/ZHezwYgNBzK6B3f5rN
	xIigq9PrI5WZ8VjN2DvH+HaZLgl8nMmrV62uOUiTZ939DgwczAVDFGgFSvDxYxr9MO6qneAS36g
	WcsQw0bgisuwigBVKZ23XPMBaA+AdIajJ6oixrdFBjdk0jdLpwI=
X-Received: by 2002:a17:907:7294:b0:c50:750a:6a1b with SMTP id a640c23a62f3a-c526223e76fmr347674166b.29.1796468389166;
        Sat, 05 Dec 2026 02:59:49 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fcf5sm233987766b.29.2026.12.05.02.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 02:59:48 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <4a394f1c-8b74-4672-8e0a-cf366e6640a2@gmail.com>
Date: Sat, 5 Dec 2026 12:59:48 +0200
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
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
 <sashiko-outbox-249399@kernel.org>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <sashiko-outbox-249399@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> [Severity: Low]
> Should gpi_dma1 and qupv3_id_1 stay disabled until a peripheral under them
> is enabled?
> 
> In sc7180.dtsi, i2c4 is a child of qupv3_id_0 and references only gpi_dma0,
> while every child serial engine under qupv3_id_1 remains disabled.  Enabling
> both unused controllers probes them and registers unused DMA channels with
> the default dma-channel-mask.
> 
I've seen some device trees where I2C controllers are enabled but no
devices are enabled due to missing drivers, like so:

&i2c0 {
	status = "okay";

	/* Samsung S3NRN4V NFC@0x27 */
};

Should I do the same?

Respectfully,
Erikas Bitovtas
