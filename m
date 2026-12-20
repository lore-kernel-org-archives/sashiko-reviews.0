Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797774297;
	b=oxZccNBbXWWls0CmdKU/IUuH50qfeRMjMNMplqXU8siKa/k0AkgsY1zMpDQ0CQlgT16V
	 xxoVfxkzDKHGgTVVW175JQjkXhrvgqpuuopKZCwFDdqiY/78pQtJs59fAE1K9IK+n6d7U
	 6h501U7E87DLoo2b34Aw+JX/nbuDp972Gd0sZWZW5ozrXmutFV4VKApyULgNU2a6TSWbh
	 oddxGq95Ec4DX/66wYoeF3W56hl32nQK+DVhUFuaysMdnM4uJK4wjkDW8/4J17MFFSNjI
	 fc/qy4aGMEFCfa+zCgF2tM70vsyHThKQB2nmLTV/VU/DYv9AjJE99DQnMlkpDbc6DIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
	b=HLn6IBxMqeYoNdFsxbejb1o7oeyF8CxxsocHSXCFdaeSUS/leGr18KOA6aBsm7ZKgffh
	 KVoxEY7av6XVYkEOSqxPe25MhqTYOQHCknaQEsfrH9p6k1ZMDaWwN5N1yo7ij1wG4hqiu
	 RhcLglt6Px8bcTTNbqi1XiOvT7Dd740fvn3eTvsyoHd8Z0wj/2CZC6KrDhzWRizulpgpu
	 Gy4V5lwVqKAkNUi8YGAnFfteDhj6ORyeNo+wTU2MBvpQRJj8gJN8KbQo5o5Qa5dcvwxWZ
	 q1ZvqxxcD/3m6lGq/J3b/LEG8n40m7T3cZs1kXjwmBNeMgndot4MIkHlb7OI3Thq4sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzuPardy;
	arc=fail smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F2606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6F2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzuPardy
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5602618c178so37200301cf.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797774296; cv=none;
        d=google.com; s=arc-20260327;
        b=WI7Cwg3sy0BnEKFhbkv4xhcNftmTP2fEOC+wqDwhpdWkFpF40GbPLHNfS6UXGFOJUg
         DoooMSwha0ZFpVuZ0AG5cJ2D2tLoR/EmEASTstwXmj+w4D7qyWBNp5GwiIiCeEzPU2Cp
         V2aW01aD2qoMcfeJNwndJDtMyHpI8/jAAQUh2FC4fQyS4YLzU9pWOSadfwchUeLrNq4G
         httVsK1Oi73KxmpkAPw2bMxKhdmcsiHp0H+qe801ea1PUY6JsMHD3flcmWqdJnorfUYW
         rspUW1JoEa7srqVmN3oX0i00wdKMzkXn34l+KKTkriRKUyfrhUf3PIALc00M0vE28Uqh
         Yusw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=irDmx5qF1Me2QJTesMeb7gSv0zIg+C2LuJZYinsn4ApAkA1Vi73msnevaoUAFR54kG
         eodAXqTvhJXgyb7TT9/4d9jf4DbXgG2TkEhKrsccpPDLvPtBypkzWCQByzj7wH1XWXDR
         TTJZgrp6asCWOmDtj5MIIEugqCpOdgZvDZ01STexOHovskLJ9T8i077T+T/VgZyJzrpM
         9divzu/Hk7HZ+0bqY4lFMtqSaB34E5T5GyShl39fhQE/XRD3bsPA3RzzZGKWZi2PhdqE
         KX7JEx99hxPKZMaOG2QW8MdpQ4hnJIy1C/Fc5qDzM6wUccsy8/hgy1ckHMYH1we8rcQ7
         shjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774296; x=1798379096; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=lzuPardyH+ubZ6tjaoqt/a/0tXhk2o/OnbbisEDMqi1uXCWofGPPXdPCds1Vsvqvqv
         cXb9NKpkXlsSfo3lfqlf8JbDWzB/0nFGii3Z/XYL/U7LPRn81PSevaD8yc9qqjDewC+i
         gT4uS1R/pr6xTFl4eNPzsjehNkdSE/Ad21eiXNVGFoJlPqKV59EH3olB4hIvr8Zc6Tv/
         5nwJCKRZZjvTS881GERA1sJRN4c54kMKFxWtcuCcFVOgy5BJGdoWumf+LWqKa3ROSr0o
         duLujlYngvw4Ov3vuIyIvdA/TTg8sYzM0Kd8CoArYj+cwHdGFd87j5yRPVtj57J9ouaZ
         IpOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774296; x=1798379096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=Na0B05fcu3Mmezjcw7q+PL7teDBqF9dJzBYFetkecQdMkQZ2XhdG73DZvjTz/iBNzO
         CCM5wWKy4i8LJ0tjh2bcUgpRrjTMNXAEfz61w+kEXiW3YKDM3LK+ZhWoUBDT9z9cPbJL
         cn4nqqjnnVr4DhLEiB8QpuAwn+csy3tc2tf0K0Hl3y62GR3l0t9K7tvKiXycz7Zk/VqL
         J+FlDtJ6YvMZ/YbjOLZC/7I/27ZUs5hseHnX7LrM3Nfk1xvj1SchlzOt9zvT81HzgNn8
         ax/Uja20FzwU0BH3pFQ8cP7GWZJLdtXniDHzYJLSpUx9bZCO+lQfsdByMXR0cCMFgjPx
         bKew==
X-Gm-Message-State: AB4q+uGXouOUnJhaoL9ri4PLSiyDX8z1RfRqo90vlvLj5rlAc4NNHxZs
	Eb/5JgiFRN69g5V5dCcbZ3PAOl0s6mZLCb0R7G2I5Ygtu2or3kQs2yXVpxP6udcQ3zqBIozqpZQ
	toH1rJSZz8IQRQA5o7j01PDuaXqFmpSE5zgQp+Hc=
X-Gm-Gg: AZFdTZecXLSGDlKFSgGavJ9RCZIzkzRP4TRBWXjTnmnTisYmirL2A7S+CmudZuOhDuK
	eRL063QjBpI1Yuy+Zg13FA7sYVGM6GT7qdOIxjHV65/zozglaBDap7Q5eY7OAHKXgyfr6MzLDsr
	9beMS2MCfkjY7WapAAInjL3yasYwR0fC02pVbk1dEJjqd1O2uADnishYtx5i+nDmSr3KGtnAfXt
	Do2L3yiGzyEjHQ/93+6Ek1P7sh133au3Zw/v1St6C1Og+HWgCgKSzoxEx+2IndBtcSleJqDE8gF
	QgpobyWasWFE/B7NBiFHoViOrUoUhVoYvXflqEzXJzL8FCv2dYmc4MYnGR3iUiro2hIyRNdwhS8
	Assm+2+hJAtr3M0+7FK4G2JXC017W9tpa+ylVC+c7TMP9rUYOmjAbqGFR6wUMbVEEYtR+i4T3/u
	4gGQrtd9HuyAvLq9HhyG0XTvgDd0EtV4UXcM4y
X-Received: by 2002:ac8:5fc4:0:b0:560:7791:8ead with SMTP id
 d75a77b69052e-56077919368mr33905301cf.20.1797774296336; Sun, 20 Dec 2026
 05:44:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278630@kernel.org>
In-Reply-To: <sashiko-outbox-278630@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 13:44:44 +0000
X-Gm-Features: Aa3M54qT-aun_GKCKF2wCsT2KGPbaiFSoZTvIZxnVk9qddVQ40w6fCChagPb1R8
Message-ID: <CADT+UeDn4=5LC8qcROcLTe8PqPgHwswe4GjJCJUML9gYFhjh7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config symbol
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soc: renesas: missing Fixes trailers for omitted PM and
>   PM_GENERIC_DOMAINS
> --
>
> commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> > soc: renesas: Introduce ARCH_RZT2H helper config symbol
> >
> > The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> > but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> > PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> > selected.
> >
> > Introduce a hidden ARCH_RZT2H symbol that collects the options common
> > to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> > select it from the SoC entries. This fixes the missing PM selects and
> > avoids repeating the same list for each SoC, so that other SoCs sharing
> > this IP (such as RZ/T2N) can reuse it.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>
> [Severity: Low]
> This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
> RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
> in pm_genpd_init()).  Should this include:
>
>   Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config optio=
n")
>   Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config optio=
n")

Ok will add fixes tag

Cheers,
Biju
