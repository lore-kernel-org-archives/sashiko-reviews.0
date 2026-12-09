Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851686;
	b=C2j+bA4KceCfRTYIK4GfEjumj9cSup3nN5F1Uxr4f/VnX8obM5+nrYIzuN6I0fdQB+dD
	 0jWKiMu8rEwuhCNvYkELmPAm7nG/61JEObDKvnE2MSNXSK30851nEjxL6t9YM9x9zRgk4
	 KiS07uJq4j1r5HkL3jmur7xWaVSAEGIcbE2lrrBF5mMDFyGmIoHtd2MWKuv1epdfJq7bI
	 ZJp+uAxPhypTUftSZBKPJdzWAem+uun7Lo/51HeC9YpP/4LbE03DCSu215k/6iI3hWcRd
	 hFgMoH8uWSDCfU8L1FYdubYhitex0OmPbpssn+BpJs/YkQhV2lCofDe9s1SuuGx7FSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
	b=hqvOTWeRUNSYXh6rnHywon5aOdvdsY7f6ZfluVKDC2M2v7mUqOYxoigTuioxfQ+MpCHj
	 0PyRxZdOkIlNiYQuSTpKw0zhEbnmJc4QsYJ1ICSxASpA7WF7l27TZHyAaJXNer+YW65m4
	 XQO9/QaXXrtTU6TI6LxNPm8ED8LLdEIt8hG/cnnD85jx22TuEbyb1INu/fOPuv3wgwb98
	 3CNhp/KJbGGEeV8p7c66L5ou17/A3czdLSpUPvfc91/nXwWRr/EkqKUKb0QaqRs28QGNJ
	 sVW5aSBDxvaUGsy71GKfQFzygC1QSj5AfMTWZdNoMLUvpq9RZhIiZ4qZ1tTUjqJFajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqK69rgn;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D49B606A32E
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 21:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D49B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqK69rgn
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a192844so201026066b.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 13:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851685; x=1797456485; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
        b=XqK69rgnJKHrrdZ1rNrk6Q4xaUBJxWvhLYPNjjT0ZA7YRVyXFQVjruPcKyOBOClmZ5
         BfLZt1//bIiIR1S3Jm25X3y2s3jT16NyWOBeP2Sx4XtgjUNMzcsbTYZ9gB0UksW/uO0X
         nG/PTEjV27fQhFZNhA8bwjVrG4odl6MB7Sq68YMLU/9UYfzjK4n6jJyxQOARUYKN6b9T
         8Uprol0UfDbRlIHbXjEeefjJb+HqCBjH2uWbd3kpz6fbIh+8+Mskz3xsrgqmorhPeB8j
         FFeBqanm0P7kQSdotE0Xqajl0TudvBxp093xdbMrsKwJc2gFSKEpgR0/ZuoKr0/Y3B9o
         O8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851685; x=1797456485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
        b=SIRZaORtuWLSvcgDBJJmjkLN214YDKXyF32YDy6uZ3c/31H+sozgEYGTrfgLf3MYFI
         dCyx5cgzmZ4Vc+dvWbuTjzZZfk/GokI+ThGJurixMiMB3j1mF41Blmo8No0vV4af5Q9F
         YNZZoSAXq3ZQewQGnijINC6b9Yzj3v+fGSeduM5fGadj0NO15kq9D+xgBzJb6PpeEgsB
         MJtwfLNyrR7BnYOFMLHfNobCUWKg47HTR3GGjau0LclKNIXUZ7Q634jCoCO/gR8aDIGu
         JEdBQpgD6wByY/AXU3fZUy0j6sKk4dLLtQR84J/1ygrOjqIpR3h+izkBIVgO53EUJ7hQ
         IeJA==
X-Gm-Message-State: AB4q+uGZGahaZ6WOEiFICwVuLMeuUdtjt4HSxXWdcbSqJZzCGRpfNlhY
	Z6pt5bkNjV3ptJqgNlRjGzK2ZT6qRuVgrU4GGutuUcp7y++PAcYl8h7cQg0ias1H
X-Gm-Gg: AZFdTZcA95ygm1R8NhI5YjYRfR8tGiHKlCUeTiRWO0IQvJk+UAemIqVkBb5+nRUvmtM
	4OaZlAR9VuMsLWPhWtIbjoaCxjZVtNWK1uII3Uu7qx9XZl1OxZnZdhxKdXDXpFdk9g3zfDFkoPa
	jzuEInKoA8wYMeaAGJaUWOKlt3Hx+za+68qhHK8zV0aCFj1HqYVJ6aHuBKx9lSXtQBa4uu8vu1I
	THpJ53QqMjV3DL4e31sLYZhVxNecadZ9C7ivDREaZW4h18jR3iu5OqsZnfwMV8LJXDIQY1Zd3sw
	7lkOLV8/I4vK0drqmE+3N9L5BSzjiC3iiqWkreYDB1vUwuZzNPSRbWf6VaNwwNx7WHM9bIjiLXR
	dyazKm+4Kc/RHCHJURzbJk5dmX+Ux3HiXJxuzThg3SwQiWQ/Pb/Trzek+bAKjUBV07oPTIJVHqh
	1kYZGX9kz0XBFQKdIpfeZcLuvCphST7Ni9qE7oS1s/DRb/HhWyDuOsk0JawnPQpCHRZUoQjQnCU
	rmfP6tHYb6LSPc1c90hSiZ63pJl5msxjJs7xzE/YaVMp0yaNB8XqGV/gMGCcuR3sR8pMqv7AZrv
	M9jq8ifJLmeSzaeEGfDOM+pXtQ==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr301444966b.30.1796851684488;
        Wed, 09 Dec 2026 13:28:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c109b8sm114988166b.48.2026.12.09.13.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:28:04 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 22:27:57 +0100
Message-ID: <20261209212801.407168-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-257612@kernel.org>
References: <20261207221352.64396-5-wafgo01@gmail.com> <sashiko-outbox-257612@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Could this reuse the existing SerDes definitions in b53_serdes.h and replace
> the magic register addresses and values (0x8000, 0x8300, 0x8308, 0x834a)
> with named macros?

Yes. In v2 the BCM53134 setup is part of b53_serdes.c and uses the
b53_serdes helpers and defines. The new registers got names in
b53_serdes.h.

> b53_adjust_53134_serdes() also overwrites B53_53134_SGMII_CTRL and the
> SerDes control registers instead of doing read-modify-write updates

DETECT2P5_CTRL and the PLL sequencer start bit are read-modify-write in
v2. The fiber mode and 2.5G registers are still written with full
values, because the vendor sequence sets them like this and I don't
know the reset values of all other bits.

Thanks,
Wadim
