Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591626;
	b=PzFK4r9osd+RGP23HnFCd9Y4E7lzMFjMdUXcr9Pgp+R+iZAEEUnD51BnwBzzWdOu/F72
	 /3HmuseG0OBpk0QRKMm/p413tDSjDMXCVKeVKDU5LQVEUBMNZSFYjvxyPWZEDquVTDoyh
	 EjgGztpxdkRXb//ATXsOopi0xcLFXj7uEV2PTMQYVFPCLjgKB1X+0i3baDet3i6IcfNk0
	 1WDu3aeTcILfEKQ93nxkcgLCysdD8Ae8OnKTmaLoA4qoP0amxCEBTmMK0c5wypmvnv5W5
	 bzcnTFbiITR3q1vXMSVisAwFxsMmG+WLwPMK78QihROjwvDJzUqSZJHWVDWT/qeETkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591626;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jE94HGque3mrEbFuGNE55bTJ85F264o3KcUsrJpbi8g=;
	b=WrwZpIN/2ljba3h+E3HTl5ftQALd3sN3WnwIZ5Op4doormNc62A+mW5eU+EhP6OxaakZ
	 rQ3RS0oKBYY17qle1aEGEB2gBky9XZnRKYuA2l8XLqZ5uefLOTmrqIE5uXTJuEpN3wRnz
	 DP0JLbZb9h7PmEUl6/0rWw/N+bBukYBcuJkp7wO/cmfYp9RkrtIx7FoYC6Hl0z5Kk3QNN
	 QDbEkdZzocTXLNY4fUbFP/NziGu6xkqeJWALdCCj2RXL+6/Xqpx2OUt2pl01UUcyGJimj
	 Ri7ceKILh5B2Z+J/zHaiZt/nPQhnlNvYGQIZDrT66KFUAw08ahiylEf8G4YSlx54HfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7xz.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781E2606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 11:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7xz.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c568849c81so750149e87.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:00:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591625; x=1798196425;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jE94HGque3mrEbFuGNE55bTJ85F264o3KcUsrJpbi8g=;
        b=RQH2f7phO0XwUZmB/vt+W8EXO4FpqHvng5LNBiv/hP63J4h02ewuTTazVd4/ktLZBB
         7qW9ZR/D1aGH8mO/UwRAMs6DromBLfeexSLsEbmCFMpT+wviySjzuAs9STMqNbIAen5t
         9llGnTznEA75fRB9ZmB97LoD3wfjBHBLUS5mXYSUJqRTQafVpccGHzIOTG+awSNEA+t+
         WTQXLqnR6w38A5yFw00ZpSp1dTYDPnHSYpf4AJfZLaTenT5gUM5T14dfkffRTZPYEm5B
         Qvm3eX9ag2PWNcKN8o7bRrBgnYbHnNmrRKyFphnNaLxelxd1hJ0nKxkE1PgwwahE+PGF
         TLJQ==
X-Gm-Message-State: AB4q+uHdObGER++TKQI45kKjAzqsKprpikBVF8M1Pxrr2Uv2eNFL6l00
	LJi9JzCpBc9ZPQAnpClZR7VN5tzmR47om9tfmZrsYbbfOXr16xGGx58bDkz3npYvQH4=
X-Gm-Gg: AZFdTZffnvU7QQzsNEUPhgTc3+qOjlDf3gDTolN8MH9WXOTI9hW6GE2vGqK/KUoeP1s
	1LyWqW3moxke5h4csnRiYTzAjPUrP3DNkyFusYZj7KxsW/quQu3ut+Och7Rn0T3/KINONFZ8mS7
	y3Ag1kpkJ/9eoNC9UE+3Fc5nzJRvxtlmRac9ro/5uHfwQcImFCi9lD56tY3ZwTl4PsHgBiuHu25
	CbLfyGb/ltKQ8qdEoB07COT1/RLp/UBth72qEjJI7s0HFG+uuI5L7D4s4k1/WZrnbSO4OAPZjnf
	1MTxVoyut021KYhlPDbWgqwsoKBNu3xSNaKKtXw8pOl3nxAjf/KWG1DT6ws7gAPbYsReGYHqg2k
	Sw5R2MxBc6NjJNK5+QvPVJt74kY42WX4lN1Z7GLk/bnXbkaxuEq4MN+two9iS7ZYhKEQ7jfppxC
	NkiBJyD7FPHwFR9X1gp5ofHE0vIj+xARk3FGudb06X9lbJaSvW/Z9jT/XtlcwgeHR486sFUa3fr
	QnA5ErxagcMGbdHROCkUZ7UctVZBXLRHRnRuGua/qynfs7obWN5dbPHkKRx0RfGs1Ii3Jwmr0dn
	iMph9sdItWAdZZL5SjUjwrzKSougH0ZcmLGWqn3Eopoe4PxDT+0Fw7qiQI1CoUfm5rLprUrDLI0
	Ne8TZ4ItoO1m6827eXz4n51NSTcoEBqM5yWgT8W88x68YzOr5aal7eo/N
X-Received: by 2002:a05:6512:234b:b0:5c4:fead:5f44 with SMTP id 2adb3069b0e04-5c55af1a7a9mr1328674e87.57.1797591624398;
        Fri, 18 Dec 2026 03:00:24 -0800 (PST)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com. [209.85.208.170])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57522c904sm177444e87.84.2026.12.18.03.00.24
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:00:24 -0800 (PST)
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso15618711fa.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:00:24 -0800 (PST)
X-Received: by 2002:a05:6512:1393:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c55af1a6c2mr1434738e87.56.1797591623972; Fri, 18 Dec 2026
 03:00:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev> <sashiko-outbox-277358@kernel.org>
In-Reply-To: <sashiko-outbox-277358@kernel.org>
From: Sihyeon Park <me@7xz.dev>
Date: Fri, 18 Dec 2026 20:00:10 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeYS9FfhPYG+NJy1i8zh1-vp2MjtNQmtPUAukypDJkUNQ@mail.gmail.com>
X-Gm-Features: Aa3M54p197pRLwtUmvYS8NcGsdq-VYMI24O1C3EtEnhgu65qOoYBUOClB0Jd5DA
Message-ID: <CAD6jxUeYS9FfhPYG+NJy1i8zh1-vp2MjtNQmtPUAukypDJkUNQ@mail.gmail.com>
Subject: Re: [PATCH] nvmet: tie I/O queues to the admin queue's authentication
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Setting ctrl->admin_tls_keyid before list_add_tail(&ctrl->subsys_entry,
> &subsys->ctrls) under subsys->lock avoids both the bypass window and the
> data race.

Right, thanks. admin_tls_keyid is set after the controller is added to
subsys->ctrls, so an I/O queue Connect in that window sees it as 0.
v2 sets it before the controller is published.
