Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225517;
	b=Vu0OI8EzRHVdnFTqNiSLjvxll/a5pmVxhTrnB/vJWQowRNDMrdNCUv/sqy/bdpURT9Sl
	 FwiP7ise8JcOw8hiZyH9AwaJ4WD6WjoMdRPYF6GIZGWGwD1ppVUsA2xtajfpaQ/AzMUeM
	 K6U1wDdLZX+xC1Ej3ski44BmCOW/TaFUQb8okPwnKlixZPSGKQzFLHBnm4KknptimyMCU
	 euj9j50V2SyB6hsu9L+EuQVX6Kit8qBIt/KfVZuhtG+cCXVKvEKukMvvdycXyYX82Uqyd
	 D/jRMMfdg7DIRjkA0HTkGyi41OnkjDrO3m61MLbAkifxlFVlobm6rMNsE8skWg+Ft/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
	b=th+ofQz+sqbd+oLhAd1KtmxcF36y581XaZwlVbscCbrofJVmmdW+XpHVSoJT1qG18ai3
	 P7U5K2o/lIN6LaXeT0JfJ0ZAcc4RVpZnIWi4ifAWczkuLttGWsZ7/Wph8u9ZUCk/qt34f
	 AuVSsMW9Vxw1soH/N+e5SvOzjZCRWLPicVju1PMUEvxIi/2ChH/Z4ESCXPdMoYfZoWQDK
	 WKlhjQUahevfnBvdEpjOznSKd+IuteE0wFBJ8xoz/pKGXc+rSV9TTvWB32FUSNGr1GlNH
	 nrhoQSjfA3aCXeXj0wr+9iItZ0giJh3lLsLI4jX4C5N0BxYDvH44SZjXnwZR4DRrYAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HRD4/p4f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XI7uxnPW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5789606A331
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5789606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRD4/p4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XI7uxnPW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3gCpC3803781
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=; b=HRD4/p4f9kU46PGm
	TK+lGsH+tohJoQgvwWcnk4CzQk3bXLOrug06lV01wB4f7UIVZ5TBtdac+ErtwE/q
	ZxI7RKvy+3sPcoeex91qVIxKBbP9B+qKKZFJP2qRUA29UTBe85VGG3wUIuxPcQue
	HDO2Z6LyqYCInp1hvZDGkis7stcYHaPtnB3yV3aKxB7BCPXBd2saDXQSS21hH9Gu
	QVpYVUD8H/vQqyxJCvwXglWYj0Ij7a+V3gw3CYeU6eWFLW0g0qgukO+5nF0vxKhj
	JlHATDT5xkj2+hH//Q9jfKnb87eC4ijCOxq7UbFvZdPUZMN/JSYSVVganvY5xrG8
	Qxtdpw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsgnan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:18:35 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b50256700cso41987767b3.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 21:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225515; cv=none;
        d=google.com; s=arc-20260327;
        b=iZGh6GD6EcFCQ9QiZE1CtTQC9JBkwBWbGx7AykRm6Oj4V52NMTL8vBN+OUrWcN+vhV
         BiCxaZJMWRhXATv0gCUrslfe9dbgXxpdAs65l7cZNHZADdytEAsDmp+e30B9WXNofLSo
         JC0c2WnP5nE06RhjO6fTAybRP3nP82iDYN8bHBnV0Eekf7YzWt6TnkB/jgszw4OCj87U
         VEX6nxoguaAu3a9cb5JVCQJKLCQUY439YNuhMzr7tj5DDfyjRB1yYWJMNIFq9jjGMWqJ
         PXZUvzHrIHpXbpjY/6kKoY5YLlZBE8zA4+6mcBQuFW/gdBtAh+BN1B19DK6EBF0EkPxM
         kylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=jrG4wkD6nF6oVxmEkOsgPs2RbPm20aaOTNFGL4Qt4H1gSCOc0oLo5+txH33xJ1u5/R
         DcnvX8yjPQg4PiUGHXy8knOZMM7jva5+6X1w/b3OEZSHSscVLovk9s5YMuGP1kKjRtG9
         a98cyldPbjp9qV2EIZHKR+1sqYTot+mN2t70MfKxrNALqM5VvF2hHsNuktWvKW4pbaOk
         F64Tk4EpdLIPncGFb41f/bbdmWypVj7PEyr5XgUutdDnEuU43yeXOlLA0Ppvdp7dUIn3
         k9l5vUFQcny8hdBJOUjbikENCn6kJ3MtZU0ChP0FKP500aKazqIF4fb3HgAzHDydt2iX
         99kg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225515; x=1797830315; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=XI7uxnPWtmQHfDMPJw5LSTYA4pGgNRsbJ2LEGq1UzkYphPHjMr6e19xGm40s9twGGl
         V89RHLbDwnd/NMJrO4brIdZP39K4sdM0lwcoJY8qYLU8FIFKhF/sgXlZW3Mm5urJ9zfM
         1M0gxLr+aqr4jqFjGcAU7RtfkHQzWMmtGTjeY//KyRCa16WmxhPhDBtkL7dol3QkIhBc
         e/oXRQRHDH45ATHXi9UKfzJzKjEI/GhP6arOM5Y3eWUySeOSwjP7vZ0RBHyUQgXIOi+M
         eJImmpkQL/Q5ZXUMV9KPbilEaG56m5ppqVb9xus1iqAt+QXHxUHsITfVSLbc5GsW/z9L
         kRTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225515; x=1797830315;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=vKC9VPfog+qmxEWUZIfRIm7+ThcrG4VujSnRnJg8Zyb+FXWlTHgVm6UgzSlOW7v9rq
         icdSoXGJzOslOc7wou9FSCXDemt1/YsHKniEI7kGgtGSUl5e1Jw3nKOJg63UV/d7jSa9
         pDMjBWYRdOsQLqDM2V+CRbLnCLzzxnl9xIJcolUTVBKeE2qA/+DRWmZWrjJfc9hu8Pm6
         ciY4+cCHxWkZwygJTt2w9Yuoix2bkki7z5qGB4BmytCZSA1DPxPX6sWMcg4W3GwUkGLy
         UfIBihAhmHQn97hKHaGmDmeQhtfIG2hcrvhHLnl57ZzyZ7YD3XGvLbDp+ocU2W59kqM1
         E37w==
X-Gm-Message-State: AB4q+uHFHy45rDn4WxfSldjrqDavHi5btY3+LM6uZNweG7g1cIbJTSUu
	gZSJmuI8xLLcNBL6/VVy+yngIGzN/ND8NRK1Eicv7c5g2F8HSYMHydjPqnSwatMEjClbycVbsBI
	D7mjlCfUugFTyiTDz1xEBjuzdMuQTgwUMHyAdO6MInjEzSf8OnUUKSeuOwaQQfaepvPU7krUNIS
	QTCLlsbvFZazMZyiZkiHV8Zph5kY736pWQFxA1ltUKigdBA9U3oslt9Agh
X-Gm-Gg: AZFdTZdPmSjst1ezh4x+mVy6HtKs7kr5noMhWV0Z0aXL1reJCq8hVzSEa9GC5u/pkql
	Jl5f65rSB8oD4S2LCo0VpA8E0Jra0flc5eB89UUKwE3utjDZO2EDZkC6uOHh1Zx8xAauGOqPvXL
	5aNcgXrX57rXJIEgD3DWd7aJJ18SOZclSjcYYyicx9t3JGU6S39THuKuMjHw==
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id 956f58d0204a3-68067bded69mr1983771d50.161.1797225515172;
        Sun, 13 Dec 2026 21:18:35 -0800 (PST)
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id
 956f58d0204a3-68067bded69mr1983743d50.161.1797225512824; Sun, 13 Dec 2026
 21:18:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-2-b083bfdba935@oss.qualcomm.com> <sashiko-outbox-265208@kernel.org>
In-Reply-To: <sashiko-outbox-265208@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:18:21 +0800
X-Gm-Features: Aa3M54oMwdeR9z6IyvmZ7NVLAppcKmnOUfgBFDUQYf5dh1VLwJsa_QKf2PNCQ-o
Message-ID: <CAPTcHHQNuQPBm+2cXmkRFgcXHVw1eoyqYDn29-w_363FyUJaYg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX/kkPnXkFkLSE
 4YH8GB22OoB1dfirF8RxlWlpmQJu16RvdjrEswytyA8I6xromJEgHB3P3H0OepVnj3kKXiTzoA/
 ByXvui9LeTH9PqxYAIOzRWUEOBZKUyM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX529Iqfo8UpK+
 DqbjSNnnoVaqXs7KVCmzEOE0GJh9/OVs+r9s4LWn8R5zTBX/m1xs/as2AledVaz+TdhZcGonVFG
 qtV2p5cl0ZxSTp13Dl5RpZ6871f59TuN0E92o2BdXR6CCNpvQ1/lnbx8gjlZG7FQEmFY6o04plf
 kbS9+v4R4uM86HuH/py8qHlh4uJ0kjhggIps0sCTiX70NIpoeXjBdbCjm2sSbAytf9qYABLVCu3
 KvczeHLqRaj2z536z0kcSzUtITQnepYd0KX9nhsEANjH5R4EgDTX2n5WUBE5HrgFgv7lR050kkj
 ukQZ040GExPVcD5iH86ZLDNhn5AKL9/rXS7olTD0+zBASU1r0D5Pveyd6NBRJk8bl5raMnaRjqn
 7A66z1UZVBSUnfi6ONYiu+12kiV7dX+gyM3ua7nD/Gdq8HLCvJTPB8/VMWxp7cPShAa5zAmlx8E
 F1Jk1S0zHSwGi2iu7yQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1f7c2b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=gD_wtAUZ5gtBTBxIBoQA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: MkOu5oGyXdbYXVXyl3abRxqzzlye_PW7
X-Proofpoint-GUID: MkOu5oGyXdbYXVXyl3abRxqzzlye_PW7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140020

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: unbalanced phylink_stop() on irq_error in
>   __stmmac_open()
> - [Medium] net: stmmac: dwmac5_safety_feat_config() fails to drain
>   MAC_DPP_FSM_INT_STATUS
> - [Medium] net: stmmac: safety_lock shares cacheline with hot priv->plat
>   pointer
> - [Medium] net: stmmac: unconditional safety_lock in
>   stmmac_safety_feat_interrupt()
> --
>
> commit 7f00a2fd5d71b8fd778769a100157864974e443f
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit reworks DWMAC5 and DWXGMAC3 safety feature configuration to
> disable and drain safety interrupt sources before IRQ registration,
> re-enabling them on link up and suppressing them on link down.  It also
> adds a spinlock to serialize safety register accesses with the interrupt
> handler.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..3804ce4a624da 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,42 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
>
> [ ... ]
>
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
>
> [Severity: Medium]
> Should this also drain MAC_DPP_FSM_INT_STATUS when asp > 0x1, as
> dwxgmac3_safety_feat_config() does for XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> Without reading and writing back MAC_DPP_FSM_INT_STATUS (as
> dwmac5_handle_mac_err() does), any MAC DPP or FSM fault latched at boot
> or during link down keeps MCSIS asserted in MTL_SAFETY_INT_STATUS and
> DMA_SAFETY_INT_STATUS when stmmac_request_irq() runs, causing an
> immediate uncorrectable safety IRQ and stmmac_global_err() reset.
>
Yes, this is needed.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fcc395321816f..ab593d251a23c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -300,6 +300,8 @@ struct stmmac_priv {
> >
> >       struct stmmac_extra_stats xstats ____cacheline_aligned_in_smp;
> >       struct stmmac_safety_stats sstats;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock;
> >       struct plat_stmmacenet_data *plat;
>
> [Severity: Medium]
> Does placing safety_lock directly before plat introduce cacheline false
> sharing with the hot read-mostly priv->plat pointer?
>
> xstats is ____cacheline_aligned_in_smp and sstats is an exact cacheline
> multiple (four unsigned long[32] arrays), so safety_lock and plat land on
> the same cacheline.  In single-IRQ mode (priv->sfty_irq <=3D 0),
> stmmac_interrupt() takes priv->safety_lock on every RX/TX interrupt,
> dirtying that line against CPUs dereferencing priv->plat in stmmac_xmit()
> and NAPI paths.  Moving safety_lock to a cold area of struct stmmac_priv
> (for example next to sfty_irq) would avoid this.
>
Ok, will move next to sfty_irq.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..ea09994084ace 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> > @@ -3152,8 +3186,10 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Can stmmac_safety_feat_interrupt() return false early when
> !priv->dma_cap.asp instead of taking safety_lock unconditionally?
>
> In single-IRQ mode (priv->sfty_irq <=3D 0), stmmac_interrupt() calls this
> helper on every RX/TX/MAC interrupt.  Because
> stmmac_safety_feat_configuration() skips safety_lock when
> !priv->dma_cap.asp, devices without FuSa support now pay an unnecessary
> atomic spinlock (or rt_mutex on PREEMPT_RT) on every packet interrupt.
>
Make sense, should return early when !priv->dma_cap.asp.

> [ ... ]
>
> > @@ -4288,14 +4309,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
>
> [Severity: Medium]
> Will the irq_error path now call phylink_stop() without a matching
> phylink_start()?
>
> If stmmac_request_irq() fails during stmmac_open(), the irq_error label
> still calls phylink_stop(priv->phylink) -> phy_stop() while the PHY is in
> PHY_READY, triggering WARN(1) in phy_stop() and unbalanced
> sfp_upstream_stop() / phylink_pcs_disable() calls.  Since nothing after
> stmmac_request_irq() jumps to irq_error, phylink_stop() can be removed
> from that cleanup path.
>
This is a regression of moving stmmac_request_irq() ahead of
phylink_start(), need to fix.

> Also, the commit message does not mention reordering phylink_start() and
> stmmac_vlan_restore() after stmmac_request_irq().
>
Will add this information to commit message as well.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-safety_f=
ix-v3-0-b083bfdba935@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
