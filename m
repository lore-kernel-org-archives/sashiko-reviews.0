Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974238;
	b=gAvEnYn+/j55G7mrqjFnlj7q78eaWlbMEdY+sG7eru7gcvFuqjRuOwP2z5dYKt9TI2pI
	 DauIi74jgoC5luuW6001cX2ht88fdMd8TuTDgkRmYJKM9FxoXgtvVAq98X+miHQV/C9qV
	 wlulDXMGd9vCEylkGR4R6AqmfLzEnVgBSHmLHpvc0p37Q/A1QwdpJWo4/yBKTWAWOfmXB
	 rgiQ53EiMMVze+b5jscyp5ssxkKrh0vYiRdIuL+VIjKGfr+fnaUSmFijO1pV8/gf/sMCF
	 U+UddDgOXuIU7ur/yXYwAvZ/7eS7UijL3bXNttfcpoaMkZ1gW2jdHep2KvDmKDp73Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
	b=O62UyhOedkKkuwBdJOAoi+EQDOcfGBtEKER17BoR1zOkfERsCigWjui86aPQiG7orxRU
	 fc04n5gFXam5d0yvl4JfPnn66D1raHQu8UGQ3yg1o57EkGDPrsM2sK+tV2gfMo4YDcw2h
	 HtoZQ8zcclYnJGjzoHQRbnjJ5J7tGALso4EzHTfSJHxHAu8WOgDeE0iJInRtAbigJ6SxK
	 BlubulqflTiAdvBP/4Wk7+LbYpMvwHC1mlumW+nga1vktstJEopmH7o56hygjfzKkJT55
	 8MQLLgUlL+zXga5zAmCTv3qb7LpO0CsqOV7hfd+9USFNAjUTW/rc92AY4YjiQoOmbag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kJK0/cY3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8i03lsT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE597606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE597606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kJK0/cY3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8i03lsT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IaLQ3532949
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=; b=kJK0/cY3Vrf+n3dc
	IMuBPmBxHCPwbgrGAi1sGlf0b/dZBVdkwdMxBhBGTEfkYASgKC9gPQzn7Nl2ZNMx
	imGtwv5TLRC4jjeVZFI22Vc0f2oLb5iRHztRPe80yCSZDUhMMHbGkFqfM4tG/ygF
	BqP3rrrQin5pUXBlPVAwOBlqPIOIcoHzvTBt9kMN/QD9X26x8+JshEIi4qaTnpfT
	Hd3/5vSqklVfuW5qL7lT64L/zWu79r6A11hNAl4MHEHmTFfY9YuOSSpeXPgR/b5V
	och9j0H4CJmJgHA8nGmneupn6pGQRaXHSqsqniN+2/8RnmMcRc2HZDOiZfswZrGX
	MbLymQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv08b5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:30:36 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b74e885da7so10505227b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 23:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974236; cv=none;
        d=google.com; s=arc-20260327;
        b=FOGPSxh8yT8+Qo6vGmZ2hqMsWepBQEMR9UrAPFI9Uyjf6s5eJHgkoKapGNiBQIEAY4
         l4wpV0xaG4NR2vbovfobAEe0dL9Feb+co0utQMTO9+ZaYreF6f7oXn93/eFRWZKPcoLA
         pPKQzFy2j7YLsXzN/SK7AL4mAVlgVk4K4BKEd+Wa4elr01+DEV/Bp/qVv5En6MDRSDEQ
         QvYf4zCZbOw5CG31lUCON+L5tjhxaTTfqLBZn+jdcUJnmNx4JfZkS2VQjdqOPMRH8Ckv
         WKPc7pGV7I46MKJwUVzGWTMKLHvECtehCyLFnz4yYcJUSQfulc2HcVXQHokqKXvON4zq
         Ywlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=stHUi7GjjAtj9Nl8D9horp+AbnkgXqbaJVBjv+h4tFlLohJad8omr5Yrji3pGm0rFq
         D24uvylqvqsJ7uJj1cF8RqtPuWh8YXmvA+QelQ2Hp/pkPCpzW2hCa6y5BI3VIHJKOJlY
         XVgCgQ1L7vh35xrj5eYGCiIfTlYp+7eKpQCvGF0HJT8HJezfmvFq4+fMQCKOYYEk66o7
         hAf586mKN4sL2F+XhvTBl/q8LXLQoqViW4RS+twwdX+hffMvlt7tVPcQTyDJ+qnYUQyf
         nsy9ZafEi74gbvu7hhmp2FXx9T25aYqpaPdlGGLClGlP48DJvNIkC6lw1TVIq7KpEZH1
         3QMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974236; x=1797579036; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        b=A8i03lsTRmYMiYURfFeVVOsTwuZjdKUyOp0b/WEy4X/siBWyvBGCi/qc6LeVtw0Xj9
         29OBvt7roE+7EvhtMrnc2cqbtkqcn/WwSjHNJQzMAr8Kr7G0TYn3VQWITcVW7o0XSQVH
         yrY0HOO9GuGEQJB8MgmRb53TA238x/mreQSSxAB1cW9+6vyKoDCmKbSjC2r0QQ1xWFm8
         bLALaA+n6VRA/4lqCc8lFyWIWQTiYb9i2P7WED+W+LE6S91lCHgSfqVRu8sHHk9K2nNw
         Gizu8qshQTsnk7NqNm42qQ2kROJgRDOVgtcrfkmeoGQrjAwK1mNyVJjDBJc39tY7zhAI
         k9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974236; x=1797579036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        b=t314OPOl1jtWTAX29vsfFWTF9iQecJQwqRsht+tQ2QWyFAwb8QMF97SIWxHU/K1r8d
         ZWfmhCeeLTgT+9VV0TuANsGwxGmlO1+3HV+2nNc//JViG9u0/2ARG3duGpNE5CH4Pfz7
         4w+3+ZpEl3ZyOlPGnjy3g9OnqlVQB790zFbKsZtV2g275E5renZxJN+4xGPrwzDfIwkT
         Ohmrx0VPq0GSXKgigM93CoKQIACCTAR44R52IrVJxvga6Yt3UdByMK0v1q5lIqaDtciE
         FOSUNOq4A6z+wdEoLxKhrrbRkQTHzpAgfIIbbA4AA27XZWYwT6usiMfKbfJgbPbRo/bX
         tg6Q==
X-Gm-Message-State: APuU4Z8HfQ3Qezd2O5G/sPVXQzjaDDXiMEXODZdgvQpABdbsp4LCsojs
	bJvDGR+gz5doNko1/FXHyLPD3Pxfu/bM3DFuVE+qvt6NYAiV0MQjEKKTXQ4dlKzZI/8CITJz9Hn
	CVmQ3RBIlxFT273aHx5ernxA5NMPOUYF1alo8dWk+2UnjFhmB0UkTyYB2kcuOWcsyWqdkNOzAHH
	hs78zV3GQwQFVa2wXmD3saS54qNb4TKlSusATYgzXlaf2USNfpPdqrrqqQw9Q=
X-Gm-Gg: AZFdTZd+i181NGpZYt8Vtrygifk0sYgfuza7V5UtW/lUdjkSH1p5TqFR+BiQTP1JEfc
	+7QTckg8TbbeUBOVYb9n0y3XM7/ENK0NVJpNecaJaF/Yvttn133MmGsEhctVJTZX2EKCl6pm1ii
	cA0yNZ8r1D4wvemi8LUJj24gz3OBNSF4noik3TjSZtfnhjVkrDUk7VHC2oag==
X-Received: by 2002:a05:690e:16a1:b0:67d:b5fe:1ce1 with SMTP id 956f58d0204a3-68050082dddmr1426520d50.20.1796974235724;
        Thu, 10 Dec 2026 23:30:35 -0800 (PST)
X-Received: by 2002:a05:690e:16a1:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-68050082dddmr1426513d50.20.1796974235145; Thu, 10 Dec 2026
 23:30:35 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
 <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com> <sashiko-outbox-261077@kernel.org>
In-Reply-To: <sashiko-outbox-261077@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:30:24 +0800
X-Gm-Features: Aa3M54pB9ZYGTabo1UMoVXWItOURckuVweKQZsEYRSKS2h-aal-zgEtPyUUNaTQ
Message-ID: <CAPTcHHRaBcuyLNPxJ1eU2v-wONeAHFMb+=TOZJiAwnXZXRkfEg@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: eNIZF8XD9-sKNTWe-dyjAPt6lcDnGASK
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1ba69c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=h_5RpNmTB-byIyUKEKwA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX5KgkKAE/M2b9
 zIASZGtRMswQWVS7iQEjKYj7BvJ05XEfY82KBjXv6fHKXeKvugl5+qYB7B6af5MQSzyAqIm7T0s
 r/M4EW7zZxGaO2RcNgkB21OYcEBi217xBxexvtJ61QatfZh2J1o+7ciIx/TrG2719iOQCnCfR3/
 CMBiEjGnbawpw2FN6K8qdfRTZ0qTqr0Lhpcqy8tx7j/DpQV133SBuqNVnjRLCng6EqH7DwO/ypg
 CBPv+TuaDMlSMLDRh0sD0ifiAYHllxzwzZ5zphQYaWiyfZUan5CXBH9TeyFeXhfwGFPfzlUHU6H
 SzVqdgfXAdhvXLx8fyy9u50nlJSnJHPp5NrreMbwuQh/ai0bs9Pnc1VQP1QZHtKVjfuz6CE33vd
 WDuK4pRQ4iL6kYx/+qiaQ6iFyAfXpf19bLT50j3552VDa6f82cNt5XwHeYGw8F63BNFSeZuSfHZ
 xjaGL+mtDInLWcvYVwg==
X-Proofpoint-ORIG-GUID: eNIZF8XD9-sKNTWe-dyjAPt6lcDnGASK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX+pRy9ViuumXK
 1r+AROehe8KKKEShbh4dKtEti7OO8kW29MKnxPTzeF0g0Tm16OnP1SD/6kKxB+c3jmRC4E5RE1I
 053xqCzPUv9iKJ2W/Unvcqnfdb/niGQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110029

On Thu, Dec 10, 2026 at 8:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: stmmac: qcom-ethqos: commit message misstates loopback
>   clear timing
> - [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
>   stmmac_do_callback()
> --
>
> commit 29c5589d286d9ce3e4e070846a01e99257de8cb5
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
> enables SGMII TX-to-RX loopback and the functional clock before invoking =
the
> DMA reset callback.
>
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_mac_finish_serde=
s()
> > via the mac_finish callback on subsequent link-up.
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], is the commit message accurate
> about when SGMII loopback is cleared?
>
> phylink invokes mac_finish() from phylink_major_config() during
> phylink_start() while the link is still down, not on link-up. On the
> dev_open() recovery path, __stmmac_open() calls phylink_start() right aft=
er
> stmmac_hw_setup(), clearing loopback before the link comes up.
>
Agree, the commit message is not accurate, the clear og loopback is in
sequence of phylink_start(), not after link is really up.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..dbd3b53b31c88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
> fix_soc_reset and call the internal stmmac_do_callback() macro here?
>
> Existing fix_soc_reset users (imx_dwmac_mx93_reset() and
> loongson_dwmac_fix_reset()) replace the DMA reset sequence itself, wherea=
s
> qcom_ethqos_dma_reset() only runs wrapper helpers before delegating back =
to
> stmmac_do_callback(priv, dma, reset, priv->ioaddr).
>
> Moving loopback setup to qcom_ethqos_serdes_powerup() as suggested on v1
> would still miss paths like stmmac_change_mtu(), which calls __stmmac_ope=
n()
> without serdes_powerup(), so coordinating a clean pre-reset hook with the
> stmmac maintainers may be preferable to reusing fix_soc_reset.
>
The fix_soc_reset is aimed to be used when SoC has its specific dma
reset sequence, same for qcom DWMAC4 SoC, this can be considered as
the specific DMA reset sequenc as well, so reusing fix_soc_reset is
reasonable as well per my understanding.
Please share your insight here @Maxime, thanks.

pw-bot: cr

Best Regards,
Hongmei Xu
