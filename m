Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430956;
	b=ihahYDi+Tq8HACu8zmP03suYv1xjpzyrS5y/Wo9CLK5J3Q0pt1SmwCEutCKlQOTZsc9u
	 3yfgUd3Wr1knB+Gm4ekShemUN3+en4MoSZBqVvcTIL35sjhtIppUkqHvWVdxVVnhU8Ppd
	 pXO4Zdz2vgmAm0CBq1nNN+H0g5eDRgm5u5f1Gy3oqMEAAQSSScg63qudlS32qPEeDL6aI
	 ElQrEwd9DQ91G1DR/nMU+W1u5zwkDHGJqyQWTHkahJbl6lewsIG7CHE2lx76ZYznMw2ui
	 47OiArSszrKpW+nxyTrVQvh3R1NkdTf4P1on5jbpTw5FXDXPD0ZbdxtPIUblciBztkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
	b=cJvmWPanDjCQqFjuXLp4vfBxMELZnp4ZtgOOzgnVV422iE4xmwITWd9GVARgqFECtGFS
	 0qMhn8ebg1FPWLsI3fA2WGmqIjrF7Zl0pBh72RD9c5Exv3NJGCKnCvUEFhwtT/Q5NDaeF
	 jhYs9kOqTBIQU8Z9BpUop5qyBnWY+Nu5xcMTuB04ghe8bAHHSFAcfD6JOuVRW0MhSh45c
	 juTbtCYIbxRyEoAc+SADihOr/rKL42nNNmlljnF22etTzmHfhc3/LHQLEMwUgrbSnPkOs
	 +SNLVb4m6fQSer7G/V6E6ra49oSFVnqsoj6D/lPdzBxuboQCm9BI5dSbTDaXLkkefBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8HnnUgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfphosyN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A1C606A329
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8HnnUgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfphosyN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5ac3380507
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4xhimgnmVXc/P6V5kpt3WUCf
	vlQgAdEpNvl+l1ukNqs=; b=K8HnnUgECrXwRFJqMpKDKALDWTXevQss9MasZak+
	JKDGpfB/TNeAgOaUs9XKrH/3FWMKlIDIO9J4jpw2wuCLWetwahbisukAHmHqMS7c
	l7ZW58A37DmHgY/u0Z0ldEeHAR15BmCL38Th3YRAV8HPS6zuOPYDfCHhyu5yvTJs
	Sb5CucMujfSrRB17rToIAJAx/g6624Qw/FonCa/W+5orIYtpjz2fO1gYyBszi7qY
	vghfluzW5pVFMWXTQZ6VCdUtUk51IjHQVBdTo0vr6sOXcXHbml5Khb52h8giloOj
	oz0943AP+VqwGt1uBNlYRnKy+NUgD11Xy7ZOPEDUlTEUdQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9gj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db3623d63cso341531137.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430954; x=1798035754; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
        b=SfphosyNgcc2APqBGjyNizviCdnvG+1bqunved84UGYWxYCRbtVtR23SudrnPQaYXk
         SB0kYwcwyFcr9FZQWu5hKGRaJhiNOayawn2Bs1903HZr/m0DDA8DFmmsw94cyXfizIa9
         +Fy3Vvz4kejmFTCKYeoIt4tXFsrXDph40IEq+pA9MKp/VeDgKGq/AnjKnbBhbDhDp2pH
         TYTAMaCl/TL6kP2RDkKAQEipa7B7ahKaG5BUVrxSEUI9T2Ga2EFDZrQ1XPBc60L+xykp
         46ejE9VyYIBtf+4FNKFv7LAkqPyYTPnWHWrFVtuOqCakTjgvY6qkae5AmIjXgLNetQ7F
         5+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430954; x=1798035754;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
        b=iJBOo/yq0dUZ2zas2cKbLN06Ga5ceIJPYzWgTm4tHwSb4/D/yqwxSttu/2Nxq91R9O
         KAuuoe7lHu0H+MzwS0/uOtBkzsHFyag8ZBW/xcCEjidxKZvDZfvK35BEjXv0e0IDLhF2
         Uw+Y9DnWTa3WqxfQPMEOs8x9AA7Lg1R9ZqQg3n+v5nPU03gyj8/zuSyFaAxjc7EhPz8u
         AeLG+RoyRsTsn6GIysBb9Rd0xl9XpkYFma7jBRBO+VBYgqGiXerMeI52GfGDX4oLA7pY
         Y8lgww+FsjLEIxvXUGd4wTW/XzY89mvww5okv6JU0vNG4vLmQKh8zW7aCKVo9a+bMmqV
         GdUA==
X-Gm-Message-State: AB4q+uEhcr0P9jYwra7t7KHV72T64fG3HPhzl8YaULGNo5MJFS8Sk2Hz
	BCjWP+cjmAFVH0bQNpG8+6cvB36XPg9MOy7xikAYZnmm1uvE4MEI6UXa4WTBsfhl8GtJf+pX4HY
	O3VsL+B4M+wCFUuKvK86tIBfbhEs4/JjESPZFw+Qc+Uljqv1s6nT5lzqSiZ+s1MGBD0+kc7q75+
	gbYWE=
X-Gm-Gg: AZFdTZf6zvxsSWz1Djij2f0Ubdx1z+T/WijmVHvNDMg4XlfU8oP4O9FmpZn7+BuaR4n
	KJ7N3NRn97LIBpJhf/GtZfpcHBCdLu0jr2wEkjCsZquBQAaiCxmk7udv33M8irH0eTZ8Q+ncU4C
	Nqwi1hmeXm3mwCDa2bsUW4XE650YUsvstl6TWnC6KDGiWMRyjkycP/6NOwXaEI6uw+a/c7UbCWH
	ainEc4cDK+Ha5fLilClVE3UlmSQFhpj5vp1lvzkk498CeVR1EQXZZcb+/CgqsLErjLQswd09GLt
	TAwhSFWH9eImWClRRsPAxH/4bKz0IZmCLdk6A/cCQ1W3xJ6lMu6XnZH5DNUc7sZGfieLbZvHNh+
	yy9Hifl7v6H4+UFWzG52WBO+X/TUhQWrmQmCq1OClkHLg+faJ8mgkGCSLqxNDvFuLm9JLYkkMo5
	Q=
X-Received: by 2002:a05:6102:8492:20b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7dbd02f2ce0mr928488137.6.1797430954121;
        Wed, 16 Dec 2026 06:22:34 -0800 (PST)
X-Received: by 2002:a05:6102:8492:20b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7dbd02f2ce0mr928455137.6.1797430953453;
        Wed, 16 Dec 2026 06:22:33 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm308898145e9.4.2026.12.16.06.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:22:32 -0800 (PST)
Date: Wed, 16 Dec 2026 15:22:31 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
Message-ID: <ayKep3HbFS-o5zVy@lore-desk>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
 <sashiko-outbox-272787@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Ey9nzo5rM/B1P7b+"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272787@kernel.org>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b229eab cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=DxBS9o9eeUso3f8Qh0kA:9 a=wPNLvfGTeEIA:10
 a=p7cP5u95waP4cGytxD8A:9 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: ZQtitI7nz4tiuSmTHqj-ckZocpTV22Y4
X-Proofpoint-GUID: ZQtitI7nz4tiuSmTHqj-ckZocpTV22Y4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+57GxavI+rdA
 MaOtBj6+BETPetdY4J4Mv/ri4JF+6EKlAFvRRdmmRaoICzy6ITln/o3eMHQhLNwZyuR8Rw40tMS
 AfDg1ps89YkvaeX3wFwyzA2xpfkKmD8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX7BlUT+uZS+Kr
 VF/eKbQym0bSPaOLw/HM6OpQHfygdIumawcDFMckVzX6UMA+wYLhVz0FpTFqbVf/hItk5UO1N7x
 ThTijjG8iiqLFQfWQXhcZQZ5bNP4FPi696xLALrmadHb04Bu7dIBvEcJGeILzKA4Wcbcp2wB17o
 PdgTmPCuoDBJ8sr6crAlbVMChzt4/kebji7yzxcDfjjovhpHqoJLRFFUyBP5JgUrZm7YvhJ9sob
 fcBj57Phgow1tJ/3wrY2S2bxH8xMUF6iYqHI+sn0hJjCZ5/BRK7jFG1/TzSporC9VU0/hbgHzTP
 a3g1IKkdr36KPJ1kJnvJHDJGd65shUZ5XHV+BfW8IzTZqJPZmiMRORfIggmuUjApeHDnGEAu/T6
 QXHSVyxi5MnZMhdH3H0usXYMUlm4f05GpMQYwzytLGFwx4LK5Y5Yain1Srr3vVPLNlGO1UHo4Qb
 zsJbtIcxS+sKGxZvXng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

--Ey9nzo5rM/B1P7b+
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: stmmac: stmmac_hw_setup() returns stale non-zero ret on
>   success
> --
>=20
> commit 9a8a594b18f463188717b0685df32087703c955e
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: keep RXC running while accessing VLAN registers
>=20
> This commit keeps the PHY receive clock running across the entire
> stmmac_hw_setup() path and around the VLAN filter add, kill, and restore
> callbacks.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 38d34d6d47d87..951ff618d1a90 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *d=
ev)
> > =20
> >  	/* Start the ball rolling... */
> >  	stmmac_start_all_dma(priv);
> > -
> > -	phylink_rx_clk_stop_block(priv->phylink);
> >  	stmmac_set_hw_vlan_mode(priv, priv->hw);
> > +clk_unblock:
> >  	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> > -	return 0;
> > +	return ret;
> >  }
>=20
> [Severity: Low]
> Can stmmac_hw_setup() now return 1 instead of 0 on success?
>=20
> Earlier in stmmac_hw_setup(), ret is overwritten by
> stmmac_rx_ipc(priv, priv->hw), which returns 1 when RX IPC checksum offlo=
ad
> is enabled (for example in dwmac4_rx_ipc_enable()), and ret is never reset
> to 0 before reaching clk_unblock.
>=20
> Current callers (__stmmac_open() and stmmac_resume()) check ret < 0 so th=
is
> is masked today, but it breaks the 0-on-success return contract for any
> caller checking if (ret).  Setting ret =3D 0 before clk_unblock or using a
> separate variable for stmmac_rx_ipc() would preserve the 0 return value.

I do not think this is a real issue since, as pointed out by sashiko,
__stmmac_open() and stmmac_resume() just assume negative error values from
stmmac_hw_setup().

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261215-stmmac-rxc-=
clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com?part=3D3

--Ey9nzo5rM/B1P7b+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKepwAKCRA6cBh0uS2t
rP/EAQDZwc61s3bUEAcjfDqATKhEacYCkHbSGHUXXhxHylkozgD9EK931v66e8u0
jW3rrzG5nhshAWN4QioPBXQLrNITEQc=
=0vC7
-----END PGP SIGNATURE-----

--Ey9nzo5rM/B1P7b+--
