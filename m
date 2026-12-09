Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858535;
	b=VHIxDCMRBlK3fVm/FNuhw+cHMTK1lSFjpyvfJIZf5rVvWiSQJh3+sfneYPifs884xC9p
	 08sXJR/OrPCaOaxBx1fP73aD2T5mHqGtegQF0h87ayEtisu/dFOpGwCKO8IZzi4kC+q/g
	 ta4PUJs3P9N+wB6rg/HzEX48D8wNrYXPugxb4wCOUntX7m2gQo8WpMedbaDMAnEVhk3bf
	 x6/JUk1LYG2hn7M+LJJaEak7EJBGHk2J+fc9qMunHuQt8ITDlst0LFgIySldXcSZaBMrK
	 nYeMiLvsADO2fn2bMJVKrvd+EDxIzFUDqTcVLqU2NhiRkK+cKcQO9/BtsSmoX4xru+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858535;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:Message-Id:References:
	 To:X-Mailer;
	bh=uSgzPgfutY7cA1janESMZW82AHKMI+UmnPCzrfbTV+Y=;
	b=pbCLfYRx9Pdyy44vAcLMKfrv69F3azctDc81+grbwRZb+QBJycuGVMYgq67Y9IeFCVtg
	 Xm56Le+5UThRikEXYOH+oAr8Jlfe22mChnfSyOGuiVQODtkeXlx4c00jPTcXGVi/Heva8
	 b1SdcIAGhPGNqXR9A/Zy1UkEFHMJLUVo9ECnwXho1Om95xoDZKQ0qB8AiRk1g6c1km5bN
	 Jo8j4RRJoHPpUz+BT1rtYVizMyn2edYodu87DNE7FfU9PnpKHdWpZS6PZIGDsaDAQMLdi
	 yBEwpJWD0Pkw66xScLWW2cubzZLiuPS2qKlWmf97LWZZt718WQebSU9VqQ9Yzyl247Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YawH0sZ4;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1F9606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YawH0sZ4
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=uSgzPgfutY7cA1janESMZW82AHKMI+UmnPCzrfbTV+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796858531; v=1; x=1797463331;
 b=YawH0sZ4m8sC6jD05EQ3hnBFZ+ihECDXIyPSKuRHJRO0zLuaawkT/tez7y5dgV8uAjjtbOPg
 0ZjLPm0uqRLnkLBzSj+PA2XZcwe9UuOn5rH3jZqJinXouGwMCzpLVzaVHwsoUjc/fTwD/Gy33WQ
 zvpvZIlxsonO1o2G9vfwPqX0=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by mta12.migadu.com with ESMTPS id 41fc84c14b4054c1;
	Wed, 09 Dec 2026 23:22:11 +0000
X-Mizu-Trace-ID: 41fc84c14b4054c1
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator
From: Roman Gushchin <roman.gushchin@linux.dev>
In-Reply-To: <axnHNdDwZG6W_dFv@chrisdown.name>
Date: Wed, 9 Dec 2026 15:21:59 -0800
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, axboe@kernel.dk, urezki@gmail.com, willy@infradead.org,
 kernel-team@meta.com, tj@kernel.org, mkoutny@suse.com
Message-Id: <44EA1D73-0B5D-48F9-9E02-9E2A009F60FB@linux.dev>
References: <axnHNdDwZG6W_dFv@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: iPad Mail (24B156)


> On Dec 9, 2026, at 1:25=E2=80=AFPM, Chris Down <chris@chrisdown.name> wrot=
e:
>=20
> =EF=BB=BFHi Roman,
>=20
> sashiko-bot@kernel.org writes:
>> - [High] mm: memcg: use-after-free on borrowed objcg in
>> __memcg_kmem_charge_bulk()
>> - [Medium] mm: __memcg_kmem_charge_bulk() bypasses per-CPU stocks for
>> 50+ page batches
>=20
> I wonder if you have some thoughts here on whether it's intended or not to=

> repeat these from last round? These two are nearly word for word the same
> as two findings from the v1 review [0], and I replied to both there in
> detail [1].
>=20
> I don't know whether Sashiko looks at the previous version's thread at all=
,
> but should it? Would it make sense for it to not raise a finding again onc=
e
> the author has replied saying why they don't think it's valid? Or if it
> still thinks it is, it could say briefly that it was pushed back on and wh=
y
> it still stands? As it is, it's hard for anyone reading the v2 review to
> tell what's actually new (including even me as the author!).

Hi Chris!

Sashiko does look into previous versions (started few weeks ago) and takes i=
t into account.
The tricky part is that it can=E2=80=99t blindly trust authors otherwise it=E2=
=80=99s easy to hack. So it tries to verify claims
and rely on maintainers status when it can=E2=80=99t prove or disprove it ba=
sed on the code.

In your particular case it looks like 1 bug was real but deferred to the nex=
t series which sashiko can=E2=80=99t prove or blindly trust.
The other one - somehow it wasn=E2=80=99t convinced by your numbers (it=E2=80=
=99s not reflecting my position, just gemini=E2=80=99s).
And it wasn=E2=80=99t handled correctly (which I gonna fix) so that it looks=
 like new findings instead of re-raised from previous versions.

And based on your v1 answers sashiko did drop 3 findings, so it works overal=
l.

BTW, there is review map for each review which shows all concerns, what was d=
ismissed based on previous feedback etc.

Thanks

>=20
> (The third one about BULK_ACCOUNT_MAX_PAGES is new, and I'll answer that
> separately.)
>=20
> Thanks!
>=20
> Chris
>=20
> [0]: https://lore.kernel.org/r/sashiko-outbox-258040@kernel.org
> [1]: https://lore.kernel.org/r/axmPE0p4ztR4jvFP@chrisdown.name
