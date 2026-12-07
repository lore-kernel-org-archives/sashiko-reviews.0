Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631211;
	b=ySONycH7jb7GNVpUT07gueYwck1U8TJE9EYAAJOqyOq2cm2FhsUSJuLpPnKnqWtZlynK
	 lyf40q202EjV/HVjEHg6MCnE7vpKap05gtGrZZ3hS07O+LRXWALJ/vqycjXz4HswfEqhM
	 rtQBlfZ0gkkdMRR1xrQFMuJdSNc9IMoKDPsF0rBMbDF07pZpaQBRq5XbVN02WHzY6hlkg
	 tZdcurnLf/f1x/6yExvTdcMl1VZJeIE3Lz6kJuxZEv/UDl6zYTDRvc/wSfYw9a5639ge1
	 js0tvZ8DdBIM8eEXshVI1rBIbQYvm9SuX7pd6YjQyPTkAesJwT8PoJlRI0lRCCiigVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Transfer-Encoding:
	 MIME-Version:Content-Type;
	bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
	b=vMOHcsPmS/+UReMxsCPAY7lkuxapk29RywN+wXe1jQhsNSDNgBp/3kVmaRlPG3npISu5
	 TGDfF9Zwz3E2Gav48apc8D8EvazwAz6vwrd+Qww/qaH7BUYcxnpWYr6JK/PNxK+Osmmsj
	 0J6GRdleYRuiDBhcQXe0LH0+99qKmMVdkg3VDOfSIpcgWTe5TmihYNsN2oVES5GhsdiIM
	 JD4xFE6hI64fcu4pHUKas1Kys7TQ4MPaQaH4f0a4JAhOwulBHKBRXV/o8QqqVaK5b0rJZ
	 7Yh7lIlJ5Kzn24LcRPz36aF8uGv2YD0nBlwG8+ZvOdiQ8SBTlkyuDzKzfK+OKN1b8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/34coP/";
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8087606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8087606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/34coP/
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b008db1662so25454941fa.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631209; x=1797236009; darn=lists.linux.dev;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=e/34coP/m6ENe3fNlet1dIUFzgdCK0gBkbhmeUNdRWKWqPtWbpe//QFG4FUCn8fxQ9
         GikvKsdrayV6OhEQNzXt4CFHO2GASK7gPVw++c2L9jT9ylSSEjehh6MHH/mrh7nX/s1s
         kJnbiGgAnM6FOgY1RHQ4U41ilDJRe39SaVxEDYiUwge239jeOHjurW+CvVfSVykeOuzv
         PV4LbduMee70YvNIrh9YIWvVyNdT3iCrH3W4OzZFl2JGJZUZqgaEOPHEpEHPIVr6m6E8
         8qUhOWXBBPWSamOvzEl7upAIExHaaeafh22CWC0rbs+5HcCV1PuNOYiXU/iZD5NIEysw
         CM+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631209; x=1797236009;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=TRNN90dYYyPyi2TiR+yartfP0t2lDzPQMC1V8eiKzF561gvW1q6H/c5ncizNIDlQ+2
         v5HU3+5imh0NBN+GaVRO/KyCdYNlfvFZwe7YX3f7xnISU0fwsCKhG0axHGT6vRTY6KFc
         V2gD5Po21QP9DuC6cuipHwGWEThfgj+pEETXLsKacLnLshO6Xvl45J/CD0UoBZrssDP1
         2Kpxw2HWb+YCAj1mc04KPm0PrvjSAChrksizquX/IMkWkuykJG+X23va/rrzRGJCoux9
         K3h/MqyhStLmrUv5rIWPe5S8fh0grRxF24Ku9uHqDhmmJj547OqAqNVrqd7lwuC1eHOt
         veeQ==
X-Gm-Message-State: AB4q+uECJ+9igtpmxlGRnL7D/j9T13TbEJ1Dt2Ck4PXOSD2ZEFIuKfnq
	N4yObRnsWJNwXV28BSgkIbKy5tycwClhC93U+MGNQ6QJ5c8uDUa+Y6pcWKcDBeXRqBpvLQ==
X-Gm-Gg: AZFdTZft/eKFQnV7RRE3BRgCgzlIYNBc+SlXGlZPdtGbzLbJmLo34qniB1qIDX0Nm++
	YJSl7sHATOI+pIsJgNOHXmBZs30Kjc5fv54LFuIb4ldgoaCCoLgs7LQwtlJYH9DS97v0QPHnUoE
	ajd2PNimvcE2KKDsfEHy4L2d9l78t3buwb3sNJyPDwMly2xKhyn1y3qrRdC0AvXRFMvOa+uWJJ0
	1b/TEHOXFHFiuPGteccxrDATwEKbmxzkIE4knxi/SMURNxJlbXi2Tu7OW9tEdA8pEGR2exkzcxI
	jmNWh3yV0gyMBPhcZ3guUqToKz1yJOSMYj8BmWTNnW1L8RojIFMBIdAywk8teC2+6E2JRm0vk7u
	lD7GVTHLgfJ2WujVugbdfsSSX9qdwOLOWAHE5Qz6QS60uRoQd0YdlYkNYOxMRctj9X8kwSWtxNL
	XyaE7CHTNpKWL76VhKNJQHoGyguxHsnBt0U5AhnAqKRNS92OE6YYBKKz57ohEufvv/rcCK5rmAU
	EtuoWCFAod0nt8zCAQMPl3Bc57LaDFkqogtVmiaet1iPuShBDxz/hyHVFyiBqyVBeE8+PHFky95
	Dm+Htrs83RlcdUBiPrsfnuq2Nz+1GIfzG6SyaIlqpdijfCyQC8m8gVqD
X-Received: by 2002:a05:651c:3136:b0:3af:fb7a:36e7 with SMTP id 38308e7fff4ca-3affb7a4ab9mr31791301fa.22.1796631208608;
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm35489051fa.12.2026.12.07.00.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Markus Elfring <Markus.Elfring@web.de>, Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject:
 Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <sashiko-outbox-252494@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <sashiko-outbox-252494@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117925.7.3907349401379000360@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks. v10 drops the standalone data patterns. The NAND core
change in patch 1 retains the controller's monolithic raw
page operations with ECC_NONE. In the actual NAND parser, the
first parameter-page read and subsequent Change Read Column
operations pass, and split data transfers are rejected before I/O.

I verified raw reads, writes, erase and OOB with ECC_NONE and software
Hamming on Almond+. Each run restored the original bytes and OOB
of its scratch eraseblock. The device node reference is now
initialized where it is acquired, as Markus suggested.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/

