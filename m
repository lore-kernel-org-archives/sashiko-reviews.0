Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272916;
	b=r444a253pwAiqKGCBP5g41fut9RZOv3l/Yms1E6Vzq0R5+zVCqfOQlhJkX2IfA5Rh2iW
	 j10XT+NhjX/daL1Xeh3syQzUW9upi4Fy8IYLrXiPQc2Rh3IezLbbPx85V/3TIgYj26KIr
	 AEkVqZCQr4Cjq0tsjCWS8nQpr1FBQvAGo5h0MmiWCB2bGhTXn4DMCpvKbTWLh6i9nH2+R
	 EamsWNFaZNRi1bBPZi5XWfYrybQJpS1lBcnTQBTUe2flG1EapJr1gRQHX5IuTx4juNm8u
	 5hEX9ZOOtcDk0loXwsodV7srCBuKe7+B1onOaJ2nQyCAdCv2+beSBq8Tcq1P6bora7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
	b=HoJrR3wi1vc6ZKq+9cIXv4Sjrw8aJnM2Gw+z8gjNAhqQyawfh5k4pFgGEGmTIRX7gNY1
	 mKqfD7/SXL0S6KVC75wSysWbkK8t+Ga+rS+eD3DmAfRZETLsyHPiT3wUE5+RSmuftIETi
	 Zol6IZOwxgTRmVzdRpbq3UtkJxB0J1C3G8npBis3XzbPqJkHk1ae83ImOgnWeSb5+oazm
	 FIY3c31jGyS94G2qxrYTmEhKW5u79iQUr5E/Jb7LMraEf/QxMvT+BOXoYehqXdqJyPom8
	 CfmwPemik8n8PAxJCW8Uc1hPxIjq2vCazahdbMLwTxbT6d2sbzsr5vuJ7yiZacnP1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pf/t4q0C";
	arc=none smtp.remote-ip=74.125.227.196
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41913606A322
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41913606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pf/t4q0C
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so371302a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272914; x=1797877714; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=pf/t4q0CT/MdOojmK03C9uUp44CCxy5lTDpWUmJdtWdlSghJjQQoNJFmHcimrnpT6X
         ohac9kDXh1sZoLqx16QbfqMMruIk6f5LaWMIqD0RMypuI5ic+f8HXxLl8kdEkUtKpVfc
         NP/jXiF2kgej9T6pTz/KFr38yagbUCS3xJ1IPO0BaD2cB9zENHc1vUKnx+Uzzh8PBwbM
         mvic/WtOedXQLX+NSz91KocjXyA2n6N/FUlAU+dW+R2QxMB1lLSPXQGzXxsf4Qe1C+G+
         w45QQP2DdDzPHoa/UnU/p06TsAFfeuJNBAO294GrStOVjew509frZeQLF4reXaL7mf1R
         Q35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272914; x=1797877714;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=ZdQngQIasblUKdKaiDt8iTcpe3UXMHFlChKmKXAyTTQv1OMwuDREt1RMjY6Qahq7d1
         RZK6sK9OsmHRWdy9fzUSq0eGAKcb+nLFXbOrcwFH3j1HpyKRyBZcphYDo02Euck7TAec
         OEWRSYLGSwv+x7F389s6D/za0i0QOgJJb6pttp1tSwSFO/Y7jd1wpgjfqaGJp/DtWfHN
         IyjanfJ0xzx78ilbE5I8K/v5/gcqEBmuWh9HEUscCRVglux289drKSHrbG7i62sOS6DN
         edh81D9PKdQPEnak32p936bU7dVZshdIyigoWbtUlEijsR72gDABNBsgUoLh+yvXDphs
         wWgg==
X-Forwarded-Encrypted: i=1; AL+hErFpXikEHjEKh05dp/ZarzoHKH3lzx932ppTiU5mJHBsoN6Kq7Flsy/nTehk5ucIrBa3UFWw1NCJ/6NQ6vOEuvM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Kg6zWxmR+Boe0CQitEYkmyEnMNjvdMu5NkFzGiBPN1LnC87/+
	qUtMGemEm8jvmQcZ7EE7hQqyEVyTh8w74ZLuGP9XJoUM27AKDYZcH+vB
X-Gm-Gg: AZFdTZcIQQtUNKlRfRG7zNg/L5joCbkNuR1zuEt1aukUJtau3xx5OsHafNrxTV4IOAv
	wavSxqOwEik+gDSENY3sia7ZEqrwr60ePx6LEMXiS1JLMmh+t4NPcmoWkK9AjzW6kMG18A5719b
	iuZwjk2BqUuzT5IIIkEI4+tEVH4NxkRpuoMbUQnPibyn/qtSwNZchFPUpawVZtw1r6ltFjm/H4s
	TowJ2Mkbo44mhPiEZQcSQXedgKB+CDDDjra5FXyUfgVqifEBs1ur9jmAoDnNIcnvOMQMk//ZbJ9
	pgGAzTzImXMPIaHUURVap1aHm+fJmcJdHKOfhPjRS+9yQRT59Yc7R9yu/PTiB101zYiKPMbQu2h
	b2NWNNy/qGh/aHPskLM8SSFJnJv5pSMnkPHI1o46n+OIaMvMyNBz65yAQm7oNi7VPefiQ5pXMuK
	x+8ci6zffbFvlJh0vs7uo+TwsCpNCf5OaivuglzaOZ/luMus4sdfEsHq2SLEeWEWKI/OvwtlQSv
	HkaG3dI7e617Wg3bJ1n6VUAtY7MHhXdqdaaVlowztVEQj9Qwd5d35inP6gfVwuhcYxjsYMT6iBK
	6mvlaAU9OTUMOciTQjTU7hedVPz6t0MMlGrBQUNWuG4g/t88/LiLB+7LWdQ9P6Cl7FQ21s93IbD
	IOakNbI10mdOp4Y5EmVe7BWfUGwtJZq7Ke/dBGCfYDoD4fQo1o/mWK4UUeiFeDg==
X-Received: by 2002:a05:6a20:eeca:10b0:41c:291a:befb with SMTP id adf61e73a8af0-422f362da16mr3988361637.14.1797272914430;
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU
 action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157082.121.15341682643867397930.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:46 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
