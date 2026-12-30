Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659560;
	b=Bu6o3c+Xf93UXV2BeiXBQwfmcsH+H4UuHP4RfKk8O/DGCidjK9HGRkcqYgxd7s4uCmi+
	 56OTemjDuLmYnMlsZU0ta9w4zfQcaB9/7VqdqxQnWG4jqL0rK9/anIlJ/BBRlHLIV0pJ/
	 HRH2x3zrZAeQefbom+FDqVtd9UvJWUy2ZjGGGepQl58bninVOdPKAAs7HGyYyNWasadMb
	 4E1Edsl6IZKIN8ZKVFES6Rl77ClyiSdkVW25uXjir2jWq1sYCRWonWaBk6k0uvLEzFVWr
	 A9bPQzILOfkBmjpz1gbSeFfAMO7KHksw4vlp8EhKSPQuY/co5DyNGL5kSWe9f198XJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
	b=yDIen9qBwL/m2BrLt+1EsRfiweAdz8Tm8mIFhSgHajTmm/k3bl711GHKM0ACeqYM/PZZ
	 pl6p9MuYs9O90sKHb6ioQa7u39O6T181Yo8wvhRxMngmmc9RtW1g0B+PVoBxIv2YlnisK
	 V78Ipb0DuaWAcZBOvIRraQFggLw8WS6mGrmw69HStBWWVrUc9Qs57hus7E+IpgPYVPW7u
	 oUWDZqi4qq1XocwcYvx8/5y+uQ59EqQUPjIkP5w/z6Fr/lQVvumdVmNTai54N7rbF67nx
	 vVUzqfB47eELLgTSLUZS/pG18GGsi2zEpVTxHMuqxEydjbUkfra5k18erbVLTzDH6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iVgOSJQt;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162CE606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iVgOSJQt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3656624f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659558; x=1799264358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=iVgOSJQtoFappNdyNqE2Yzncpj9JBYR/bdWpmRtcYYfyDWmYldo14hhSvnliF0Zr9w
         aKxU3EwZeQOiYXpTnNCKVdG6i5LG0rXh6WpD3damjoM7TJYAYpFVbSG/UVDkshgJ/hY6
         0OUBkEdGJgbFJFekIdfD0dCsPTxgmfKNuP0a4mPmegI13kx5uk1WapgsTS8ORmCVfgKF
         qltb24EXfDJvR1o8hcJwo7EdtO6e7HbuFxfQx1tY5lGP7eBqRI9b23NC51lxgQPIxvA0
         Bqu7Wr6RFEAMNSmHJ5dNvwQoId5kviq+CYXE6u50dVOJJVrQVjkV7RwW7HmlBproNuj0
         f9/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659558; x=1799264358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=vrrnepbXZYl+v2aZBqHB1fpNEtmOArX7hRtnnI2Q67oXuIOeVDDhryRSGNPqgHtO+7
         +oHE5aXmN6hot5p9+2m1L6mDwC/H04FvenWFvlYJydkPziDM3dEnxlSxxq+IsTvllbSi
         rSZaymrxZFPeuc+JY3+p8wAYwvxrsg1AnbfaTtdlEv0p+WAxr8kGhzE75qmgrNpno+Mi
         YcqqPgr4jhmn8/E2cX9hb9K9JK8SD6I0nBLwPpUd1X4ZbmZFhkumMXlo9cnGr01NKF7P
         khPQ3+Vi/UhPhcOSh5qRieVYI5UMx/k/nv+3VqeJOBQREKLDTOpI+M+H7vHzbZfrDpOb
         y21A==
X-Gm-Message-State: AB4q+uFV6+jw+XBOaZs0QgYHnq9wwcWd4KTuZbUnk/fBJnvJIwI8QO4N
	1SBpOQDse5jaEjPLZUa2nekZONEU+E1KTNnvdvsHJGJ4wnBcmmu+oFT+QeuvAR+ifv+OhQhUmEE
	OltyRGxE=
X-Gm-Gg: AZFdTZevzHkP3z9WGYdACav9oD5sOnOMU7ZWEQ+u9KWO0OqJLNIqakpgorsXxf3+x8C
	ivid9B+MPwz5tRZJK3gQ/QuXOzzOq0SVab5bsp2lOaBANbO3owF/ROBKoknWJGhL/uVAmdwUJRE
	SlbEvoB6yzSCYN08TDfYJo1OY/B6xMkvhk4MxO7YWYshfNKZ0AU5cyloKIlCcC4RNPG/eDud5GY
	EcZx7hNtHmeX6/DaoNLVBBUgwx5mXO9Nz7GWtGu1ChHTTahDc9FCZ+YHYUA0WCji8WSAT2FqGhq
	1IaykmCdsOOcYIvFnA3TfqC6yt7DCJLtI/rdD260f37ycLRtaWV/9Kd8PHqTpNr4GWFrsUoyutq
	u98iiNEtSpyeb/KpH6rlAmFrgVd7ATlpU98VvuJqUkAf4WCZJZJ+ekuJw1zMAR1b5b8uz6ckQuo
	c/bL/859I0cV1j4g+Zdc+1w/eFMBbrNpP0eRyxina9R6yEolFG6l6hMrYZPkFxQS5SDbf8Ow/2b
	T8xBbzBnER+8IzcPOW1rCNs2Y2bp4rMd+GE5HLMUNLGBija+eCHUVIuLnKOAdm/W4C63ftiIDOg
	OSTlRyHLHyYvTA2hW3jtdY6hn7ej7IsW3MmckZaZxLjQhBrJ/5d0N4q0tunu0p6gEilcaQ==
X-Received: by 2002:a05:6000:2f82:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4f00dbfda41mr41239531f8f.31.1798659558506;
        Wed, 30 Dec 2026 11:39:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm66381291f8f.38.2026.12.30.11.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:39:17 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
In-Reply-To: <sashiko-outbox-278489@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278489@kernel.org>
Date: Wed, 30 Dec 2026 20:39:16 +0100
Message-ID: <1jy096r21n.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri 18 Dec 2026 at 19:15, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] clk: test: early assert abort in orphan test causes teardown
>   WARN and UAF
> --
>
> commit c42fc9cc9a135a47bbcff3b40dea8bffe92b63d1
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> clk: move the protection a clock carries when it is reparented
>
> This commit moves clock rate protection from the old parent to the new pa=
rent
> in clk_reparent() and adds a KUnit test for an adopted orphan clock.
>
>> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
>> index 26fe5ab4a876e..d31ab87a5147f 100644
>> --- a/drivers/clk/clk_test.c
>> +++ b/drivers/clk/clk_test.c
>> @@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_s=
uite =3D {
>>  	.test_cases =3D clk_pass_through_test_cases,
>>  };
>>=20=20
>> +/*
>> + * Test that the protection of an orphan follows it to the parent it fi=
nds:
>> + * once registered, that parent cannot change rate, and releasing the
>> + * protection releases it on the parent too.
>> + */
>> +static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
>> +{
>> +	struct clk_single_parent_ctx *ctx;
>> +	struct clk *clk, *parent;
>> +	int ret;
>> +
>> +	ctx =3D kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
>> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
>> +
>> +	/* The clock is an orphan: its parent is not registered */
>> +	ctx->hw.init =3D CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops,=
 0);
>> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->hw);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* Protect the rate of the orphan */
>> +	clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
>> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
>> +	ret =3D clk_rate_exclusive_get(clk);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* Register the parent. The orphan moves below it. */
>> +	ctx->parent_ctx.rate =3D DUMMY_CLOCK_RATE_1;
>> +	ctx->parent_ctx.hw.init =3D
>> +		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
>> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* The protection applies to the parent: its rate cannot change */
>> +	parent =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
>> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
>> +	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY=
);
>> +	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
>> +
>> +	/* Without the protection, the rate of the parent can change */
>> +	clk_rate_exclusive_put(clk);
>
> [Severity: Low]
> Can an early assertion failure here trigger a use-after-free on parent-cl=
k's
> clk_core during KUnit teardown?

This needs an allocation failure, in a test that has then already failed. I
left the test as it is.

The cause is in the core: clk_unregister() ignores that a child can refuse =
to
leave its parent. This predates the series. v2 adds a warning when it happe=
ns.
A proper solution is a separate topic.

>
> If clk_hw_get_clk_kunit() fails and KUNIT_ASSERT_NOT_ERR_OR_NULL() aborts
> before clk_rate_exclusive_put(clk), KUnit tears down actions in reverse
> order, unregistering parent-clk before calling clk_put(clk).
>
> In clk_unregister(), clk_core_set_parent_nolock() fails with -EBUSY becau=
se
> test-clk is still protected, but the error is ignored and parent-clk's
> clk_core is freed while test-clk->core->parent still points to it.
>
> Teardown then runs clk_put(clk) -> __clk_put(), hitting
> WARN_ON(clk->exclusive_count) and calling clk_core_rate_unprotect() on the
> freed parent clk_core.
>
> Note that a KUnit cleanup action registered right after
> clk_rate_exclusive_get(clk) would still run after parent-clk is unregiste=
red
> due to reverse-order teardown, so clk_rate_exclusive_put(clk) needs to run
> before parent-clk is unregistered on error paths.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D5
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
