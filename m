Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974265;
	b=UVmzaDTPV5ooxbySGjN6SkZPlPcZQ3GpQkJ4WJclBtay3+nG5r12iQ/PKjJhA8548MmR
	 Tq0/d+vX3UAkjD7ANUOn57qtAEzZqNwkI+7vk+pMpkxYqWnPfJ7qlD8RVMNXNJiOXl3aU
	 DYI9V4zm+n8kpr3yDssPPwOeesd0JSNjW5CPcN2TPA8uDAmZSQYcWRUnfBlIk9Fa1Rlc+
	 t8HCGrKYOz1fVS8XUdopbsyaMpO7f+HiIaR3u1+qtlieLAV9us4ZTZksmDAJ8sT9tFfJK
	 DH+EcbSIzf1M4nNeyojhF0oEPZXGzIFKEiiZXKPdZ+ac/scAdPfMzSAcHMeGvsTXmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNH/5U0kmoTepGyxyvvzwKkfDbitMCu6mut5vaQ4wkw=;
	b=e5YfrwVNI4KjhyOAJFFI+58Q1Ahr1M7Zasq+DxcEVR8mANPlYlXiraiXYdbdE/ICMN68
	 x7pRIy9oOkEoTPdgQnDNWkO0v5ENRcNfWBjrojkWsAntuXL6Zc99u1Iom7xoCfDIqtM+i
	 iSUNQRimDW8eDjuJx4mq9oHSdEKt2vnUziErfnmOMDmFlUffNAk95uak2fEntZ5JkyS10
	 g7Jh2zE77te6BOWdbDLdjYHpAoiV3Ncy1Pa9v70LveUDLw+DnS6xMS8ciBC5v9B7OAPUY
	 PTxja1p+JIMGwmycvx1QBgWDUX9nu+Qgjs855NCNDoAVujdfowGthkV3ToHInuXITeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D69606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e97f091c8so4352941cf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 23:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974264; x=1797579064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNH/5U0kmoTepGyxyvvzwKkfDbitMCu6mut5vaQ4wkw=;
        b=ceSTNakqt/D5Kv5SYSoozauQbp6Z2UidIuz94poiY8h0njgwvG2zwz9AFGuR4J+tVl
         x0RqbnnP3DcZ+VOXUu9kbBHecwl9+nCOGAVhhCnQDF6jmM4dBIJykZB6tIE5+gzLU+Ll
         Dz4pDuEltFUamaeM7NcRqmwVpQl1E33tTIWCz1hm/GejUMe2YQV1QxBCFWFuSgEUOOcO
         74kxDVUIngjaz9lWHcXwfrlHh2dgG8WZG8cEVtKvg9jOe12hEmRGm2PXwjhdy5Tv9inF
         aGqw9+cw49xJrdLNGEjM2nTC5wmuqY4vo+nkEcFP1lKxHi45Pvrn3zzjaoX9GbxykmCp
         7YQQ==
X-Gm-Message-State: APuU4Z+e++Q+uuGj/mev83pGb8Fk6AXM/lHDdhOFHlxZ/RJ6kHVYX6SO
	EgWBz26XS6l/VVROQF5F6Vi3klAHAMpqiRZpc63/a50JRDsOgrxcfohASanVtBJb
X-Gm-Gg: AZFdTZdtTiGffbsgRjdmM+4BNeK7JQkTrfuBFF/cdbEFzm9swIz6DlVqXG1cTaVld4n
	gSjRFFQdkwMjwYtVLOqexG4sqJgnZRfS0awX2vx4S6V44V+K6hlUgzEeB14H1vdbNa/TrD2ITAe
	nCRKpRGSXkBhuEahPVowjMIfyJS226BdpTg9Ijwo1R3IIugO11I7nEsjT4Ph+HvdN99oCL6nKI9
	PDm1amrMFi7p3wROb/5an8jwhdHA31OUq32QJ5UffR9SVZ1hFjgLag8ivdlWpXOoV71A/dtaDKT
	RYCnclZn4XT7An+EtLW6V7vtPTZpzG1YyGlUURpgIoqCaNg/Xodv/wax63AoNO/Ds5uRR27V3pv
	nH5zTopZhYN520rn4V868+p/q3Cx3iUeQGiAuyEQqetdCys5wI90Qi1fSjcTu4xkHHWtWg4q6Ar
	ajSvwZwqeKf6Gg8wQ27Bw36GnaT5wAVv/28A6C1p9kxmbnzxLKVMm/xgIpUvUgeju5GAjM4dO3K
	H+0wbkuPXUvF8xXAwm/fsCPt1uvXYeOI9O+q3C/EFC/8REkuV3pEhfT6ctt5G9nRQM/dzwCd1kB
	V6gk42nzH9vns6G9ebTK3qqAY964N40aSAjwn/HyGMz8uASQiWkM2Sk5gTrj5M69y55nOhKOb+m
	HJns1H21ZPgh8eTB0nAUd1TqXqXLpqgnxr4atJAvTz1LXOaEJyTlk
X-Received: by 2002:ac8:5fd1:0:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e990f596emr34806591cf.44.1796974263943;
        Thu, 10 Dec 2026 23:31:03 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5638d6sm11429591cf.5.2026.12.10.23.31.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:31:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Brian Masney <masneyb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v7 1/6] clk: Allow handing out a clk_hw before registration is complete
Date: Fri, 11 Dec 2026 02:31:00 -0500
Message-ID: <20261211073100.24843-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-262556@kernel.org>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev> <20261210-sf19a2890-sysm-v7-1-5a360dda8091@telaak.dev> <sashiko-outbox-262556@kernel.org>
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

On Fri, Dec 11, 2026 at 04:10:59AM +0000, sashiko-bot@kernel.org wrote:
> Can this hit a use-after-free on clk_core when a clock is unregistered?
>
> clk_hw_create_clk() assumes hw->core under clk_prepare_lock() is either
> NULL or a live clk_core, and unconditionally calls kref_get(&core->ref).
> However, clk_unregister() sets clk->core->ops = &clk_nodrv_ops and drops
> clk_prepare_lock() without clearing clk->core->hw->core, then releases the
> last reference via kref_put(&clk->core->ref, __clk_release) and frees
> clk_core:

Right, nothing clears hw->core when a clock is unregistered. As far as I
can tell that window is there without this patch too, for a consumer
that got the clk_hw from a provider just before the provider went away.
This patch adds a second way in: a provider that hands out its clk_hws
before registering them and unregisters them when its probe fails, as
the SF19A2890 clock manager in 3/6 does.

Since clk_hw_create_clk() now reads hw->core under clk_prepare_lock(),
clearing it under the same lock in clk_unregister() closes both:

	hash_del(&clk->core->hashtable_node);
	hlist_del_init(&clk->core->child_node);
	clk->core->hw->core = NULL;

A lookup that races the unregister then gets -EPROBE_DEFER instead of
a freed clk_core.

Thanks,
Joseph
