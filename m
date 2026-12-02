Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199153;
	b=KzvEhb0z3iGgDmmZj2kcQ8lMOBgIWM3gJ9nTGbSsUp2pSSBGK+8NYgwjOFNz+SfhAA4h
	 UcHLIpQZTSsLhRlNyg/VPYd1dkaXtvf0E5SEnZL0TY/rD01avkXCvGbtALCObfM4htRgf
	 SgMu6+olkyq5uheeRGFvNES89qkXy70CjVxjexivZrFKRTvlQdrs25iaxqwTORuTP5lZN
	 3BIDkrYocS5oyY5QEE5jErNB3fW1273KQ42uiWm1Jt+APkZ0nXo2iHqZK16yvZcZkbdhd
	 U1ofjrgvqv0T2J+QYUATwd4OLcVCuaYmbNM3vWgJsn0yfW7D3y9peXLCtZd35uGY57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199153;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=As3DIjt2hUUmeowpYvYCKEf2gS+wntq/heT232Gkf1E=;
	b=ysFZRSJjwyV2BHitDDhxynmC607DBXfD9bt2OkI/dufYgql4GolcmYIyy+Bidg5Euzll
	 I3vNjN0Iw/rL1yeuCvuO18Br5cipVeTA6fGwWKz9If1Z4jVTGZXBtrJeQ07BTzz8KhJm6
	 /JWkJJnuVBY7Yn19+9QF00TJuz9iErGUKcDqFzoLq4rFQtFAG4uEiIEm6LT52NhEtD95K
	 0A/4orIjwPf/TwHe96ZOwaAEx1MKBbPCTqwoBa0HjH7i0CZ/K3swq3aOOr4/Wr5AcszuE
	 CmVI8pidjRYA9yPDRuUqbGSzBIT4EvMsWZJ8+5eBIM4bgl3oFDaKXcoVhw72SSJE2wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7211D606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7211D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-677d35fd1d2so13222244d50.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 00:12:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199152; x=1796803952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=As3DIjt2hUUmeowpYvYCKEf2gS+wntq/heT232Gkf1E=;
        b=kNG01NUv/v8Oy+imEA7bSaOEHlUJ8ULnL+WrT6xFYElEoRj4oyRoiglx+4CIv90J1l
         uQA/UGserAg4V7jUB2u6+W/LOvzUTgmtbY5l6hwqeo1TTmBZf1mP3I+ytVYp8giOGRFO
         vtBF4FsaomZQGTcLSbGK0EAr3tcC3SAME5KKaDBZDtEAbOQnyBRmBf9NKdb0hXa/+4Bw
         Kl283tOMYkVGWf0BezhGLvbYZdnfwB58wpRccKjDZIKiyRexMCAql9kybQe+JR0gUAwJ
         MWd1pusCYcHG1RVnmkSnQL+2iODy/HgrMrH+BzwfCogC36RfThDLQjdj3xneGW47H8JX
         XgWA==
X-Gm-Message-State: APuU4Z9Yt06/qsCTyV13mCRrXjVxVn9sg3Mq5Nt+1P8iEwvqPkWj5xMV
	U3vOKwR95ObSfj85xO3/Z4n7zrtt5KLcPDr26NX/b1WdydXbz6COlthuZ7ak5p/Hawg=
X-Gm-Gg: AZFdTZdrcekqxMeaOzgVbKhBJ/UQ2wkuI+9LW049iQOZXwHEkbI2RWo0H9McYsySyHy
	bg7Py33IyVlTso0NdSRNRQ5/8wMbuBKuEWyuvXDhMo5fRuqoleLu9XEmeFgp7sVSjRTfWy0en3l
	hGUyGLAhHm5HFfi59Sc+LiVB4bXqiWqOtTt9bJdZ1r1+pz/U5DFujffGLQoZy83vFUDSkKRSZjZ
	CGsFfoB45HfYpDaiISv8KdTkjcVsFOIGxGEbv17wC3VzhFA31l9RRnbs0QxCn9eQKjam+Y8nuri
	bR1Mb4n1ciTl1zy/FNKi8JDvtyog4kLrayLzHJxPxo10yi7KrivLbkofn/r7iO6cndLpT2C9Qwr
	djHtQQp3jUl9tx8Oa5vjMWLS2fsKdxKrsq1OQrwS8Zd5KiwbSnlfiPbFYR34q96BSlBhmjYwaPz
	zsZHTjmp4aQMw3eDKicT2ng0463FfRPBNvuw2yABpsMwIWc1FwSnglozik+5A6/7dnIoGI+jsC6
	OKERMEGGQx0vNm9CWXHQq5kreUvVsWAgaDO+c3DVokZSryp6TKaCj06EMnGd3/HsoG+r7SkXSEo
	bnJOcEKAMMyfG3Dck7EamR3SJt64uZHzR4iqzODZ7j8TE/4kW3/P0ebtTYkWs28WmdCy/v9utRH
	ewxJfjvPnWxz4tvgVxQCIBd+JWeKUduM=
X-Received: by 2002:a53:ac90:0:b0:679:a4a5:10c1 with SMTP id 956f58d0204a3-67df44234a8mr13446570d50.22.1796199152532;
        Wed, 02 Dec 2026 00:12:32 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm17711429d50.5.2026.12.02.00.12.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:12:31 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: Add Siflower SF19A2890 glue
Date: Wed,  2 Dec 2026 03:12:30 -0500
Message-ID: <20261202081230.6455-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-245015@kernel.org>
References: <sashiko-outbox-245015@kernel.org>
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

> Is MACH_SIFLOWER_MIPS defined in the tree?  Because that Kconfig symbol
> does not exist, it evaluates to n and prevents DWMAC_SF19A2890 from being
> enabled unless COMPILE_TEST is set.

It comes with the MIPS series [1]; until that lands, the glue builds
only with COMPILE_TEST, as the cover letter says.

> Does sf19a2890_gmac_set_delays() fail probe when CONFIG_NVMEM is disabled?

It does. v3 will treat -EOPNOTSUPP like a missing cell and keep the
bootloader's delays.

> Should plat_dat->has_internal_tx_delay and plat_dat->has_internal_rx_delay
> also be set when falling back to the bootloader's delay settings on an
> uncalibrated unit?

Yes. The TX delay line has no bypass, so v3 will always set
has_internal_tx_delay, and will set has_internal_rx_delay from
RX_DELAY_EN as the bootloader left it.

[1] https://patch.msgid.link/20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev
