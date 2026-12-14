Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272699;
	b=AVr20+/Aog43Lo7XpI3+YQ53O7yw0+W68fRodbXySa6qd271aY3IxyQEp4wYmg+bV8Fi
	 1o/aK3eysfnBOliI1HS3I7doGPTeV/u67E0tKlYDqE/1QuQv2qnkGP//FAr/eJZUtTGKs
	 hEngjm5LqlW067Lu4KTstREZafciRBeLzhEnOMb0UU/f2Cg3pU2gUBCku+3YInhtZ8g5K
	 G1KByDpB3Fyv7gC6dSkrTd6/EyiJaikU94gviqftF8jOhA+P7zF9Q+OgCUz1VK370HPS6
	 VVAZFc5l9E6LbocqKLc678ElghAmwkfcZHIlKcspAGte3As7BCIM7VpvZhU3FHgbSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
	b=oTgqqhmXqDsRq/uDEIoB3ZEvtWw5OvAzvll0UOPdPA+TvIj+dYYt2LII4qoBA1ICnhfo
	 DIiJ5PxYjtder0hGv3Hcgjr9n7TKmSsjEa/jugvRAjiJwBYRsQDHU53Z4TN/GVbNslOgz
	 mdMiB66tacBDmBo/vp/sOxEJwdwElrc5oG4GqEnhOtAznB+0a+hNUsQjLMCa+NZoMTU2z
	 kx+ae8PzAUHI+Rp6tQFuwYcnH/JMIRoB52lPS5Wgz8wRc5DdQiE9CtijRpphM7L++OkjP
	 cHrTwhHUcQYWybSXeW47J1qdTR/ebMSTAfhsmroi2hKL84sFJ9+7x7AmoaW6NyVEdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu0vKaip;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4AF606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu0vKaip
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso15098815ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272698; x=1797877498; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=hu0vKaip89v5OOsl4dQ0qSvwAY8ndpWTVmIacBM78tp9ImkOUa2XT7leJZeF2PTek8
         FavCQnhvgd0P9H4diPvHiU1UkjZkKbhlTyV64b+UjIk1+t6OsgsFT5oeN9cECNKw5ge+
         2hsaRrrANDTm4xZ6alOoNHLFAPm1mkm3Gciewaw+EKJc1Ax7gMP7gZOcf1jh5yJSkm/R
         UCud8Td5zm7HksPkc7dmdk+jungcjyc6qlI/IGn1SwN/YLj/AlzvnPx7OrjXy3n9xPrL
         ZUt2h9WjLBoE3YFP6IqDnw7zaG489ly9IIzqDe5x7EpkHp8Qb3kCr1a01vQMXwPZzuJT
         ealg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272698; x=1797877498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=BxDyXv92aCvKXagofRwtF4bXuz/gPZF0IQAW0THmvOL8+6vRG9DE4eVzKKkRh8eUn4
         G9+qFKvCIpcq9Oyn82RbCBQ9dZPYKJyX4q7+U08WsJ36V9X1+Yj5rNk259xcc48UkW3y
         5SCjfJgcELd/JTt0GlKkE27MQl3jwUi8I9qm9phF1U/M3vkmZzvByxRWeaGOM8CbF6h0
         spok1hLKPafBYbrESW1+2hVQcQcTX+WCpnKiKMFAhVWaFWdBi8WuOHonTip4GlSmXFI2
         Nx3hrW741tSF6njFOpQB4NCVFkyQiFrptLBPJ9D/6uKtof3MJrvTealHmUQDC0gcR09g
         XHjQ==
X-Forwarded-Encrypted: i=1; AL+hErFzqjcv86dmRJkueX4AJoMeFUsjLkB+JSMb5ZD8ZnuIzNkF1NKmPPP1c349FXhcJC+iSpShftozPAErJm4K2qg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9kkvnHisHYzlZbuwrWpJzgyflNLc7pbf6PQHiPLfbOJSEU7OHv
	m8xJk8jJKjzZfgDa90RTppQvtonihzEuas0E0/N9yCxs1Sck4/Eu9Mdh8SFS/Pj3NtcJlNqt
X-Gm-Gg: AZFdTZdKBr8aE9D/lEbJT/+NhPstg26Z8W0nWyqHzZ4guD4OmtF1JLY39gHvlZxKqQL
	uMd/Z0gQhONosXv1FW7N8j4vMezVAWrsr16jSJFkjesb/vjRVFELSwDkxmNnISUsdxRgpjTtXJi
	IMc0eJFojEmT/ViF9LpgRKs6P8YOWlbfl6tSuUH6ifhQjnyOSknRY4serBSG11TwPISc9i1wKZu
	BK4APofvYDtORdIPSXfCM4vyhTcpf9LQ4Yo9nK6raiiM9v/rKmXnad7NYwhurOximU/SWWA01cI
	qrfifKJrImqXKDKGAwt4NCW+SYjPibPkVtAf76uFXCleqL++CfVr0hmZcLPCANV/OgK+raOTnpS
	Q2efmQsRRD7i2Pk1i1YxGIfj6zyVRdDXLcq4MSEfSGcv2A3T5YcarHTGk5zNkrI2VF+NmM0La7T
	Gi9tVImYZAlaN31p0O+pny8piDWfjHdM32P8JkGohKj9M9oGAET8ZhDeQ5AQS3/S6LL5Sx+Rvb2
	1Jls5W+IM4OcrNwVDrdWJGwC8SsJohf7WxsotnijsBzjckKy/6H6N0a01tyJtWvbhChlyZZPSAK
	Uaip+hUcKDPkwy767EGKq2wq6mcSqkEuMgt8K7YAvtEBuzA+5KknOmWoEVdcgJ0n1CF76Nl6hKZ
	gBrqf/2h+aItpdosd4cYRZd6Je8LYeUtiJq7k3DvxUJuD92R8kdBSqfXm0K2uhA==
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr6717438637.55.1797272698048;
        Mon, 14 Dec 2026 10:24:58 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:57 -0800 (PST)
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
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156642.61.12723590220041605912.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, sj@kernel.org
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
References: <20261211133750.62094-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li wrote:

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.

Thanks for documenting this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
