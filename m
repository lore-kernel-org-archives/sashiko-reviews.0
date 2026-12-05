Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469405;
	b=OSCnghU0x0QDCaUwwN5OjsYpRzDRIqOp31q6fmyBJkfiml5QDqHogG0EjU25kLQqTdcJ
	 VdniH1NHoS1zyNajKP3sutuUN62Yd+wcpSOUcNQ4zpxwHDs6aKNnfyjeOIPEbcS2a+ivf
	 TPhaP+IIBKra3pHn98nyECFaGeEYd4nQPyPsLN+6Vq8dxodJ0NQfjN6TcsOXhNYHqBpPw
	 pVtf+6LCgWOFpNObSd0ELwIeC83s1FcQGccDaCJZFSgBtzxp0NBXFJWD8MqKz0XpZCqNi
	 1uv44NOYxp19VUw+AonqC9Tm4S3BWfPSJ7+Ql/OeLqS82e57V+9pTJxe96Lq5c0S+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
	b=4swAh1l8JX8S77hp1eKhxTJkzh8I2ZcT0V1UDseo97SiKKd+I93esl1cptC/YBak3fZF
	 VnoPBLkyHMkbeft+i4DT1kHyxCQh4R0V1SpXVM/1bf/sg8go4X8SN6C6N0DTH6SLUkKfz
	 A29W+mrDvSgZCQ9+V1x33G9e5CDqxZoPvMkyx64EHN03bu3gfutc+wm3S7WPqSHyamEJq
	 EcnnFNsvEFRqyDQzf3ToyjmduJ5hzgH9z555+Lqxn6wEx2wKjzdx77Jft2lGpXeu72LOw
	 ACKmwo/klG7FE1pnDx+sMKrkyDBiPtGIGJfs/ZHytazR8/qCjnT5U8t2WxxAqC9jlFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7saTPSj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C30606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 11:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7saTPSj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so10713005e9.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 03:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469403; x=1797074203; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
        b=h7saTPSjElvlCGtheTbOswSI6CKqzsjt2Fg3wJKievXSYFY8x6vwlR1Vp6HiiaoSRD
         ZfUrHU3Ak4hoeF/s6maFeibGDuqSGDnlWOri7MVdRLmLkqkLIUKXNCWukwfTsS9OiQ90
         3639C3kfZ8Vf6c1hl3141kRVnGj0lluv2cNux+CRxf60VoA6lWp47knwN6HqPEkNrerV
         DwRUJgoGoeBIHoVnIdMonmmDXt6b+1zR6Y+sRrcsX61Hhc14aDUQ//WM20FVPZAAuffn
         LHZ+lDFe6ueOw2gtGsq75m1umLJJZxk6EEgFOfIOvHz7TZcmQ16so2LzQruUKnHTMICl
         Tr7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469403; x=1797074203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
        b=YP25+RRszoF9nK3zsGXp1gzEaU1fWni79TbhyulT6k1Txi9yp7xHV58qnrB6G4aLGP
         gvlsToFQqqXacQN+IvUYeMVfegCSpCkXXn5lHHoXcuFWa973H+SwWa0UgAeLWCXnrot1
         xAYDOXw9dPTXaZQpj+guyTWwnypbxSGkpP8EzdqxPlFi4TZ2SPcVOCmxRVSNJ+SYmERQ
         6l2Cld6wCM8p9+pJcVzDYupJshrgqw9JXeT5TKIFKK0ZsCo+3UFmYc3CjvmRlfVFktM7
         0i2EwMzWXg5vbjBo64LChf/aRD700OoWkUDgqGt26dfA6wpH+jJpzhpTBYnZJTilTL63
         4KJA==
X-Forwarded-Encrypted: i=1; AL+hErF7ggBn5c5DJhUqHEBsprfbaXvu1vZZAaYBS5y44tkGWyzJjSuxFwGw/xRz/KmqdpxvYB2ry3Ms4Ag0F9/bYLQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8RelMUjLfxAq8XbPDP3kx7Bvyi1aBUGd+RBIVHHOoeabMAyUgo
	484yNdZSCk7QV8x7UKrcOkToeNf8rOIMlmqMuhipfwv/D4lg6Aro2Glt
X-Gm-Gg: AZFdTZfl/zb52pe/UyADS2DNWjaUWtwNvh/BcEXfapxhpAEWf/H7NHArga2iGehlEd+
	KVdx1VMInztAWcQI2igMVlxkolHFlbm1KxG4pdmnrTWMsmn0nl5MNj5vDcoqc/UOql+rVXyxeW+
	NlT4LNustaWdpxw6szMf79eHrhhMx/1PMPxuU/NTubPM2CJkl5NGMV2wNolXFtUtcqogIlsCHeV
	Sd6cR05MZXA+U5j4Zv19oaqDbJuLTKQLcZpZWmkNa87Jez/I7+o8mWu2k2EEArmeqpITTDoxkGl
	6EP0P4qopnMUjjxxL2plwTR4Gw3WuI/h2FiM+iacfLUo9UD1MY5aca2c50sL6QqtibYaiTrov28
	uu+W5o70tj357lEgH0bK1Ck4cusXQ5gogEGBbTKq4GOtPmz3mTKw+Xs/uy8hzmrzwB6Gt1tVdDr
	FDvv5+FHNwtlB/n30S2L4VqsNA1OAzDUpM3DTsB3wM/UxKUOi+CrE6srdpQF5kmtVrdycWRA219
	d34+/CuxwQs+qpQLILDiYmTQw3w/nssmYsN15/2KwYMF14ByYquGstCu6RZlJqMAcr82NCDhKhX
	CLrgexJbisuey1VRE9OzNbLUcckcu5k=
X-Received: by 2002:a05:600c:8b46:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bbeb8bdaa7mr95353635e9.10.1796469403326;
        Sat, 05 Dec 2026 03:16:43 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm117325075e9.3.2026.12.05.03.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:16:43 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Sat,  5 Dec 2026 14:16:22 +0300
Message-ID: <20261205111622.100456-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
References: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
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

On Sat, Dec 05, 2026 at 05:12:43PM +1100, Aveline Noir wrote:
> v2: Use kvzalloc_objs() as Guenter suggested, and state the exact
> condition in the commit message. Kept Asaf's tags since the allocation
> change is small.

Since the code changed, I retested v2.

With your QEMU command line, package 1 gets Core 0 and Core 1, and no
"Adding Core" error is logged.

On the i7-14700F, 30 hotplug rounds (cpu2/cpu3 and cpu16) and 20
rmmod/insmod rounds, with a loop reading all coretemp sysfs files in
the background, gave 21/21 temperature inputs and no warnings in dmesg.
The array is small on this machine, so the vmalloc fallback was not
exercised.

The allocation and both kfree() calls on core_data are converted.
My tags still stand.

Thanks,
Asaf
