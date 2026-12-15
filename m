Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345614;
	b=NOXEl1/ai+sKJLxi42Q4kmLA7upecZdbF/5mSIOCIMLOYY6VWhlZ37BUP6h4z/GnnIBJ
	 8wb8YkV0diigL8X36RuC4roEzFEVCqJDrf7wKaQBf0NjvgpYlgpcwAM8CZGdTt4ZWVJ/L
	 c/Rw0LhIBXGzCWRltDeCUrmWmzc+lndEWozctH3rlfPGZkU/tYTnpG0i93pIDGU2mQJP1
	 TD3Pi8nvz17PIQwN7ni5vWPmZkuQh9tY3nV1NEuEqzD54F3tt642ctBOBVOzlymUuGoYd
	 VLnmvABOEijbyOga2U7nOZGWSxlPCXyS5lCB3BB+xjYzzn7a7b258GwLr2okr9c8PFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
	b=1F2WOZt1M83KWlREZtVtu6MMzSfbuY79piUzcPxxfk8wmcgHlC9KW3pppPzGvZQ0nokp
	 JWI41ZEOeKXKTfZe2Xer4eiG4PgXnWYgL1FTnpPmBC+BiyK3yNvD+lq1BJg4py/uzo5Nk
	 XNcXuRxf2hPgwQcjr7Pt5PGs8Rn5u/PHQFz2Lm/x9sseZ5uHonQD7FudNyXQL5sw4ohCB
	 3kFl6uT08Jfdxh+5Ss0OfADIz+APtg9R+09NHCI5Q/jemS18l3M3h/KQ+ipvq83YWeFjj
	 hw0XO9nOLW7WFckxlEAwyMO1S+V/dNschkH4L+S4ae40Hh2xQRcciLAZDiYZEAl/Ozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ju34Iojg;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF30606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ju34Iojg
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c560b2eaa55so131587566b.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797345612; x=1797950412; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
        b=Ju34IojgI6dSdLY7hhbA04Cs6blCsF5qWTrj5YpxFerEEYVKyo9rGH+HjA5TQ94nWO
         NEnxD+zbopRABo/oSX95yNjEUN6sOfAhBmcgljmD2+D0h1zClLML0ttfpp7sjQT5P2Id
         UBxSWkhacPTup/cTF5amxvck40rnqrmCbE25qP4SbpxdbOEzZlE2MTdL14qe6uuGHPRE
         aI9yaI+/KnZOOrY9GLP6JASDqUUIsUytPT4tkCHGDbO2+rms9VZQWEnuqBGedNPhuudY
         iI3udyC27sZHAHZYQa/GoN1TJvQ5pc9mhGQkBXInUw5CbKXSQhOQfh0wBqWGmAjuGsb9
         pCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345612; x=1797950412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
        b=UBmRAXtpbOe1/y4G91xTdNVDGCb0h2oSdH8UNHV47a9TPPZUy+Q4cLUT9DhfUxpfOa
         D+yKurLRqy7TPx8PECvpNkgY69JotRLONKaT1fT3IaDs+wGSl/i69BBLAyl+Ktr0+JzX
         AAhFlKogSTGpH0jHTL8b3imixSjlgV0pETTyaNgNKlLyjC4fD4ALMcvRZ3dqEaF3pmJD
         EBXYq9gNWYLFA0RWDCwRWFAWGVZe7UWwB/36H0u5XZj45xcMuI5gQEOZOclPHpTD1J+o
         W+G+A0nAkLWjcjY7eY4tEw8Odt4f6dhYos0vo6WCs2qwCYRXyDYiOMrpJ0OOEgghSazf
         vwhQ==
X-Forwarded-Encrypted: i=1; AL+hErGsHXtsPtR+eKM3gieqElwBDbYdPO79hwHSv3Q7D1h617zGMpSP25F8r+FSEWDgY6pPPiKYrJscc6rwz4NaAjk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGN2jGCcduCIx7r9yOHXscsNKyLRdm68bWv1dK/OKV7XGtR8/sS
	h1q2Tw/QpQ8KtLynOYvNShq8+qLXnzqGhsFTanpydTX6+QYtTdqF6AsPki2EgAKQi9g=
X-Gm-Gg: AZFdTZf4yhHHKTVhv63V8yu9WnLXvvB2E8GvnUf/MKYKoME6ebiGDsgMC/bNmevMb20
	5NqT0T6rY6WYfXRfjU8AnkFFesEQQnmTGmht1oEsi55n9q/IuLGWJSEiFQ8I0EPKe9ssKIZZwx+
	3dhvEwy/cezOA7pZwoNNDIYahLSBdoV2idfqEYkPHZZlD3+z2ApyoGojDTaNvPSwFjFAXzYUbO+
	Xbq+Cqj8GkHBq9DnVGr6Ln6khV5uotdaKMws6iW4JOn/D900IUMN3e5z7hxHqDKAyea+opPu9Kf
	ta5Z8UsXq26tyZYnJIO17Gx1f74SXq8z4EqUlQ+UjhcQAZh9ybeSphI7O1wFMKqBN8dpCLOmcnT
	1V+APawOdJ+3040wdpUFRn1AVcqC1OF8Vr+HHyWquHX27sQSiGwz++/pSLXCQcBhzYJ8Lfwuk9F
	S/wLmhgtnFqpGPHjdxajTZH0u7ou6C2cXx0wY+pdA4hULFx3zPzQwZq8qiGlx6qd1DHMlLx734R
	do42JJICP+MXKVFlMsVuYAaPX9k0tDrDfYTeevixcyEbrwwKwADo8Z0k2TWS04FPbJz9a/gUHPP
	PAFU28o5R4x/Nk+dAAym4yP8Bq5MTGokkKHztIfJ96MtNzfRACa5Gf2e+w5gRk8tOqCR
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr743158166b.27.1797345612100;
        Tue, 15 Dec 2026 06:40:12 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:c])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d53a0sm66668066b.81.2026.12.15.06.40.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:40:11 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	davem@davemloft.net,
	horms@kernel.org,
	dkeogh@amazon.com,
	hawk@kernel.org,
	daniel@iogearbox.net,
	dwmw2@infradead.org,
	dtatulea@nvidia.com,
	noren@nvidia.com,
	alasdair@mcwilliam.dev,
	willemdebruijn.kernel@gmail.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	magnus.karlsson@intel.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ast@kernel.org,
	john.fastabend@gmail.com,
	donald.hunter@gmail.com,
	andrew+netdev@lunn.ch,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	leitao@debian.org,
	ast@fiberby.net,
	danieller@nvidia.com,
	kuniyu@google.com,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	stephen@networkplumber.org,
	gustavoars@kernel.org,
	one-d-wide@protonmail.com,
	ameryhung@gmail.com,
	andrii@kernel.org,
	aroulin@nvidia.com,
	anilkaushikwireless@gmail.com,
	demosthenes.ra@gmail.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	hangbin.liu@linux.dev,
	ihor.solodrai@linux.dev,
	jiayuan.chen@linux.dev,
	jolsa@kernel.org,
	joe@dama.to,
	memxor@gmail.com,
	lirongqing@baidu.com,
	louis.scalbert@6wind.com,
	mkl@pengutronix.de,
	martin.lau@linux.dev,
	mkarsten@uwaterloo.ca,
	mattbobrowski@google.com,
	michael.bommarito@gmail.com,
	razor@blackwall.org,
	runyu.xiao@seu.edu.cn,
	song@kernel.org,
	linux@leemhuis.info,
	wang.zhan@smartx.com,
	yonghong.song@linux.dev,
	n0ps1edzz@gmail.com,
	bigeasy@linutronix.de,
	jlayton@kernel.org,
	tianyi.gao@linux.dev,
	leon.hwang@linux.dev,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net-next v4 00/13] net: extra TX headroom for local egress
Date: Tue, 15 Dec 2026 14:39:50 +0000
Message-ID: <20261215143950.32849-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Thanks Leon and Sashiko.

As the net-next commits this series depends on will be in bpf-next
after the merge window, I will post v5 to bpf-next then.

Please let me know if there is any concern around it.

Here is the plan for v5.

Leon, 06/13 [1]:

- A tag on a subprog other than the main one is silently ignored.
  v5 rejects it at load time.
- Reject the tag on programs other than TCX and XDP.
  v5 accepts the tag only on SCHED_CLS programs with expected attach
  type BPF_TCX_EGRESS, that is, programs in SEC("tcx/egress").

netdev Sashiko [2]:

- 02/13: "Locally generated packets" is too broad.
  v5 lists in netdevices.rst locally generated packets that do not get
  tx_extra_headroom, such as TCP, ARP, IGMP, MLD and NDISC packets.
- 03/13: Native XDP gets the headroom but still copies the packet.
  The commit message already says this. A veth follow-up will remove
  the copy, but until it is merged, v5 sets xdp_headroom for generic
  XDP only.
- 03/13: netdevices.rst says 256, but the field stores 64.
  v5 removes the value from netdevices.rst. The kernel-doc gives the
  units.
- 04/13: -z and -t together can never work.
  v5 rejects -z with -t in main(), and the usage text says that -t
  uses copy mode.
- 04/13: parse_frame() accepts "1g" and "-1".
  v5 checks each character with isxdigit() before the conversion.
- 06/13: The units of the three tx_extra_headroom fields are unclear.
  v5 gives the unit in a comment on each field and in the commit
  message. The field in bpf_prog_aux is in bytes, because tcx adds up
  the tags of all egress programs and rounds only the sum. The field in
  tcx_entry is in units of 4 bytes, because tcx subtracts it from the
  field in net_device. The net_device field is a u8 in units of 4
  bytes, so that it fits in a hole in the net_device_read_tx cacheline
  group.
- 09/13: No test uses a tcx link.
  v5 adds a test to tc_links in test_progs. It attaches, updates and
  detaches a tcx link of a tagged program.

Will not change:

- 02/13: The commit message understates the cost.
  The cost exists only when someone sets tx_extra_headroom. It is 0 by
  default, so nothing changes unless a tcx program or the veth
  attribute asks for headroom. 512 bytes is the limit, not the common
  case.
- 07/13: The macro takes only a decimal literal.
  The macro stays as it is, on purpose. Accepting macro names later
  does not break programs that use a literal. Accepting them now and
  dropping them later would break programs that use a name. A sizeof()
  expression fails either way. v5 says next to the macro and in
  netdevices.rst that the argument must be a plain decimal literal, not
  a macro name, a suffix such as 64U or an expression.
- 04/13: mmap() of XDP_PGOFF_TX_RING fails with a 32-bit off_t.
  glibc 2.26 and later divide the offset by (uint32_t) MMAP2_PAGE_UNIT
  (glibc commit 158d5fa0e190). This converts the 32-bit off_t to
  unsigned, so 0x80000000 reaches the kernel as page offset 0x80000.
  musl always has a 64-bit off_t. selftests/net/lib/xsk/xsk.c maps the
  TX ring the same way. xskxceiver and the xdp_metadata test of
  test_progs use that code.

sashiko-bot [3]:

- 05/13: Running the test with -h or -l mounts bpffs.
  v5 mounts it only when a test loads the programs.
- 06/13: The tag accepts a trailing newline, such as "64\n".
  v5 accepts only decimal digits, so a program with such a tag fails
  to load.

Will not change:

- 04/13: The same mmap() offset with a 32-bit off_t.
  Dup
- 05/13: The test should skip without bpftool.
  bpftool is a dependency of the BPF tests in selftests/net. The
  bpftool() helper in net/lib/py fails instead of skipping, and this
  test follows it.

[1] https://lore.kernel.org/all/11f6177f-7442-47cc-b59b-41d2ecd643f2@linux.dev/
[2] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
[3] https://sashiko.dev/#/patchset/cover.1796916434.git.tianyi@cloudflare.com

pw-bot: cr
