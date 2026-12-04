Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395796;
	b=xTxZlLyqPZ5k7C8yeA3xSP754LZmlrGq17vwrfW98zoUF/5tiyc+edUPXtl2nzj5LA0D
	 6uSo6FEeLAwQnFgjOg8+EDFWhxiJy9zHW706+LKGLwrsw8pWWRNTReXKsbMwX7g7mn33G
	 ifJsmGNdISJNVVUBiV5B9X0pj39QjxLAE9Ae7oPofzmcuTuJ8Gyt4mIxnLK568ykxjBPB
	 vbkPRSLav72S9uSc20bRywmPhIL02LUVghBwKeO8w8bzckiDV3/YF/QoW139dJyWI5AhX
	 +JPdnx8uMM/u83q+oZsONoHbyQVGI+MSPScRgJLtOiJb5LcVPCHm9xYrmlO1yZCjfdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
	b=WuWPofRLr3gTHJFEaF8k/8L6ssnsVGBAqorkvKS2D76aF2/J3tEc7kJlpeBp2Wy3cjqU
	 ulZHdMD4PFjC/Ag3bGDzWQe5rNuq4J2jUrpjZbTsMgk3sJym3x9cbcWcwMUi6S7v9S1Ml
	 C7jEBM2mc5QwVV5OjEUSZSNypEVqSWV+zHJCOxecbY9phP+TH/rx1HFsrLeQKh/tQ4Fph
	 skI/o2sEHm5fkgKyVxNVDzvAoZNQF/7nQuBmYwcVs94QRHHhzrzkHa2aROIpLA/7MHAvl
	 jTRQCzaZvaG718zfbpGyv2IpPoCMvPlym/J464W9m4rdAYKiUoJ4R0/rNLcYFHa6CVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C68Cnvl1;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DAB606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 14:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C68Cnvl1
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso4583985ad.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 06:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395796; x=1797000596; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
        b=C68Cnvl137zOFHjYairXdFeTS4DWrlOVqaSgIl7axQjT5vMeETpYiZlnN6h8lT2l5j
         ro3bgZdB0FS0cQLU2WGj5lVnqwGkw8w+cpDDqA//cbSw2a44rz5xzA5yOyj+CrpkeKFX
         wk8q8RzJgtAX6B6fBwFgvnfxFfp6hzNQT2KmU2J3vj8b+9E2+6hbYsLIo4LD4FIeFArJ
         cTj8RM2ArD3AN56eMrhQ3X62HgZS2EPvFvFHmdg31lNEq4KSYdwogUTwHQhFzDaCUz7R
         oU4ZQ3C6Yoq38gRLc7mSn+nTAEBkMhyjYCOM15fvvOUoDLdkBHMNulZpvq2s7iEwEZaP
         ZD1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395796; x=1797000596;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
        b=Kd6Wz3PyxjS9wiTB61k4MkgRiub/cfzg4XIGrHcV+D48w+YHwXYdMFJj4mXFAaVS4m
         oVZ1Wujmgh88fQYeY2VPiYj4/lZOiY39S6Lbi6rQvoZ56JpC5p5h4hRNfBXkiJeaCJqV
         VryGCioFSPAqW2e6xy0Gf1R2O5VvbComTByi8QSqH9jiv4nuSaWyaKuQtNh5DUFGSAcN
         H6Vqwcz4zqBVxpLCXyvf5Bm6x5+esQzIFmSnKo4sUO/ZHOTH+B5m9YgKiPWuEK1wpRFP
         Zd5qpYA0NnPvNtEmg0ue3DDOirYha1bWzbZRNY7gqbBH0+Vm1pQNoXe8h9MoFJDYhxQT
         he+A==
X-Forwarded-Encrypted: i=1; AL+hErHGwhz0aumvDHRBXTD84PFSVxrszZ720GUYH8OjvIy/0tovVqHouC6cmG/rajNg+e7xMAMX28G0gLil2dCK+E0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHM+8Lj3THwnpbj7my3kkWM8LzFC5t3n7NFtqbdjhfrT2O/zXAt
	FdBu2UiTllS3AZ6X3rtjdw2OYL97EQ9WJK+gvRsfXcW6EvoFzAFT6M6Z
X-Gm-Gg: AZFdTZfc4AHKYIwL2OKcMs0JTQnXE9AioEcwOwkoveYHkl1V7OLE5f02urvvHnfcHnW
	v50Ylg19o4FgD+L/4nYQfWuGlSopAYhlP1R5syEiWE32Cyg7ItDWUpFP6AxpZyIKc/5mi8ZfdLY
	00KqQeWfejeUfGMXaV9DfZ84eBGNFOM6y5e5OtjdUEKx2J2hlpubcBlpP0GVYpZ9i9kfIJ7egtX
	WF+ZnJmHeW6V36f29FCSDQfdI42ZcicD0YdHyIE4zLXehPD+QXnYFXH8Xxp0O6j66yJL3feMXvK
	8oIW59k+Q/+SV2WNdj+LNK0Jvslt/3XxVRP7jgotsNLcrsekx7yVoNWjwmH9HilydfzNgeu0eTB
	jLNCryZ7RvM91EfTMGcR7PKoZwmGZ52Nbcp3UGM1t0Dvk5iGBCGy2PzsifKlDb/UZxvDkf5jMj4
	dqaMHOXjSZTa4rhqwWHWyZGAtze45Do9vFnJeO+52Roy4dSSEquLd0PFaZ6udwcm3kpKiwZMNFx
	y2wGaKz3RsMwXFBOqcPwGgO+qijvKHvuc+I5j4F1TArrUb41ii50lFHNAtq2wUxAh5Hw92p5oan
	6OX1/e3ZCZ4TfseDqy6sGUGO7zfhB4HLGgp3XgvHsGLjrbcp+vX7hUrmKktUXRVeSQvDJpcg9r3
	K1rhiMVModVSo9mtyc3mMm0zj7HcvvTKf9mfkdQIdcn1PPwHYTEooO2iJVd0sTss=
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr1807764a91.67.1796395795501;
        Fri, 04 Dec 2026 06:49:55 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm4416310a91.2.2026.12.04.06.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:49:55 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 01:46:08 +1100
Subject: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ7CIBBEf6XZs0TAVhN/xXgAurZrBJpdNCZN/
 12ot3mTmbeCIBMKXLsVGD8klFMFc+ggzC5NqGisDFbbs7F6UCEzFozLHtSLIhXVY69PPowXbwa
 oz4XxQd/derv/Wd7+iaE0VVt4J6g8uxTmVmWmidIxOinIsG0/6ghNMZcAAAA=
X-Change-ID: 20261205-coretemp-core-limit-4e403bcd7b15
To: linux@roeck-us.net
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Mailer: b4 0.16.0

topology_num_cores_per_package() only counts the cores of one package.
If another package has more cores, e.g. because the BIOS disabled cores
on only one CPU, the extra cores get no temperature sensors.

Use num_possible_cpus() as the limit instead.

Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Only tested in QEMU, with 2+4 cores.
---
 drivers/hwmon/coretemp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 96d57fe12de6..2353d2d096e7 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -491,7 +491,8 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 	struct temp_data *tdata;
 
 	if (!pdata->core_data) {
-		int nr_cores = topology_num_cores_per_package();
+		/* Packages can have different numbers of cores */
+		int nr_cores = num_possible_cpus();
 
 		pdata->core_data = kzalloc_objs(struct temp_data *, nr_cores);
 		if (!pdata->core_data)

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261205-coretemp-core-limit-4e403bcd7b15

