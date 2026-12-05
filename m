Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458828;
	b=L65xH8tv3lwY2bCSorh/HZKCbGw0rYhv7BFwDSYsIegQ0J4WORaeDIzh3qXCUmp3gSNf
	 YPXUIeypVpZMSUQ94uvIB1q6Fg3+1Bm9iyEq1nfZc+JKTnT5vqEeSaGGZzJISvGjUNZm7
	 ss5C81VaetCDoxBPPBLA6/nSwUDdiAfa26vGWDE+DAQCefz6J7ekGaUDgbi5LjnsqrQOV
	 w543FThDsNHyv0yBfp+g/dxr4ArRNT/7Pxz8CazvoSJNiTq2OyIiagUWkwTtnaNuzoMYv
	 SNuQiUlXp5/KzQ+COXu9XAGChzPA+3wpuCE+xIhy40VgrtlW+KlGcRWnYCAh2iMQq6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=;
	b=4TZAx4oS6HvBiwFH8m6av7R0spMW5jcYeLNYcaAZuu/Ar0wBv7QsYXF3g9IRsmhTi4ub
	 TXKF0yDOMcz4MayOPy5ko0YMrcWjNXKTZ3seMeYDSU0JlwnX6yCsgJBe4fAc2m5MGAuVz
	 e/I28Pw2d2DpkgRlp+vU0uscA+J89YDcxtG0rcCJQ4FzlmvDVx0q3YV2DJGwIVPcaprT5
	 mehJI1Gse/JRFkOtHVnmMS8DIHVja5W84oFQ6MGu0S48FSECqpVNmNFYuh0hMGisvu61V
	 9M8AlzBKUNWs1SUsNSwECtTOppHLb/BWY9d/ZbCAqjQJLqQkELc/KQ+0SSX4sTgDYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0G6ypoA;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3AA606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0G6ypoA
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so2582804c88.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458827; x=1797063627; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=;
        b=N0G6ypoA9t3CmTZc58YeQ0Rgmi0M9Rh7QkCx89Y2OGqTfa5UKxky0uoRDpRFEHWWv/
         cdpI+rJ7KXwJCk8rI3oFlNdb2vlLx9KQE1DIyRV5JtD9fcsflUs+3xhAZEHnpbJ02haG
         BbEuO3JpzsgY6rdLeBIOjVIbCSLvlmCoykVtQMKh6zp4dkiXPIieCwf4SXOUfFLu1jAc
         UPJCO32M+aU1S09zBSS6P/xDgW+B/EGHxznUW+baPixwqiGYe7CjsdPLT8+2ly9YjjTa
         HaenASc8MKwNA8h7WoF1/C+Z6j+12Mynbb98+isiWywiSB3NICH8BKkq1raD3YuA1+kP
         zzyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458827; x=1797063627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=;
        b=D9kaNpsGhVDkW8IgeYozjNKrnjPtt8SQ5VOdtLZSphJUnvWh/0pF7DFC5WFR6gRqDP
         G/w3UepyPsIJS0Whw5EWlMAOFX0l6T9db3q0Onl90f6Ore1M0jO9+fLkHfVQFlF7tFSa
         EZ/5t/yiG+F0LLuxtoEyYhoCGjmTZnMe3zk5ta096bBN3gN5DwI3MYnYcIpvE1fbIhda
         O9voUZUKdfKe5M1P7UEWsDUKs/mSSunTJtw7uzRoozFzaKdQjoTpKptLXiXkiQII5Pm0
         evbq2FEFmCObH/qZTYoBQJntgfEWAOZl1+8Xagmf0HBsU6oQc4Qwo2QzJSi1+ZGjTEye
         PaCw==
X-Gm-Message-State: APuU4Z/Asf35jp+WeYNuGn9C/3RBrGXB8ENnEfWU7FiYH9HLseE0gWEC
	iJ+kbhBVs/qmLE+Z+31NUISH2tvsIE4qsX0tZtfyh7o6DprTzxwC3ifCybR+GlZY
X-Gm-Gg: AZFdTZdSpfYD1zixonl4jjmiwFCofRnWzeUmcqYejMXvqPrHmVnoRDGJ/BMUYqFMwM+
	SFtnlMdFRtAccmZM9zCSUrwhF0SFQ7QciegqFLhrM9USbK81HrstrUyR/9Njoz/JY9wLGaZ5ADP
	BCIH5z220Sj9Jsu81jKhB4hiA0F57HtOY9HFeT+kz/bKQl4MhnesHyDElz9qtMicqzF0pwS2TN1
	1UuWaXPGAV7m+rcPKAaSTdK+dUX1nNNie4lpAGpSW+gKoMie0I/HyODU2Z+cq+doKSDJ3waVbjv
	0cK2e/OaavWEK9nymb69/tZq4wa7BAFVERFCMrR/GwqYvF5hzpW9jUslERxBNgkz+Tp0hMAWCCg
	E1221XQsT6YJVGqDIhrtsuB/4fz16MBgAbVyTnlCeYdlX8lzpuoLA0uAeHTzvaVPAoc6pCxVJZ5
	KgZGDzIJawqLZiL22BuU8VUyr3KJnZ5j5nK+BlKHSjbptqMFJDLc5l/OciI1Jz90TMKtCOAf439
	pDNbqmJwtQNH8vQ1K5rZd+3gUaGH4JSfnpWeggUMrvEGMT1wgLjziUDt6H0pAZPiTD3GZT9RYt/
	42KjGU96vKxDL+LJ3Y7DMNtO+AujBaY79QKFxcYBNN0nY8jbXskaTw6Fw8K2DJ34GXs3y3/yn+1
	5yiQ5tkmaj1+OfQ==
X-Received: by 2002:a05:701a:844e:20b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b5d711253amr4624858c88.15.1796458827053;
        Sat, 05 Dec 2026 00:20:27 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm17560789eec.19.2026.12.05.00.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:26 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Russell King <linux@armlinux.org.uk>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/9] scsi: arm: Fix eh_abort race against the interrupt handler
Date: Sat,  5 Dec 2026 00:20:23 -0800
Message-Id: <20261205082023.2596563-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251150@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-6-praneethb2002@gmail.com> <sashiko-outbox-251150@kernel.org>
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

On Sat, 05 Dec 2026 06:50:47 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the Fixes tag reference 8fa728a26886 ("[SCSI] allow sleeping in
> ->eh_abort_handler()") instead of 1da177e4c3f4 ("Linux-2.6.12-rc2")?

Yes. Before that commit the midlayer called eh_abort_handler with
host_lock held and irqs off. v2 uses that Fixes tag.

> [Severity: Low]
> Could this comment name info->host_lock explicitly?

Yes. v2 names info->host_lock in the comment and the changelog. It also
says that fas216_eh_device_reset() and fas216_eh_bus_reset() take that
lock, and that fas216_intr() itself takes none, while some of its callees
take it around fas216_kick().

> [Severity: Medium]
> Does spin_lock_irqsave(&info->host_lock, flags) still race with
> fas216_intr() under CONFIG_PREEMPT_RT?

It does. On PREEMPT_RT the lock leaves interrupts on, and the handler
runs in a thread. The device and bus reset handlers have the same limit
today. Closing it needs the interrupt path to take info->host_lock, and
its callees already take it around fas216_kick(), so that is a larger
rework. These are single processor RiscPC boards, so I kept v2 to the
non-RT case and said so below the --- of the patch.
