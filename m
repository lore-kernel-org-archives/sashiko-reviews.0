Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573789;
	b=5POcIOD9NOfnmquUQZW0mZVGUHwrZ70S7J0RCBWZ0GexH2EJqVoLkmg67ThNZ8iktONK
	 olJpO4FrNutmhDMwVM7jD+V/F9vShI8u1DR6fvKGt2EUmM3PlCH9zUkoWyxPvph7znIRh
	 Por48TpUoNAUdOGjKK4Y+AP523cJB7L4WmW3oG0LDaaMMFKsBDUYOQUJyYUTrCiMpCjlV
	 +f+0Jmw5EB+0+Bfnoa4ssipxvU/UjkyOD5LZbdN8iSis94BC2roCUtQT1pcYYGlUXcd8Q
	 +Mh7/66Gs5BH4u9t0SvvV3NE9H62mMlu7TfuLmYTH+aekH7T8gCPxzchfzSglhaSqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
	b=1EA2RRTd3jBswyOwt3BAXCiF334NGhtIVp/wfODNuZZsQMMTgGpBV/INWNDZJc7rX17l
	 JoJq8m6Gm8APcml7N3HVvtK9pWmBUpQGtipixNgzF7KM2zRQFnkQPDf/I0WOTKR8P5JUT
	 bGn0Kei8aqqgzAJdxIf/IMOhpfFkjFgawIiu9Ie/JF4Tb4j3ki22lya/61t7OvYEAyBww
	 EheV+wz8rF3CX+d/ojHf9HTFPt9ObDMv+1jNPwwl8A6zpsFzu+2NzYFKoeMojiSpKt3ND
	 W+tpR/3nQsdu4g2jE2p9Ehq+pSB5tfdbhOUhADe6r0qWAJA/vReT6ZDtqN5/A48M9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLkuxXV1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D07606A682
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D07606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLkuxXV1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so46378625e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573788; x=1799178588; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=TLkuxXV1AYbJT/SYPG0+cxwc1tHp+XczLu7oftrv1QVmKbp9i62uO9k6Asv8x3dZU5
         fxPR6cDDJTwLnD5TM5lyam4pdbqEGqBXEzVMbaa1Waxa3mrmJvRA7SOpVemH/FUcNUbB
         nfDX/Dyqf4WLLdZeAt0WjlFuFW9CPbxMOm35LJVJL3LfFEZOeJkQa1UAWgOq45pn+fhi
         /OaX3HOTfXz3iS6OdsdzVC43Y6jEV8RNgmVMpio7v3xj/F5UbxF8p+cKfUrXQMfye20Y
         aJVnVNNsc9YTm5vU63UF0BH5SMe97rXRPXClQ1s/2tZQVG7R+jKEzJqsgPHdh28rp2qh
         ocTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573788; x=1799178588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=ZtD89VWGdbps644w9MN/nsJhqHqsk3sz90T0buerkJtlI/uxpwsXtX4loaVlbGdKmT
         pdb2uzdCjk5EnbNnucqa1bJi25QgyilXUDMdtcfpNg1E2pCCKt9YFJCVnxBPdSxy/pMm
         6eZFtq+rmZQA82K1689go35gLy1ezZ4z0UwPtW4+mWpMCs+3KAkpE6e86lGrRvcNuJyl
         XqG+ep+3Zkqhy8uEowetC1IIb1fO2KF51tcu0HXGHIRlzp5NV1zbgnfrXQCykNKsn/YH
         Ejjqf06x0IicfjsbWEsODWxliKFVLavwH414eX0qZeTIXa+BArMb/jndlowiFLgGH8IO
         ETow==
X-Gm-Message-State: AB4q+uFOmOqqOK3JtIjvtzja19J+MLy77pOFIibFLJKz8YPfCFr2jCOm
	2maFHmv6oCEZxAT8mU5nv1iaAHqO94FDUYrLzzjejPFMX5zVpnA3/1pS4/kd1sy4
X-Gm-Gg: AZFdTZf5HdNwgD1uh7MWyWkfP/vwFPkLDc28IvFLP327cjcdbuHlMOYTCqVv3/SUcfE
	GgDMjiiiTEW9L/LARtSKowyN9c2ceIBLnkJvejUb++UH5Otwi8/d9yxCTHCQVJ/62QlIQJ8GPd5
	fO31dJ7A5GeHyODLc1pY7R4Od7Tdhcs2n0eL1j9F6D2RCmi/HF0lAENadgmytuXjl2QWoSzkk4I
	oCNjFpU9D5pcavQi9MQ849dVY3acwmQqyHJhuM5JeWfDGhCIJKRwx8QgGIF5evrPEOKxTNQ1l3E
	HQWVaogq78T9Zl8kanmRn3Ml2G5LvQSePHv2Vd52WWEjbRuzrdiX0tGg/PJsSLJuXtswYvoWlAD
	GxCdEirlTcZp7stFwH3cCmaBfchrrksxWDgMkMBuJIwy34CF47NYisg1AkfDqFkPFiqYasQQTFm
	KKGi04KOjMCUlQDMWGaGODl8ESpVMnq8xQPV4h1EiXa+VAmcOhVmj61GEpF5qF3BSieKdadMoKd
	Gvq8wF4sT9R4sS+t7QrV8k1KTVfoxyz3/i1mKcqqA7deefygcWXbtnMe/ST+feASB69k5tq9IBK
	tfoA6v+m9GZU0Rt2y3TBQejNTqoddpjtoMPfkzXHNBvFPZDtiB0zX4fK8lZAIzVfmHMFEDOn8os
	sxe5few/N6L9my5M=
X-Received: by 2002:a05:600c:e544:b0:4bd:b2e4:98a3 with SMTP id 5b1f17b1804b1-4bdcf8df17bmr280593255e9.29.1798573787817;
        Tue, 29 Dec 2026 11:49:47 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm44458967f8f.52.2026.12.29.11.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:49:46 -0800 (PST)
Message-ID: <2d87bc1d-8c01-4bf3-a133-80254b2811a6@gmail.com>
Date: Tue, 29 Dec 2026 19:49:45 +0000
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
Subject: Re: [PATCH v4 2/2] leds: flash: lm3643: Add support for the TI LM3643
 dual LED flash driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
References: <20261229190601.231571-1-rillian.grant@gmail.com>
 <20261229190601.231571-3-rillian.grant@gmail.com>
 <sashiko-outbox-291996@kernel.org>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <sashiko-outbox-291996@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> [Severity: Medium]
> Can lm3643_torch_set_brightness() abort or overwrite an active flash strobe?

Yes, on the same LED the last request wins. -EBUSY is only intended to 
protect the other LED.

> [Severity: Low]
> Should lm3643_regmap_config define a precious_reg callback for
> LM3643_REG_FLAGS1 and LM3643_REG_FLAGS2?

This only matters the registers are dumped through debugfs, most similar 
drivers don't mark theirs.

> [Severity: Low]
> Should flash_cdev->brightness.max be rounded down to an achievable hardware
> step before clamping brightness.val?

The value is rounded down when it is written, so the limit is never
exceeded.

> [Severity: Medium]
> Is the enable GPIO ever deasserted on probe failure or driver removal?
> 
> devm_gpiod_release() frees the descriptor without changing the output level,
> so HWEN stays high while devres disables vin-supply right afterward.  A
> devm_add_action_or_reset() callback calling gpiod_set_value_cansleep(hwen, 0)
> would put the chip into shutdown before regulator teardown.

No. I've reviewed the datasheet and HWEN should not stay high once VIN 
is off, so I'll drive it low on teardown in v5.

-- 
Rillian Grant

