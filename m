Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272776;
	b=utaqSvSNjsIqLJJm8ncCrtSct9yIOmbYldRb0AzjNzi1Zira54GO27Tq9kqQ+g4cnU29
	 ebfvmc4ggbiXGHgb7weGbZvOI4ssk931MbsHXPx16KU66JIDVbSvoQuzydkJRpUL/ltko
	 lb7Fd8hZFQNPWnYsbEi6DgGUFX6VjDLuLzu77onDoJm3v1RpdGhyOt7OF8JyKUQdWeh3n
	 ONVLfZPe7S2ddQTCkKyIgBaRCTkrAO7dKVV1vTo5xXV2Z+SVTRjleFaup65kmb57eJFHT
	 glIR8b4KAuM4O/lkPQ9kBM4geNlPyuctg/0UrNXbfRUGQq96JkFJhpRQ2Zhp1v+fjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
	b=yKiHy0bprQWMaL336yNEM4gMayXIFemXxwCkRYN6ikLHPfUOU+vmIf/qrnAucBbSFYvr
	 9scwfedfy1scPQi1D1YMfX40g0kK95ilDJ9YGEuopYA4dWA+rolgtg1FcqFi755tvj06D
	 yUb1eaFq2thdF2pdsT2GJz3qzuV2PeMEpDFXxTHJtnmXdRFYNOO/aavo4Xffz2t5JoO79
	 kSOAJxTJ7C4NYAxpV6UcLzzhq3Vgu5kxW+1+E6bPqPnp46+Rt9aE3HZ6xjgD8WU2gD+J9
	 eTCKKLsamqgeyci6SQQZD+Dt8I1XPKFqtu7yLlil/jFn1HEsFh8OD85qskH/S1y4XHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl3ye93K;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A9606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl3ye93K
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536183a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272775; x=1797877575; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=bl3ye93KlaZaOtI7OmKHkhuRE31PFcM5y6+tSNvsLyfO1M1VB1KjgpzJyjZgRJdRbJ
         qFE7/XrBPZA10PZ9mD7LGX4xegJiM1thmJuakk4iMZplNCgHMEEyC9D/cYPJt+OD+Ig0
         /kcYE8KfNEtLx+3eKWkQPr1KzDqcRdQmpXaiq6CpYeFKcrbHiA92pEyL0xMvihU4ga5Q
         Kc9zyWBNFF+Vl28pygrXG8jIguyPaziGEB2ryAtrK8cs9IWzfbN6rkf2Pp9KLZrb39CR
         TArwx2HZedOEWX/0Sjs9lljyxZcMgdomTKyHaHcBBojKzOZdTyDQaR5ek/TzdhusNhw7
         tQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272775; x=1797877575;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=fMrcA/LMCrsDQWfw1DsJC7bceTzMdEozRmeJo9RrSsJwVsKlgifZOwGxjOz2XV50r8
         Lku0eEp102kSY3N8MYHGEnOavOlQaeEK0/ssQGcwK3fdLxykylgAzcAY9nxOMsNO5oKf
         4n35HRa47EsdI2k93tfQ7F/nT4A0gl3ojMoZ6AWt8VjupitVhTGFLtl5pYMNxd90IbJA
         /MhqqoKCZrIJGRrxQqUyViYEhefaAQBeGDds++C4M+GZ2C8z+ghdbkNV0DTs1/FDzyZZ
         jpIwmTIHx2fSuUMvRcARx1hS3lOC50CPHvdlWrQyM5FaBU03J6KoqsH7rBdrH5YvuXhl
         APJA==
X-Forwarded-Encrypted: i=1; AL+hErHNik053VJwuea6X2P2/yxNJz3cK4F3fploUdkKtD98ME5e2WiGgtoOxaYgYvt42M7SSSM7X9xLytnc3bLAGKY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+sJKVtFpJbt3PiyNe+Ih0tEV7Pg0uFgTGiHiIm7GDmt0vM7QCG
	/UbuEyxq9Wo/tSCzR2isg2MGoTTN+L9Bq9b1pY/uASFUObRMIV03wmZ7
X-Gm-Gg: AZFdTZfp196siQKQ/QEW1fNkzxjSmF3+WDi2K79koxPwUveQLVBHw1Leb334Nw0O0Kl
	a0QIgQ9fW6cnXvF3b8i3adIzskKGj0eNaQ1rUdMze7Eoqgsl4yog9BFFFzFxeJHDKip6G4SQ12/
	OLtynUVY8ZpTDaXZ8EMn1bTuh82o9YT3ZTWhy7JLJQ2pWxjhU9hjoMQtQp7yohFPiw6jbfuspzc
	5W1fc4/EkfyE+mikJrWWsNS2XMKMUgYBxJmzMql6/3UBYqyEW325wpmWgWnDJx3/GiUR5T7+gXo
	L0z6kV4V7VbXbNnjHWsAjZ12neqloHRBD+o2fehmLAByXoXSHJ2RmCPQ5TRLelUeNeZBsdvBufG
	H8oZVk7SqUYxIxO+XIAfdXDjvAnP+ww/3eJWdFeNqeTBit2BuMkQGD2HMyCt45jMBCZG+L1Mkkp
	6ZhPmVFmhfxksK53GHuJ7QqQlXmkHhOz8rhtv0k1c5N4raqO+q9Hasxt0lick51UUfhEzzuSVsb
	6rYHW8uv5bUsu1uBVRB8zARmXqzqNakU0C2UMHg26OnZ55TcMxJ6UjZTIjE8h+1Q4zxL+Z+Zvb9
	tukVnIwZrHpRFkF8tQPdEYocQLmjQJ+DcN/EDxVkyXu2vsErpeJuHY32yQ558uVtnsJHjouXX3T
	zvrCxwjNqvfoaztPikJRxoHdPgt0m/JVvTk0gTgTt33wuDcYZwzLL3ifSf/vThw==
X-Received: by 2002:a05:6a21:9192:b0:425:3a16:530a with SMTP id adf61e73a8af0-4253a25984dmr3035443637.60.1797272774924;
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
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
Subject: Re: [PATCH v4 4/5] mm/damon/core: fix 32-bit overflow in age
 weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156788.81.2452345418950148866.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-5-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-5-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:42 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
