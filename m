Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543886;
	b=LACCjv+9r4xmOmGITC6gyvHkQUk7lS95xnLl62qKQkljXAFV9OmebEhmEwx2oc8Gocl8
	 S14pd7fcoOeFZXg1txLMxDcnY3mZq9aXymWAzUPZ04JcvOHy/v+SRVnRrTLOZFPfWjl7I
	 nvIShcaYv8yGtrVobgaVlOtmM5GORMBOMLFjeaHG1Fu5nmjJ/b8AQYGV7NIYSnPEjwxPh
	 2gfi5Atz478wsOFiTsDCkessNEZWD+NMewT0ixZCy1jn61Vwojs9HhHG5faBevx5XdDaT
	 cH6tyix1iwtRLQEhVzKFox9MsGLnW6+uHelApEA3mGSkvUvralY+69D7marCMzGl77w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
	b=HU/PONMEXdunvRLqwtA5N9Q6IxIyl3zsV2eyCdzzhkwR/Xa6lU1YhkvGoi3R+5xT4idF
	 26TdP/dqQVM9bCoxoMNvc8p4tzP0ZqzHIgMl+Cc744XaaJbBTi5fHOas0KQWEu04wSvgD
	 eUnFxVx3X+50lqSfbn1ZtA1bttNP4LQ2ZI2zaTpvDnYL6jQW0YVhCNkVHfKnFqucYLRsy
	 pz7F1IWyIpahFqK0qX1sDzM1shmGiyYDg8Udlv7gwi86zxuNWZqW+1eeIkCnIvKg4taU8
	 /UGrxN/N7P0wfLVytecZqYxSo0iA4fpX+TujRPn6AfsguFZKBosqHvQ1tclin72nsag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSKdwtkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF3D606A683
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF3D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSKdwtkD
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924848d319bso56297926d6.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 03:31:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798543884; cv=none;
        d=google.com; s=arc-20260327;
        b=aFM/hjBxb49Y3akSfUBx9Jp2XIJE6qER3nwk4sNRe8Debn0zoM3velE3XDAYrSPW/Z
         JzoPOfGv9u/bSBswYzHPi/9HUU3dFxTCx9yx59OAlRcBOIt1xDCUdi84LAuGIFFRiqJV
         vJoQ12c0AMMZ3ckGdjAMIhKa6obnNIJiUbtrU6GKMGI2jeWhsussZufdQ2DPCOS+44Y0
         p5pvaYPbflLYqs9ca4MHTl2pdYjfwIwz3oL7C/L3twRIlOlxL1Zzd1GpkMV3cPGvdb0B
         iNSFURY3Abp2Ymlh3FmtpeyLc1Ot0DgAgErVUsWxIW9OkRgg/2fSFiBh76wpYI7gisxM
         47dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        fh=MZDHKVjBbobf6peNgwDx9SNVASrjorxPNSQiWH0PlQ8=;
        b=WC6/NUUWio5ByMiTQCzkh0Ohiq894mA3cwOz+EttrUUVLsaZRbUxFcw2jYq23BbQZ+
         ghWi3dFtZDRZsQU7+DJ/IY64AqnHSF8zzUSbNcwrvKfWHx7uzaiKX/WytyBmoC9HUygE
         FWXPT2QZ/YVu4gdMOyQ79j1N+5kYMngPNzyyE0so0O+8S1MhzfDN1Fazcqx8PKCz+3PL
         b4rjOYSerrzheSrelrTkNl2MD1VE0kK94M9tytYzLUNx3flDsJxeO54OEjHMCqLXdDd/
         B8Gb7wTDPo1h4ehKyeTw/uY6rSHa92OzismbuI05JR/bJfI7oPbudKtgl05u7+1i53iJ
         o3sQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543884; x=1799148684; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        b=aSKdwtkDjNPKq4TZ9bIoyqlq18Uy9qNlR0/n+yl8bKXuWImpJqj0FNwp+/ROaJkS/y
         8PNyJ7Ff931zLm6ALMyBHkk9OF02eLPliT2akcaCFnjkqSaa4GWsrWHFLqS6PXhzribu
         IraOWJQSUEeMR9ZSuA5z4DjRKAsK0X1CeN2m7D1xAfXfMYonjnTKureX0Hmg8iFkhaWc
         eKBlHTc3MwIpj125TMldY1P0f2CMd+2MJ569CPe0gTLxYtNwZ+/+ASPoqHjXOY+Q5gCQ
         4SiKFMO9KJ5i0dKQamtZdPS4ywh+RTglgMpmFWkjcMSiUuFQEZQRi0VyIMrYdDeTWfFi
         27IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543884; x=1799148684;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        b=b9n7xqQm06VlrEoQEQTjxcYArsL49hqzD90GUwzZ3EsVsC0sHXbe7H2x2hyK/PAA51
         J02nL1ALzcQy8Dxiy23FXPJ4ijCcwCWH9wb5c1Sax2KLkx3mYY8HbIJuoUoZwskJ28pG
         dZMQuew+6R1S9/L6iVbeSFtKLaHNbxuhmrk+7elkRo5Brd94GtJlNZc7AQD6O5IITmDP
         TeQLLK7nxcVyiduB6msrzOtIj8cYPnPY211kEKu3zO4Q6AbIJrEnlqeVuvM81AnuvN4B
         KgiRXe2y72Fhwcr+5Ocra6Ne/HKQX1wSOqnWjVhsB0VwxUf7kJVaoMXEroM1CVY6QMTJ
         qV1g==
X-Gm-Message-State: AB4q+uEfbmQdVmxzYSGad/Zpo2ooUmq5DwbQ1t6/cuDNb7c7GCefwFac
	Lszn69RLq3oWfHcPOU1Oxted+OWGWBb1qCdbYYXFnCDv7jLdbe6oN+uISXhFeD/TZuyKf8mkpN1
	yRoc+1Y4LhOIqYM2bh8Y/vq2z9dcOEmH0o1lgAuY=
X-Gm-Gg: AZFdTZfK9SXRMoceRnJ0Po3y/iJX93dkMV3c1obrlbB803HCU6ppuxayo6jWHpQ5Edy
	VH8seI6+fnbja278nLB6GQaYdg9iHlRbEDZMTjxvb87sAd3ufncaPnRtwwyGv2+9yqAM4krCPhI
	eBERub2Iwi7CiiwH//hAQLmQq69nduGTmm6M11FDmlxU78kADdNsQni1e9GwfyWpIbhjjDnTzkG
	hH0n/2RC50x9DSLl6Ckp5NtIpLRBRqcD6ImVN19m/yUinCz777ZudJq/fOx6NDEYFz9qqkGrDMF
	zyit8WL8oUhi9EdgVygVBf8cpvt/IqI4jruE0O9KsbVlTfYBmKAezsyxJPCVFTJAMsFWkIIwPdu
	6lgCmKUYi5/MdkzwcG8HSoicE9S6NVq+arosTHxsBPK6JYOiJKIN6NiEdNGQkYWKgiuEYp2aU3k
	Lsie6UGzZpIvoMxz9/VUmmOptfB6S7EefjT2MINInYMoD1H9n7GA9eLIAB+epJ5fGyco2ILfwre
	3XguHC2USq1J/kzk5nBEnU9FOGdBnRpeF6jem1UEEu2Zw==
X-Received: by 2002:a05:6214:27cb:b0:926:4d95:e3c9 with SMTP id
 6a1803df08f44-9264d95e494mr405656956d6.14.1798543884540; Tue, 29 Dec 2026
 03:31:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226181229.28775-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289160@kernel.org>
In-Reply-To: <sashiko-outbox-289160@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 17:01:01 +0530
X-Gm-Features: Aa3M54q-f6x0HcSS98v0PBnhWjAN-ISnD518eAUWQPZ3FPhJzX2c10G0x8aGQdk
Message-ID: <CAF+NdqH-+p+KOmvFu7wjHW4YQrg2ggakYD_d3DSnTniXoEmDug@mail.gmail.com>
Subject: Re: [PATCH] nvmet-fcloop: fix use-after-free when an abort races with
 a data copy
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, nareshgottumukkala83@gmail.com, 
	paul.ely@broadcom.com, hch@lst.de, sagi@grimberg.me, kch@nvidia.com, 
	wagi@kernel.org
Content-Type: text/plain; charset="UTF-8"

> Can both wake_up(&tfcp_req->active_wait) calls be skipped on normal
> I/Os?

Yes, that would be safe: the waiter adds itself to the queue under
reqlock, and both wakeups run under reqlock too, so waitqueue_active()
cannot miss it.

But fcloop is only a test driver, and the wait queue is per request, so
its lock is normally uncontended. I would rather keep the plain
wake_up(), as it is simpler. If the maintainers prefer the check, I will
add it in a v2.

Thanks,
Soumyadip
