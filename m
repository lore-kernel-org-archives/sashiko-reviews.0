Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797201345;
	b=FM2mnEnqJpTqW1236G2dCLupMeXSfZ48iChy107RSwmAER/giF4Zh0mrrB0JJOK9siwx
	 NU/facuY1lJ5JHTTTKzcwdXNKtvr/ljJoIRzO5tk8IPvfQCv7p3MD4F0bz4socZD19FUy
	 XUpFbXxvDowa3g833U0pePPNCEqKDAVuKD36TXIXmwV+cKv8fXCtl0QYOd8K939p2rMbx
	 mZuiePfz5xY47FxAYBMJ99fuZw+XUmsvrG7zYdxbAcdeMeKUO2hMKZS4RmjPd2yQrMfoQ
	 WNz/zmU7i0SQBciZxbxqX/RPovPaNeI0DykHKomi5Hzw1jhhzEDSIUC+toIEpAhwCGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
	b=kEWBlXVbAkzBVvo+av1lis1a79wq/pb4scIbe6hCfDBqfdPXDJSfHyHhiAjVHWLWNAcv
	 m3t002rZs2x20Zk/xueZRKkz1jWeJgvToIQf9+i0SaSgxRdsJaQ8bImsmkvw5TzcOMKWs
	 bB/Zb0bBCIxfH1c74SghUZLEltj8Ht+7NAwAJGh3DILRewM15hOXe6xiZFSuxtSRZG8vG
	 1jdIwxJs/AFKjfqEs5IJWffbhht8qI2RI8Ji1FpV9GEjq7XDdChb1FN0ftrhOMOxGRrWa
	 BISDp0WwJT1Gst7DDl3+tjousOBQ42wsio1D3342joZtAHudgsLu3cGzoJCbk0Ur76w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh8THi3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32582606A329
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 22:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32582606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh8THi3u
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6798eb0d190so1891219d50.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 14:35:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797201344; cv=none;
        d=google.com; s=arc-20260327;
        b=rz7B2wPxqZzRB2v4ro6Iv5Z1SoalwnJdIcz0A6l/8XN42rt0K1f67NhmmUd8xABgB+
         ZREqqulAvdsmLTenyoT/LTYia6WnckYqz6Nh1691zo5RQHJiYDFtEHSLhcZsTbMOqnXU
         6x8Jst2JROear5Bo3OB683RppWnYiXGqx4YjaM1+EPOphHZlm/zg2olSb99/9dNxD4Hr
         95w3//VdVq5LkxnfXW8b+ceZGrnNJ/t3KS4YeGsKMc3TEx+OnC6/x8GWqbOWHCs+BgcD
         cDposhM/w0u4P2S6stU4CcIfyda2RcUFqEWXjwixycvvgqD++KoaR69Rs5M/y+dj+Jns
         2TRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        fh=61pEyRGQWXdvwLxGcvwPuxSBCWmwHbm7ldu48yIiSE0=;
        b=ddd1rQCi++vHaDzRCfdYNtxhxRjHISRLsHvInD0cIHciIXVLPYKI8z44CgnOQZ03oB
         wousS7nh2ivQNHUJMiHmXW1/IawIx0cjsrQW2SpQKNFV3JxdHCqE1eOU3i9yNBfl0e1w
         khQXyZxy5RfVU2kzaStKOICpuUBE9sWGasks2zqAxa3VrlCNXePfSl4cPQcEDpqvWhTo
         ZmNWMI8KA4mUjk2lHaZn0u11D3+Q77fMi4TybWBtxdxzM49w0IMB/836oQQJDVDc9SU4
         AQDrN3hXnnuo35Pa+wz4jE/LNbSpTKILeYlkxtvjMc5fJbRq2ovpSQuf0u1Bg1kcWFcd
         Lh3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201344; x=1797806144; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=zh8THi3uOICa7e1SWVr7hBCgeaUyuPYLb7py6Jl6nHpObCmNPRMXBpuf93zhM72WG8
         ftGkPKsYp/Mj2TY7zAeSo/s8dmp935lchOU4biQUXln+61Xx6r542mqndfzXQuPu+J/i
         GV57gN9GanlrGIWroFUjZk3zYJKtMDwYb2y0UrAWTgldhEuGSgIJ27pjG31JspbWw+tU
         zxZcLW9FRN4G4xvRfkErvC7fTWuxWmjyJPvhYzsZGz+6fkDk3oDJta9O9PYaniqHOwpE
         qVcJytlIWMqbJiFqxOnRuTqwTJ2ymYnNZI2ODsSF9gKCrt5k5X8kkx+bmFDzQIlZvV1i
         IwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201344; x=1797806144;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=j70AurNEe1IIHcHkBuEVTu45bFgWL/of5hay/9fkqE8K+ABOskLbEBYvpFYyW5Uv8f
         NleZZ6FK+jtADsK5z6eWXOuIsGRqTCGKaheNH9+Fq/oPeAJLpCJNppcAPXtqSayoQB/n
         zi8g9YoWbmIT/u/cH0IBtSjNZrKxIbW5X+jxIVCQb/BzY278jFFErXt5aR5TbX9NX2E+
         iQXKaUfgnylM0TpZSwyAt5uYCAcAtQ6YM1RrrGAUy64B4evakXh9Gy0BV3YXioQKEDo5
         rKNFTEtJabGahIZcA1sCYdJvFdX1B3diBRQZ8+d+H6qjXuRtv7y5kGv/oMN/3GFMGAmx
         bMRQ==
X-Gm-Message-State: AB4q+uER3iDWF4ru74I4tx//38NjTu5N9f6alAQ3VItcCycgTYBPkcgv
	DpeYnuyRwzK0EBUzZEYZNzbp8GXtumDmn5Nv+QFoLt8NwME7vbBLLJg0FXIhQD8aQTMmEHgY65s
	Klp5oqJ/QN1FIPl1gQ+ClpJqBnDN1LHW2TT4=
X-Gm-Gg: AZFdTZe2DwtRpClDc9eks7oAEJpAO1X721lCAozDHo9yFx87TdAqn92PG+T14Gm1jop
	VdJwB5xUeq8/WYo55pDufHBMaxOCGgc3SqXwrvjoHpYZTgFxubMQzwKOfp3YruDnpnkR19TVTV4
	zutX2rVZpGdhFn42D7RckVzOIgdNDwg4Qjvlmrf7qdkiZADyqpM7BJaxVetM9Kk6vHFhH3/k1nT
	BZmvMYTAksf74mxTYMmcghV3U0aep36a7TldVbXjm82pn6FRpZzI8TDaAhTJv6LgqHHB7oku4oT
	2UB5j7QfnckGvwSQ0EGyPHyD+PEbFHLMoHZvlPCwAqilgoO5UJcjhqewPEi5Xi6PVXWjCZP/aJL
	5w6naKRtjsxPfNGhr6ZKKzVpaBQuZsSmLw3PrF9y/lliEdinvukngDSzeJJexVNi5sI+i0yfrRm
	2DLfGSPX9hZVkeMFPZ0QOCEv8gIRe5IsMBDwP8
X-Received: by 2002:a05:690e:1202:b0:67d:f1f8:f545 with SMTP id
 956f58d0204a3-68067ddf5f7mr1605764d50.42.1797201344187; Sun, 13 Dec 2026
 14:35:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
 <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com> <sashiko-outbox-267331@kernel.org>
In-Reply-To: <sashiko-outbox-267331@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 13 Dec 2026 16:35:32 -0600
X-Gm-Features: Aa3M54rqg9SwRIGshqf-8_tXmMRuAd4fwyaRQ1HQfzW5wECJH7rVG4CZDLeNdFg
Message-ID: <CANxy8yTe4L3keBzJhgtk8sTNdpaQNJgz417Va702XdmmwuNQDw@mail.gmail.com>
Subject: Re: [PATCH v4 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026 at 09:55:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does omitting an allwinner,sun50i-a100 fallback here prevent cpufreq from
> initializing on the KickPi K5C?
>
> Neither sun50i_cpufreq_match_list in drivers/cpufreq/sun50i-cpufreq-nvmem.c
> nor blocklist in drivers/cpufreq/cpufreq-dt-platdev.c lists
> allwinner,sun50i-a133; both match allwinner,sun50i-a100 instead.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
