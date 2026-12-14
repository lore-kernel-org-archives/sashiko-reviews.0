Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272944;
	b=4zrl36d56l6n0tfSrbPq+QtoOchkudeFt0XtA1tiOHqi5z8wDycQ84xo7QMHi7LGLVIh
	 G8tZZrMC9OIH5xjbp00dLTndM3RDjyYiGqLHsO4WeH6pqDWgGs8f4qKN2S5fAxu4CgecZ
	 U4fd7cas65WtTexEJTxzXcj0xInJM4V3BGoTG5fzG2RO2i2Fkg/gDJUSykUdVWhyCZlfa
	 MHI6RII/41PfWn8dUhZ3/SRP2KYyGOcSa+5bPKIFPrjzjVBd8u7CXHPvm+uKpk0fSMPND
	 JzQ3/1XWdSN5FVvveYWeAU51DfkkpXs3ZKYvLg3uMEtFuMjqnfq4XBtd6XwuHnK/STw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
	b=0R03Z+gqebw5oV9QGg7IhpEYa4jx6h1Uh+6zxyQ0vA5bT+dZS0VpsH4moO5ibyhBTBkH
	 0aZThVdr8HFk5Mtr0CVUqA/EjseOepU3v86o+b0wmIE+ffFcFJSRay2HeBzgG7YExr425
	 R5F4nx1E1ZGL8pQGsXXVGnpeHdGVvvZU1v2D79hhlp+zzuPoPsBjUf5Fvo8xqWmX4Odgd
	 wr2sdJFY1iuPxpNTOrTxXd336eST2Dy4SgngQRxXG4TsWNcdJWIReAOAcqkQZ5MQ8ho+X
	 77FnqXxuSI8g2pGNF5zSdDfF/1SeLQnDXdhuC9iInICe8ESkM5vBaA440eUI/eegIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R00Ohf0R;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3318606A32C
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3318606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R00Ohf0R
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so13031895ad.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272943; x=1797877743; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=R00Ohf0RprCvvrDTKh3BHQ7WInL0iRLJBP7DsVt1vE4yO4VwoDTtIASYxsJLw0N6Wh
         o2C7ek2Uk9VHWc/lzvyMzTKSUzxdvNs+EyNaCs/u+simYQCLy3DpH+ZjfOwaiCk96zEu
         /jT2DUvAcFjQ/QDIeTNILA6R0giVGtbQ8I/w6cGifh/gzoYz71IcusGQi0pvppX6pOho
         YvIGoxzr6uW0P6U1bJRbPUMzpE3jCEgwBBB+D8jBdBhgVEXwOaqvc5k1WzCxwIwqvIzL
         URoZJjCmGfq+8XMFtWdGwprnz7DC6Zwuo4X8VUsNzYcLlVHVx7pYLwyhbGv2tSnRmCl8
         jA5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272943; x=1797877743;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=HN8C6jfajUGJqpZe7qPU2DR99o64v+3/zQbcxdb2tOiAZEGQOCjxYMD/EoCENjL/47
         PdvsOTPZaNVaWEL3e7VsNRMfuDrFyuNbIKsdgPL1laPbgkdadtrRzkJ9rpjWtywFt9fO
         BoLuTomShZK7ATTr5GYvCww/0KLlqjKr68c+uf9c8fRKYmZWj/L6jJbg8kANronvZust
         1hN4DQJtooFTY7KXz31XOV1aLi/ywfUJUZN49dwUGBrhXrupV7TQb3Yn54+51kxG1kkN
         8HwyG2UfqxF1L+F4sxAZBbSIMsz9zjmFE5HbFn+mxm07PUSlLRZ5HBuw2mZlieR+Vssq
         n2Pg==
X-Forwarded-Encrypted: i=1; AL+hErG9A4FdBNXnSnqwpsPfgmk9evtJDTVSM4pJbPM/nFuD63kxim8y5SPUASfBUmoBPa7PonrjZfVIBNJLXxRLbjY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8MYw94Oi5CHByFUXvXAloBQLaZminTpyC1Qe2IXpMziVBZKmqf
	GXi73MgjETuoRhDCzeEkc4icbLDpotf8J3Z8aUHyroa/CGzMFmEHc8dX/A6ZZQBm57q1yxAIKBM
	=
X-Gm-Gg: AZFdTZe2GcBZiN33/5yTvfLZHSzlE6q6Ozb55g1Suhp1/g3hiSzAghsP9JTe4Lq0O3P
	PmJKRNK0mZtAGyopBOLWaIPTdNdJ1KneckZiOgQU4zPJxMh+d8Vxhb6uZQiu4vc9wWegYzyWt4u
	Hf3x6g/YSmrN83TISUpUbWgu1BhX8zRQyvtqmc/pCfzF6+hYBVzDESy3/H2Wyo/UVcUGlKXTGs+
	dGGHMJ8/SDEzhuK/xh0KbfjdKNDeYJrzXS0OZVORc6pTE0zdzEARJKEqVu3xtUaOX3sswusiCLj
	i2CDTTBgyTDHd0lU4zutUrc2DfaVlv4lvxgYL7sHNo3ak3dZ8aNwycGx+x6ulGzNjFdEr8DJrhY
	y1Y+gy7p0nq8Tei4o+CcBoa97rxEx/965v3C/zof/LpQCanRUGZTMRstTNUBwyt0eKMuOAb72BS
	xufqia9lrWkK9IDmywEZC83LjtWCib44m1NiTJXlFav4mziMgkqt5tcswhC/16mBIDUMJDpSo6j
	y85v/6ZgkISJz+7XCRNEKWT4YhIL6pYHWVGCoiVwfmU7PHs+KPzYlQL0w7SjP8Xz5wAwvkt854x
	PQ+RaVkvWM1IfV5OUiRUB8NoVWSS7OKGrLkmuyjE0enWnxREKRsIRVLB9z1BbUi3QHnRpUSG6ho
	zGvIrprlRtU0LfphNLisHc1T0b0l2v+Nxmvdzbk469p30y22niXeSjT1qPi+aYw==
X-Received: by 2002:a05:6a20:3d0e:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42342219548mr6497547637.60.1797272943142;
        Mon, 14 Dec 2026 10:29:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:29:02 -0800 (PST)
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
Subject: Re: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157154.129.11956166063088750168.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:48 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
