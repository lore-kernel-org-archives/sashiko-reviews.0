Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272930;
	b=Y4fRFgQ9YcAMqrD/yRxESoHmSnGIIP2X+tbTlhwYl66gRhRe5wdK0CcT82iw8HwUEh7e
	 XN4CAcYjVd+vZcJe+z3rametgzWbGoiNaRFO9y1kQI1pWTMTlVFkBv++i+4pWdN1lQvfs
	 UgWGnmCXJnfHmQ3UQlDTgmJfAvMskIWL/OvRJk53BtyBqwW1HhAh/xXkSeLVaclE82NCU
	 owkcDSTtTVUAU9NdmAPQGy0WGk2vmoyz0/JPoGKK7jij7DRLY8KqHED5oVwWROcQ/FXmA
	 BH8wv7OsTPdT+Mmk3lYMG0ELKn0Ya7vEa2buWwuS6tkxXYDbFrheAo8LP5kkZOCGwgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
	b=fb7mQoSDVoeJv1vPP4UHnUl/BJxnIwPPDvHecqXOeh2FkIaMjQxyPpIwyUbK7kbCtapI
	 dwjqV+vuv+sPoU/0N221RoqQirAbEA9ZgRrIzngvevG26VsSdhW0kLfQgoc4Iqjm1Ny6l
	 PZ6rmiX00GU4LpVayVgOxj2iBSfeBL5gyhnteHqPVsvokMbDucidixAdTEGHj/mhSygku
	 MroYMVZIuPHe+6kYYcNQzK4nWEbqbujU7wbjxFvfkPsWyt4Bod8XMOSAIWAZnWkdu2uSq
	 AR78NTsSZiu0cxE7dVV3pvkTtvSswur/bHyxeaO7unnDdwY65uknwmlx4Fb40tQtIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TuTV/e82";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3220606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3220606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuTV/e82
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so173193a91.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272929; x=1797877729; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=TuTV/e82RizQ04K/CfIkRbLgGaiZDl3GWOwcjjE8mn4/6wdq12OcnHPaZl6sBaXXJW
         SlrhAJdMiCKxN8nbUrxFiUHiOvGvgsKxgSsItfcUufPV3/7RVst9WEUN/WA9x7Vt2x2c
         CmMonVx+sJbEVTUeKO4CygJHsyB7CI82dD+cwl0hCPfmlN7EFN1Da+14FyCN8z+fW3bz
         xI0Hhma8eTOaTCv57C/zgV0vP2S6DXjwwO4Qo1g4f8dUNfE/SJqizujsBWaYS0K8187/
         gJrZB2TGBh4ubI3LLLPy2gnjR+AYvC/zjA5UVUsxXi1w3TrkpQnmZM4NRQc7kVN1JfQ+
         n9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272929; x=1797877729;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=itzaB5R0biSDpV5G2vt0Vi9E0M85znuCx/J50tPuSbSZnfwYq3mFppO0HpLZQb+X4a
         J9V5FpCwZKPly3qsZQFH3cIjO3y8It9B1/4McZwG00XTFR8hWA59Fd/b/DNKeuaOwLlB
         qgx7WasOhN19NBxbAeGLbo6Yq/81I8cosCK9jZxvVV5yi1vNOETnvaC7sR6GA2du1PCK
         lK0tTf69tviazP1hJsnyXN3M/l+i96ipcGLTK5K+neFizaJbRQ3qSIJzTKf3XMeEXTBI
         3IstD7HeAcUhJjvBdzNt3i14pfrt4IxYJZPQO0utFLuOFr5Nfq5rlRWMs47SzmMi7ERo
         YN2Q==
X-Forwarded-Encrypted: i=1; AL+hErHK/kIAIGYtigTSoOMhUUNWZPQ1jdjK4N8GCahbFZxbyWI+PrZIayZEQwFcsZyiShTrxftBxvgymYFwT0FRNJE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+v5HH6pCA1iimr/aJrneMNLaTDkHN3cz8xNut+Yuywfp+9Hxy0
	E8Q3rtUIvocHk5YJ6kPri45g3FownCanl6K3U6Tp3EC0fGtDFNwA7Syo
X-Gm-Gg: AZFdTZd/aPbc2mM9XWN2mr5atl1QqHt07HQeYF49MW0g6eUTFeRhLE397ibFxwffO0K
	2XlE/yOpY3Dy2YkLLJzJ84BRD5+7FYO0NnB9Mp0R45P1rLpbgPczOdrkuSFQOi+IXCnquixuJNm
	z7Ij3PawtbCAd2GS0xZz3SHw86f1B2T8/9m2+3TOFEUjCFn30rcwt+tYB9telmNF51JRgDn7qSk
	h6pHwnIRk7/OhVBbfMnJU00qpvekHXiEebGTVlvDNIJYoN1ZAxk8abKOunnyAktW0xYMK81OUKm
	AHrEChJzgqrwHCQhGb0YcCNVFAsFHv+5SFkPXXcVl6Ntafl7YWGwZwIR7FhbfkdD4u4n8l/yabk
	efzzp+/tyMsHFfH1mGQd4YHADd+qr/yFjyPEdo+N3gOGLIX02IjTll1okemRU5nOg5BieO5u7Na
	hLFEQMJpZX7oAsTELv/hFaVikj29U6E7l4uO4sN5o6UvktzAU+6WbfRAjXuX8FEK1HrvZBRkmds
	ihCSSNQpm9nUox5yQPeQCXmWFMyVlUnT/f3F1vtPWC+/c5vThMHNgkjxSGywq6311NxwCi9FK+P
	FKcT/fVeHOXqeg5YQX0PEEGeDYyvURuIa3FbMcGFauBdaRHtApYdQQiOEJaNM09/IaNDNee4GBS
	2Fo03mZuaXFJOtLURtRtc/a7zMckbpW9avrm6l836EJ0IltER4uuVnAxmjFwdMFc=
X-Received: by 2002:a05:6372:4587:b0:401:e4c3:7fbe with SMTP id adf61e73a8af0-4268b91b16cmr693543637.32.1797272928989;
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in
 migration walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157118.125.16985240232662714689.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:47 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
