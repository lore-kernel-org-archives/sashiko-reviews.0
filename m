Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374423;
	b=I3GUlFv4HDLp6xK4oqrsE6SElEg4sv2XKtt0mi8fSCQS/RgTNQFmNx5xr0c2aCahWQYZ
	 AB/UvSGMkEXtSkAcH26ho8VMr0dWVe06Z8U/6ssoNKt3XiglIFj/mWQ3qYxRllqtrLKYS
	 mdsrgdiEtPurkHS/6fkWSgtp25OJdF+8Tviqc8Y3u+HzVlYi5afc92M3OcGv3NKce/JUK
	 3UL9IcqBTLv168KM7Zc/18V6MjTDk1nW6jD0cqPx1rPLwnONWNsNiTdQtGV8rZKyfcfWW
	 3vOtuuxrc757RslOkKzeIZDoyU9dX3KE2N04dFzOe6hMkaHueW+01qLfYyQL/XyWHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
	b=OMylCETO/AufOkEreZMTDCRsc8Dhg8BrLMGMMJfLq0xylblB9V8OIKahvn5rwMu0AQPA
	 9hZ1/mYgZZ5U8Dk0VKBNE7vyzzOK1UY7wKhzkVrSSoRncZhTWudPiN9DeplfffWu4Tctc
	 4mconYWFtYe2yQDRdsDK8kecswkrMMFqTe4/ZdCOZelM/R/CFOghyB+nZFCAU9i/fvG16
	 qFG2ZaLjmNbvrXU/plkkGl3JeNVul/L91b1FYQY4hTHIjAHZ+IbTboLci9ioEgh8WFDFd
	 WYPoP2/6iAi3ebS3/ZiraJ49XJmMhh9UvwAdqi9Qr1eTLF41Huj3WZxzQPqE4/CdV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKqsVEDv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D2B606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKqsVEDv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11877255e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374421; x=1797979221; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=pKqsVEDv4hrqHcUOnOzL76bDteF35ldOr24WmekDChwTDaaKmqjkDQJnT4L3NwEPjO
         mvAWgbBGPQ7B3UI7r4j1YZcaOErVyeZBpErvimqgt2dxVFh3i6ZCAmRyJ6OH+jnMxAJF
         d1ZZbhTDxpBZK9UdZJ8VN/FKi+fiyjTa8kN+GOi3+KJ6s7f37unWF0IA798CFKGIHfr0
         rcSw0LqmXpS6I0zaoCQ8wNlDEiv43/ntwLxGV2eCfFCUJvawxALXEYLIqD/u7Pq0of4R
         eaye1mt8ws0tgsjg5kVb3zyqqpgCnXHU3WFyBdvqeKNQNaS0OlbEt9jlzn2JT7sHAyVl
         dyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374421; x=1797979221;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=kxgSKOZTBZbDcGwcwKFjNUnTkEmHDrCAj9L8zKKlWvvYs4xWehyB3n2BCyzWEWg0Um
         aQrbdq/WIxLe7jt0uZQwbUpWAgT+ZecufIuS8JNm+fRsworq9/dkJRaC/pJXegbXNvbG
         wIf7iQ4YBK5mUvXVEPuqOGsaHhWkz3wND7KeJ2msrAYbXjflh5KHGm9dn0sfU+bHhTb+
         hrymHhE9+qOBHP9ciGlAkkmsACFDWO7W95jaW0U0TWkSG1QcbKgzumi/dDeyLSWCcgGR
         /apDXe8npZRRAzQFZrn2bFlwsNya1J5IB53JKAlonwb0cteRkVDlRG1JzFUT6itymtJK
         cFFw==
X-Gm-Message-State: AB4q+uGY8KAh7qFfTaAzvg4SGvXNoHNUnJW4j+sjoMUWItU+5EYiF5hU
	ExMx0ePOtpcywZlbyXFluaYs7b47o8Y1YEmUrrkrfhlfZMHVJmBUE2G1eiSZxIq1
X-Gm-Gg: AZFdTZfYws0TNugPwub2PnPP0Z4D13Y5bqrBl4Dya8gA9D2Dp7jAb8UFfXZmEtC3DQL
	9/2BC8cPuUEi49KrBTGQZ5k+9kM/Xw5dMx9sOPcmEUcLEmPlcSVBJBW+Es0iS4v1KwkuA7vBnRP
	M1Sxbq/r0cHKiIH4wLiqYF/UbU5b5v+HRwAkbJ/NGXlw52UrshI00h+bOq/ZsLFbRgT8B35sFur
	Q8Jxwns7SV5gWu6AwIYedGekEDR1w9OHsAk7M7DnfSJRNPY7e6S01GPChbyCQ97xdR5yL1DF6Qb
	B7hgOkQLgl06crRbqwy+eI0ph1N5v8pFso58UArzysSuY6i6gfmwn//1CwqLEQJBvwH73andshz
	3+Rci1H3znoQWg++9ITVeZMwHxt0t76KBdJX+ocJWguceMHy2utZw4P+wN9cnSbHGOSltm+wBbC
	tZmbjd2KMHh0liJw04tU5P1waDDalEf/FFkwgokSc5tBITKO06tpj3QeBdcFNBDbn0Wl+V1r/Yj
	RxLjIyqBXo8LG0iHBMtuqMj+iTaZ1hVvO97dWk/w/qwyPNELyVl6+SD3e0vqmp9VSyqZhjwY00V
	YlcuHcUjpCjExnNSMc9ymHEOG10=
X-Received: by 2002:a05:600c:a44:b0:4bc:549a:d61 with SMTP id 5b1f17b1804b1-4bd936b2679mr7460975e9.12.1797374421083;
        Tue, 15 Dec 2026 14:40:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm7877915e9.4.2026.12.15.14.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 18/25] wifi: brcmax: add PHY and 20704 radio init
Date: Tue, 15 Dec 2026 23:40:19 +0100
Message-ID: <20261215224019.182408-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266745@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-19-wafgo01@gmail.com> <sashiko-outbox-266745@kernel.org>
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

Thanks, all fixed in v2:

- A channel change that fails after the radio tune is remembered, and
  the next call does the full change, also for the same chanspec.
- The SMC section is limited to 0x10000 entries (16 bit table offset).
- brcmax_cs_freq() uses ieee80211_channel_to_frequency().

Wadim
