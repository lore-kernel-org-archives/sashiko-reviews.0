Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458837;
	b=viuV5F/Mk+mQAWFt0j2DTbbVWxxU7dvVBDPncjWZj4Ip+7UdeE6ghY1g1dpnjO3MEazE
	 gDxyKlp2gpM6fUqSpxRJy4PI8rS0hdG9PxMxMmd/x1MgUkvwNDh9hSR7wDQKoWGMIfB1/
	 tkC2vGqhlZ6cKax9mf7AyZjtOqHmaaOYGlpvy5sKKT7QWT7n4MjEYndUbIeEE9AE4jc/X
	 ceC6u1yRN+/mAkwQTORKUyU96sR4r4m/znq8406ElNMu+G+iWSifm9+UpM7KFhzM392Nk
	 UYfJY4c72gwc7pGVxanBBgGmSCx1Y8oUoM4TI2eeX7cQplz5mMLQ6QY43kM1MEWIF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
	b=rnuPxss01hWcTJwHwLPv+z6Asoq5hb8Rd7SwcX10IB68qfehIJclUq4L0CFaE2lvORdN
	 hpkJcS1n2y1wucD8lrwKJZ19nd9yK+oWlnFfF2gWNZYAOGJMmFKwcRodg1s+d32xawgji
	 cE126X7cLpVhnt700py8BDfHkwsqzfXI0jm+yDF0Fe0LMOwFVM/Oq2zZitlwqmMoso6ni
	 7td6YbEZVgJPgqOKJKwW5X3JpEl9QvTDl+zbusIile+JQKdlxeL++pjZni8lbRn6cd+9p
	 ZePHeXO5KvHtq3tH3IhO7pE6E77sFSbGX4g4RywQRlUtOY/gXQGO8dpaiDaMeD++V3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbQOeOXe;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFD5606A330
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFD5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbQOeOXe
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387504e1934so1865705eec.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458836; x=1797063636; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=AbQOeOXeYaHD7xUEOkp/7GGjjvugzWZQYB6cRHv6B5ZL6Oj3STeKqT/TrwPGa2NYOC
         dqkaNOeh0HiCChxctdlasCO/HKnGFcINKKZvIGG1luuN3ZyD0K7uJzPsZDFNxLIlAa4U
         2EZjuUmQPj7YTEuRiTydaiCk/LuykfhsTeIFkiwz4nWKUeZM5Lj9tQCIaoWT5Zka9UW8
         6H21gD4olXO5eVSBYl2bzohM1ySLKrafLZQg3q78N5nrP7ED0K5FI+bYDiktOfGwrslO
         UlStMwU8vKhpoc6HDZLvcoch0YSp4Qcolu6JStf4RFa0Hdri2RlHNXjUh6RiJuiPwom/
         fhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458836; x=1797063636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=DHDpi363m9P6Bt05lp9T3FsBt3xYlkHwzkWvm0TylCO5s1FHxHoFH/OLs0hJ7wZTRP
         TTFfD8ewUpusdwt7dHO1eVH/FEtq9a0jj7A7dbaH3tipGC3Q0I5ezi/VZQeS2lFgWIM2
         n649a32y3Z6Dpp0iZLyOwcUEgLWETESLrXqpxDtlDMAcB7UsgJANrzdBibl3uS4wQxYx
         4XAd4g8IoFZFUZ0X31zSZ6lOQh2dvHwN3p80OOYfQypxl/+u/+pyMaYMDg/IHLEFLXm0
         a1eoE7KDtQrb/DU8UclSOSPEio7xNG+rhY2hWqQzOgpRdq/OsoA6/PQtVwKRUiznI1yB
         IcSw==
X-Gm-Message-State: AB4q+uG/e/EktS+p/IRGSLvoW1pPz+TiA2WyHVT/H9ZhzHanUzTNn40N
	P7x9nJeRIXrQAKgoYbts85dEv74hKHFbBVkFvXQgB4mF05+p/mjjyTxOuPnkyXJN
X-Gm-Gg: AZFdTZfUA89FsfYJB70Xl5Omy7EUKArXesKtrgDbsXaV6KKLSmfNipGmvhpGKNeoRGe
	bP9toznXyI/+wVPJorEadfewKN9WsIcY2WSxgIZR1xG8abBTDmq99lFsOEFBFPGU30vncjzIqHA
	3lOPbeIjvF+MEY9EYFdc+WGs8h9h2ntHnCvzu8sKE7KRmnegv82JGCO86/f8PnaAoTYs2FS94/m
	92CGGiG7GD3wybHK5ac6tf4p3r4gyJCEA4x0uh8iCDeGD2z/QFyI9JHMj6SU2UIly5N+fcSnWfu
	vyAxX/5p/GPzlOnpfWD3IqP5iHBwFG64tH5Kjvl52ZD+Uz43Yifr+NGrrmLAL0A3QZHPMK7TI4D
	VqvjWOJplbVfmMGqoBx786g98ZhOdfd0znSdfP+rIDc0C7BdsO5QZvHlI+JSiARUrdeyRY5QQnI
	ATz75bXbFh3kdodQ3/JvT7vaeD2Ll/U9fN77hdZU7ry+abnmWnZ5bp62l6bcg5lo++8c4omOlHO
	eqhEa77yFnsEEkSzf2MTvV9eboJ8GzEJfK9ShR/f9nkvQ6gaUCZZRxZQ0isNmjWmVOFIqGVAZhO
	zWPTaq9Zmb6iz1V/08LsXspQ5e599Zx6Ku1KAlJrgDHr1x0Kr0cGbM+hpcf0rbGr2Oc=
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr4531060eec.41.1796458836403;
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm15143302eec.29.2026.12.05.00.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/9] scsi: csiostor: hold hw lock when issuing port stats mailbox command
Date: Sat,  5 Dec 2026 00:20:33 -0800
Message-Id: <20261205082033.2596708-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251143@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-7-praneethb2002@gmail.com> <sashiko-outbox-251143@kernel.org>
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

On Sat, 05 Dec 2026 06:47:04 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can holding hw->lock with interrupts disabled across csio_mb_issue() stall
> adapter I/O and trigger hardlockups?
>
> With cbfn NULL and CSIO_MB_DEFAULT_TMO (10 seconds), csio_mb_issue()
> unconditionally runs mdelay(5) before its first status read and polls up
> to 10 seconds.

Right. A synchronous csio_mb_issue() polls with mdelay() for up to the
timeout, so it must not run under hw->lock with interrupts off. And as
the other comment says, some reset and configuration paths issue
mailbox commands without hw->lock, so the changelog claim was wrong as
well.

Please drop this patch. Fixing it properly needs the stats request to
wait for the mailbox outside the lock, as suggested. I will drop it
from v2 of the series.
