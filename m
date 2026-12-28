Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467181;
	b=S8OXaHDE8iGYCCP+fqXkxjqDS+PnUiaueKRYoJzLrncE/GCNiogykSxFgXF6f1JMDEE8
	 kF0Iry25lVHgruCBN/ruRVxbmsY68CnuqzJ+rvHsiFcplTtnbyCp3sOshNFm4/Y1PNAuG
	 ECSux+ePVnXzkHVIEuon3qIVQQ85Zbp7kTJOIiiqFE+DU9RhpRmtB0QasKBGT3VbLCGal
	 ZWvCftT8OcOn+L3qH4ct9vbszgl/MBKfj9Ar7qowuvjq7LaUWK/7pq8i/XCxKLvE+m3/T
	 Pnl4JssRlTHXWsKOcoZCMEMnewa0WsQogDIcaMdt8S9uRJDMkPk0gwcC/UuncYcuyhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
	b=GnumLag4P/Fmfz+a8supBSXbL13kS9pPCrJh2T6N6yrDx2yFC2If9CTJLqnuxwT4wOW/
	 UiY+SYz7eTrMyfeb0ej9jOJrbuc1VAqPNvgdRs4ffkIhK6EqzSrNG0EoQGZRL+GcRNrg9
	 csszUxxSQH+/tEl9nl1DWmM9msydHaLSZ4iiZ+fA+pu+xFaRMYvtGM/BjbhQWxHk6hrCA
	 kFCTEr6pBv5jYim6dy2AhcHdd5SzVpN5rI6xwGk7xl808DbfiMjqNc4yKdLgFOB5i2IHK
	 oSx9Kv0sPPX0i/KxvhLYX6/bA0AHnfTpMR5AQbHNi8H4alpgryFp9ddh0N+zZopzciA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+sOOCWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE9C606A686
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE9C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+sOOCWk
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b92735a6a5so38394407b3.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798467180; cv=none;
        d=google.com; s=arc-20260327;
        b=OkjNcaOXZbrAY63QzOD/ffeAsYNZGq2i36PXSz8FZxYUdpYFa6vgh6J701Hz4sP3UE
         LQ1/AgjnkXASbryiuRKWPtI8gYIo0thWm/AHppsmN5Vp95y0bqriJYQ56195aOV0ay/R
         Z4FoaQs6/LwLd9QDZycsHzgnIwlaar++UM0lx2jfcYnJFzdaFxrGori8Q7X/dtrAKsyZ
         AZl/0Z2RKnsEFtZPXmtxL2NyW0/B4Lo7kAc4bbvO4daEN+u9Xs876zCrBjSjfO7soajt
         8J7og+5sOcwRu5GJJtdhVJVTWqdbaIoO6NtTgsiqQrbswh8g3orDUz3JsX7hr9lh4jXH
         j5Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=lkbd6zrNR+Nf+zI22LXD4qm/4edjKhM+0lGo55odbNRlPY82nFepFtQafSH1aStaXm
         LmPUPMhkkgQBpKA0mWx7pjcbGJrmgoCJNO4quNlBhXn2Sj1DAnQmVWLPSL5812XE/BgF
         ef9+GaMox9WdHqyUfFyZMl7KKxBsZwpFDJO7C5/5VzNmn6kZVopCFRP0dwhAQUTYMbjJ
         AZyGuLwAfVXn+PhA3o92t6wcK9mypZB/aw6TlZ3EFzrlgMMghCARSWJ26e+hV6nc42Wp
         W27vOBmVyCkow9inZjQKnZ77UdqsdEDTqzSjs39od03gNapM0BDC96tCGgyOOEFKa4Af
         BSSg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467180; x=1799071980; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=X+sOOCWkLIizPanHsj58R6bRhRdlMXSlJBst5UG1YRj7UwZnhmVEnte/BpXdsNCWfc
         d0PD79oJoUgs5/ul7NwFWNFGGPChDcNruPpkZ1NCWYjSsf86seS8TdCkKsT+mbJ3jlq1
         014dzdPbPTPkvCL1qApxIMp5jtAV0nbTDSoGQzTa7aORVRnUUFN56ANFTKLAA9jLlPna
         KDsclQo1T/Qgi4Iy7LUKWvCSOxP3N6QywRI9fGm2QJYPDW76ooEPKb0GI2IC+NU5CNK9
         wibZZw06JLhaXfAuMNLz9ezIjO9rpMTv5mJrFs4AEe4JNxxSplZ1+6bplU2a16sMUmmy
         lfzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467180; x=1799071980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=iQpaQe0Dm4EC3C0qgnohomF7vv1nmxqT3uUX3zmv1melk/vK2PanFl3NxfvE2PK/Kp
         Nic8vADQ787sUsdEt9KBZqD18hwcjUXKyfuy+d4IsRYxtqyDFUERf+IQjiPXJPh6reg3
         Ib/sYdIS461D4LE5CJkWDwk7oeFMRHzKxCYB3JgW94yziUAwyszEa20iG1eb3KSoE3mD
         h3Yv+ALsoB4LEyxrze8SUobgWgyWdtk+8ZbL35JwMbZtKkJZGAiVnEnVM/GM/5LVN4N4
         lO89ikpk/vxR8gDwgxVDlLZBiuW7Ck0xyzn/+HQuVy+edJCEAF8DkofvcU4MQ3LZGW6X
         8lbw==
X-Gm-Message-State: AB4q+uHmCajaWgDzFY1x1tTIWP3ByI9ZAjzVv/wb3E97CUt4jNnET1ua
	W2FVPI/eY71izvji6W8jYAenYHvlmEckVBJtX+WvR6GFsz1NgjAYFFFhZKoU2tP/VAG2cJOzL8T
	rIbJ2FZUM2NZw9zuZO0vHHCwJHxCAl5PtnuHT50XvWw==
X-Gm-Gg: AZFdTZftiKvoURc6ENf/CTjcVdcYKjXd1LasG8O+rk/HK7cjRLBE6vcjpSr8RyvamSI
	0V9qsoF52CZgCp1KgDo5SCcQbnOV68FTtGpILtY8/ylI5Ht96k1nnaFmDaQzp+0NpVocoHPvAdw
	ZzCYhfn894kTK+Spxl6IzNGZx4wVpjeNsXtCOkcAa/7xc5pCPkrsqQVfprlzxtFbOxPKmtST9UR
	+XBuilOLJtRjzyCX7/sAXrNRAAa/uR1OtQuRYoErhYjtngwW0XHYkgHdFaBTpPPNeu2xXqarTz1
	dbcTpLf4ls3io0LEbAElUmsxbjTKIGxEB5TaihFjG0aoT42WOfK9HBeXMsE4Sk1ECAZ90ZJwuA5
	ZLvhpVAjXb2IhHOxvq30pFKOrf9AmqMGU88aDFcJ9rey65jvZzZWBY9UWYa2k+0Jpl2IZCWy8MV
	ZwbeH6xipkX/5VFcCxqaBTZ1UxoTBNBkYp5pD/zdpz78x7nsTFRFJLY5jYJPjFLUW6a6Wrm7IEx
	JEIfAqYsvcQ/48gRxhXW4M=
X-Received: by 2002:a05:690c:3502:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b9192978a4mr66381897b3.30.1798467179787; Mon, 28 Dec 2026
 06:12:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-7-robimarko@gmail.com>
 <sashiko-outbox-290423@kernel.org>
In-Reply-To: <sashiko-outbox-290423@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 15:12:49 +0100
X-Gm-Features: Aa3M54rOls78emrW8aEZTQC53chqM6CmL23EzWrobR_gq93aX6Z6G7te44EFHuU
Message-ID: <CAOX2RU7-W39WJ=55RKWxodW5ziG_O3gy+cd80z5KUPNCQw4tkg@mail.gmail.com>
Subject: Re: [PATCH v5 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:07, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: ipq8074: cpu_opp_table breaks cpufreq on
>   pre-CPRv4 kernels
> --
>
> commit 89d155dc51b63dff5454361297fa5b3a4375843f
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node and CPU/CPR OPP
> tables to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to the APSS
> clock, CPR power domain, and cpu_opp_table.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..83c3b33d4337a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -45,6 +46,11 @@ cpu0: cpu@0 {
> >                       reg =3D <0x0>;
> >                       next-level-cache =3D <&l2_0>;
> >                       enable-method =3D "psci";
> > +                     clocks =3D <&apcs_glb APCS_ALIAS0_CORE_CLK>;
> > +                     clock-names =3D "cpu";
> > +                     operating-points-v2 =3D <&cpu_opp_table>;
> > +                     power-domains =3D <&apc_cpr>;
> > +                     power-domain-names =3D "cpr";
> >               };
>
> [ ... ]
>
> > +     /* HK and AC speed grades share corners; the SoC ID selects OPPs.=
 */
> > +     cpu_opp_table: opp-table-cpu {
> > +             compatible =3D "operating-points-v2-kryo-cpu";
> > +             nvmem-cells =3D <&cpr_efuse_speedbin>;
> > +             opp-shared;
> > +
> > +             opp-1017600000 {
> > +                     opp-hz =3D /bits/ 64 <1017600000>;
> > +                     required-opps =3D <&cpr_opp1>;
> > +                     opp-supported-hw =3D <0xf>;
> > +                     clock-latency-ns =3D <200000>;
> > +             };
>
> [Severity: Medium]
> Does attaching cpu_opp_table to cpu0..cpu3 in ipq8074.dtsi break cpufreq
> when this DTB is booted on pre-CPRv4 kernels?

Currently upstream IPQ8074 DTs do not describe CPU OPPs, so CPUFreq
is never registered and the CPUs remain at the bootloader frequency.

However, booting a kernel predating this series with the new DTB
would allow qcom-cpufreq-nvmem to register cpufreq-dt without the
CPRv4 driver being present.

>
> Since commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074"=
),
> match_data_ipq8074 in drivers/cpufreq/qcom-cpufreq-nvmem.c has no pd_name=
s
> or CPR guard, so qcom_cpufreq_probe() registers cpufreq-dt as soon as
> cpu_opp_table is present, even without a CPRv4 driver or enabled apc_cpr.
>
> Because cpr_opp_table is never registered on those kernels,
> _opp_table_alloc_required_tables() leaves lazy linking pending on
> cpu_opp_table, causing _set_required_opps() to fail every transition with
> -EBUSY and spam OPP and cpufreq errors.

I was able to reproduce this using a QEMU test setup with the
pre-CPRv4 kernel, the new IPQ8074 CPU OPP table and a mock CPU clock.

There is also a potentially worse outcome when the bootloader leaves
the CPUs running at a frequency which is not listed in the OPP table.
For example, at 800 MHz the initial frequency adjustment fails with
-EBUSY and triggers the BUG_ON() in cpufreq_policy_online().

One possible solution would be to introduce a separate OPP table
compatible for IPQ platforms using CPRv4, allowing older kernels to
ignore the table and continue running at the bootloader frequency.

However, I am somewhat reluctant to introduce a new DT compatible
solely to handle booting an older kernel with a newer DTB, especially
since the existing binding already describes everything we need.

I would appreciate some feedback on whether this warrants a separate
compatible or if there is a better way to handle this.

Regards,
Robert
>
> On scale-down transitions, _set_opp() lowers the CPU clock via
> config_clks() before _set_required_opps() fails, while scaling back up to
> or above the boot OPP fails before changing the clock.  That traps AC
> variants at 1.0176 GHz and keeps HK variants from returning to their boot
> or maximum frequency.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D6
