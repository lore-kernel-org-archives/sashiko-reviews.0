Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938356;
	b=uo3VI3nPiRLvpyeiROy4ApOiq5Xnn/edjyzJhSLG6MSga+ujVQxFuYLAo73mzRDm0JaA
	 2vNVyt4C5py/jZrdEwy48gs/NXHkrQRoJSOPhVLXd8+ZgnhV4/gVPyV7hEE1HNsqyOkMp
	 qRzHEdk0YHsKQYxFUEPy9XhNZJSHMb1fW4/jxiahzBhwL7SpH+eeuIXQuRupMOIY2vwUz
	 guPQ0w89NNzJRSstTxzuwDJKbF2QaWr/898rxmvaFWWQQgYLDbF1M96JGjoHmfNd1jYXG
	 EhO1QOLlNB3HAK4s8yhRqmUk70Sfw20ojvCaFv7hzTMlddfLMGedlwTAnMrkHc7qmlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
	b=lLT0BTAbm+8pyCKVeklE50iYG67+lz0fF+C4xfVNIpmx4krxd8iNUbRJlkYCDwOtB0k7
	 ijoCgpwCje9n7Ha6iz9/dvBcS8v/K+xQGY83D2CJ4A6WGb9nw4Ug3otWuBNRt2F/HQMuO
	 jwT9+jCdcoYePYqARgOLsUJP/x1A4vGTKZbWal8UqbtQJ41b1lzYAhe/73cKAXQf6/Qvk
	 GrKNxCDWay2Z0DziRfHOMJ6At7dpewli4js1gx97DM5Wmdvo9Uo2JnQyyr93KeswchQzH
	 949Uuhtix7C8CYd0BoTKWHqc29UBahnxpyhgUlzORCBA6aBjjhh+epaVVP/CoTEDmSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqzH7M8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24A8606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqzH7M8B
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so317756a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:32:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938354; cv=none;
        d=google.com; s=arc-20260327;
        b=q2VdkvyjDRiZYMxM4SJkisrZpxABJHn0Y6MqAWmn7J09W8Oe0TPqAenM//rSz2f3Kk
         Dx7oU0tsHlwXoH2bRWthu0x3V2PW+vwhxscCklKOg53ZjDik12S6OsGdkMebSdHqvuA4
         g1NxnRSV91neuBD7V0O/p3+2X/g4VAasLDfZfuQXHnzeJK5k+6CC9VWlA1VNMXeOAxJ0
         ziQKNYQHXAjf1XMUsoAu8A8d8DEcvNyTqdLI4HKXdtwVmbh/Yx6xzCgq72OaTKPTe+ID
         9IcE6XOMjfeSPOQsF3HW/n8QeDjHICfvoGRZbWyy5fwJD5NV66o1SNVtmYSnJB6mo/ap
         6wXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        fh=3vEt61QNJOheRnm9fd3Av6wBGJCAISb+cqsY1Q+5YgY=;
        b=VNbFs7u769q15Pxizh3ozeAeVJ6czqvXB56jsOmjtas5reQL1XicBqlFhjxOD4KljM
         8nOTBqbtXkUCNnbTTgpSNgx+KTJ0BzBn3w09nRXSASRuu4h5O65DMBgDmsZs8Dm3Jurh
         kR8r8GlLnHgzv7m+nZzZwIQ1zE7Hz0pLJmMPNcVmGIW0qhXczEh3IabZZbeuDM4cUoG3
         VKPkKESfFSfOHxflSSURJIqDAFcD/6CaCMJUgkocuiFPhWwmD1TSlU4Ic0BbQ9bkLuTI
         woVGjiAD/AlT0DCkTfueKJovSKpPzcDt3dQVUJjHMPS28Unlqad44x9S+QQihTrbVbWJ
         0xEA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938354; x=1797543154; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=kqzH7M8BhsYjjo/+rwWtP/X0R+kM4L2Y9TZLqx+iYM+uclI9kQTC+x01Z7Tl8dlYD7
         sx+YEuYFJTRKbZ0Lz/sCqE02xmXjfUFlS9utGuHDw96/XovxZ+ePdbbV8/R+lUx3G6vt
         RaEt3yCpcPWtxwB3Mc0n6LtZnN3L1C9OvR/Y+TyxTALuvzYaOfTNxpXGGChu74YNw9qa
         0hEmsZK/RkgJ5uiqhhEPX8MqZScyLLD/0h6lPrfUBIWztuWaE95LJy4v4hkjJH+Ug4KJ
         Bfpb1uqAKv+JDAdb2Y3wIRh867eVBehmjcEV2Ft+3hyW9z/rPNV5Ob/X9FcFfp9XCeyM
         8DYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938354; x=1797543154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=WPTmNFdPmsJhM7aBIZEUF6hQ+xX3bk7yb8oMJqf4DuXS8XAE6k1wuqRP6pjI/t5gI3
         GMYhKJY2PLve+2wRNfoAQMPqTIAnMnlFe8R7jd54oLlaWzz78XnvEBDvXF8c5b06I0bp
         JjMUrbel8yEslkd9JtqrRc+ArNHjJuvQjBH9oW2J4f6dZxJVNuiVZ9CF49aojoF+yD0w
         qT5aZ3WC8BDrcChItEeyZnOLR4i4mUDP9zmACcZDlOHwfjhB2cd8MiE2mo20fsguHZfn
         i0WcsFzgUJBDdpgLc/csGRu3NKEJbIrTp2G/6/oqfTHUAafgjz38Fu9TaYrAnm8L+a2N
         3p9g==
X-Gm-Message-State: AB4q+uGwYAY0xVxWOigN8UMrH4xB/ZsV0ORmSe63IYLxOnB4BrIteXpo
	coYjw6KjNStiKidc+L2R79bdDFy0JcB7YR34OEZfHnQyjHG9t9Cetv/OfcOrp6f1wJOQWMNYjDV
	vO9gQFMbKzU9jDvfx69avXjYPHIVEaAJmeg==
X-Gm-Gg: AZFdTZeYMS+Ax61I5Wdn26njh1bg8EnXkjCI5y0MQNVC5mvVf8IkDWznttrMm0/YVmL
	6RJ+v8f9s3XnQc8gWrmxKGY3cYR+ukghK9P1bWBIg0qhEdmO/1X7NQn3XYnHkwtEilPrcQ7zlt9
	e5PK7zl2oeKxJ7MCKcTiEPPWpzUf6EBvz0euf4uNT2vFeW4Cy0UfPwvG6AdZSaCTSZC+c4ZSMlU
	2u+EqFGc6290npbnqCgPrXYOJSbsm5hcJNse1M0bCRoOm1uIWXU14rlVQQJSQ59E48EZZDhdqEd
	0qXp6mygFGOtF2TB+B8RQO4Yljb3N20ITO0E5hKv2btQ21NDDQCtTQHyv/cN1hyqpruoBtqrKuG
	+0tRO+gu9eIy/zJBeKg7Bx9TlFLkKHr3h8l6+X+NludSN715UfxWkt1Ro7jzbn4kFqpuxW8+/cZ
	ftDbUCfvhaDj4/rVDyr+Byon+0yi/e8NOWM1Im3bA/trRU3E8ud/+6x2yuWfEAjx8yQl0VJHidf
	dU1Yng2UwGbVvMDpHGRt1Z1V51McmLdgazSimEvcEPWBjAvul9snADhh69ef9pJAOBoCu6k+4rK
	VJXs/mey5Q==
X-Received: by 2002:a05:6402:4283:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6c16c2e5970mr420212a12.25.1796938354050; Thu, 10 Dec 2026
 13:32:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210201648.76083-1-rosenp@gmail.com> <20261210201648.76083-7-rosenp@gmail.com>
 <sashiko-outbox-262039@kernel.org>
In-Reply-To: <sashiko-outbox-262039@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 10 Dec 2026 13:32:22 -0800
X-Gm-Features: Aa3M54rWSKcCVx0L5KT-XaZbG5I1fjIJlJ_odM4tNRMzie9N8-0RAmLYezaQvgE
Message-ID: <CAKxU2N8Re1oTz45zBo5jzeaBATN65_gN5wf46pg5Hdn1pbQgDg@mail.gmail.com>
Subject: Re: [PATCH v7 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: ath79: async probe can cause permanent -EBUSY in
>   ath79_wdt_probe()
yep, and as stated in the commit message, this is already fixed in linux-ne=
xt.
> --
>
> commit 7696ddbdba503334dc3c8d17e7f24d916e900d0a
> Author: Rosen Penev <rosenp@gmail.com>
>
> clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
>
> This commit adds a clock driver in drivers/clk to replace
> arch/mips/ath79/clock.c.  It registers the reference and CPU clocks early
> via CLK_OF_DECLARE_DRIVER(), and registers the remaining clocks from a
> platform driver at arch_initcall.
>
> > diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> > new file mode 100644
> > index 0000000000000..95a2c4302832a
> > --- /dev/null
> > +++ b/drivers/clk/clk-ath79.c
>
> [ ... ]
>
> > +static struct platform_driver ath79_clk_driver =3D {
> > +     .probe =3D ath79_clk_probe,
> > +     .driver =3D {
> > +             .name =3D "ath79-clk",
> > +             .of_match_table =3D ath79_clk_of_match,
> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +
> > +/*
> > + * Register early, so that the DDR and AHB clocks are there before the
> > + * device_initcall drivers that use them probe.
> > + */
> > +static int __init ath79_clk_driver_init(void)
> > +{
> > +     return platform_driver_register(&ath79_clk_driver);
> > +}
> > +arch_initcall(ath79_clk_driver_init);
>
> [Severity: Medium]
> Should ath79_clk_driver set .probe_type =3D PROBE_FORCE_SYNCHRONOUS to av=
oid
> a regression in ath79_wdt_probe() when asynchronous probing is enabled?
>
> ath79_clk_early_init() calls of_clk_add_hw_provider(), which marks the PL=
L
> fwnode initialized (FWNODE_FLAG_INITIALIZED) while no driver is bound yet=
.
> fw_devlink_create_devlink() then skips creating a supplier device link fr=
om
> the watchdog node to the PLL.
>
> With driver_async_probe=3D*, ath79_clk_probe() runs asynchronously and
> ath79_wdt_probe() can execute before ATH79_CLK_AHB is registered:
>
> drivers/watchdog/ath79_wdt.c:ath79_wdt_probe() {
>         if (wdt_base)
>                 return -EBUSY;
>
>         wdt_base =3D devm_platform_ioremap_resource(pdev, 0);
>         if (IS_ERR(wdt_base))
>                 return PTR_ERR(wdt_base);
>
>         wdt_clk =3D devm_clk_get_enabled(&pdev->dev, "wdt");
>         if (IS_ERR(wdt_clk))
>                 return PTR_ERR(wdt_clk);
> }
>
> Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early, so
> devm_clk_get_enabled() never returned -EPROBE_DEFER.  When it does, devre=
s
> unmaps the region while leaving the static wdt_base non-NULL, so every
> deferred-probe retry fails permanently with -EBUSY.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201648.76=
083-1-rosenp@gmail.com?part=3D6
