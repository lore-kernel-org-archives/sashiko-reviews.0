Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272887;
	b=pGKfF9VMR55/ZJCc/8tV/pkCwoD/lSbKGzYRjzSWyb77ufL2qM0QQZa9X8A9lEVT6j0m
	 vC+koewktjvAItBjp9xLz0fwX26ZqI9I2ul2J+npVawgyUUzbDVbMIVILpZkDNE3HJAot
	 Gf0TXwnAmzcF0qlifBLa8PmFFydMyOryTXWEGbeoTLf5461qbUQu+www9BSBxBRYLBtqj
	 ukj2qnLgPXB8yXt01GM5+aJuJrZxNbFxzcmlUJm5hXIjxf8vaDc/IuQVqrjDjcrClQa8O
	 TJ+JUimdlbtb4b9iLNyhm3fE+KapSqEmFmU7s0o0SVUp75JoZrCOW7zEH/MgFP1caWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
	b=ZyMD1IHy3rE5j4HxK9Nqs+Q27UnQeAgyzk/gsWmxqgCe1sSzavi4CB7MecKdWWG/Jg1l
	 c+cweIvo9X3EeD7Mo9VVjVXujI/TBfMlVaNnUdtYVXM9BZB2USw3XCuzCmOcz7g6ZZOq0
	 JT51ljJBF5fWqy9vTxyoQfCBGoZo79AXbT/whxTqSGEpdBJyjvewdCwOqHkzoyjMaR3tl
	 yO2T6fxcFERowNaywlsvP+8cVg6c4KaLRAtEGwDYrzYUYYRW6dYFxqvZ2gQX5p95N5Wk1
	 M1RagyQB3oBW2eDj/IH87/jBd4Fn9B4eTwBjxkjsv54RXtR09K9R+8vj/ShhCb6cWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExTUkX11;
	arc=none smtp.remote-ip=74.125.227.196
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEBD606A322
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEBD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExTUkX11
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so371067a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272886; x=1797877686; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=ExTUkX11SJSAi2cAeVjYyGd97maen8jRiMwaVKB0TnaOnbvKXFpPWK6h2rhCP6sseH
         DREDJPfdE5X6zTo0QDcEEAQ3dCQ/3Kao334KoGi25/12R9cgoL95QWooP2ffxOKhifiG
         I/yJM2izra/lLejfVTd41Y7pbWPBoaxGwuk4mvakvJO9TDRfNYmrVeNr9GXlt7Fl3Brw
         GACctmzd7bJKvHYj5fb0VKofuaSj/5yJJRWammmAzvyFMPSatVOuasLLcVYQoBj+5t74
         0tOGSot4x3+a/W/vUUM0HygSwX8tHH8UW8x/PaiOggVZNARFq/XezZd2r9KoeLsuXpY4
         rB6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272886; x=1797877686;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=sl470ZYap1gmMjfmntDULPXV3egxfbne+NctrDzmsfmLnglJEVl0PZJPMaJCG9w44y
         TRgTyu/SaXpQKaJftZkz0DpPCKxwNgcmZGKFpcuWEGqNZ1GVCfGHLFnfP7q3vax/ixd1
         BIf26FnHhgXa2hAruX5GFnYBlUF1I0glbaDh+IOT02JD0Pr971Imz65qwcTqUL91ImZ6
         I5DPjbzrhrqnpib3GZfKisCcmzQ4K8FswnphU/e1yFGg0tMbWfml7S7SQ87VwvQbaIEH
         ffKCmJffyZ/CustPhSvx1vn2Ks4i+PrIBRFhkznM7AxnKRUz8QovwPJPb7bys7eS/D1W
         JX4A==
X-Forwarded-Encrypted: i=1; AL+hErEViYbDh+rQ3RCMN76skDFUskijKQkP8GVECVJ4ORcuRKdr9JVwK2Bftk2do2qLlBCeYWQoue0kdeQu3X3Xmng=@lists.linux.dev
X-Gm-Message-State: APuU4Z9XTBgJXFAYxnTElZCt3meEoks76U5S7naVPv5dcCPNLauPILOS
	NOf8aZSmRf6YiuxmQnVk5gRkDVYks2Yg5BFOuawjGodRVh2F6RzPuQ16
X-Gm-Gg: AZFdTZd3JPrnSU6/4nOM8LDroiSdej7GCfkHpJmhg2e3CWB65rnKTjHFbT3IYxNKqMG
	mPLg8b36H60mHUK45WFGcHtR3SkceXY91MPsL2orRFaxDDYi2qioPHxrMpo+ivcIcZTZhtjSoHC
	4oGyr1a8eYe0eKWfOYetldJ1gXcT0pRW/JvjR6vD4sNA7HjkdqDdOQTDiBgHtO/WL8dIrVGxkol
	luWkpRVOBMEAds4J5NXUs+fww+xEO0kqmHJFu8HNx+sQdV6DVJp/EgKu1MQn/VTxROB0YgMcSPU
	Sano/BMIyIjbhklrTTbiQExgFIL5u7xVte1cIMgS45c5EpE6RLKxjy2dSl9VvIxK4SjdCfK0wv3
	l9K4RSrpDVaqP2FqLsEf4nUioEaV6dqutVNfTq5Cl8danyun9CxVmoKWkeGBoregLS21EW9y3LB
	2pF8x0Dyf71qLy2v1wNDaLKFWmNP51CWi+8oritF4oCcHgI3HwtXFoo56S+8fOoK46nIx6rLbSP
	oN9v9HUkIC7CL53r6KeooY9iRrJB+xyKzxFzAOngFLZopf7/AclrkLLnnuRYRlwBKVnp3U0B0pd
	FEYXY4yvzrInWLkdgUT903MXMHgrINrJEU1Rb/kPS13Hp9TA6re71+J7QIIPei9iqH1j84HDoGk
	t4roHmxsO5Alf9vB/Y5HVRIBnWJpdKEaeK2TWpx5+Nmxi3YiWN3F7yAcJtWs82w==
X-Received: by 2002:a05:6a20:e210:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-422f456e630mr7548119637.51.1797272886431;
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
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
Subject: Re: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157016.113.17343371785811521288.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Arijit,

On Thu, 03 Dec 2026 07:32:14 -0800 SJ Park wrote:

> The filter compares the region age converted with the current
> aggregation interval, so it stays correct while the intervals change.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
