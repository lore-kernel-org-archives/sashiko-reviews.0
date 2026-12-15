Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374379;
	b=ckH+Odh7Z4UlzRB2EUTvVR4zWAMjh+1dHojBdBQo/NqY6ALrKzPeEB8qX+/Aewt3emWH
	 jSx68KXCjnQXTFAwG7YQodzE+VaeE2r4B4R7hPoopL7eRcw0oTSFLPkiwmC2NTg+tMaDr
	 p2Gd01uqK1f8XV4+dOjsi5hWV4cJUCBbiT3uXQEnLCF5Qh4G9hLLCC2uslRRapiaWjkEd
	 86rdGN778wgAo7ZkKJLzq25pqFiuw0Ur3GnTl7XHI2QNVBI/Y0O+maJMKy+v2SGTdx4ST
	 eekdzcZDGb7Z18SH3MdoUx/GSC6rYSFIEjNSzYZ5C0gD77VCPp/rx1v2+Y/qykewhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
	b=TXfFExoENaGu08z2vy7nHlBznFAasv3+ifmIpQUDXf59T902HiPZG7r6Nbu/ebMAJmNs
	 lmdzH0p7vGqadSJ3R268DYze9vvGRfabFG5j7AAQ1xWj3ax3seiWEDF1pzGRuQw8zsZ0O
	 /zH2ZLeX4hAr+cf2kQxvHybFLnEujz9hZ8JpwGJztbHu0maJauycQbMbLp+/TIqv4Wpzc
	 CFKpSHPsoX0qEA+vpYORSHj0vz38B/yNHj8WKOxsm/sfJ0/6rRN9mOk0QIEj8IzzrAAEt
	 kT7dVxDaMz8iW7qu/lUGgzEyyj9HOp6JPqUIxRIDbZ5qlfQ2axtKNIslxL5+erF/6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wh/XkTQr";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A89D606A33C
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A89D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wh/XkTQr
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so796331f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374378; x=1797979178; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
        b=Wh/XkTQrxxjAIj1pQlkHTwwQrXjXoxiUt47hjJZc6gEe8bYwsHwdZ4Na2Pp6zni+1C
         gnhCvx6Nt7EWzN9b0BEiPVbSOiIw+L4tb8x6Thg5OABgFzWt8hvnQ3h5p5BjBjapN6w6
         oWUOuuq4IsGjMTo/8Mx854IjCLevWRasKESd/ppaEdB23g6xHMHPQ1kL9MewQ2B2TvWu
         8M4XRag6wE937kXX/ql19hXscyvE2Nx7RB40eWbdE68PcFpZiLysCUDOyPoL+8EWD4yB
         JhoKpNrORjnJu4dFm09r/jAXtGJtZzenLrVVyrRGr1Z2xOqoAkMORs3JExDCcgJ9wb43
         /Ssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374378; x=1797979178;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
        b=H+D0bsuejoe/u3AbseLtzjf28HGceB8fsMdlU7AS4AiWJ4tkhbW6F0xtLQFwNu1VUJ
         0Pdqre48nxtClyubr4vvVA7xhJ44x6tM5ZQvHwTCibxPkCwp7Hhb7MXWO8xi2XWt3R3z
         1OjkPzzFGKF18X0nsfl1OKGB1jABdGOcxmNAoUckVKgb6PDlkPJJZsk9tOsL5XZtr1gs
         pOni+6hThJnTS/fbwAs+TW+UM3GSzRT1VGRxDA5MJY8tBQRbXjNz78JtMcH1HIY/pKOP
         ECVzbJ6lK9dcFYvPAh2GMZsLZE4eeY+UD5hVnurufm6NNqSLatn4c3Uba1/I5XxOI68Z
         jwpg==
X-Gm-Message-State: AB4q+uEUSVAxL1u481yNAZW/PTAMxFY2kihAqx8UxWg/D/niUkU8ORps
	nhHClz1zQYEuGGDXPS4qlwBLTvSEceWsOSvLJ0Se46WN59F6UR1WxJnojx5DqjqW
X-Gm-Gg: AZFdTZcIbf46EGpc0ZlaxlHmH+kcMbh9NDuwjTwMi+i+zWmsc7RxvfKHJnJj+PgKzxR
	GeBQufO6eiEe1ID3fbWjLtLU/tWpjEtjGIeZGuhDZNyvyRJ7iweR15APUzyFdNKL4/f5+fHWNZM
	V9zkxMgJzwfDIBaBwGrODB5A5eJI539F42Csv+El36I0eFT/QVuD39WD3FOMiOiQZpYfpWb082P
	600C9CG2e5EEZ4U5ZoPzJ1EFqTrjAzZrNiMeytciDHCUeCIeYgkw3UT4Bh5kEsERzE+Y1YTiZuM
	CIxuIp4ABZUq7qqRvnbizsT081XbYSBZaqJritQnz+x+XAaw53mpJrjbW/2EtRDwjzpr+SxDrGx
	35MDAicrqLATW3Oq5dtHIsN3fZ3HxkNqVM49epGuP8wPjeg6Nzuu8XVWmqNqwrNYhFbiJS28W8J
	dfYDaWs7Rh0zhMidVevLY4IvoXMnc7uoW6ttNVFCpNHKjUFKr7KmM8ad0r0nzFAOjCOCvx0yp8w
	CvNtqhXC0R2YaLy/qwzx1jjULuO8XSiq/fUxTBIN64eFHmYfrAKOvakckPGCwa7vKHJBYIqkzue
	12nzDUfqzs/fUumwSXHBFaGU93Q=
X-Received: by 2002:a05:600c:674d:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd92d3d312mr12837525e9.25.1797374377842;
        Tue, 15 Dec 2026 14:39:37 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm96583215e9.0.2026.12.15.14.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pm@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:39:34 +0100
Message-ID: <20261215223934.178701-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266738@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-4-wafgo01@gmail.com> <sashiko-outbox-266738@kernel.org>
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

Thanks, fixed in v2:

- bcm_pmb_probe() checks the return value of pm_genpd_init(), and the
  -ENOMEM path for a domain also goes to err_remove now.
- bcm_pmb_pmc3_op() polls with a 1 us delay instead of 0.

In v2 the three PMB patches go as their own series to the pmdomain
tree.

Wadim
