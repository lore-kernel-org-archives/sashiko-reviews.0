Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039590;
	b=i0ryJQd4aaqFUErjeXchvb9EknX3C4OadH0SuYHn1/5WdhEOiJsNyZ+nPcltda/YKnIJ
	 TyLCObf8bEQSAbXaZoqncljexEyEP1K8OyD+RpVd2ZV20VZiqMk/wqOS6FLAioYcPM8RJ
	 QumOthWq71scBc/25fhP0nzAWnpf3swslIXcSeIxwVstFG+uRt3lBzq7Ijfh6E1wZRw1z
	 hkJ/j7oMSiAeVHNl44CZQO51Lbsi4gZeGF1xFIF2AqRtc5Bi+y4kLTnEyjWLbPDesWQKe
	 GZ2vgkFk0LI4MxbHSolyc8nytGnquHJBAO76b7fs7W4xD+XRIl3vFlqpKUF01H8FoDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
	b=lIAvvdVLlaz5iv2PV4zDZtOFD7qy3cnsiqbZ0pDEam55EnwfPW3xfuTe6LPcuuJfGdpr
	 RcAWcB7Ogk+DoXEPNYNoEtmIGKRBdTNxK0fDu9ZFWx+/qLB6W7pWENl7o5C9Qd1xqGcjB
	 ygg7LmMgG+lv3IgTsybbaaQZiK+BHtGugMm2dLtbu1+jY5eojEmaTcdjdC8JhEhtWva/L
	 yZdpoa9oMoD7AqCTY+IhRaeUvdi36MfwEUNX3h9utHPDplSHOkNPsTRvR/QyehDzf5bsj
	 VPWXnE2up0OYFAbggHiucncoyI73NgEDKS6oQMxJdtt/XlHKRhRNjunRhD8TveFwZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=juEDenZz;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB141606A692
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 15:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB141606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=juEDenZz
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so1301857b3a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 07:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798039589; x=1798644389; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=juEDenZzPhvYApJ63PSglBWYJeculXkaEexZltkeJmcxS2HPcP3aTSF6WSwY0Qz0o2
         H++TNkr8ux56QBN8MWsNf4Oeog3lpp1hgXDUhTCW3ukrWoepY+S0EMci0J5gPpL5m4w2
         e1epqImhs1DIJtlvpHhYOcqVQWENAJkIeev6Y2kg17pmXZorXeULIYJJ48BLuZDdyN90
         UVxf8pArVKpcqZcesR52XQXJQy9Me5V3h0U/FgnhOuTyNQ+r/ElPgpL6ZYf1Ht5gSLMf
         y275mWhmpsZBbAdYwnS05xicoTnabTChqHm5dzYvSMss0zghqmyxhneU6E84QzJ+FWq8
         +1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039589; x=1798644389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=hBjt5rObFB8wqhXQ6Fu1z7DU7tmTgVnl1MJDr1MrCSd7w0zeLg/zLA3sy9kJwbQzuf
         vRrSAEpnsQ1woamJDQuCyU+R7BVLu9zY7v7ZvNVwm+tsYMX3SUEOlpyBL1ZGtsgj2vuf
         0bxmLmsph8FeADNqUA8bSCeWdyzHlPLkpVnJq9sU/KhjxckBKNjflurmrN3B7ZsY7XRD
         sHQzP4RI0aFA2GOAM3NrO0ganrZ+zuM8COlc0HVHzPMc3FL4nP1P1t5caXCSLe7CAof0
         uQpeyvCxCwzBZIrkc1kI7PldfM40uCOYA6PVB1+LBfA8P4sdx94zBUwsn5MBIkf090Lc
         iyPg==
X-Gm-Message-State: AB4q+uGTgLM5xaXiF+lCfyuNBFVfX0gLoK5u8q/5Wx3Ea+cwEn4GREUq
	naIGdFvDC4zqSCS4XklwqmNJ3pJSJtkxsi6WiiBXKWMsFB3qU69wfi7ji0WLYw+jHbtfZkhyw0Z
	tiJrvbA==
X-Gm-Gg: AZFdTZc1gx84OpreeEy/eTkSo42ocWKyjz7SKcBEE0dKFORcRsJk0OA+Rx/WSLIvALS
	lKMgl+yqXzAw+mqrra2GEoIqS3BO5WAKsMIeaPvGo/sHRhgALPiXV6G+ccsoKyqXyHCZppkW1gP
	kNByqOr83C+HHS9xp0RA8ZLfQ8DNcUL3+arsfl2bgQdaVis9sO/dPJTQX2NdS8LT83r3rGrgKIa
	0b6iQrBNOhFzzsizWQRvXG6l5pRjI3gSZicFas+V9B1ZPXDIu/4hBfyYgYjhTDEFU4+RKQlZ9tK
	cfwTL40FDhkIi4adMSaArAfy84MBcCazVrUy79dGALvyeDqNp7g3adeu9ZTiAUkqD163WVRcYUt
	A0h1YFwX6y8p7jay+qBtPX/4H83GbKMIbyhe8E8MNEIPNJiJHYNTnbnfgj1KybIY/BBSZHyPQHL
	AyjJ2JP9uKkae5GQk+l7EHV6yd9OTo3mAl8a4QAElxaOhZb1QWrsxPDKVAu/B7sfRFuvy/up5si
	iIxzilG66lhLPNUaXsnYHdGk7PuZmGawc+/F1rIYOA+uCMZsW0ARfMdiHqsJBUF2qaBFrDZv8Ky
	TvkRtk83sK9bL84aqN2uvv11wRly3xsy+wLQ9kmW7DKUwg==
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr2728682a91.10.1798039588947;
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm23151409a91.9.2026.12.23.07.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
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
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Wed, 23 Dec 2026 15:26:21 +0000
Message-ID: <20261223152621.3044821-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179802811866.179043.3761136736127896438@kernel.org>
References: <20261220091249.1574794-1-piyus@presceralabs.ai> <179802811866.179043.3761136736127896438@kernel.org>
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

On Wed, Dec 23, 2026 at 12:15:18PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this wait_event() hang the shutdown worker if a send-CQ completion is
> never reaped?

Yes.  On rxe, with a debug knob that drops the send CQ events while the
path is disconnecting and a connection drop right after a REG_MR is
posted, v6 hangs in this wait.  v7 waits with the same one-second
timeout as the ring wait below and kicks i_send_work, which reaps the
REG_MR and LOCAL_INV completions.  With the same knob the map returns
after about a second and the connection comes back.

I kept the wait ahead of rds_ib_flush_mrs() rather than folding it into
rds_ib_conn_path_shutdown_check_wait(), so the flush and the ring wait
still see whatever the last registrations left.

The same test also hangs the kernel without this patch, in
rds_ib_flush_mrs(): the flush waits for its LOCAL_INV completion before
the re-kick loop too.  v7 leaves that alone.  If the QP cannot be moved
to the error state, the REG_MR keeps its i_fastreg_wrs slot and the ring
wait waits for it just the same, with or without this patch.

> Can the handler then write fr_inv and take the fr_inv_done waitqueue lock
> inside an ibmr that has been freed?

Yes.  With a delay forced in rds_ib_mr_cqe_handler() after the state
change, KASAN reports a slab-use-after-free write there.  The code is
older than this patch and needs its own fix, which we plan to send
separately.

> Should rds_ib_post_reg_frmr() check for FRMR_IS_STALE after the wait and
> fail the mapping?

I think so.  Our stall test shows the map succeeding with the MR stale,
with and without this patch.  Failing it changes what the map returns,
so I would rather do that separately too.

> Can rdma_read_gids() then read a freed cm_id, or rds_ibdev->max_sge
> dereference NULL?

It looks that way.  This was raised on v2 as well, and Allison noted
then that the info visitors are outside this fix; v7 does not touch
them.

v7: https://lore.kernel.org/all/20261223152349.2630576-1-piyus@presceralabs.ai/

pw-bot: cr
