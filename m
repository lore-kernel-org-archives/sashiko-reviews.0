Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729573;
	b=DXhTn1hAkdJhrQCTQJ+R7HRCHZg7hZk8lbphwS41TtfYH5FVZ7wnAi171YN3YZHC9A6h
	 BdeiCFG04RlxGQsXq69fHc0eOGpAvPWieTUBB8jk8KmZ6C6Kfeo4MbCJGK2L7DfrOf5wx
	 WNyzI2OzErWX3r9D/VX0Hguy4QGUmTD/4HX/QL979SaNv0Xk9mHpqJOXLWt/RbmHwZaAs
	 6UO45kZco7jvK4Rr9ZNYu3OrAOzHHDl03SjVAjBiPyDFmHvyVt5Ou9oDXhzALczQjfPSx
	 Dwb2Nx1n5M/dmzsT1ap3ivK+AN5idsfFx9LD9pYaGYk9mqOKCzETuLOtqij3sPAbyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
	b=YmOJzMtBqaKEWUvs+ksnbpJIZptJO1w8tuEwEV0krZ/6ShBHdDVg2gO3e/4zeGCyHSX/
	 BLyecy+zB5FjaIst74RrwPAEEU1ef/HJFq+l0hVIntjD4FGF9hb1vYmlZL35p/SAfEokF
	 hifoDygzEWjzYZvGgaz5IRjHKo5E4h8zS03i4cos4aIXPTkT1O/9bgpTs+o0Rti+irnlS
	 Ekw+dvc41RhZNZ2Q8aUb872GAJQ5HHiOYS3vGqAGeCXEQbIsVka3AHf4Kc1miqHic4unS
	 kTt4oAXzkXTXTn67WEWrAiYrI0Q0JdhGsyKO8XS5aU2EBgwLE6u8J/OC3/cENvQ3oEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEGtlnQ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPLrSVAZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01257606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01257606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEGtlnQ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPLrSVAZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQE4x2945273
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 11:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=btoRlrEUPjrdEPhxFGCT6t9z
	FUQscPedsVSVcRNcFAw=; b=BEGtlnQ1EZGXkwhcSKEuCT5jK9tHuuFtE1bNR8TY
	Ar2Yl5sg/7ewHuqMB8ndG47SauFBnoKg0EwKBBdxEHyL+befnfPLdE7SLD3nmJEa
	pCiipOOCZkacY/mIimyWbUK2MZyv8IlMdE25ZuleY0SY6pnQ42n/G7m3QzPdUK6t
	+FhC3m67cYl2qqvY3Aue68oo+yHmnYUPO656+Rc7PDL7mOqAU3PscHbuTsaj+dP7
	WCTHh9tu6QMhwyfiZDLc94SynPjnYRrpLlMosHzmPePM+gIxbRrfJRsBFuksZgmy
	b9gCz1JweuOPR0A02oOTo4+LO34F79IrrIiDRfRymH5Rtw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68skr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 11:32:52 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99063f4065eso823326241.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729571; x=1797334371; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
        b=VPLrSVAZjYFSNQUpWo3Iz32Gh/v5tf9+0UG2JlGybwxJqOW+00p43d90//ZypgWJAm
         v1pmYxTHxSsj/bshkxU+4ZI7bFG6OfTaFlvwzNyWJrtFdx6dsKX7+fz38n5fakDE7nAY
         kDcVvEjmCR+NlMoUFqa7z85u2V/dyj00hPgb8VbC1UOFnaeEK3QhD1Lv5bIoJ4Gtr1Jp
         mFYsOSHMkAtC7q3qjpNKzR2MG/7Ri1joi/jI5rOZv8r2ox9KUEgWrtiaRGDXOsSx/R9j
         E/YI3E/r4P8+xdCuLwK89pLGMruUDqPTZUGqudxtU5kUeHWsCfOAAK6FEBTgCCb5UdeG
         wz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729571; x=1797334371;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
        b=Q/AVw2rKFkiHYCUY3BHqRc4DRc0uvBIr9yq6yZ9+UbFnppmnReJO/MShkzJOc3jtOd
         /nLecDdM2H4cxA7zKXTM5707oHBh4ccyyabLlXOdNDU4edTagGmWHIs181eedbNGgVHW
         Cnob+o8H6YQl+/DJcEqtLET6GvOcf1NUenJ7UUfHGUSi6iBtFS9NUWMW/JLKjMMJ6+lq
         0asCiTFRRwdc9Lqjw+O6ySfC93mtQ1bHz3aTK3kit/JqNSAYN9s694gzHSDKm0zKgHoO
         kB/JmMfYdjmm8zK9Fet/RwtG2yDn+hxvzxojnd4W9+fzCGQjXiNemLl4pfC8ysBZ1cGw
         yU5w==
X-Gm-Message-State: AB4q+uFxrZED84j+tWK1+26tKLDl3bOSpXW78TvDvsxpWb03qM8rPzeo
	byIFTEWIm40jGSpWErPf55NedgA+2YlqiwGjg2S5Dnp4c3+D65IUI8lsK0bh97P5xrYaUoRRFX0
	3xF5ERMmA3eT5u85JXWCuJ3m7mLVgMeRcWGCWt9iW7VxAsiBELJenI9znpwqImQN+Kkojo0gf3B
	BU19Q=
X-Gm-Gg: AZFdTZcAW6JkYbZw+hnXIPjnn/el4M1W48nMiEbFsv7ZiGxLYC4sQCNqqJDPCfk3QmS
	0gQUADjqRlRcyyRZYQ2RuZJSwM0NWlxPGpPfGhxYobWobaqV1d3siJqhhEp1pgn2EAI/EtOVtqT
	ru+GR3sjVWbOGPwU520VtM6L763YKKXz5YT3PnGji2uM1ry8MscqCLc5TCqnLwpV/DdF2D1jNty
	1VTGty6RZGtQkFIYMqXhaG+vkBCs3MUSYNkO8CVKKvfgf/4B41oulU1z96vqO3lCChWZFz3jI36
	4KQSOe4gIGdgI6NUwz7aLWRi3wgPLqI3kih/p9N7w0ep5/Ezv0sRwwZ1crJzy8StmxtBIxXJ32B
	4qtScNDsqMhy2oUhBwNrY/YsR7wHmM4NGGvY2fb7QjFyUert/+qA8pOxr6ByyjQ==
X-Received: by 2002:a05:6102:1a1a:b0:7d2:cdd6:6c8 with SMTP id ada2fe7eead31-7daec7ad05fmr8703643137.21.1796729570948;
        Tue, 08 Dec 2026 03:32:50 -0800 (PST)
X-Received: by 2002:a05:6102:1a1a:b0:7d2:cdd6:6c8 with SMTP id ada2fe7eead31-7daec7ad05fmr8703626137.21.1796729570411;
        Tue, 08 Dec 2026 03:32:50 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm30045859f8f.20.2026.12.08.03.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:32:49 -0800 (PST)
Date: Tue, 8 Dec 2026 12:32:48 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axfq4LKuIs3lH78r@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <sashiko-outbox-256133@kernel.org>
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
	protocol="application/pgp-signature"; boundary="G9nNl9J6nfBzceoU"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256133@kernel.org>
X-Proofpoint-ORIG-GUID: PYfWwhsAlltImhFTLOx6PBcSAeJEMPBa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX94hYnJtaZaGu
 MInlVfBOXFf2lO9gGyomvG8Vy9zrjsYb8rW1YuqP+/g9vp8JanSoneR+kcjDhaZUU9RgG5fIddY
 3s9y+EJqwFVzNI2NaXDsSAKRxHpxB7c=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17eae4 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=nH3rKLjyLFGBFKxreasA:9 a=wPNLvfGTeEIA:10
 a=vdOvJFfMYh9G1ts7fg0A:9 a=1WsBpfsz9X-RYQiigVTh:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX5j89Y+mFapUQ
 hig8GHwdU3tNaZK9onPUtlspF1coRjNo3gRc2ImMAzOeENATzu5wqiOlIBS33dDv0YUiwaEeQfW
 iAxS3FebNaqF5xPmxtD7oDRUTmtFooTHPwLKUvC91GFr8JWmBbhs4LDNsddHi9u4NPaMSZtc8iu
 l1+NnHoMfcp8r60lgtzz1Tysxd4XBuSHsRp/Uqrnh5rCFDPWEuZ6YdS8A3kbeqwiM5E6WtrCKbW
 hU0UjG1BNTdzzr0hF16EcFGFhDrZl5AsvsLbFQbHrC7Y+u0lfGUOkJEiAVETAOf1i9vhI/sX4OQ
 spAsmHrOOseLrdjNvBYGC+HAiOs6uqksVrzPASI7C0sZAtsxUDE6egFGWvnvyvVQZlftA0QBtr2
 cAMmNPVd165znrZSCVkL/7au/nbjPlA3CIGyOhwps0pgdxZppO5qUtMj+H7mtnMzZDJbJ8FTjnt
 /VW/6eTZW+h9UrftUCg==
X-Proofpoint-GUID: PYfWwhsAlltImhFTLOx6PBcSAeJEMPBa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080038

--G9nNl9J6nfBzceoU
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: ndo_set_rx_mode_async breaks ethtool MAC filter
>   selftests
> - [Low] net: stmmac: inaccurate Fixes trailer citing commit 4218647d4556
> --
>=20
> commit d0485ef3e149aece51a222a79cb917aa9a28e305
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> > net: stmmac: implement ndo_set_rx_mode_async callback
> >
> > The DesignWare MAC requires the receive clock to be running when the MAC
> > address and multicast hash filter registers are written. When EEE LPI is
> > active the PHY may stop RXC, and a filter update issued while RXC is
> > stopped can be lost, leaving the hardware filter out of sync with the
> > software address lists.
> >
> > ndo_set_rx_mode() runs with bottom halves disabled, so it cannot use
> > phylink_rx_clk_stop_block() to keep RXC running across those register
> > writes (see the FIXME in stmmac_set_rx_mode()).
> >
> > Switch the driver to ndo_set_rx_mode_async(), which runs in process
> > context under RTNL. The callback blocks PHY RXC clock-stop while it
> > programs the filter. Pass the unicast/multicast snapshots supplied by t=
he
> > core through the mac set_filter op, so the implementations no longer wa=
lk
> > the live address lists without netif_addr_lock held.
> >
> > Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> > callers; it now takes netif_addr_lock_bh() while programming the filter
> > and blocks RXC clock-stop around it too.
> >
> > Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE suppo=
rt")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> [Severity: Low]
> Is the Fixes tag citing 4218647d4556 ("net: stmmac: convert to phylink
> managed EEE support") accurate here?

ack, I will drop it in v2.

>=20
> That commit only migrated the existing phy_eee_rx_clock_stop() call to
> phylink_config.eee_rx_clk_stop_enable; PHY RXC clock-stop during LPI was
> already enabled since d765955d2ae0 ("stmmac: add the Energy Efficient
> Ethernet support").
>=20
> In addition, this patch depends on ndo_set_rx_mode_async from 3554b4345d85
> ("net: introduce ndo_set_rx_mode_async and netdev_rx_mode_work"), which is
> absent from older stable trees.  Dropping the Fixes tag would avoid queui=
ng
> broken automated stable backports.
>=20
> [ ... ]
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index b3524d46863da..3a00e4a01394f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -7582,7 +7589,7 @@ static const struct net_device_ops stmmac_netdev_=
ops =3D {
> >  	.ndo_change_mtu =3D stmmac_change_mtu,
> >  	.ndo_fix_features =3D stmmac_fix_features,
> >  	.ndo_set_features =3D stmmac_set_features,
> > -	.ndo_set_rx_mode =3D stmmac_set_rx_mode,
> > +	.ndo_set_rx_mode_async =3D stmmac_set_rx_mode_async,
> >  	.ndo_tx_timeout =3D stmmac_tx_timeout,
> >  	.ndo_eth_ioctl =3D stmmac_ioctl,
> >  	.ndo_get_stats64 =3D stmmac_get_stats64,
>=20
> [Severity: Medium]
> Does switching to ndo_set_rx_mode_async break the ethtool MAC filter
> selftests?
>=20
> With ndo_set_rx_mode_async set, __dev_set_rx_mode() defers filter updates=
 to
> netdev_work instead of programming the hardware synchronously.  When runn=
ing
> ethtool -t, __dev_ethtool() holds rtnl_lock() across stmmac_selftest_run(=
),
> so netdev_work_proc() blocks on rtnl_lock() until the selftests return.
>=20
> Because stmmac_set_rx_mode_async() cannot run under rtnl_lock(),
> dev_mc_add() and dev_uc_add() in stmmac_test_hfilt(), stmmac_test_pfilt(),
> stmmac_test_mcfilt(), and stmmac_test_ucfilt() never reach the hardware
> before __stmmac_test_loopback() runs, so all four fail with -ETIMEDOUT.
>=20
> The cleanup deletions and dev_mc_add() in stmmac_test_flowctrl() are also
> deferred until rtnl_lock() is released.

ack, I will fix it in v2.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc-=
clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D1

--G9nNl9J6nfBzceoU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxfq4AAKCRA6cBh0uS2t
rJjFAP4kow9iJ8kloPjCryUh0BFqoUez6MMpmNm8AC6c4FhfEAD+Nqalb2rlyplV
Xax58TKdXk75phBMWlVzsnraFoMLzg4=
=eGwf
-----END PGP SIGNATURE-----

--G9nNl9J6nfBzceoU--
