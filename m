Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397277;
	b=0O28zwRfspkGKDGddeAN5FIp5ltwVXgN3vL+XBhLwnUMn9nbomVGQpGa2ec90kqtut+L
	 FEYTyBBH/aQZkeg6knrcMOoH+/qPtDEnywBf+vzxulA4inwDCHczOIHVZ2frelcLdJEGl
	 Su3YdxdSdaoHp8nLyQE4N+rHtcMPxgA4Uem8rU+99WW3+LLWb4AY8w+NLsCSSOVH57jOd
	 P5PZfTnW7ILaqVZNkD0Mx49iDoDlQiC5rxcKsBbq247uYA2TXV63h1bmcstxUySbVlkkI
	 HITFT/pjT3RigpcTCNOfNkaSNQvTLjqr3rYuVxgYpvg8fEy8jxus7Gu71E/ec9WxGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
	b=WN2D0NAoZK+Bjvlg5R4PfOCd6MLV9xNIgtORK7DU+c5EMV/IZEPkeJxGT5eNYwrFfbRI
	 P4/tqeunVoPTx92pDLVU16SjXYz9/GuhxaRsNJSjofePMuT7gLjhjPbym8cAS1hEn10Bd
	 1e7ciAymX6IvjBuMOVWL/LiKCVrBJFX90OnOM+YlLWCatSjXo9xCVdlktvCi5Px3UT5fr
	 uQMpcZ2ILyw4bwyRkQMq5+5KOrAewD0UwwYzD3gKDKE4vu5vtCbE5YC8h97UK70x9TPUI
	 +qB/YDR/fThhfBDPzG9eKEgvzQUw90qH6TdaT/UklgtUqf8DcYzH07u+YhmB1KucwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C82Kd+79;
	arc=none smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32BE606A336
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 15:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C82Kd+79
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so456101b6e.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 07:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397276; x=1797002076; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
        b=C82Kd+79bfjRCmn1D20t7dmsVZq8BDq/N2xdUg30DWVb3wn7mMpLLIi+vMRgpKvM0r
         JEWMDi65P85VOKQ+JbRLGShmSAoMmFbmWZS635plGsnSrMeu1cBd29+Nm29qy8zuq1xv
         OFr2Dvtp4tTRCK1F8KzGnwlamWGSgkxKrXK4TyyGmiweZaYO+MR4AXKt9j1PshzTnB8T
         gJ40IAfSyO1Wxto6xMIcC/tw1iIn2EuibVapWfqfg7yhXz4t67ZOJlAhz2di5cVzZPYt
         a9oEWjG3NP9N9IW1zr4aMpEKtD9UfWXMYc8fbDOgC1SR3cxSuej1rSROxIA3XOrZ5DXP
         KSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397276; x=1797002076;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
        b=ogPvk7GnLTJmGMOdlAtiE82zPsxWkXIWeSq50ZplHy2t6+HWX0q8jyX/O2GoTFTvKO
         AKc6BHQOAHypperHUYN2Dmn4Nnl2dcqb3mcYNVLPOW9bPIYkrvfAtmP0/nViBleXLyzq
         2ljeoxSQgeXIPNoli3O0JPmaiD/hmtqOM+aoo5/SnwNBfDGEA5J63qrTldqQgIpMTlb5
         t+H9db4+KfwiHQZnonzGwzLY5Kxy3v4ayxF9jdyo2wly5KRerZtpdTRAVoZLkNPv5Duu
         SddpNuC3m9t/7fVKHlxeGjIeZvT9SfqzUYUUrBLh7XLA9rNY4GKduqBjZQVcwCMHuNwp
         h0Bw==
X-Gm-Message-State: APuU4Z/PVXjm8gMZViOfYRxZpaFo3m3Pr4875FmKl6I1roPXOdKZo3uu
	G33fRMkuedRelWhGxgoqO5rFBp6wQ2mbjtEvWdidkgV6vmm4h4+Kd0sYe+8ZmMtRges=
X-Gm-Gg: AZFdTZca6GFBY86jhCAjg00DCYQcqFSiLONVN+TCrFGjEx+QInlyQ89lxTtiwie2+I3
	q7L1CP7vdOQosPxUpJlGCkCPSEiAf+9mJAdOPCvvfwEccLgDV/llbKWRH7OmIkpZ6bfYaLpvGul
	kTV7DJeOv0vQmOSNSMN8Y2RZn3CildInm2IYzogat1uyha/6Xlp0UD8zLjUz9UxJFVZqNsBTSXS
	229jLaF32yQ0N+OjpoLvsUNMTJOWjadrbnqe2VfcElWKAUyViKYB738OwBosoPiM9BbAL7sikii
	9VwDRX1w50i11OpksEaJgvOH+ZYFzt9pfsusap0zS9OHleNujYEXgjwhuyaYZANuh71oF7hG9yh
	M7TKfbFbPHLOCBG/KLsyaeu7OvV+4ZagdX3rrNdYI4yw1sXn7R5MXxhH/7tVgsjZq82G+T7ptt5
	QXI69AvcYDNjHDOtVQpGAcZah2tVUoWsFax5I2fNlXKyZ+QDRgH7auPx0IAnsQg3/m9QTvf3lsh
	zbZ6Q15YxYYqIoLQfIibDj5IJ2eMmHnDhscKfNmRzlGzx1P4P1yqLqoy1KiU1sERdqXzJnPSM/J
	7jcVi+iz7LBsXRC9QgxgT2plv3bNkX/nUnxh40d9pQTdZcBU0mEeVG7bmeRfXEn1XX2oGhy8wAP
	uo35y1/WRXQG2TJEP9KP1TiXAz4XmQ37OBDDWEhrTMxTGfhzUZwl2HqADnjEmqg+nCvPKxK0KCw
	A6e4bXeAp8
X-Received: by 2002:a05:6808:5396:b0:575:39f9:df77 with SMTP id 5614622812f47-57f20892013mr1887539b6e.55.1796397275668;
        Fri, 04 Dec 2026 07:14:35 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f0edsm1730972fac.5.2026.12.04.07.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:35 -0800 (PST)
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
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 02:13:58 +1100
Message-Id: <179639723863.189176.13371373187896915542.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 linux@roeck-us.net, sashiko-bot@kernel.org
In-Reply-To: <sashiko-outbox-250056@kernel.org>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <sashiko-outbox-250056@kernel.org>
X-Mailer: b4 0.16.0

Hi Sashiko,

On Fri, 04 Dec 2026 15:04:36 +0000 sashiko-bot@kernel.org wrote:

> Can sizing pdata->core_data to num_possible_cpus() cause high-order
> allocation failures and excessive per-zone memory use?

The order-4 allocation needs more than 4096 possible CPUs. With up to
512, it's at most 4 KiB per die, no more than the fixed array before
b89e1255c92b.

Guenter, I can switch to kvzalloc_objs() in v2 if you prefer.

Thanks,
Aveline Noir
