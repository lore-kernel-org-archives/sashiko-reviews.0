Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854296;
	b=ltkADOaCoN5a9D9joBKZlEyz6HRkRg30SV386XVptNBKwiNgL5fuKKqzjjvYruwbCwIn
	 xDP3QKG8JsLb6yLVZq6x8bCFwaDtMykiIAefyb9G78Y4TGck83uDTtB+bS6oAlWNr+dOy
	 2ockgCDMXMq9l9mp4N1UN7KorO4KwdKuw23oFx6/CZUKXeO8+qR9YfxVcsLMvr9itpiFH
	 l+leyFoJbT0yuuRaeElS1Z6Vn7Oy03ZXrUvMgURCq0QSRTSPDm5ePgrL7K0oJoNcYoua3
	 GpjphNdYJBZe9krGyFUG0/G4zQig3BtLYHnWJWjhxM0OhCuO4UHzbxdNvxmHLpo017A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854296;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-GND-Sasl:X-GND-State:
	 X-GND-Score:X-GND-Cause;
	bh=WWdWDBXASP9xaV+I4+tMlU9b6CITKmWdjxnTkLiyAMA=;
	b=YJo5WJuVgN+H/Hb6yjGM8I2kkFtGZnGpUBMvmINia5BX+EBdYhmx7VZxZ6lIzYJLoC6+
	 6Yv7LPCqijVrWYMA/efH6mSc7oP1vJFTqmqngdFRJvGShKgDX6nZrM4UBausKFLrudKVC
	 /Dmdb4AnreYvzOaYYNMOIavycawd1NTMxdylweKY7KchsFDOdgujiBhwCXZLmBllI2o+o
	 POyoyJwa1tY3Dj/Qik3x7osjcXK9XGppX5kA9mDuFlyOEUSjxFHJYjSo0hn+5kyJFzGRJ
	 V0n6NBPbDrzoj359epP+pK0Tyk26w1a6MgRsd2MMWDS0tIIZoYA9+K8NtpXdkUW3n7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a-marquet.fr;
	spf=pass smtp.mailfrom=a-marquet.fr;
	dkim=pass header.d=a-marquet.fr header.i=@a-marquet.fr header.a=rsa-sha256 header.s=gm1 header.b=WMZeA58j;
	arc=none smtp.remote-ip=217.70.183.197
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net [217.70.183.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78801606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78801606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=a-marquet.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a-marquet.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a-marquet.fr header.i=@a-marquet.fr header.a=rsa-sha256 header.s=gm1 header.b=WMZeA58j
Received: by mail.gandi.net (Postfix) with ESMTPSA id 4E28F42B32;
	Wed,  9 Dec 2026 22:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a-marquet.fr;
	s=gm1; t=1796854287;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WWdWDBXASP9xaV+I4+tMlU9b6CITKmWdjxnTkLiyAMA=;
	b=WMZeA58jTb0cHp8yI49NgUFlRUHfTYgt+g8Iqx75tEPAw60NIyxoxhSR3PtCwaRq2vyjKt
	GTLawOH6/A9xxEQ3enaa+WNRJmOcOebD774BPxl/0dEB1J7b6K5PTJ1tQizb1zzX2csVP7
	URis2MMN8XeG2y8t+QlNiFbEvh1ef7ocR0J3JIlvFiOxoHUx6MatMUdMm3TSaLZ7cIg2pn
	OZQhNfCWYcxyEf5mor5/k9S1PVB2ebI5LGVjw1ouS7IuMxigrOyouv/bx78+TS5Iq2RWLd
	XAqhirx4UEnoqROwM6wLekZtwnu7o/BjNpgYVH7MY/2ogf5KQkxtKR354WZtwA==
Date: Wed, 9 Dec 2026 23:11:23 +0100
From: Alexandre Marquet <tb@a-marquet.fr>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/4] drm/exynos: exynos_dp: change poweron/off to
 encoder enable/disable
Message-ID: <axnSC57jccI-6Hyu@laptop-218>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr>
 <sashiko-outbox-252013@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-252013@kernel.org>
X-GND-Sasl: tb@a-marquet.fr
X-GND-State: clean
X-GND-Score: 0
X-GND-Cause: dmFkZTGnaC4bSvZWIajRXSmLGUyo/zMhL198n1mgi7KqoNOLMJfitd6HcljywXqmKMe8S47Ruxq7H0r6YpRLZoaiH5mC39HQJAUXzYkKQHddBfo47FYZWyh8btWah9WewWQKwyuxJ455UmizPY/DwDyhjAaFg1cdTewghcgEuCTTW+Av5MPPRC1nCUOVNpcs239SuQVIm39WFNkAoJw4eSClccICE0dtsMFQqdj1Ph0Mn02xshCIlpYd3uMKFzeLbd1+zYaeiEsAem98NzxViL0vM17Msxh0+W1zxgj4Pfs8ozNIJTUFRXQ2kBqWt4pTYQy4CzVSeLcBpWgk+x24YL3xkzKDLB5g9OU6zPP8b00a7jGRQPfpPQBB2daxUaZnNzOfKja7jxJvpal0KoVJnXGYqK+caUEBmDM266Dve9vDCjVKkc9tePNMAfb7PJBigMqFgoa+k1Xeh5yHQAZwFC0BTJiR4TpF/ysYXd3Bd6InqUIdg4SLlUfKdlZr9v5Df2MCPTZjCpuzFQVoBvLfgJr55nUQJtGGI/cTF6Q2tMOGx/sHgwSYGYKrG4NTO/ggbLoxDHs+dAgIm1fz7K5OZ7rmSBVFtE5FssT1NWK99uF0B3qOKTG7RI0NhSQdtvhr4t6KqvQBmUt9uC6Gmr2joh7ef+5FEEQBt2V1qjmEdxgntjU8Xw

Le Sat, Dec 05, 2026 at 11:57:41PM +0000, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

It seems that all of that is covered in Marek Szyprowski's patch [1]:

> - [Low] drm/exynos: exynos_dp: missing Fixes trailer for regression fix

 - it includes:
Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to bridge directory")
Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")

> - [Low] drm/exynos: exynos_dp: inaccurate commit message failure site
>   and clock name

 - it better describes the failure and how it unfolds, and is more
 accurate on which clock is enabled (pipe clock);

> - [Low] drm/exynos: exynos_dp: unused to_dp() macro left behind

 - it removes this macro.

> [...]

In view of all that, I would like to withdraw this patch proposal.

[1] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/

Best regards,
--
Alexandre Marquet.
