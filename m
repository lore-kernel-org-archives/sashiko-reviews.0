Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996950;
	b=UQAq6QayG6wbsLg8eIDesDAkFw1mdt8EOXYea3FcC8ey7NM4x1uxR012Za3Mg2HIYjIu
	 AT0PiGvuUJjOXmcSrJJXbPVmwq6DvnqEv5wsehaMarrXT+QR1rrJ4NC7U+ITzLg4KzH7s
	 DkXgg36eXt+pkefsJOA5RiGhylyCI7ZRwFDkHHQJ7wzmhrqcqIiYDbaf2h+RuCnVsxNFw
	 4avrWPC9xRDztBb8E4ku9gpxYtGDKHHKJYX7Ko3U2k7kS625J1IqvamjtV3bCuqmkwhiw
	 90XNWPUOnNLtb4hCoU+pe0ExRh/3hyi0cB4s6NhOF9I06TMgejavATkZl7wSmmi3PXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
	b=4nfVzpL0y8nmCTI4RKeb4z/wmUnih8bAJ5p1ZkMWBtexnC29SQBqES1WrEmVJ7uykJRy
	 +6/CGZyZD8FngU35nHz+v0WZAMvBUQAEWBNo70sZzREGjC06TUDu8QsDXS9Tw783hwcDs
	 1+3c/974bTXi/JOmumgd+XKnm00pswGl0Ywn1ZMa70KUz6Hed/c9nSGqlo+N4GH2aI8hR
	 mQuVuh3AVIrsG9FPsYNgCQxIU6ivPzPXOpiv00haRqsx1I/sL8M5vEo+TF2lIHGunUoAu
	 fARGgnRziuxpBLCK1pd1Fyaa/AoNJdRtI5nsPC/yTk2i0nKIJ+/Ke+9zOJjMjEKNL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf7lyWFY;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3DB606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf7lyWFY
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so269102a91.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996949; x=1797601749; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=Uf7lyWFYwHqj8QqMjLkp9aYWY6fRPKsXGsSHjzO+K0Vdbh/elgPgCIECOBYV8hoHJ9
         A9CLbcWJ7hu/JQTTqmcYl9fohGA1rYVAdvXvKySNQb04Mx1qQJE2nO6C5mLcMNT3673l
         MbO9D041g/+fdQ83j4SitxBfhcoUa6azU1C20mAXTPBQ5O8kCHBtYB1bRf49IT7/EzG/
         kT2RGLO0doPcFusZA0r6P3fxfzZcWMoDONHou6TYyFBY2zcLvLzPJSL5xroDs5Exczav
         h5UFhyuA9ijprg4JB5gbGiBcmzHhCks2uRHYN8MjT8N5ogvHE/Y0riqcxI4poYy7idjn
         pe0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996949; x=1797601749;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=XJd7kCHfOWKMHm6vldL4UJcjwk4kOLS3RAugzFcIodrg+Fa0zsLY7VdxbsoXmZZTRJ
         GxSxpSUW1QPSt56FL2qcbLPXqIim8cuzfXry4GuUnr17bFkMH5TLViNES5hyh0fZ4Gu1
         pEYBLfgXsJiua3NSpqaAC7xY7g2kcdPg8obHA4Nw+dsv//PqW0BH9z3DeiHntGeZUz+C
         lQFkRlc3g2sE8VAtnJZIRTkimW2/AmuDKOamurTBk6CfQ9N1FgEt4r3/5X0gGrfmuu4x
         nTbUUe49hipA4hogDVcTXFVc4rKXQR91b2nuI0b5xuJf4mlqjGkAof0/41O7ivy2KMeh
         0Www==
X-Gm-Message-State: AB4q+uHfr2EXDKeLLxsPmyPazTdu7fn7tzOZhm3QrT/j+yi9ob5XJMIG
	1g0ASuGQ+yOr7fQo5HNVWrqG/t3Q0lHEHMy/6pY4CWMClinPVXQ6QR4S+4rnKp73arlu0Q==
X-Gm-Gg: AZFdTZciDqzz/1doWJLsfihCyiJAjzdxysIKSKKX+8r0hcuwjgvpewNpW5agTc6dp4Q
	AwewjXOTWVsAMqkM1wU2TZYM25YFqcZ1IgvT6MV52hXh0NUqXdwc1fK7cA6NcJSQc1QF3hf7Q5f
	E8wSMB2q+emv6imMsM9e+mmN4Xqh12KnEPXtn8I4HIZRtGxuxXJp6NRYs0OUCjFLhwtV+eGxH4d
	wSaJ12g4se/k9aU/R2GWRgcQNf8rIDrvuUXLjRximXCR8GtbZd6DMkhlnDyQjfwEqx8XTmBGmLs
	X6C2gyQYfvm1AhKaMy4VaNxLTdLTXV0nj8FE4vo1b7AhlULn7duFw2m+OROd9M41aXF7VVSAOy3
	Vbi8J5HyT1Cx9g600YpLzeIIAL+c9l1fc1mtyOvfFJrQ0fLWA1nmEpkaLKpD8fCi26iHHygdP72
	5c6WSj0wmvmBlZe5+kQ+X6hWnpbitvrOktWeMPnpXmjpo4cAptOxUuHUsmfBtpKi13ehrul20f+
	Ak9lQhtbEjPkja+asbEU+bJ9QVL0aGPszy05DLpkDfoknPnrWHuDrsATqWVH9plwCUfXTxNHXUC
	nGi5C/+siy8qYwt7AbX5rWYfQ2+0DQkprVI0x5mqrFw+8fAotZZ02KlrN518eSWxGvzHIXzuuI2
	l6ZhQb8Eryi2jl93DXsuXIgEeNRJFKb5C1k6aU7bH0jT3UeYMfmADd3Ou8H7vQw==
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ba8350dbmr2632543a91.35.1796996949323;
        Fri, 11 Dec 2026 05:49:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:08 -0800 (PST)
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
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:51:46 +1100
Message-Id: <179698270693.6.13241478464934983537.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, liujinlong176@163.com, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <sashiko-outbox-262520@kernel.org>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-3-liujinlong176@163.com>
 <sashiko-outbox-262520@kernel.org>
X-Mailer: b4 0.16.0

On Fri, 11 Dec 2026 03:32:19 +0000 sashiko-bot@kernel.org wrote:

> Splitting quotient and remainder with div64_u64_rem()

Agreed. Note that max_access_events * goal_bp above can overflow too,
e.g. 4 TiB with aggr_samples = 1000 and goal_bp = 5000, so it may be
worth handling that as well while fixing this.

Thanks,
Aveline Noir
