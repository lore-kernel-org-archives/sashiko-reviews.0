Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443945;
	b=fN92WydkLOJ2D+cMPiJw7iF3roLspWaFoGeHSLwXR6lGX/bPiD6Ltt7I0zqmFFF9Xd/M
	 s/pY6r9JjLVwgY/ShTHtK8u9H13sYTrLP8fWcpcG+oon3UX2lryKnPgLoW+2li8qZXW0p
	 woQlYh+bSKpRqEVI7lZ1udwDs8/jIt5ef1jRBujVri5avtQEKr5arA2+Rj743iZ4RaBIS
	 zmB8gqe5iEN3gEvxDpdurgzDiizVm7SrijvYvxhu6VqTaC4/cI5e2pXKMxXrN7dEtBlb0
	 RuqGpFo0TejdKHttzh2gicaRBRKLaEUFz/f1thhgl3AdVfow8wuS7tL5+9LQ34Omiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
	b=xC4NbjdY8AX8nsv4o1hlThPuz3YYszsg4BGhKYFpN20MSID2hUJZzMJyApiq7JkSodz3
	 uc7PeE3vK6ZGnjPqOd3NOBvOmBSu22k+8piN/DW8dIIXHFb6S9L5kTw+rLpqjbMx5dfbg
	 jMaHKzWFYT7n92SzInQqckE3p5ygf7rHYm5xqbyqq9spIOXQOK0AK5seT4JyfTzscMWTH
	 bYskOTeVnuYwaGcU+h4Q1BDh6XpvyDjs0aD5l3LwACJlUsjCov3vouf1OcdTQrqi1f6z0
	 6LKoNBwcr5DM1e4OBmuZNGuK1kyO+1Skg1c4GoUYJGZ8l0WAIIjmglLzIrIuDkzaK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=IZ+0JJTs;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B130606A684
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B130606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=IZ+0JJTs
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2817042b3a.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443944; x=1799048744; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=IZ+0JJTsNaFlfqnSsJvKImf+Bn8xHj5FeqCk32yGj2Dv+5JYDsnZjuP8A/WmP5NKhQ
         9uDGdEPE0hWmcj0SRcsygkPOYpa3cHdeftajEfAgcGWnMzYmgIkZ2oOkivHcQBNyW2NK
         vRHsliMWNy+0UbOTdDNkZGgsHqm/4xySrjLiRxuWJbhR2+1xSJw8gHV92mr5ywRL0rnS
         TXThUyZG4Fg1BCbmzadPiPfAuWZNl3ZX8xK7Wb0vEVVZpjfFV2xVazDzNu4Iv6g97d2Q
         BxyGaO0uCV7lYBTRlsIYZY06jiRB+U89e1B5JJp7bfSXSavie9DekOOKVlZon+8+sE5F
         m1eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443944; x=1799048744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=AVt3SK1i/FI1azxfeYkFdTlu+xGiOYo92oWfhSf5GKKp3jqQf6pMsEOWj7KH/ZnYRB
         clzl4dH0ROrleIrDBV3PAFitbBY7qMLURgHahMXNLuH5AjginwagFhYD1xOMJ9Qwpqif
         3Ypn4ENdWoa6MrJYiIMTLHhrwfB8ZV5MpGE1RnL9GK0irMZ82pkMI6FUwGCAjxvEvxX1
         pIJqVxxEgYHy//XvvDAgLdVGCqFz57SHl2JpO6RFtCiCDmXqfIswk3Ix+NrFMYpI/wun
         l/GrdSfDd4auZ/zXXvI1JLvUqHGcS2YEBIcVRWf6e++Qvez+LPSDacpKz0ALPcxJ4XGF
         57Fg==
X-Gm-Message-State: AB4q+uHx1b5aR6Hyk+/LPVStmlKgjyk0hjBj1iy7sycN21E7ZXxp7Wbi
	kObDcSDxg70Qn7y6BKZ7KHJ03T9x3t+Lfi9YlfOU/EpnK9ouhwFRLyLIHWJz+cXrln3wH3MLnS1
	byxAs9g==
X-Gm-Gg: AZFdTZeT8CpsNaE9oPniPW7CupuwrwoMxNbUqdKRU2dF5SCoXj8fwzS5MphfjvbvXt5
	WsHW1Y87awjH4y5IdBcm3R76/vamWJdBFw9hbeW8WIiS36/WSTJiYfvBjSQo0rG3ZLUweF2hONG
	uqrpySvqIBmQ6dCmCHMt6XYFqaJryIz/dgJetCzRLdb7WiQW975WUigkGq5R8t0h3JUxcaLLJgZ
	jqfggbCHTFuTg3Q5V+op9DJe9gvQbONdF0sDvsd9u73+T1W9n/nFPGJqx/5sR8gPDIV5cJi6Jem
	ZiFd0P3cmRohnea2/oEkvhsbzm6h6XgIMP8VgMjaEtfBWc2dBOJ7/OlXqztlen3LNrpr3cOEHYf
	k44R/ivE2KRpjQF0D6adE814cX4ab2KPq+J9z+HPNSACz05W+mDEAongVFPXIu9sfQOXuHMxbLc
	uBKxWm05oh4/GCXQsQz+FSg7kNpQMa4oqJ3w2OQd0wrhMK2B7JZqd0+P7YwyWXzCC/d+/PNrO8K
	m9P2xA7B9CbKxwSLJ5rxtkOAXRDa14K3+duiGg4Z6RlSQtrlc7V3Vlm7Hs0fU3klQtKGMntq5Oh
	I/9ACJVsE2WGQX/I0qGdSMVG1Pf7jec7pDAY01qlGv2EEPk=
X-Received: by 2002:a17:90a:e642:b0:3bb:eabd:ec8d with SMTP id 98e67ed59e1d1-3bbeabdfc4emr7373241a91.40.1798443944407;
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm19848622b3a.26.2026.12.27.23.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:37 +0000
Message-ID: <20261228074537.3194725-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179838587471.179043.1913617289223448032@kernel.org>
References: <20261223152349.2630576-1-piyus@presceralabs.ai> <179838587471.179043.1913617289223448032@kernel.org>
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

On Sun, Dec 27, 2026 at 03:37:54PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this queue_work() in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) lead to
> a NULL pointer dereference when the send CQ was never created?

Yes.  With a debug delay after the increment and a first connection to an
address that does not answer, v7 crashes in poll_scq().  v8 queues the
work only if there is a send CQ.

> Would reading ibmr->ic before the cmpxchg(), or passing in the ic that the CQE
> handler already has, avoid this?

Yes, v8 reads it before.  With that window widened, v7 ended with one
connection's count at 1 and the other's at -1, and neither came back.
The same test does not do this on v8.

> Would it make sense to also check cp_state before the atomic_inc(), and
> fail with -ENODEV without touching the count if the path is not up?

Yes, v8 does that and keeps the check after the barrier.  With eight tasks
retrying and a 100 ms debug delay after the increment, the shutdown waited
21 seconds on v7, until the tasks were killed, and 90 ms on v8.

> Should this loop retry the QP transition, or at
> least warn or have a way out?

Not in this patch.  The stuck REG_MR also keeps its i_fastreg_wrs slot, so
without this patch the ring wait below never ends either in that case.
And leaving the wait early would free the QP while the request may still
be using it.  This is from reading the code; I have not tested it.

The other points are older than this patch and v8 does not change them.
The use of the MR in rds_ib_mr_cqe_handler() after the state change, and
the map that succeeds after a flushed REG_MR, need their own fixes, as I
said for v6.  The ring wait that does not end while an MR is held also
shows up in our stress runs, with and without this patch.  I have not
looked into the stale MR unmap order or the ODP device reference yet.

v8: https://lore.kernel.org/all/20261228074504.3189928-1-piyus@presceralabs.ai/

pw-bot: cr
