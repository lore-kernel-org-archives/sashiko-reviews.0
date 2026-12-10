Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874353;
	b=TAEFgKxLimut/q3eyZxEiUFJigxa1iuHOESJAo9gksB43HdIoT/GJyiqkgPo3vr6QM/C
	 HWrDoIeL1xTtHbaiiR5F4jbPOt9mlsptzwks18+vbm13zOxr27IVcN3ESuMk6cogBe4H2
	 zvDWy/hJ7QhEhBHyUzep0TUxnq3EmM+CIAhEUQCEvRdTk8T8W4mWFqrQXepx4It94X0u1
	 SQlE/CMsW54M4RXkbK9IOwVWcVnOyD1BCAczLlJ93KnNLRQK7iNrCDLniqyFKXZfwSbSJ
	 7WXoiPKo8x15TKlrt1TfGP0Btk0e+oUib+lTjAOdXB3YmqyU4/vaeEVaQXf9tOaNvbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
	b=0zbFiFLfbUVst6UV92pIftLsrenD0A9kQvEBgWGCKbyGHy+oNAxXH/zmeKjQkyHw32ca
	 DUr431fXVgi+e2cMz8K8G5y6QvfTVrvkkY7v6jCh7JE/XrZlEN6xNIckAiRGcXHncsUlW
	 9YGInfJWTIHEuIaW3S9Zgvj3hKaHCBE35c6nH1iZdKw/1msVu56EemKzFhaWpkIAx/DVu
	 G3ooScfzgXhvGqxm1GqWHqCDlcqr6+dJ/U6BL3ZJrYQm3Dwd3aZyGoxsT2UeaZFTGTCGI
	 V+GjwY1zmhjJPjlLjUkWF8MB08cMvX09EvHu4y7nvnz51UISDYxqYWf9Y8Lfw/rRp+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMenHbpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE1F606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 03:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMenHbpU
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2025932a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 19:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874351; cv=none;
        d=google.com; s=arc-20260327;
        b=mjIRTqKcr+9xyZrQAy36ZDpQ3ea3z6ii/hBj6xeCWmLP8tzZ+1SmbbAu1OnCQqym1E
         Eg1uxiIlHXOER79t6VlWganvPaR2rLqR/yEEiVHqTBHIgr0WETF4smeRCHETCntkO3IH
         c1jy15F+mGv6Wl5UeBtSj4cqnbA6B3hEvUTjhuEOxqRuRZm3CQoa5VJfhidjoOe5HxYr
         EhoGt0bP6NDmClvhI08UHgxZx9iw7l0qk5ut/ApAipe/BWCHhmFmB7i1++RpbgF6qiCz
         meaSnozE9kqUkhvTK7FmutFTgkyQnXBLH4+8C0rEwBMrIIkE9kbgAtfg/kygS8uISrZY
         A/fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=G/osIRmtHs2vHJjibg3d0oCS0WBRxYcK8aTu2gswkqyZHd35rwKNKGQTxmEFuZHjSs
         4qvt/m+qRltVD+OPOqum6yoKWkHWtuLJUSuyuOjsGziZ7V+Y6YW3rTIlTTHdK+kSUSd7
         KJzknI+EWwhyFZppMMOzj9Fct/M00B07kdhaS4FxSvWaAo/bG4EwnIUeGMR2ITtvLTGB
         WMyd2vcW60azUGX3+rf4+sk3fat4Smi0q018xmDQaeNP8z9dQKF5GZqinqxXc0cQYZnE
         saPeV+rsWNTF4bXcXHIDCRVZ23vLhOpwmALYtjB3qcDsBIguphWHzdIOZYyWOcVXwDUO
         92UQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874351; x=1797479151; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        b=mMenHbpU0w6M1Muy7HcpoemY0K1E/wc54fPtrrCAKM/W6vVC40CZuRN8AeDtZ59lir
         z2TzhifJ3KK8JtyPR4HQZc/zd//+XcVpq4nDg6y6owReSyUK1a98jzXhe6QHDQ24nC7m
         +b8Kb9Yy5sshjesUJnzCsNNzqAVJL4EdyojiLaJ4ab6IN+GDp8BuIoAa06VnrlrxvK48
         8upv8wQTkOqXnJ81U597K8JEPY0RrFAkQi5Xlv47QnE0pCtIIONTfxDEP4i46vDRdEqw
         5cdqPpIKuS6op9yVnDC9iPbX2AkhX1cAz3fIDA750wf5RnR9FD2ZpAg0MAuHFTL4cPRt
         Th9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874351; x=1797479151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        b=vBavMdvkpOr4Wwk1yPWnwtA4Voai/weJg3ls+M7Db5WvENV+8YOl9xOKFOaHJR0dcB
         JG5MT/uggBjs1tY1+UjGvS/VMQB+bgdn1/gLWh97Hh0AnWJImHavp2Lppb217AScNaXf
         CLdGGzrXa+0Coh13HZ2uk1UU0q+OR8SafOEqjl7882yX3+Gko9xUMeWpXijPXPXcCwfc
         IiI4M7w+/RgPB+GtH0G8qKsdPVeycgOdLplzxZVR3W9AW83qI+SlNf4A/oVvAD1n+GH9
         hHpXau9OBatZ3ZSgR07jlYbckyZieP9lQGBwoRCcG/gHBSYqZv4QwL50ghY7NP6Y0aja
         bqZQ==
X-Gm-Message-State: AB4q+uHwjkbX9g/+XPVFcRjdTSJTBugi3dha1pRFz7zbfOURWmlqsUHT
	X4T76UjZCG2/1rXvS1qamePIknoAEXNi75M85KRkEup7POR+nXS15pRREmBWXIdLIC11j954/7N
	Z3yf+Ocit09lc5FCOx/kpiCrTSfzpu4loww==
X-Gm-Gg: AZFdTZftVxAqWhf0qiXI7M5YDlwMVcbYboE03G6EN9ohbQusNHLE6gyv/9OKX0NU7gr
	XHT1qRfQSlo2piLsKadFxp7RQf5zhJh631oScQrbYBsU1pqciJnjWfrf9cLuRn7vAhUUv5kq/VZ
	5sjLRANX9cRZjDzBZmSXs2CEUsQu90p9q9klPCLG6OuibuZHAv64zyluOFNAQ9BocUkqnQ641rx
	pGMMdKwXp4ux9emWfxvNKNFhr2459+lCxZXeHDaJnKiSgq1UFelckgrsoT3nTZ0Wm3K7MJzUnUN
	rbc+ShtmUTwBuTLGxqdepnQ9n9i/978GFVf05LUNHKMdtJSHA+lOdt2e6enDOCf8uabEPXKr9iw
	vDd2vRkdm/cxbY2fJUEbNbcUTRtlka8QbWrrWWS3s5KjeQB5NZYAX1V/e9XfxuUXV569SsgbYjO
	5lfosZb3VadAj8DtsbgG+b4vSSAT/4hlCY/+pdU+G74mxEdXmRg6DKTEbrjcutnwjIzymIbF3Qn
	V/nwGHLOffQvMszQpKMMojsX/UtRB4pnZo2ozVUr6R0X3512A==
X-Received: by 2002:a05:6402:1e89:b0:6b8:85f7:ed7 with SMTP id
 4fb4d7f45d1cf-6be65e35a6amr2252225a12.9.1796874350952; Wed, 09 Dec 2026
 19:45:50 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210032653.175241-1-rosenp@gmail.com> <20261210032653.175241-2-rosenp@gmail.com>
 <sashiko-outbox-260097@kernel.org>
In-Reply-To: <sashiko-outbox-260097@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 19:45:38 -0800
X-Gm-Features: Aa3M54rMnid1sx5VKK1PEqwVO2wvmfqy9-DvHjj7hhnw_AGGDgRXVs4byXIJsXU
Message-ID: <CAKxU2N_aKCHwAOfuTMuVOov+jJVzV2t5eMcmHDeH57zbdLrN0g@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] watchdog: ath79_wdt: select OF and COMPILE_TEST
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: ath79_wdt: commit subject says select instead of
>   depends on
> --
>
> commit a3df68c0fa79afd95625e5afc7ef9be135ba21e7
> Author: Rosen Penev <rosenp@gmail.com>
>
> watchdog: ath79_wdt: select OF and COMPILE_TEST
>
> This commit makes ATH79_WDT depend on OF, enables COMPILE_TEST on all
> platforms instead of only ARM, and removes the CONFIG_OF guards from
> ath79_wdt.c.
>
> > watchdog: ath79_wdt: select OF and COMPILE_TEST
>
> [Severity: Low]
> Should the subject say "depend on" instead of "select"?  The Kconfig
> change uses "depends on OF" and "depends on ATH79 || COMPILE_TEST" rather
> than "select", which has the opposite Kconfig semantics and contradicts
> the commit body.
Ugh yes it should.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032653.17=
5241-1-rosenp@gmail.com?part=3D1
