Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679690;
	b=BT3gnwD6rucYbRdE9ulBx11NpKW1QiCLARAdkAQg7IpljJ1r9/sud3q/bbbD9HLPHmKd
	 lvxoS2o2lSssCMXMXz/opF+hCaEYkyudxd11CjSrzYdgp/lWi82qUJLtUlRohgw7/Q3Bv
	 cbx8gFM37nwoxlnkWUqJs9sVYuFyVYDNHvcbj7uB574QdwXBcwnnPmM+UdldjSu7gmOag
	 6A/3+KoLZt37SvjFwnH/xxNik2R5+RJa2uq3nPLCtlEr71qrH76qnr/rYqMnDqZj/B+tF
	 82/1m+Wuv9eO77SqhGWSDgylAOv8Jk6MILo4LHYm4aQiowma7dL1sQaqkkOciV4TsCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
	b=iqU1JGAun4u10g/Mlh0qpTKJT8nNdfTYRKOuafrWnrTKCOcO7qDsC4/2fiSTx30aRez2
	 VOymPCs0fR2n5WOpvd8fMJBcPo29Z4fLI9EK8FMo1QIFAz01n5ju4Ui1hxBgXVPBHN6qj
	 SfUO1WJGSL66ghOxaDdzBMJLxuiRwHdjL9W7nSuPCgEek+wSE5dYB2XeX8MHWPZGuI9Sl
	 V/MrpQWg/8D4l2SLELdrCNRNhqi/YIrw39fn/yPMwcXHXrKorPpGhHT0E6Rf8qMAB5y/Z
	 4m9fcjuFh10RT/vNiMSAHHCQ5LicnpTsjSWMhBdvZtsSGVqfZ7J9uDwNhvkmrl+gI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oex4w5m0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLb8EhmH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD06D606A334
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 11:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD06D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oex4w5m0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLb8EhmH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u6mm427394
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 11:28:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TJ49O6FgTfRWpYqdJZRK9st2
	/bxRRstAaoCks2021fA=; b=Oex4w5m0wS61y1a5KGJRV6yp9gIxgFw86WJGPHuU
	3NgirzXvMJrQAxikbZiJP78WU5W4W5+LQObkmDhuwEw9VuiG4+GScn40cbsWlXUl
	Z/De1znP+Bo++Qlsz7+WAtOBUpM4undTw1WwIv5HOweO5i183Pr6pFPvRIuoOlHM
	hDvHt1SAJf4u47PAp8OmfXbzjNbLlqwXL6+X/SrbwxPPGVeUYQw/sOyGF6KGZrAb
	dt+hiolTHi385o9lzko6f9rItwAb2jSsbbQWFVqRSWjOzJIDE+3LUZbFywI7be6I
	36whsvlGx44YBbb35VcT4UQxGxhM1Wlerp60heoInb8rcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 11:28:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so513853285a.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 03:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679688; x=1798284488; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
        b=fLb8EhmH+rple3ICt86Bk0uWj+S2+B3NaMsZ3NzhgFW0i/pr1ab8fKpFX5/OhC1lKM
         IZKBrf2PO1H5VypiBqQw6UA+OEGL3IBL2kA/HCd+w4/QSYAizgwS5JFSeypGWUxPIMSr
         E2uY6k3lp1MIWZtFDTmP4ikdNzv+dZqP3aDVYdaUzsgEuvMAG1aYFZwt73TsVSkP+Z2l
         TpD0nj8koSKoaCc53hxtw3ajJg0awGBX94bwOQsofaQaZvmFWhpIvQvrk+ZFbQb6MIA3
         JXpnv8mUBfoMLtpq3idWpZunhxn7GS0/cj5Aot9637h/Yek/kr0JgS+NcwZjUEZNIe+y
         46Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679688; x=1798284488;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
        b=r2fhfud72AUlqdMTosEO2MZRLyhP6xcDpKrFZ4PHAOdE1Cy/ARk/ev0yxJB6RZ4Fdx
         BDMzfudNC9CkHV+FQmreePXIlu3IhTt24xfmtOEqEIJ0rnuMHSN3P+U6uzx/gv+JkZvf
         hNsP91YNLOzZVAICh4UeHSA/dtvIi7/khJmloXeHr0/KHl2GiHJKKxej5KAP01362ilG
         8elLVD9b5HY9HtCysvQubOA54Zp4t9C1Bc004gPiWFg6X8JeLmfgSz1QkI8JVnyTwabe
         SnpqZWxUwgMXkq8SrKHaC4cBunEkMkIFtfQlhUSx5zd2VzRn0jxp8zVuaqsYSgc5w7eF
         oJAQ==
X-Gm-Message-State: AB4q+uFFqIEmFQ4TTnuHlmTDasbG8jttptPcjq+mUuybiahhYnArhgC/
	gikX5BiGpr8/PDWyVqW2NzUVlkfW63IFiwCP5ZlhK+yru1yhLkTBSTN9nNGA90KG7WFQWUofED4
	8sV4EVEXtjIVmhz1rRD85apUasMKWSOMq4WXiaR6bNwXTxcKLJm7nPLzqPOL1j7cW768BodEE8H
	Q7Qns=
X-Gm-Gg: AZFdTZf7J8T3S4VR6m2KLxTmL6RNjvfEfocRtiICSQ5jT7scnLFeB5pzOKhWeiM5Pms
	9wJ4FJ2hB3WtwNwSsy5bmghjisCPwxsNShWIV6QsdR7moypbBSwcDXpMh49gHlJHbCCrq6ho+Pg
	65bSf0KgqlB+oUFG2I9SRiD0d8sF+zlJmxMmIoOAUlqSzjtOvwB2/XLub8L1RTLsP1VmZbK16Cd
	IlNGWFjgJkJ0lOuBeomK3fv9VnABQyqpqQ+xq7LadAuFQkD2z6cC9tI6Dx1REuA2ZlRVRC6mzXq
	5YCQN8G9ikisHnCXMwjML7NDR5J/HnANx4jwzORMCmnl42qmzs3Gx4k0VrrcA71VJd7qC5m1OOT
	lha+wFsOmIXh8BIJZNpnsia89LxxsT1utaf3xZy+f5kWYZBxyeuKnmb2X5ixh4UzRpCFWi97XXA
	g=
X-Received: by 2002:a05:620a:444d:b0:94a:8bf:19b7 with SMTP id af79cd13be357-951dd5b5975mr232690885a.18.1797679687563;
        Sat, 19 Dec 2026 03:28:07 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:8bf:19b7 with SMTP id af79cd13be357-951dd5b5975mr232688185a.18.1797679686984;
        Sat, 19 Dec 2026 03:28:06 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm36168635e9.11.2026.12.19.03.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:28:05 -0800 (PST)
Date: Sat, 19 Dec 2026 12:28:05 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net-next v16 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <ayZqRXw1mXcqOPhc@lore-desk>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
 <sashiko-outbox-279323@kernel.org>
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
	protocol="application/pgp-signature"; boundary="bJBFd55lV1aCQaWq"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-279323@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6xNNUGPjN6kU
 Yyv7CJEGa3cB13tHkhTwo1sFSuj4Hu46KGGhbk13w5wskTF9bPJN9mzDvHnO5epB+p+UmVPTmKZ
 D/kYzsWdgMHvuG5ypBPOXiTHGjLCRTAOo2Ul6zZIlXTFqbFmlTOUZpdE7832gV5LtzDBBJkYFbO
 uqWwFYoqHpm0o65OW1qEHYeK8mEnHA1Mmz0boQrfn8H7ZMY1tuRJGpsBCaFDsEWD40eC4eKsLMt
 RUOQo0Vwb2msdhoJie8j8gQSv/USDGA5ptIl2p39BQ9TOFEQTLX0T/Y3yM0WHCwVbvkT2GBqxLK
 IYWsdbtTSBDM8XBzw78RYtK7MkRKoW6+Udezfpatcn/jWWzP3Mf1QLdyQKTiMFMDRKerDsdoKr1
 Me9ueY/7j5ztguPOkj1RzO4JTMc64klQd9go0NpTduJ5q8FG07SuY5M66e0HielObep8mSMmWFb
 m7q64d2sZv9X7eHUJhw==
X-Proofpoint-GUID: j2C7ymY1s_ZmZYmm-owm0xJ1dhjfWFeU
X-Proofpoint-ORIG-GUID: j2C7ymY1s_ZmZYmm-owm0xJ1dhjfWFeU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX8aqYnD4ztSQ9
 S8AdAF8J/8w/HYvdZYz1vIthIiGcN18A27PJu/+xocvioCswRKRrmySrixR2bvD4BV+PzlNXAmj
 4Nz7RT1zf7A1RZkGZeurIiuqWI9xXXI=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266a48 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=c92rfblmAAAA:8 a=ncE1Rs-Dgc7VscOV5zcA:9
 a=wPNLvfGTeEIA:10 a=7G028-OmyLRtBtgGf4cA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

--bJBFd55lV1aCQaWq
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: stmmac: missing TX descriptor length validation in
>   stmmac_xdp_xmit_xdpf()
> --
>=20
> commit 0a2642cb217086f09d6b3c1d5cbdb44096b4ab6d
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: rework stmmac_rx to support XDP rx multi-buff
>=20
> This commit reworks stmmac_rx() to accumulate all descriptors of a frame
> in an xdp_buff before running the XDP program and building the skb with
> xdp_build_skb_from_buff(), enabling XDP multi-buffer receive support.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 602fbc6e3e578..e968e07777624 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -2352,6 +2350,10 @@ static int __alloc_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  		goto err_free_buf_pool;
> >  	}
> > =20
> > +	rx_q->queue_index =3D queue;
> > +	rx_q->priv_data =3D priv;
> > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > +
> >  	if (priv->extend_desc)
> >  		rx_q->dma_erx =3D addr;
> >  	else
> > @@ -2363,7 +2365,8 @@ static int __alloc_dma_rx_desc_resources(struct s=
tmmac_priv *priv,
> >  	else
> >  		napi_id =3D ch->rx_napi.napi_id;
> > =20
> > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> > +				 rx_q->napi_skb_frag_size);
> >  	if (ret) {
> >  		netdev_err(priv->dev, "Failed to register xdp rxq info\n");
> >  		goto err_free_dma;
>=20
> [Severity: Medium]
> As reported by Willem de Bruijn on v14 [1], can registering
> rx_q->napi_skb_frag_size uncapped allow XDP_TX to overflow hardware TX
> descriptor length fields in stmmac_xdp_xmit_xdpf()?
>=20
> Because stmmac_rx() attaches buf->sec_page at offset 0,
> bpf_xdp_adjust_tail() can grow it to the full frag_size (16384 bytes on
> 16K-page kernels).  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment and
> total lengths to stmmac_prepare_tx_desc() without bounds checks.
>=20
> On GMAC4 and XGMAC cores, dwmac4_rd_prepare_tx_desc() and
> dwxgmac2_prepare_tx_desc() mask segment length to 14 bits (wrapping
> 16384 to 0) and total frame length to 15 bits (max 32767), causing
> truncated frames or TX DMA errors.
>=20
> On legacy normal or enhanced descriptor cores in ring mode, segments
> over 2047 or 4096 bytes also program BUFFER2_SIZE even though
> stmmac_xdp_xmit_xdpf() never sets des3, causing DMA reads from address 0
> or stale des3 addresses.

The reported issue is fixed in the following patch:
https://patchwork.kernel.org/project/netdevbpf/patch/20261215-stmmac_xdp_tx=
_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com/

Regards,
Lorenzo

>=20
> [1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261218-stmmac-rx-m=
b-v16-0-7b4c8bcc18c3@oss.qualcomm.com?part=3D5

--bJBFd55lV1aCQaWq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZqRQAKCRA6cBh0uS2t
rFtAAP9ssDACOJSUhVHfp8Ki9/WsIGbLwoWa1B+FsVRSJL/FOAEAy9UnvHJI4aDk
aXvkrhWNV831BtDMAr3J18kBzrMR3wk=
=Ge9W
-----END PGP SIGNATURE-----

--bJBFd55lV1aCQaWq--
