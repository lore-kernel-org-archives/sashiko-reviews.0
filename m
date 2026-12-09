Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785475;
	b=zDKW43COMz22BOUHjMCyb3w1TE02winNqX6KjVPk/o0k1K7YTF57oomh4/tythRWGpV0
	 IxGyl26LZkJuZ/Prg8HrNKFgQTEOG9UybPDqO2DNnhWFlyI2kKbZoLarV9jS4Z/kiGODV
	 /ZkRlZ5Pym2iiIbz/cWZck0ThaFWahsrv8hf6VSc5BtgE9G2N1Blh8GPjSjv2xV+o8Dvq
	 g+535k940Vh/+/acjx/s5TmooN4oGXbPOTjnI+tLHntp5mGfQiabW3MZ6CGs7ew/x04Te
	 dYFjF5zVzz+B0cPnkQboi9NKLBcXWsxg82H7W9DSYVHDfYM4/U3RGwqL7ZifyPKmm8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
	b=YMRXPRQy3/a0Lsc3Qi9bRsRyz4+N2guj72IzeYBLxI/2bkTeet7gzT2ImSFVASXukJtQ
	 GXiw4tBmFqiCEA1E0aCSNdpBHyt0L+EozJ47hqy0HooRUmRszxdZTscNiqV8pcrQqiso1
	 t+cYtU0fpbhV6qsC5Bb2DszBbMMpkgPinA13jYqWAss27IWmiB/6EP6p9zQGlx5APdlc0
	 vxdAIpXwzVZEHxrYmnA5Hl1c44hIdXG1C/yL4o80slEHygF6F2BpZ7OBotkHS656o/af+
	 7ZccNc/5CE3rLran+b90L3kbogdbYnsClsyo9bXN//P7l1s9ZYSWWP0jz93qChhgxwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Esp1nL92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F89E606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 03:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F89E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Esp1nL92
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkC2B3770060
	for <sashiko-reviews@lists.linux.dev>; Wed, 9 Dec 2026 03:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=; b=mYnHlFoWYJMAFEpM
	lvtivqHx4gXA/Im0JFjPoRKq4APvkt/FLocsWPCbOboyUmU1MY47NvSn4k9/5hdY
	/U4ESkU7glRQu9t5K6lFOa20BgBfBgqSPDng0o1BO2TwXmr/hUxSfqbD6yG5aVwU
	TrdbsEd6t2cANBI5xpQ3Ej+reKTILEhGTZHF6DDrod6hALqL9U1jtgF8ujcZg6J1
	e/yXqguW/t3OZK1Lh95AoztuYOOvGoMJKUkzVpXsBLiUE8feQXnaWQlTcoVXaAIM
	PhepVTRgPadLvapRvkCZ1zZzKqb+M4DRVxyetdC0O8x9xhMC4l0Len1Bqb8ePH4r
	57LVrA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres9c7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:04:34 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c0efb7b97so938864d50.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 19:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785473; cv=none;
        d=google.com; s=arc-20260327;
        b=jkoRrawAeHXMF/tR3/uekFbVz/PM0ioZcRgHW+B6S/J/N3xrbk+Qljq/JMdSR+mg8B
         ifgHHAqsiAL6nb/q45CrZ0GAu7pq0aLJBVJ7QJXTPf9Wj2D4YI4gw/jRU2Ps4orOAp1v
         GRD72t6YpaGEkhkwgD3fM5Uus7JNcC2DfXbeFVeLguRVpLRN5QVi0I2CFXyO/tUcgCw2
         BTavl8jQag8IbKMArxt06pg5FM6a13dCa7Wms3jFkrC1LYjHTKBkLI+ulwAVLQK2p7Lp
         76sdrzNv2GMtlbMGWGnXCVl18eWP0OxSHxAVpU6QlrwazQUenewA/tb3WTMccV6y/2Kw
         t0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=bWpJ8VYJGs8XZJmUr840pjV/RNWY6eL46khLVX25dFGaClksk3XV2ryFvAjZrup/kr
         YQ1NNs1+IrOY9CdB4rxX4AYsZMwI5njo3jQfca8SKH44TBPzqM4QCV6Br308qX44iQq7
         ddZf70qK12jgimrXb/wRR5CD0eEgxJ7MyM3BWTCdPXKzcYcEiKU1ghphq7nM7nXphP2R
         8p2+eEyUGiJpe2tNN08m+MLgjOfyg7XqOnBo3Us2QxL+ut/Oktzvi3ZfUz0oxLvn7pxb
         TgnB/JRAstP8OVUEjLK97Q5NvA0Hx56RkQ1DKrjAuYRf0EpQq7u3CBRlCFLenYEpx/qi
         xUmw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785473; x=1797390273; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=Esp1nL92l1OtP8vPvxoo0coRMY8B7Tm4QtjimiPBrX2l7kHRmmiSjxsBlZrDSBlq5n
         Z4EKTRw9WwnQE+TKDp8OCXJyumV2+zb5jrkpqCotf+xO8EOtBXZbw0/AmefYjYyz0S3R
         3RkOHTvAxDDCNJb3zXYwucb4ULV1GpXAkny/fVCrXA9tRJkzjVoQOoZWZIwgHfy0Q1Um
         eRqnJk4PGHlt48nLwjY0SoIxYYRLij7z2Y2FMtAxKbuYgxyqxcLpH6L9pQOn1bMMKmwB
         e2V7g3YKTFMI+cDA6OrTTJTor6otG5SoX3MM/iiRgCJlbp1ubOpuTcb/IqpY8YeEHxsF
         2EKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785473; x=1797390273;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=BM5Nbbcb7HSmzNSYYs3DuY0+lKK8owYOKijcRUCofjheP9SZquaucpnKUs+v+Cb3Ln
         Ike9kI+EKNizaQUtUx/sKZhZXJXaET7g0FGveXrkwClhBHe7tOwwOxlhjCywNWqVEFok
         TJDZM+ULDv93s8LZcBtk9JdNpIQx404boEoa5nadZtb6Qf+KQ3yWh5x1geNJIVJDdP1+
         z6CXfwKjTzRJJItX1ny+6V/25p+/rF94ZF0mHyg+cFYh4ezIVu2tikEz4hq2nGx+YsTb
         Wv80Ic9pXbA579MA7Ch2cHDu2zxgd+wgKv5AnRz+EOKnZX9hDCotby4ExgVuXQ0hRijn
         RdYw==
X-Gm-Message-State: AB4q+uGrLswsxWnnHV8gRMr6fz/D/pz0mQyNH84aVfai80cnKRVCCbNw
	Oy3VvCzvOJHzgXeP9K8bWUQhaWyoV/S+6df4FGFER2ceaqqR1U/83RyChl4Ln3jvMxPxQdbgRru
	HOXm+6q50y7n1InAWfYcRFQaZgzsSYSniTxepseC93GIU9SBbNBze6K0otpO11czkyUnb5VGgxO
	lHyylBFrlvnAVKt9vxDiqv1en0A1Vr+QSH2+SCkYma01oFzMsoqvj/tX3f
X-Gm-Gg: AZFdTZdYshOjjKt9JxZxS3gl9vspeSjjBIlCoVrAHUss7NMkgqbcTrCa/KyjseT1sKK
	YmGxzW4557yMuPfh4G3YNzldr1z7VZ4Xk41MXnlhbQrCEihTrFmd0F573C8qHX8R+tp44QuGz2v
	3ryzC5rOk2Y140NNfmPtxwuD7mJBOrdhKo9UHt4eLRWPkUNbbelU0S5CZMPg==
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id 956f58d0204a3-6802daded0bmr238888d50.87.1796785472955;
        Tue, 08 Dec 2026 19:04:32 -0800 (PST)
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-6802daded0bmr238884d50.87.1796785472522; Tue, 08 Dec 2026
 19:04:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <sashiko-outbox-256423@kernel.org>
In-Reply-To: <sashiko-outbox-256423@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pAiMD6iKKVJA5Ls4MCzI6j7flB27PQmLNRCPo0f2FBqHehLWaiC4AiM-o
Message-ID: <CAPTcHHS7adzbmHY5KZV5nn6UC29xseOoHniHHFf8vN1pHk_vng@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX7Dq1/RVGdhJx
 uFTpHztnHAW85y24eCFOFmj6aKYMtCEmwZRXIDK+nIJ3F/0t9p10aNZ6xDY3atRAwHnRR0bzJB+
 yhzHz1H5/oKztNx2tuEE1MXDuY2EutQ=
X-Proofpoint-ORIG-GUID: ac-1JZZ_TGJZMzeTbKubXjowiZHvoO-0
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18c542 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=M6qmq5F0La7KW_WvLhQA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfXweKOOORJn5tu
 Yw4BxsOaA8i8k7Lo8xRr02HK96o6xBzDKYli51TKrg+Y2D+9bysX7M5LXwHoTi8SNJQeZoHtWry
 /xIlCdicC1Prj3zO8MBiLgRJPALKNK5+ztneARi0GX8Z/6m/Efc60eF/KZDB3oLQKH7EWQsBFVI
 F0OWzrgXs4k+Gvvo0TSpzlvrdzYu8X9I2L2wU98OjjMSsClvFctBOCDlF/SPQHDbV0KzUxVy0oz
 cO/FHAGldqGWjgJL1y4U+/AZkK4BFZmJKa5ZQBsASUF9zHw4w+7XvcVTOgb/x3mw3rRWnwfWg0i
 P11m6mKZUjAvTk9e+jMRFbUovqi2j2j41I7EvK3CkTLLjEtM+grgqnNV2/hSJWcPUANGoNlXeXx
 dUTo2CqvlWvAA5FCB5ESaPz8hzxusHEXGJEVAjn4XcfDbejM51nvdS+77pfUJXZYyWXrU9jnKHI
 kJlnuxk7uxeZPjxwJtQ==
X-Proofpoint-GUID: ac-1JZZ_TGJZMzeTbKubXjowiZHvoO-0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090008

On Tue, Dec 8, 2026 at 8:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] net: stmmac: qcom-ethqos: Fixes tag cites wrong commit
>   5c2215167d12
> - [Low] net: stmmac: qcom-ethqos: commit message cites wrong loopback
>   clear path
> - [Low] net: stmmac: qcom-ethqos: redundant core_type check in
>   qcom_ethqos_probe()
> - [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
>   qcom_ethqos_dma_reset()
> --
>
> commit 41f78021eb0a32b97cfebfe0f7e09c485a4969d9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety erro=
r
> >
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> [Severity: Low]
> Is this description of how loopback is cleared still accurate?
>
> ethqos_fix_mac_speed() no longer exists, and neither
> ethqos_fix_mac_speed_rgmii() nor ethqos_fix_mac_speed_sgmii() touches SGM=
II
> loopback.  Since 834c72ca306c ("net: stmmac: qcom-ethqos: move loopback
> disable to .mac_finish()"), loopback is cleared in ethqos_mac_finish_serd=
es()
> via plat_dat->mac_finish rather than on link-up.
>
Agree, the description should be updated based on the latest upstream code.

> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Does the Fixes tag cite the right commit?  5c2215167d12 ("net: stmmac: Ad=
d
> driver support for common safety IRQ") only added common safety IRQ handl=
ing
> without touching dwmac-qcom-ethqos.c, and qcom_ethqos_set_sgmii_loopback(=
)
> did not exist there, which would break automated stable backports.
>
> Should this cite 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII
> loopback during DMA reset on sa8775p-ride-r3") instead?
>
Correct, should update to 3c466d6537b9 to avoid backports failures.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..e1c8451d5371d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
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
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
>
> [Severity: Low]
> Can this use stmmac_do_callback(priv, dma, reset, priv->ioaddr) instead o=
f
> dereferencing priv->hw->dma->reset directly?  That matches stmmac_reset()=
 in
> hwif.c and also checks priv->hw->dma for NULL.
>
Agree, this is more safe.

> [ ... ]
>
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
>
> [Severity: Low]
> Is this core_type check needed?  qcom_ethqos_probe() unconditionally sets
> plat_dat->core_type =3D DWMAC_CORE_GMAC4 earlier in the same function, so
> plat_dat->fix_soc_reset can be assigned unconditionally.
>
Actually this is based on the considration that later we will have
changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type can have different value based on the
configuration, so this check(plat_dat->core_type =3D DWMAC_CORE_GMAC4)
will be needed.
But it's fine to remove this check from this patch and leave it to the
later patch.

pw-bot: cr

Best Regards,
Hongmei Xu
