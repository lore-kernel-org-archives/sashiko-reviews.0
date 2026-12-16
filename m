Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457205;
	b=DNDLxbObEtm2PbOkt6Bvl3idzf1u3bKNRqWolPIgQmrkokjl0b0t6v/jfomA6lWgcIC/
	 UhhhzT2XpsSfv0XSLZ7QGqllDJvDe6C+g5p4qNiUqhl2cyRE6mA/JJaLEZ01HuNLZyRdK
	 fFoT6uioGMLJxmsqE9GUpZvdRJrQS12wC9wJra3dxk2bISV1gHefWXq/Cgymyhaf1sDPu
	 RFagGUPVv8BDBIDBoeJaBPS7dRjxJr//aIfDzQL3YDaUnnPWzmw4qVcF7C1POHfdOMM3d
	 WrIz9wMMgAyc62X8ye66cVTdZJIv/eqcLmDe60t3fMyvYHD2PjuQ9ZX1QeSaU0CcUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
	b=WMTrDwsswR3CeprJNM3ufo/DED50eBBQzk6Vgz8MmiGKjbry4HHRabS2p9pFiZNQ/8m6
	 1vlxQukIr/TNZkr0iL2OQtLVFYcUVkz444J7khg5N4QPwArSu06tnw2Zot6Al7iLkjq+q
	 HKRD9a2rskccRqEqb2qQeOZiRx9ZlRigY/CLk/dw3CvWro89znhnv4cyC7eKfIXmzMy2O
	 +DoToU3jdEq7XU4yE/bHNLP6N1/nhljPGoUivNz3qeYRyclXcZBtZ7XPoSAFIQQ989+Rw
	 NHPW6ktZnEiHq2x8wY2YWb7zx20WD9BTDXDA0VJ18a38lhE5sBSBk3GK/RA0i66r75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hls90pqc;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3293606A33D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 21:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3293606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hls90pqc
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so46949a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 13:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457203; x=1798062003; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=hls90pqctsSPTEgglCefBo83TY/8yWel/K70QoIT/z78rggs4jocmtVIbJqqf7eQsM
         AX6s9epvsL9+Q/62nTIi8dAaRYB9mvkpwOj/AX2ledt4ZDIk060FJLyouJr5E+sTJPNA
         um0FzeN0HP9mC0Rc3Bnvn7i29GJLfDhvfpJ6OvUtyrOqHhetNewkg5CtkhBPuNJuoyew
         K52LdB0njWtmP47IwT3NnzF5PqmHMDprKY0DEsNpl3guz4I+8npVla0MVG13yqyNOYyh
         QLZ01K307tNvz9CuPGiOALAiI24dsp9nkg9pLi8NxTAjvFAW1wP4jJVPsh3BUqG2xN2c
         2evw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457203; x=1798062003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=L33r2uk8g4SRrOSGLecgMGiTGAdfu3C1U6IE7NnoJMnkvvusJoL4kdsS8TJPSL4adf
         03BANhwdPunxk7MT7OWSLG+aa8gEAsL4ofTbMUjUnbACAJEZGDh8WqK/AofQM7ounK6I
         lo8d9IBRNlMo2DSI//1u4IbeQnkEr/TupP94husAVivHVuLeWNACCt/uVntq6QRkEwZr
         p7dvTOPr3RMoqAGBnB0+EhWQ+oZnB/mt9RQtt1+WIZv+CP2z38Je79tTOR97lkDDIJrc
         zlqK6+DclDpC8EikiIlr8mnF7CDGAGEJ4584BvuW2MUlxh5PlU99tWJgMQmSrlb6n0Np
         iAJA==
X-Gm-Message-State: AB4q+uH2SUpx03TSDN1WXsASMFYzLMohEq4IJvlXYKv3ujwApOqH0Ibm
	fLU1nMUuNq+xfrLiX8KhvghFdLFY0VP9hf4CkLYjXQwZQLF/yLDANeV8
X-Gm-Gg: AZFdTZfLsKVm362Wa3dltFuQ0HUlOJ48npTY5IjjNtoAYHgD8qQKdKVZYYvX/MMlHxj
	sH2Nw/vGuzm//VK6v1q5uDSygY1RBGDgMva/GvKHNdWxJbDLbbOjCGm9GXBbJR8vbKJAjKQcUex
	ZzVL8ZxxcEXlqe1ob2GsgV0IH8LGEc0YSJ7SvWLKRt/RrfKqGlMftXKZwDmMzapn9aBcEUFdE45
	g00xZS9G45XYEJW7vmcwsQ9MQXIAQgjXS4iIw4dSLqsX7mchP7+R4012rKsT/H4an2JQR3D5c8F
	he4K9B1EOklHROhOb8s6Ztjk6x20encJSmxQL8ktrXnlcoPr27idtr5rPxDbnQuSssYXQ7oly1s
	hB0MKslIVDNYr2NOox9kWv3CQUQA4NiHkyH/02NLFXXbivPTgIes0XN2fvEcNVnbdkrOJNH48yf
	THLropjvAYUH1/tGTXu/qYkz1elgpkjH1if2SF6FmmTPls4sAL6ldIlTBVGwtujI2CDZmO3qLSF
	Y2kT+fBTGmpb6/njVhfTfaw+zdsGOe87IAaXTJ7cm04jtXSatBO0Kfg+tOWPISfqUhzT8kx9qLQ
	qS9cobLg3GCMlDNTVZvG0flSmmFOmYMftHlPvTNM0UWDafmN
X-Received: by 2002:a05:6402:5c8:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c95dfc5ae4mr2506862a12.2.1797457203192;
        Wed, 16 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1500112a12.10.2026.12.16.13.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:01 +0100
Message-ID: <20261216214001.273061-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179744671951.3136.14138641871457980357@kernel.org>
References: <20261213104515.2030408-1-wafgo01@gmail.com> <20261213104515.2030408-2-wafgo01@gmail.com> <179744671951.3136.14138641871457980357@kernel.org>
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

> Should BCM6755 get its own SoC-specific compatible with a fallback to
> brcm,bcm47622-systemport, rather than using the BCM47622 string directly?

BCM6755 is a variant of the BCM47622 with the same block, the Broadcom
SDK builds the RT-AX56U as a 947622 board, and it uses the same
bcm47622.dtsi. I explained this in the v2 review and Conor acked the
binding with the single compatible, so I keep it as is in v5.
