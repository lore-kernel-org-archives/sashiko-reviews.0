Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374385;
	b=mlMBZO86URPFXV+B0kl/KE8HMPO4g8eN3KiCMIsPv9vsz04bh81F2du6j3wyLYWse/w4
	 1n4N+boE7iy9gDnaMXtssqT5K6wXBjwu7VA6JX8ZAxbLVcy3L+MZ+g0j/7mbkLL7Te5S6
	 sT0J/+eF76j72h7HT/eR32QS1l2H9zGROsiebG8aW8c2HbIf/3VzLtEPfSPevL699U6+a
	 Lgo+9TqTBRkHdyj1QcjLoMJM6x5hRx5Y4hkEHPJHcZJtcxRAaK36FHhFX9cRQu3y4MzIW
	 A71io73mcFz/8MYtUgjM5yUQpRQF4no8mVEEMpZVH9nfDKe1EWEqTMFhr6iG672x/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
	b=fOUUgLc2HsYzvGkZy9hw3mT7PafukK4wDYX0U7orPQ3jJx+GvRJoRmi2IzIEgwuC78Gt
	 4AZr4mxqjD5RDkn+JtFkjV7u+Xw70KWeDhd3MVzXOFlnC/6yQLGIthXDkkB1ycNFiaJxO
	 Q7RdDa4OW9z1OPgKzJNWlmpEt9BmKf7/2KntL7/FcSweWKa/a8GySzcIdp7iyw6t6Aru+
	 7C49Cf/XMhWkxOU+VDL1++c2ekzW8UoTj+B/9jr1U048LRX7hEAuW0wpvika7AKpbAOqA
	 M1FJQHVRKIcQzkgDwcKPnpRX2XimLQIscyGM1ShkFgAUSFSCR4ziBepI/d9/fIEL6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj6xy4E;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8274F606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8274F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj6xy4E
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so1033358f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374384; x=1797979184; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=Cjj6xy4EJKfdLB0P93whpiLEjoy1F1/FwB0WRTMCp9t0ib1MbJUyjdFTQS8qhRLZX1
         WUY3LoG8I1FEaj6oZibD/up2SC3cVYZUWNJBMEv3JqC2K4Tx9pLt8psyPBnIEZUKO7Zm
         g7u4N6xDqElhqugnNJ0TFtmpDwPwS8T8fusepbnqJzHHnUpwlOfdE+j2f9k9FSmuoy1z
         FVbCcOq8qpa+T7j7ENV+4V08HxtcFTkItGxeFUO0mAy7rZ2iwUMfACsPGHd15QhXVLJn
         Jr0gIv9dmvhcQ4K1KxM2DzIzhAb319jRwz1jF9XOYwJqBBNDNHtBlIFsuOhp9NLknAgX
         KPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374384; x=1797979184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=To52u8cRYFsL7NHjrqMKL1tOwS5nvFISDD/DeBxC1iXHwdMe6ssHq2OGZu8tGtpjCq
         3hVsUu/OJugUXaFc7giCg0w+CbMLdxI8ZZqzf6kSFoA1DfCcfSf6OunEN8SrvYSKZNwS
         Ij/Jd4lV+dBMgtripqXgVxRepMYwB4oEXDoKnd4RgPtyfkcfAKlTqVxPwmBJkg6IxsfK
         2nT0xp/6HBTOH6z8oGxuX81tXpwlfmpVfTRZcCNOwwohQfIFT1iyol77ujv3zQDb5Ilc
         btACvehTh21YHSwip3eaaKbXREOPIjjgKrWhygNqF9xw9PswwiIecn4I4CgY6Yk7NmLT
         JDrQ==
X-Gm-Message-State: AB4q+uGFbfFgUycmkoftbESp8pjEkv0GYibpc4mVDJyZz79cLJL7BqPP
	D58wNvPd37KBDaEK+x1LX6TEx7RwasbNfcocVXbZq8W0aRCoP8UZWlFvk05PO32j
X-Gm-Gg: AZFdTZedtQq+Au+/BfJzjBR7FdcydqXiT6BDwBMge1NG+kRB+H+HURrg5Wp1rLdJYqV
	HLPaqhq8UdhU80TL2EbZay6xRtdoBo5UIovDBk/EvUqva/XFV/XQrgS/lV9BMMlzoK1auTJNNvr
	lRDuTXvVYwzflC/spjDWcubLvG3W9+0vvdLY4gUmdM0Xt+DpyENRyGIqswZKgW9v3g294orl5Fh
	uicAhi6xB1kv6RrE6rpDPc2mKK2Zhe+85ZGFpUbbZ969VVPMJlDndIy747yO/yXz3Gl6bHdEGHi
	gY4NM8zuyoJOlqqrHdC0Humv+ZPV79Q7umVnk2zlbrjfZfPYrhiUyEr6MqxIuHAlytXyvjVq/4s
	rWf2RYk5SjXnqclpI8V++JIs3bZjmEOhBbDoaMhNiTVABrndwb36ELbRE+dCCy+j8wolnVVHrjl
	SEqmpgXOEyVya7/Zdkh9YYcxPQ2anmIBSz0GI+H9t2JkO0IfZxAoHCyqNamVxiNFjd4KSLq3WXf
	yWP9UktsXZDulmYVnLQ5vq3HIBYAi+X1dBtM7YSILkpB22VORz1lcwjSDvjg0v17WsWqWzpYXBY
	8E6OhXED40q2WDyB0ZAnw7NjjvPylFFc8CvX3/ZVHxF2X1o=
X-Received: by 2002:a05:6000:2311:b0:4e9:23ed:940a with SMTP id ffacd0b85a97d-4ea7ad5e1damr598052f8f.7.1797374383993;
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm1273755f8f.32.2026.12.15.14.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:39:43 +0100
Message-ID: <20261215223943.180580-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266733@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-6-wafgo01@gmail.com> <sashiko-outbox-266733@kernel.org>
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

Thanks, all three fixed in v2:

- power-domains is now the last entry in the required list.
- The gic1 stub has no compatible any more (no reg, no a9).
- The pmb node is dropped from the example.

Wadim
