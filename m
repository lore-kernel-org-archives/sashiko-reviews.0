Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198597;
	b=qBr1yk371pZJ41HuctdkhVt6cyZWfs921yc41GBEqFhFcMt8v2rlzxH5/BxJP4e/z/VJ
	 9wK2q/63mJL9MZwQ91GzDnJK2vod2IMVlUssUmXnM6U9wmQonCAKRF7nWd+EMPIrobKa3
	 BC90dGaD8cukrSy2s8mp/l8ecbZEFIJB+BmjM7x0xV3LmfBPpIvWVNUyVetj4JY+MyYEK
	 Zg4lq/Y8IhJumYHb59PENzppvWEya8G1FZ9w7R6Jzo4Xjm9e4nCkHD9JTnKSTTHVhcF87
	 FcYW2sjJtQLK3UNnxeyfUqcfNlzXmPArLjfd9zXoz6TbhNiN8lyFakAt7DScs+Q5tMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
	b=eVt1UC+FpBYoVH11fu+oLAMXa0OAR7oxebccpmi8tNQhmnVgMKY4J4abv0TpMpmPcNCu
	 OYZrEfcbjUZKZWoaYr08FjZJPoTl2C+iKT5m8EdUXsJOPErBWVuRR23agr2YLY9Ia7NtM
	 gSHrjxJYb23VOokvfUYavtu9dawsVVj4ogY20cvgvPSb4EMdPSV11E/VFQORsDVwiCOCz
	 A6rlFJQKmfTkgG0ypp3kW+jSMQC0ivgIwKZF8HA8oprdqTsH4WW29MSIRbkpcarB+I8J1
	 vdbXBt3MsdYA9fv6gkSaIJCvdx8MeboIMxgFuDz1RrO4sNmcwINPOBt8l9AZlKIyB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB50606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so5487987a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 00:03:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198597; x=1796803397;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
        b=lyqS6Zv9bEKn5wRX4zB5O7URVV6UmRhBWLqCHx6E04JvTIa1GhDERValCWggQZgxH7
         0JUVrwFZszTwJd1Fk+kW/0sf22AvyYkwnjuw8pTqFR2HEtSYqgyh5+7WY0Ic7+fMYkWY
         hrn4Od4FzyWVLC7P2SznzAQpu4s9hnVce9UGV3MPnZKdEPdFGJEs3u/EvHFEFzJmlfvA
         wUVh7E7OnR05DZzIs5bZYE0fI++wZHY5u3LFIMnQe3yrvxFUgco9Jbb1Wz4nIPSASPvM
         kW/N/3jYAuj4wz+3pzRva3W/uxqc5a/dZ4/gXx2N+CPkacfuv3Fdy/BzhYjm+Xa5P/Oj
         GQ5g==
X-Gm-Message-State: APuU4Z9JtdczML1PJvLrWGBRr7mnM9IhME/maWqo4bYcWOwHNsnNQfXs
	Ujzl//g87bTJgUOaEpLsTdkUnF+1q2GIWXSbXkJY+78W7Ah37hcqVPOixFS4N79N
X-Gm-Gg: AZFdTZfJ34Twc773G8yROE8Tc+hTGrwiFqwddB3RBsZoxTz6xzCFuvd0qVxIYCxIBnf
	qkB7HGRQdFLCmwNH/6ButZZdldldqKCZgguItdfi13ju4eXzTmKDLBQ5qE7Car34bLUXbya0+P4
	nV5xtMlv8wzXI94uCB2gVGSZ/sqgzx5Y2w9Yl/Ojy/o12ozOV3b+a8ktrKqZt/Z58D+0asyBO/Z
	C3UEANzxuo7oVsWocx78pN0f0avE4gNfwOckxLv+yEhawW0CRiVD0aFUCK/XYkgPzIZuVv/oza2
	lJMvsJ0F5NSQqqgigkD2QhqLY/Fn0f4RDmywm4GecdSELFaFtU0Vc4ctDMMj1nVfGInMMaIUOUa
	Xwx1sRtQSW9h/uuHQUxOJyTopgG6LfFiey6QximoBpf9EkID+WWX0ET9LJZmcuZ/pI9lEvMQJPD
	BFJzxy20Vj11rM7Jfs74s9hTQS6+GY6a5xkKMjDlSCWRHKannD8HECPWoCanVnbUN3Do0r2+afd
	xw9asUIAS26+0IXWTNFb9tkyfC0KwYdldnApIUC+shmgqzrRNg1D582pTSJg0INGBU6wTijGAL4
	V00i1Xo1e3nu4Nw0H9DQOA+ccyoRCf6YcgTlWucB+w4GpYwVy3/bAUP+3SLkZbUPZnM0FR0rJoX
	B6rWC149/F996aG1EMGl80osKv4nj7ZSnon9PEBtCyzs=
X-Received: by 2002:a05:6a20:3ca5:b0:3de:46cc:b641 with SMTP id adf61e73a8af0-401493a6d0emr51027404637.8.1796198596473;
        Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com. [74.125.82.171])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm21371790a12.15.2026.12.02.00.03.16
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8344333eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 00:03:16 -0800 (PST)
X-Received: by 2002:a05:7301:4284:b0:382:1aea:c21d with SMTP id
 5a478bee46e88-3857191bcf7mr39746189eec.41.1796198595483; Wed, 02 Dec 2026
 00:03:15 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev> <sashiko-outbox-245054@kernel.org>
In-Reply-To: <sashiko-outbox-245054@kernel.org>
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 2 Dec 2026 03:03:04 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
X-Gm-Features: Aa3M54rEZqhtSOuUKWDPsxQXMnu2MgNydtWo5g9HTPNrtKCIpSP330WqhSCnbN4
Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 07:21:51AM +0000, sashiko-bot@kernel.org wrote:
> Can e1000_mac_link_up() race with e1000_down() and re-enable E1000_TCTL_EN
> while the adapter is being brought down?

Yes. The MAC reset later in e1000_down() takes phylink_lock and clears
TCTL again before the rings are cleaned, but frames already on the ring
can still go out during teardown. v2 will clear TCTL_EN under
phylink_lock in e1000_down(), and link-up will enable TX only while a
flag that e1000_down() clears in the same section is set. It no longer
tests __E1000_DOWN, which e1000_down() sets only after the IRQs are off.

> This problem wasn't introduced by this patch, but skipping
> cancel_work_sync(&adapter->reset_task) when __E1000_RESETTING is set
> [1] allows e1000_remove() to call free_netdev() while
> adapter->reset_task is still running or pending, causing a use-after-free in
> e1000_reset_task().

That one predates this series and is not specific to the CE4100, so I
will keep it out of this series.

Thanks,
Joseph
