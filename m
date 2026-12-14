Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272859;
	b=Do81ffrPefqO120R/aTpCQlflO6F2NvUJZLyjHJN0mfZaldIu0Vg+SoJW3iKWvrlwC5w
	 AA5zpq9v/3Asxc2Grf64Lp6g2Cqzhn9s7ojKtL4HFM95+r/wKY41hnyfU5WhsRImwnXeY
	 XJOOjAVl0sTrR0X21TbcYg564jRUPkH3G1g6RpmkSTlRpgUScE7LDU+ApsgiEP6P14CRl
	 dnVB1H3FWeLseRDKvl6qS+D0+rUVwOFFxIZV4iFePsXQEXHlf8aYiTCptGSDUuAePyqMx
	 Ld/4t/1Atzw+YtYKcduH9VcEM512JaRYVJwDt18YAaBUAXxawpsTkuTUpk4m0tHoieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
	b=Ub4WIUuNCYsB69d8JqeTB8g67gBtp1o97LBMXeerB1xERCbROTShqF499OR0zXcxFm0I
	 EaGDjOGDycf12rhcVFfSiILZDHD0AUpSC52QOfr+XFn36qAVzJyPz9BGcmxlcMoRNaArF
	 PUBIubKtGHq8A6COgK8uHzVmlZTIa2g+tpLrNSaJVBBCjJ8R0oNoEpnHNDmiWQqMLwOvu
	 A/zN398D7r0KiqU7NpedcTsH5SY6hV2JVp4A0bH5cwZLT/zdesEdmAllxyprcGJMLVidz
	 GNcBD13xddeT0Jm9w01YYvL427bNnSJX7s2KTj/1QtAsVm0eF08xPFoRjf1cY0CAqxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwzYFj9F;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1202606A321
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1202606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwzYFj9F
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so5413065ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272858; x=1797877658; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=KwzYFj9FAaGWeVRXeZFeFMOX7j1PTPT1XLP2UEhywVe+JzyY/hQ0lRFRErkVbpQZrx
         W6eCpDOO/Goi56R+7EN3WR/rJBAzI0CRh/Agm8ygAmU2droqKPOITek5KRqYbMIZCKvk
         vRko3qwUNaPfJ+1wiwcjpNKaPoSxhBt5TxNHX7ua+6r2m2/ikkxHltPRu0ce7U2hBkNh
         QEVmluTmCkvm++w3ZKLUi+NeR+QNO3UaZnsdxrRwtMl60AS6tpBnYYbNleP8pORKHlQe
         z5WYo5wIKYUEqZLF0wUrALYHAV38OVlupPCynX0+Ufawa6T92ugihJxJNyGauzsxJcqv
         aHqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272858; x=1797877658;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=TWy6s6BQAHbFDZBTPUrVOsS0E//T1WoPNRBayw5NSv/74k+46ogFib2jFl1zBKZ6l3
         OIw4fZnq+Tc9s0z2Mb2LDhsE2Dfo2YY27h+pECE0pJ71cnuBr1lWYz8zfXEWGjOfY6JS
         71pvRETbnk51dgP/x5GL1l/SuqKqR9i1uTbHVCQJG5QQ7+92MTehOeYfAJfHhpZIW4ns
         5amMF3ycQZv3kN77Y/hDNQmdOn5WPvOHpJfXRKa8GG6AH9ku8gfGd9s8KMpnbfXpPv/m
         r4LISZqhO5gTIoA3zUrAChctlahf8Iz3qa+YKLrwTtkxNItZedycfNfcqnfQX+qWrkkm
         ED8w==
X-Forwarded-Encrypted: i=1; AL+hErE7n2Fx0/NUoeYGP1q0a846fV6JgvieRWdkrFSV69OhR2cJHjChjlTwjOQzXtG/L9ylYG70bmqAIqCjQq2Oqig=@lists.linux.dev
X-Gm-Message-State: APuU4Z9gtfHqJ6jtJ7eVYG43gE72Et2Cw+pNLlhxVjArkVz4NXO0QrxW
	QwNu/RqOxOBcfWfUJLLWgLb8uaYUv4vbO5KcgmwEPNSVoZmS4EQd+qcn
X-Gm-Gg: AZFdTZff4YjNFTIhRKwvDsIULlbBWsl7ug2YmRdgk3JB53ytCacBWOh+KxKmBVL3pN7
	uVsWAlETIbBUQooYIWdpPr72D/akv5VHTLvW2AkH2YU/sEOzlF2q420z0sKUNtAn2ZThvC1ZjVt
	sk3twVDDHI898AjCILGmBvI9p9VKOyIw2H+ZQAmU/+kVb5rIbgipH4FvpVOq6bD6NBY00V9M3Ij
	ihsG3R1w3yUKQj1JdwSb01CeVQDi+LdaKHp3OJ8r6B1k8n1YlSaW+ud4BxBvpXIiscRxFWpe8rm
	LJSF6BL581gMl8Af288NY9vVz7Ytb7mWxIpxnBpC78pn8mjyCImHgzngjU0UCFeINCnj3b6Cj3g
	COTg0FL1riiwAwfHp/5xhZj1MgviSW3Y4P95Zhb7/MnZL3rccXbsp8K2gBNeA9T9sWcZ1kCuMdp
	HEBqW5w9/SP+fdNMPmMvv+9rsSckUkgLgL+8gqeGk+psGnBLEZXQeEK+ZrmXhAa3uxf9L8Aeqmm
	tXKtQXvL+eF/38Q945j78/63o1U9X4Z74A+9UtcXGQ4oibgj2vKWBKhD1OX4xXSEDLSyXvhHK8m
	JAKdZ+4yWWoOMhV5sELiCEcSqXcqg0dR2c0ogMoKla+v+v96eT1b//dHdOhMkP+Ma0Qdr68ZZNG
	cS5ydvbjKbxYrAUROizKENIec22rNO5BhRfzFuO9FeL3CK2O8AoLDXzB6bBUIYw==
X-Received: by 2002:a05:6a21:2c03:b0:425:6871:4846 with SMTP id adf61e73a8af0-4268b424a07mr674750637.28.1797272857972;
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is
 access pattern-eligible
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156959.105.12170670520961034462.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:35 -0800 SJ Park wrote:

> The node_eligible_mem_bp is for memory that is eligible by the
> damos_access_pattern.  It doesn’t count DAMOS core filters.

Thanks for clarifying this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
