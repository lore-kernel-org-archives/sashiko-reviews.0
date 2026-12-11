Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998693;
	b=kPa7/i14NvVHNLA/n5gb9E0IkI8vpf7xdWbMzkhEuUWUTyyKY3o8Fcbpd4ZpJ4ptykyu
	 jyx+onTn3L9k9kjk3aVtrGhE1Z+qyLSsIU29JAqvGI/rROWJamSrGgxdn03rtv7dhA+cJ
	 +uMdsH8lhUElNCirJOJPGCfGLSJajOODyGPjCITOuKr2DGgSJ5BUt8OtByqwi/EEiYXuY
	 VufCJo0HeEgRpnUV3OQA2xr1Eefy9VcNwFN63VTUVtGAeoiODMn1fOk8ZRYNqc2BjVVGM
	 7Tf9eR1crHMDlaIkelsA9t8TaqXNH9c3Li++j6ks6p6jauia/lC+wGLDabJkhnJwCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
	b=onqMtcGCafVt4GPU7H3E6vvkfVUef3903QMX5Yp5Zwh9jUKJx+8VQ5aBSZIznIed8P7F
	 RdeeW3rqtUZGH+1/+tAr6XllE0z0I823IESpUpLkbRCxGKet7eeJ3sjKztLUsmqZQbl+s
	 NV8GgBjaZFp2FDVcr+YVBR28oiU8+7l/6BNAmB5/BypCILo3928F+73uhj3g6nKUJCPS1
	 IjFfE5iz9ytTi0aaNmQgLhUq1okLwlyKKDQEPKePWQSaXHEgfGd0Qjskij70uZq7/dMeM
	 tESh+gSLaVzaZYVKvCrGu/e0lnO+0zn0drzCBrXQXkh2XwXe23eLqeZL2coG+STBF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFaMNmuD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jlkULWoQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29D3606A33B
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFaMNmuD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jlkULWoQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVVh3513057
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TXcwgXvPBDMCrP09szhm738v
	tclNX++2E0CbsWB2lic=; b=UFaMNmuDXhqDfcQgTPO0a1QPEZcc/EQ5QJQESYhd
	Cvn+kSWLHnN9HToLqNu1pssftRXGA+HNPJyzelpbLYo6kCXPcLdp5EbAdRKxHVB8
	A6Pkxt5XV2dP00TnCG0FMzGIO49kJoUZo1kH8+yuuJihYqlge36bbePtan7i1rjy
	eRqyDE4EwZVZGetVlXeweR0/yJTNsPx0LCng9OinuhO47vT3BXJZYMb1QXOTii37
	76dR84Ub6c3kHovhMX+jfI2sQFT12lfvsFjH5nXIYF1+PSmHMbiMY5Wmo6NYibSw
	2495sbBxiPbeE9sztvqDi2OWMFqU3coIA2oduv8EO74CWA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbk2d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:18:11 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7b206156cc6so829016137.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998691; x=1797603491; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
        b=jlkULWoQds93VjYivqwClwRaTtYWgbNwnvZGjxAUpUQ+g6UHYoOQ/yPOaCCXXn1GRK
         FX04i6dEwm7gmIDO088HTsO8aNbAlQdiSWS/Mv2bZSJc6NPRg59yIH8ozH2MXTX6uysk
         cMUQ/6bVPq3gaaGgkybRW4O5Mf5RUBP8O37JwhPhQcGKeJx6GhKyLqqc2p/Ij+0DRgmW
         USIlEXL3+RIbkWdg2mZ3Lhdf97CktdVPU5Z1UIACjSe57RK6vIg477z7o+N8sInHhaex
         /GO7Dis3yYd1Xi4AVx2EVURWoQdL6XxfSiZc4ENHmE63FTv6Ssxbkwjg2o/FLTY8NjVn
         grWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998691; x=1797603491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
        b=yXG2NiBD85VbEHC/JasJzwU8ZLIMbL/qSiTcJPFti4CjH1AOg9H2vH8hE97BnHBiN5
         NUM+MURQD3CoDRVb/7m1MjwQwyEoMgHLXFWMZ2BU2yZs9hO+gatm1NYjik3M2GUdAGMS
         1D5ZsvpGQ15ysXK2pZ5JS3UXEO4jGevetfmcgPlKUNp2K3E3epYUFibPsl3j6hNWRRTX
         GKbMRh96bl71x6TB/j84iAQ2vrxQ3W9m4YvbNu7c6bOvpHZK1mDpJ1kjxDdpxBfQH1eU
         VDjg6EihdzU8z2EaHqc0G5tYX8uW1dT/Wv9WzTFtTP0E7CzB1Fnn42XdObNHK7BunanJ
         hNNw==
X-Gm-Message-State: AB4q+uHjJ8IVDOCFbjSB19aZyeYbsE/qaOz0dim8Leu6bHRVP71UUISl
	wsFEhgxuBIluy5fE040Iln4H80EB9fIPJClb9Ds+Ezopn/uuAEHFDdfA7MPZ89fDRWoyYkLOGFZ
	QijSOOFOMnGLQcry+/Uu7nHKBhivU9rZMWm69LKkwATG2o+xc7zU5sBLTy3dR1pWywWUTOR3SNi
	nAa5A=
X-Gm-Gg: AZFdTZdi6gFlv2axPkX5i19Km5qL/bPNSxFxKKw9o813no3KNdboGAEP9tiSG3XYMQa
	MsHE2+XGV7VP/a0lAJu8GKP9pKWbC07g5hqnf4Chrw+/vFijN+LXbXWnBSrhJ4xDgQGEjhqXQEE
	99pQobk0bWnou9jv4qp/Hkf5yFtcDBpiSjJ4mKxil+oVGWsE1zRvXTeiNhwESqHgx5bk6R/LEm9
	Mu1RPl2SJsvPKJWlsuvW9VshadBkzEpZ1rGjJEXP/hSznxznOXblxvlGh1lQFSNWEGJW9Ktbodg
	mRx7Hr6vRyC+5HJO2wm6eD4w7qFiZKzryuBFXzLhRUF+8Zdad4O+PYbhZucYRV7NQlcMHRgHCyB
	TYPBu61avYXtcnIhgpHfspEP9aWy18KCrIZ/qfWTTbhRFCubw+W3gaSMZJhJiia4=
X-Received: by 2002:a05:6102:32cf:b0:7cc:56a:58e5 with SMTP id ada2fe7eead31-7db73372922mr2206443137.37.1796998690897;
        Fri, 11 Dec 2026 06:18:10 -0800 (PST)
X-Received: by 2002:a05:6102:32cf:b0:7cc:56a:58e5 with SMTP id ada2fe7eead31-7db73372922mr2206417137.37.1796998690212;
        Fri, 11 Dec 2026 06:18:10 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm54612415e9.2.2026.12.11.06.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:09 -0800 (PST)
Date: Fri, 11 Dec 2026 15:18:08 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axwGIPl6pr8kFJfg@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
 <sashiko-outbox-263230@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bbVU9pzaDXuNT2wb"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-263230@kernel.org>
X-Proofpoint-GUID: T8gP7pApi_G-lUrmLVqolaSixV_zu1Vl
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0623 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=i2VhdO9IDa8SQ6OcxVwA:9 a=wPNLvfGTeEIA:10
 a=vM6nj-QCJxSG29VFr48A:9 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: T8gP7pApi_G-lUrmLVqolaSixV_zu1Vl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4JGCy2ESa3j1
 PYE6cjPLh+/gimlWORVsI2xpi+Y/P2Zgl4dJFs9o2v20YbVNUF4KUgTHNExcYE3PK7lkiFpcD7R
 I8dP+hD5AZIhuFkAjxlDHyot6+6r0wX4X1wcZ+WzCsjEsGCUKdFx/zJbjeJ/6T0yihj9/IvhZV3
 GQiYXFShh2OeZ78RPHsiLULNGCWQRGYfmEa0fhHR3+qNXHxswGKNeFlakX9fYl034Sj+OthbPdD
 8iLAugs5mC/VryVBl7Qpoylkuj0qQ2sSIDi8NzvmYmQpYf+rbP5IFRTbGZAQKd8NZhAieL1XHnU
 4kPsYvSJJffOja3NbFXeXi4sjw5VJ9thYEIcw9tWDakpJgZNgSaRCHxxLyGSfi1Vbs2Edk/P5LI
 auud7kCzJTdFBudVB8YOGFaRxRyPPRZCCPQjyXuNxDLjZq30ouh7azH3+OlpdMy4Asng7WmpIbY
 MqExfC1/cOfeeQoVsuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2VlPkKKJXw7T
 Zq2BAq9D3zfWdXLWS2Uuil6CcUu3KoG96XqOxN0FgoO7I9k5HorUJFsW2mBZGf7zreFJ4ruJ94g
 bjWKbWVnkmhlliWFDJKWCmY8wCTZL80=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

--bbVU9pzaDXuNT2wb
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: stmmac: race between stmmac_set_rx_mode_async() and
>   stmmac_suspend()
> --
>=20
> commit 093a4db61e277d9818a81927224d58de8c31ac13
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: implement ndo_set_rx_mode_async callback
>=20
> This commit switches stmmac from ndo_set_rx_mode() to
> ndo_set_rx_mode_async() so the driver can block PHY RXC clock-stop around
> filter updates, and exports netif_rx_mode_sync() for the stmmac selftests.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..e9eda9235b241 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device=
 *dev, unsigned int txqueue)
> >  	stmmac_global_err(priv);
> >  }
> > =20
> > -/**
> > - *  stmmac_set_rx_mode - entry point for multicast addressing
> > - *  @dev : pointer to the device structure
> > - *  Description:
> > - *  This function is a driver entry point which gets called by the ker=
nel
> > - *  whenever multicast addresses must be enabled/disabled.
> > - *  Return value:
> > - *  void.
> > - *
> > - *  FIXME: This may need RXC to be running, but it may be called with =
BH
> > - *  disabled, which means we can't call phylink_rx_clk_stop*().
> > - */
> > +static int stmmac_set_rx_mode_async(struct net_device *dev,
> > +				    struct netdev_hw_addr_list *uc,
> > +				    struct netdev_hw_addr_list *mc)
> > +{
> > +	struct stmmac_priv *priv =3D netdev_priv(dev);
> > +
> > +	phylink_rx_clk_stop_block(priv->phylink);
> > +	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> > +
> > +	return 0;
> > +}
>=20
> [Severity: Medium]
> Can stmmac_set_rx_mode_async() race with stmmac_suspend() and access the =
MAC
> and MDIO bus after suspend has torn down the hardware?
>=20
> netdev_work runs on the unfreezable system_wq under rtnl_lock(), and
> stmmac_set_rx_mode_async() does not take priv->lock.  stmmac_suspend() ho=
lds
> only priv->lock while detaching the netdev, powering down SerDes, disabli=
ng
> the MAC (or entering PMT), and selecting sleep pinctrl state, acquiring
> rtnl_lock() only afterwards for phylink_suspend().
>=20
> CPU0 (kworker)                        CPU1 (suspend)
> netdev_work_proc()
>   rtnl_lock()
>   netif_device_present() -> true
>   stmmac_set_rx_mode_async()
>     phylink_rx_clk_stop_block()
>       /* sleeps in MDIO */
>                                       stmmac_suspend()
>                                         mutex_lock(&priv->lock)
>                                         netif_device_detach()
>                                         stmmac_legacy_serdes_power_down()
>                                         stmmac_mac_set(..., false)
>                                         pinctrl_pm_select_sleep_state()
>                                         mutex_unlock(&priv->lock)
>                                         rtnl_lock()  /* blocks */
>     stmmac_set_filter()  <-- MAC disabled / sleep pinctrl
>     phylink_rx_clk_stop_unblock()  <-- MDIO in sleep state
>=20
> When stmmac_set_rx_mode_async() resumes, phylink_rx_clk_stop_unblock() is=
sues
> MDIO transactions while the pins are in sleep state, which can fail and l=
eave
> the PHY EEE RXC clock-stop state out of sync with phylink's
> mac_rx_clk_stop_blocked counter.  stmmac_set_filter() also writes MAC fil=
ter
> registers after SerDes and MAC power-down (and on DWMAC100 races a
> read-modify-write of MAC_CONTROL against stmmac_mac_set()).
>=20
> Holding rtnl_lock() across the hardware teardown in stmmac_suspend(), as
> stmmac_resume() already does, would serialize it with netdev_work_proc().

ack, I will fix it in v3.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261210-stmmac-rxc-=
clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com?part=3D1

--bbVU9pzaDXuNT2wb
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwGIAAKCRA6cBh0uS2t
rEq8AP4qiE+T/5lm9VGdfjiLBzqCbDM9TWmKvM3EaUclC8fE3wEA4sdW3EbNWtFz
VnePhWoUZn6XtH/i//9dKflHSpm7ZA4=
=TVGz
-----END PGP SIGNATURE-----

--bbVU9pzaDXuNT2wb--
