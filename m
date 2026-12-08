Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730725;
	b=zRMpRVVmrfap1haKO9t491zWroEaMNQ37XIfrp2a+Fd7xaT25JxB7/TPKdPEQ+URCIMH
	 Ho+gZDMkby7TJMA595PfQKEeA6jg+L+GKTGQ/zF5tN/OUEBr5ue4TaAy5VAPJsKQscWyD
	 +XIrh6Dn6QLiWNfCYa54lp50rZ6S9IRBFZqTsiK7bfaAbl2oc0aQ1FNobaU80NcwN43nH
	 cxza3imEY5AJbO8n/dR2x6i29SCMGyOsGG2DAbkdYW1FzBylPWPXHsbH0PPusbtcPgmrM
	 pwjr57pSmZmtZoVyp8psADifPd/z7mIKTNNuAocvgYHyv/vC272RMlV3M+iDT+e4RJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
	b=a3vW9iU09zHstMcw+2UAPkW6q3xq0Q38GsCJzgXtMHvLMjCpgD9/vCHh1uBHJB7LEoCO
	 ggy288uELkwbyC0fvVrbfRed6YNMUU3uUjMvEQOaXTNDP4rMvXMWAZ5XK8HgMp4wO5SRn
	 DIeTQOnFvf/xtGs4xdC1Mdd80k3GaIe3lUrT7WV4mu+BUMAhHz7KgxdJuIWof+f/b+OfW
	 +z48fSBDzRv3JfTA3Om+UGoqvat/yPbkJcpAmCChVg2sNBePe2e0E18VOssTzQ2sGestn
	 X1D7DMTJfRotKo1oD5E4CkEBDiP+c10YTZbixe7dp1g2AMMFOlhOKMMxx0+HWh+E/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jhiv2WK7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8pn79Ck;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03C7606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jhiv2WK7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8pn79Ck
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BSExN4192740
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 11:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=WBsAkgNr6eySFfNzmQvcNZBo
	b2V2D6bc/msNppfosN8=; b=Jhiv2WK7KvS+2hDyasgLFLqiiYMdn06ePxoOtlyN
	bYXTpYZKT15/ZWU61XTqOFQR8lW7RLvJ4fN/wVWwLDwaBffvIJIsy9R8tRETp37y
	FZxCFflC5mwzi2jElR/kkRATgcrAqG7qqKPk1fUIRlnniVqaMV4EKGGDKTorlYkI
	jgfA3YpTIO/ciWbvS8dKHmQmyMuSVRA7PJ6lo6m7Rb20hs6d9Wtx6EVGNaETVnIE
	5ViahEX24kxY965fixxi+Gf1vCOoHyANMjiX6wbJE5tgq4rfsuy6ipZq2qKdhBj0
	zyu4YYGgVjCWHL5WJiwC6xldxTQeNiNGtCAwdVpTDaBWWg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bf0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 11:52:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so1177122285a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730723; x=1797335523; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
        b=D8pn79CkBgCCCpRStROi+UwuR8FT7PLd95Bf6Z7RqR/jUeXgRP2sLrPe6sSr9FBh9/
         YMWUuqAVgThXjFv1tdsDVgBVFdAZd/w5epbi6x8zrVvYgqr37ephTZ65J2frNyp9qhCV
         qUTJ9IgNCrgdvnCalD0rzLutS8O5X74IkZQLhoonbREFFMRzSE1mMUhKpQ4bJDv7b+Uy
         cQWPr5o/YAVuNiY44YCrO8yPAqnvNIx18IrS7MI9+us/jssWE9D+pr159WMhg9g4iMJQ
         hgXc4DVYxs2uZW4V2o/1BY/z3zKZ4Q2nDY+YytdPxkb3Mu7UAAJU6wcMflAvUAxZnZ79
         Jk8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730723; x=1797335523;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
        b=hy7nNdtPqYfsmtWm2mUU82RXDxzFF5/VwWuRzh9PYEOKufzlktu23obKw7LIsrdWxo
         wdOtBAmXCihxWTwPTowDoUrcRHo8VB1JEOTK7kkjb8hDLzrzvX6w4n673ckDYFy1ay1V
         7bqZNTfjRaLjBbtP9jwO65ZcE8y4GAKiCqZRtTPm2R0BU5Vsxx8qzKYoNdZ/ZNuULZbO
         5u8xUGsSCB9VO8xseMBCP9sQUNLrVAwU7vURn7oKmoFu1lgGN6nVbtny+GJFB6PESKbM
         TNslpq2X5SrkJ377pCcoSWUeOwWizOLTMOBFy3bbW9FVBCEWFaXpxHNOqtpx+AV933VW
         l6+A==
X-Gm-Message-State: APuU4Z8+tuUwN+DaZZGy1XeGnoTkKl9fbmVvKp+RJhcVMKk6zl3rgAeN
	hr1JHBRpQ0uoHIUQEocAuzC/80pT2z2vd0zQtQtCixolis644YvSBf+NRKRY+iAdVtv8gJ4KoLY
	9+8zMDKJaElbimGQkGPt85K0R6UBeaW/iiHIyYd6BIez60evFDyInRd61UxdfL9m2P/zifKDctM
	ns8Ag=
X-Gm-Gg: AZFdTZcedwoe723m/M1iR0ZwIDN70oISzfl1QM62xg++2GMgessLL+A7DSArgs0xaCu
	fS6uEahfMqaD1+JGZBss64Sf4su+yLRvBM7KqrQk48CFVadvA+TSLG5NdInBKz3WloTMRbhQVQN
	BpS3PatZLlT8eBD5G6lC4zE1UqWbXgycbxsfoXPeC+czNFA18p6cenTEAi70XBjTKJYZsVT1uEo
	p/caeLn+bi+7YoZoIbnBiQ3IaTsu1PeUW5eXKoa+SUZShdfst4BtKJ++4zseJM3jOBIvRziY8l3
	6iurHuK3FkzYGR9Hk0WWzl6rgH49alhcBoPxMwE9vQks+n5+DmTftfqyVFlY8CqAlh0n8cOfeMi
	DM22GjUkKYsFk/sE/Op10kVUIxaVo7+9Skle5Xro46veW77R2BAUcz5SfCCQttw==
X-Received: by 2002:a05:620a:170c:b0:93c:a468:2db1 with SMTP id af79cd13be357-94a82dfe10fmr2016900185a.58.1796730722849;
        Tue, 08 Dec 2026 03:52:02 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:93c:a468:2db1 with SMTP id af79cd13be357-94a82dfe10fmr2016895485a.58.1796730721882;
        Tue, 08 Dec 2026 03:52:01 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bc9b05sm75349075e9.7.2026.12.08.03.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:00 -0800 (PST)
Date: Tue, 8 Dec 2026 12:51:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
Message-ID: <axfvXxSjVoWTMd2Z@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
 <sashiko-outbox-256134@kernel.org>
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
	protocol="application/pgp-signature"; boundary="gta6Z+v/F3r4z9aa"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256134@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfXxsxawP5phKJ9
 g8jmxAL98fydIXkQqOOM3HIYrCd6RqTfVis6ZWLcq0MAXfSwiXABvM4W4iLl1gVq7d4jGtmRLsI
 Oxk8myFWSu2yEKuG8wMaPnCVA8sX6FQshnkc5x7UII5qgmWh/9MJQ6irozN+nmUWuMP92+cxbA6
 ZagcfKaykRWmmBuU5d5vYdeUYb6AUAr+/5uBU2AhpKtind6eS1AM+z6Lk2gBoq4FA+23n1ufuha
 AgjrPMGSLgTHynKX92NJu2Gw6WCNk9K/0J7sMaLeWtUmIKkmXIr540Ua3eMt6KnvNqWkd49LG9n
 yn8p/BKTt9cAq/35HiqQO3JltbzBc+2cUvtA2joMUPI8UfHpxAk0FwxmCo9Do18uy4MkJ8P4eeC
 +Vlb1h3hxzK7zanpEDkpDf8l2zJrVJaK7SxeZrLFF1TOHMK9tLA/T+lMlybr70GYswVogc9vQNY
 EzNk+HuwQsFOSYjAAaQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17ef63 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=MwvK5VerqNQi11TaGBwA:9 a=wPNLvfGTeEIA:10
 a=LmQ4yvepnA1xovydcZ8A:9 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Q0GqNML1eDmHZgL6438VDhowZ4FTG3Jm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX5zdqw5oMkkbC
 43trbz6BwSom6jvTdJhSaBzHnFN1xLshWrOpMDipsaG0Sya60hTsr/hN0jMkgV6Hl991goulEj0
 h2qIjv2DEW6PvWFI4RrKHp8q62gFddI=
X-Proofpoint-GUID: Q0GqNML1eDmHZgL6438VDhowZ4FTG3Jm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040

--gta6Z+v/F3r4z9aa
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: VLAN RXC guards inert due to
>   stmmac_phylink_setup() workaround
> - [Low] net: stmmac: Fixes trailer cites wrong commit 4218647d4556
> --
>=20
> commit e3d5e27cbbc5b4d6acaf50524ce23c0bf6c5eda7
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> > net: stmmac: keep RXC running while accessing VLAN registers
> >
> > The DesignWare MAC needs the receive clock to be running when the VLAN
> > filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
> > MAC_VLAN_Tag) are accessed. The PHY may stop RXC during EEE LPI, so a
> > VLAN add or delete issued at that point can time out and leave the
> > hardware filter out of sync with the software VLAN state.
> >
> > The VLAN callbacks were left unguarded (with FIXME comments) because of
> > the assumption that they could not sleep. They are in fact invoked in
> > process context under RTNL - both vlan_vid_add()/vlan_vid_del() and the
> > NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO notifiers hold RTNL - so the
> > PHY RXC clock-stop can be blocked there with
> > phylink_rx_clk_stop_block()/unblock().
> >
> > Block clock-stop around the VLAN hash update, the per-VID filter
> > programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
> > from open/resume. Also hold a single block across the whole
> > stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes a=
re
> > covered, instead of the two narrow windows around the DMA reset and the
> > VLAN mode setup.
> >
> > Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE suppo=
rt")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> [Severity: Low]
> Does the Fixes tag point to the right commit?  4218647d4556 ("net: stmmac:
> convert to phylink managed EEE support") did not introduce PHY RXC clock-=
stop
> or the clock-stop guards modified here.
>=20
> phylink_rx_clk_stop_block() was added in ddf4bd3f7384 ("net: phylink: add
> functions to block/unblock rx clock stop"), and the stmmac guards and VLAN
> FIXME comments came from dd557266cf5f ("net: stmmac: block PHY RXC
> clock-stop").
>=20
> Pointing Fixes at that commit directs automated stable backports to kerne=
ls
> that lack those helpers and stmmac_vlan_restore(), which was added in
> bd7ad51253a7 ("net: stmmac: Fix VLAN HW state restore").  Should this cite
> dd557266cf5f ("net: stmmac: block PHY RXC clock-stop"), or drop Fixes?

ack, I will drop the Fixes tag in v2.

>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 3a00e4a01394f..ed60da4d33871 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_de=
vice *ndev, __be16 proto, u16 vid)
> >  	if (be16_to_cpu(proto) =3D=3D ETH_P_8021AD)
> >  		is_svlan =3D true;
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
>=20
> [ ... ]
>=20
> > @@ -7201,10 +7195,12 @@ static void stmmac_vlan_restore(struct stmmac_p=
riv *priv)
> >  	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
> >  		return;
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
> >  	if (priv->hw->num_vlan)
> >  		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
> > =20
> >  	stmmac_vlan_update(priv, priv->num_svlans);
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> >  }
>=20
> [Severity: Medium]
> Are the new phylink_rx_clk_stop_block() guards in the VLAN paths currently
> no-ops on the PHY?
>=20
> When CONFIG_VLAN_8021Q is enabled, __stmmac_dvr_probe() sets
> NETIF_F_HW_VLAN_CTAG_RX before stmmac_phylink_setup() runs, where the
> workaround from c171e679ee66 ("net: stmmac: Disable EEE RX clock stop when
> VLAN is enabled") is still in place:
>=20
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_phylink_setup() {
> 	...
> 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> 		config->eee_rx_clk_stop_enable =3D true;
> 	...
> }
>=20
> Because config->eee_rx_clk_stop_enable stays false whenever VLAN is enabl=
ed,
> phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() skip
> phy_eee_rx_clock_stop(), leaving EEE RX clock-stop permanently disabled a=
nd
> the VLAN timeouts described in the commit message unreachable.
>=20
> When CONFIG_VLAN_8021Q is disabled, the VLAN callbacks are unreachable and
> stmmac_vlan_restore() returns early.
>=20
> Should the stmmac_phylink_setup() workaround be removed once remaining
> RXC-dependent paths (such as stmmac_set_rxfh() and tc_config_knode()) are
> guarded, or should the commit message note that this change is preparator=
y?

This is a preliminary patch to remove NETIF_F_VLAN_FEATURES dependency. I w=
ill
make it clear in the commit message in v2.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc-=
clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D2

--gta6Z+v/F3r4z9aa
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxfvXwAKCRA6cBh0uS2t
rG+EAQCEbgq/V3Rwd+d5GB7BngPwtUF+b1PYsSS6xmdCTfe/dAEA29j3hBqBZhZA
DtoCjdQMWT5Yg/N0Pwx3WvSlONXlXgA=
=6T+i
-----END PGP SIGNATURE-----

--gta6Z+v/F3r4z9aa--
