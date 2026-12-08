Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720012;
	b=gPaDMIALuHYEtX6iN5bUtifLBRWFCJkE3wpEfMSx4c8L8zfP+umHANiyY/2ZjpQvKNLN
	 MYp2Hap+FHSsvi7ar4PPimqLvp5HYPmR7fgB3Rq9Hm14bWgn6Lv/k+VefaFsQ56KFYx8A
	 SIfpUlBDNRMOda4DM+KCCss9673cYBMdL3VWPF39nMo4KKD/a1vBKlESqhVZxEKHeXDZ/
	 MB1TJhTGM0pAEPlh45rELjigoY8DsCHw/J1sK9v7nmev6fP7x0aE6+MH4t2WAWaLCvlCj
	 r4+p1JotJiH5VtS55K/uahMToFvnGZ7nNN/am7sRTMe9ePJXutg7qjSZiDYM0dVXtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
	b=XKI+v9vayMLcSLO/gogDAWVN/VgdbcHhcIt5A1i5F4Hkdqdwj3b+Ybc4YzLYKyef725M
	 mNFeVW18cnLD6vcjkNBeTGEGMGTp/r3CyyREkYAtk+Xv39EoeKDFkLfEpvQ3dMKZpQY+B
	 +rBDIsQ7X4y0UlA5BSUcU06LbQcuT/cMWprYeyvybgitxDB5YEAyk9cH04VCdXg+XyjLQ
	 jCXTxfXEOMVLJFcEXz0e/FLxbwTZ0srSByYngLB74Iuii7otp85LUg7+EPsqEhR3zFQlA
	 wYFjBs4oH9zpkMwpoMgVwnK1/3K5lKnpeKIQfThqPRNfj+iC6rW64dHeWSBOSWfEFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGZgur6;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3A4606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 08:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGZgur6
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b016e664e2so18817311fa.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 00:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720010; x=1797324810; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
        b=GHGZgur6Mxl6YIFCSRi96P0iElBRr6muCTt5Hs5wf09n2i4Sl7yMGGfgHd2cdefJvN
         2mNHrkindnTIdwEawqzoFH62G2cZUq8xmfnBsCbKFi6+g5Z9CFatIjcuDO2xKR5DWapt
         urmsnm0ODaZc7DbrAwC72EYi7pc9tznSRP/E9T2rNGuy8TIzjDxURRUPP3ZOJAgiIzJV
         5jKyszR5twS/A/aIE0+jv5Ssj1H3Eg4PCbHv+7PaEWwFkN21ziiVUjO+t9s7mhV7npeO
         Kzx8VK9cKHg7btoPcVWj+IgbsL/jQZlvMuAKbZv40i92mpQ1EgiScTPDNNmvQ6O1w1ze
         6aDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720010; x=1797324810;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
        b=sBBYkfgCBtW45bMx1wMAkeboxEcje1bvUhh62Iji8bxO+R6/x72HqjxaEsO2wDXEQm
         iX9heLJmbPBlj13jDeaseK1y0ZI9gwEe4TVcLqG+rXAyMyf+FeCC9Ge2vHH7ef+MLtlt
         VBXQrXp0roIaa32VSltOyY+IUNx+SglRWHA7HV3tJNE74HsI2U8709GGtx3moHvxcdVk
         YvqQV0PDNeNDaYMSRgVRNH8l+TDsEse9YFAQd+dnttodElRCXpQx+x993t3TkLMefczU
         uOUX+WNlhCzDI3dvuguqj84juFPZur18976IU8XL71eaDApfr2VM71Yc3gekiWV8QzBa
         zpUQ==
X-Forwarded-Encrypted: i=1; AL+hErGMZmW2Lwoz7J08rRQ1jxxO5j/fr+hqHlvMAs+WuzVJtvA/6Kt80dBvXkC9kyUiWQ2qXlRXieZx9l5nDB14LCs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHr2WQVpuFGNfUnrvtkBsDNeGP8PNvFmIVTvgkF8nRk5FGgqYQ6
	/EBSHwXWEl+R9clrrHalyAEADuY9DUZkHPDt/8UKEoFjhmZ3uWvBZlt0
X-Gm-Gg: AZFdTZd+tIuHcMiSf7JSoPI5+Ev9Af4x9gduFQsCe98c3PpJ+EC+uqnUwEIO7E0qyVt
	JK35RW5e0ryAuMMC0G/VtelIAym62SYyKsboYKSllY3vRjzV1zENGb3XqTTnWDlTvoOWcTwIQlB
	nySwRQLc1eyL9eR/wacVlUAkGh/yR8e5d+c07j7s+F4Nnqu4wMZ6BlqnDoApR0IRcCkrMF5gXOr
	trerDwSa04XPYUn7tnNgtrlrPtLuSDrk077SD7lTRO6P/hS64uWbeMqg/Xk/9HU1lgnzQeyQxP6
	PnrAmpL3fQO8RairJC3xJtcof56ABdmidLkUhGRpHqAQAd+5Y6lQh37hw4VkR6FHgmKBX+jABp5
	NtwyiqlvnyqoxM+YLsumSHGhDQiPBub9yI8v4tCznG0jxa9MNmdlbJSXkWr2nKRcDbX2535Re7b
	mD/54RXhlOxLt9kg897orYebFZxFJxDQxsPZ5MMQEdWZNjK8U7kOkjb0xSVPMdtT0lxhLNMbgfk
	XxeCB6ryYohQZLAYg7LtG8Cl6XgZCsA58ji0R92o+QrvElyf9Melkv5V/9/GsCsnTQtpI1ImTkP
	dflvV2dCsdL612Dv/5lwSkFB9ygJcGRJ5wKaGbrnT6GVRpumKKulouw=
X-Received: by 2002:a05:6512:12cb:b0:5c3:9cdc:eddc with SMTP id 2adb3069b0e04-5c39cdcefdfmr1653853e87.43.1796720009651;
        Tue, 08 Dec 2026 00:53:29 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39b76554bsm1614288e87.83.2026.12.08.00.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:53:29 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
In-Reply-To: <sashiko-outbox-255959@kernel.org>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
 <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
 <sashiko-outbox-255959@kernel.org>
Date: Tue, 08 Dec 2026 11:53:18 +0300
Message-ID: <179671999871.4.17637984059549984625.cs7542-mdio-clock-frequency-question@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Rob,

> Should clock-frequency really be forbidden here?

Would you prefer the binding to allow the optional clock-frequency
property now, or should we add it alongside driver support?

The controller has a programmable MDC prescaler. The driver preserves
the firmware setting, and we haven't verified the divider formula yet.
The Almond+ DT leaves the property unset.

Thanks,
Fil
