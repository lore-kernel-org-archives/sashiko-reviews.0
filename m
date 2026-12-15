Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374395;
	b=Xk9JTo4vBXdQo2df7iyHRPtaMWa5m1p9uuYggNlFZJJsGdlKAZWiMqTpP+IWqssEl8Bd
	 qfAWi7FKfOzcyjtcMj+8TZhsjJGkGf+gRkZZaLcBU975tTE8r/qlmAJczjz2ACeAwShYD
	 9TqtdOjD/P3z2aUZwcP8jidlAcvCWbdyIDbqlFTr1Flym0K4Bws3rG0uLH/RcVFSC+9v4
	 GnL2wmQR5XD0FxWRRX//EgWlZaZ9jUkRF9TQMNoeWvL9+WAO/y3WLeaUXsfKbATAizGc2
	 rnt1s+eTHuLIHdNN8BLoERoM/OOR+OMYfcuOwWz6BfXxS+5H2AASQGWNhO65YHerJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
	b=p6Gc19Ia8U3DAO4QIIPDqfUobfvtJLTFcOn60AKArx6+lm7xnv1sKViHV64QQg9KlYgZ
	 FtMjgrjpEOOMayFoiq3ypfPee27lRyP/wxbir9TNSnd8lIEW+U6mrjo60AtkAaIFy2G3L
	 Ik5/pLom1HgGS/imhm+9cQ65h1g56ny9+tnz8hkz1YAKjjeoQ3YoCuR10olsWslIVDMvN
	 AgKXijLgkB4y6OP4cjTKcGN3Q8OEZFzf6aevorWyagp8/mNjub3gL+CScMZ38G/DydCp2
	 1owFXm6wi0eCctp0W9iLtrCfyfaCe+8AeqD8moLIqqO0ZBpQnTDWChH2JO1i2sGmhVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dbd1eNGk;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADB5606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dbd1eNGk
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so11131345e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374393; x=1797979193; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
        b=Dbd1eNGkv6nJzXqABHUE0Qf0f3GzCSPzyn9nE0hZ0BhmyS47VPGvWIAHnKZPaW2/9O
         fto0MpSZeYJQTssgV9pnOt45XS6Kae3tJlJwgW1MI0Hd/satdK+2/UKfypGI+oHhQPI+
         HBQ0Hj+DiLbG8l1poToyo17paRbukkxACdiDlh8ZMyGL3tnlnOsMx6cf3U3jkpRI7m4z
         hyLKTtB9PqPoGCnTpzd4doMIirtv6moYUaaI8oGMxAAaTh2JNrKkUwVKR2VI4asfqCBc
         KQl1FJn+SryajIHmdt1r+4aIzAOX1Mt17+P4DjDpQtNVeX4+sCw8tyWh8UtZLACd+kzD
         Jwpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374393; x=1797979193;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
        b=gDa2Kg6ywX0piB0+CT4E6jMyp1nxaOB7XPdPFPTwQhGe+4IeKV2DLeePz35oYUp2HA
         1RhrJvgeVTFAAKRlKhvJaqaeJfKCvdFWKVlLOZ0MH+EdpeHhoBGw51L0UIeD5zvgatu+
         mGZAnLbz0DDHC4vfdAeUO68n60L7+UFfdLk1PDtNco7+SQJEQguC9P9I/a5yw4p13AL3
         k5ZWFu+ceXe0fE5ax4z/1S4/M4wPFMNvw+OXd87YwRkwnck3GetCZSNW1FQS8R65MvZv
         tr5BEOnGgqnzW9M8BnxIIWD2vAr5bhIqQZWmzb0c0YXR9VNbFoXb68R69aKgxEwBBCcK
         38WA==
X-Gm-Message-State: AB4q+uH3sIgd/u98A57dEFsw0gZHD6Fy8vB7vvCc+NAdZDi9B1PtRY4k
	JqEVUY3SpSa9f9gk6GgQRLs5c0yzK7I/2l/eK6eamzv502lo0uqqj2YN6qkBivTi
X-Gm-Gg: AZFdTZf4JsI/XT+4+5PkpKM6LoNSA6RIfvWEXR4M+OlUl9cBp5UcaKAvn5ydmrq87PH
	ecx9xfbzQWBeXy0mLzTwq30z/yF7D8J0pIku04FzQ7XCPSF1RAdilFXF5JRWUo9URytHNKMEzQ8
	uNjSMv3XfSOzf+2RF0/VjuZsdjqD7bY0Mx6LJoChms/i2zgPEjXkvV72NHE3TGyWiHeDNwAsRkx
	4kMl1egABoL9iE14vc3FoQcP8HpaoKA9mTB56jCMFwwsPJka+so8u6CbKWNPOb47rOlGd7vGAp/
	wuWayY8RfvtD8jdlQ3jBFSvByDHyy8WczUYxr3v8N2IKSmbELRFpXZR9gFPIiGoUCjfMYTe3Y/i
	5qMEp6wMCthvJXJLNQGNxgTTlhnHs3/KNCg+BXnweZmmxtqNzNotx3QNzEsIN2N9tWmGuCXFqAa
	MeHboaT7NFMuFRaxC0VhQQODQwgvmHsvdSLlTgMS7pTNYibUog4DTwjcs9ML2pXrtL3y0YkFINy
	eVSfhHrSSZYKzwCMreKZalILIYZGxSbOMSD3FsBppPCFp5mfYh16RpRfFatMDgupY6ZYDq1IJKh
	bW38TtV3LwS1T7/bobt9xprmQYk=
X-Received: by 2002:a05:600c:c174:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd936afd04mr7234015e9.5.1797374393322;
        Tue, 15 Dec 2026 14:39:53 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm6354375e9.3.2026.12.15.14.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Tue, 15 Dec 2026 23:39:52 +0100
Message-ID: <20261215223952.182008-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266739@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-9-wafgo01@gmail.com> <sashiko-outbox-266739@kernel.org>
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

Thanks, v2 has:

Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")

Wadim
