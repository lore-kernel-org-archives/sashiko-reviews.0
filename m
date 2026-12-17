Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500753;
	b=jqzMpLYDbAPtJ0/E5vipkCcymCEJnbJFcGQ1STF0659buDtwLg+YODiSxsR9j97OEA1T
	 s8WQ5HUfRjdB4VoPfnFb3E7rsyhleQVk25B4c4Joyawlf3Aqa3zYuB5VVi73ytH0/dcnv
	 G66yqZFUFKhvgxCBiPuRqoB3SxXnuSB3Covm1+4dwpSD7LF6cIoFg+/tCKLNTkQNddupu
	 Fl7BplAk/2l+YL2lNd9mzSljlfulxflB13tCgAoMwtDTmUGKcZMU0kODoS6AjAba0toeB
	 92lS4h4pLDwnNmYeRX5oR2axgV5fL9SDdZuggMS1V9PCSTXFN+zQJTvhGXNlfAeV1FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
	b=FDRmsVJGysBDRrpNe2me7xec6xA4d5DtbCVzeeGygBSFCiIImqwJtcSY0/+wcuHcmDR0
	 lkl5ntIhuW9DbXeD4IV5dS0Db9s32i9D1rQinqtucdmM+LB/eRfEwNUxXKoJ29oZv4qBF
	 bW8KqrnvJgJWwUMUGcgRgEO8JwNgFqbbPZfkpZrRKplwOnHv034WghmbdYkN33IQaydBb
	 duKXNpAUSg9716OLpEwsaX2MKiJz4mnb8NkCLSrR2iGQYatHG0HJ+rJg7khjUJuq224Ad
	 /SLmKbPI/S03sJBGygAF5qB8v+p1F/I3LInXDt3plhJOGxVCoR6cmA55PfIxl7L1gZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzc51QYh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixx4GMP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4254E606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4254E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzc51QYh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixx4GMP+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkKP1417597
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:45:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=; b=Rzc51QYhwDMMRA87
	ylMlxT0iE3Dm5EJUljz7l9BFRJh9xmb0DJs4YeGf8wrc77xyIGPaYBEmoSZpf9H2
	tqpvDxzJZaZfsBFPtk+bNY0oOlNgAAuzX8Tl+AsF9hBpr1UxNFXVIMD1RpHrH4VQ
	DQg+EQnyGSbC7HIF5SXj8b55CXvNMpOoCtuYfGd5b8QKm9xVKgmPgVIsh+tVRNAQ
	5HFv/K6hIbaUF18dOWsvmvcVDmKV5rgTKhHid1vOmFKPRJThV/VIK5Z3XNCc4SRq
	qEQ08uUP+/42MOuWODTFiPsY6O0NDMoIo/irF5DxYb74ZsuOP9PBEbRrvC8WATid
	lAOr7A==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxryaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:45:51 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680abe4d6d7so807485d50.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:45:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500750; cv=none;
        d=google.com; s=arc-20260327;
        b=g88PhR6hbCZNKQO+YVVpNEaWJJsfdw28XbjTcKsteZJBieCJ4YdOAsbEF8kp3dLjls
         dnvbji+DohLHwaIaQ9P3A0i+CEHEgFXlUkgpXBzSWpQphv/ojqX3rbQv9UR61pg/pKCQ
         Q6dLEBfH2C4yLwscBocH7FqwpPouUZyZU4q+1cNN3IGb0iw9P/BMMiwoQZa2e1Z1165E
         S8lmUv/tCLHA83fBH9U0TWJDQuEObNqW9yBuv3WbKBF3CVDBhkov2JS3BUKEhDTr2Zn4
         9jhnIql1ymtot7PMdntfHQWE0iRoHV6NZuEJKyz+8Y8PnL5lpw5omjRGsbhBmUfGB2Rg
         ZDFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=mGKI2KqA/BLR5n6Gmhhi4ztx/iszsj4VVsvQkeLJj1rZqwSc4FsyZpN8gp1PkgH8jW
         2sRQTl6eaASTgBj7XPQFzo/fbIoQGQpdqFJ7s02wb/SnEAzsuZjhVQ0iQ6ps4q+z2kMd
         EPBo2i5n9IwwUGAqMNnAC7h3nNJVlHXXkMB8PttY1lVbZnB4MaWnfbHoYST0urzAFA5A
         BN8WsYQeoNT65LvFDi6Yv7uXeW2YJ0QtVcTb9j6Sfo0zjH9LiJK0TVVyEuIH2jX25bG0
         ZUPLUBdhzBVqOVjqLLu4xDutiWt7F0cBnHs7SQzQ/1Z7MM7rb/8dZrldVGPA2s+SD+/2
         OqFA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500750; x=1798105550; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        b=Ixx4GMP+dCLiwdi+sMm/LE2VVVl/+ldhKkcbyDF5Cx+PnzqQR2c7JgPlYcIdBV3hes
         wl1DPflcDSAjBgsWOd6iz301LzANeHrWBIFwZUjIU+PAOhyRCM2gyRjsOchmDIaaj1Ae
         p909WkW2dymeBxyQMU9NGuGssp9igf7iLb/shQ6Zxywul5d1j/1Uh4pLKcrcsALSmEPW
         nYKrBqKXomM9RslAVa/w9U+/cMNnWoQyoFDXdta1LaK/qggyUHvDCvO1O+YL3wsOmcC+
         SoeAZY/HZXhIsR5OnQ/BqUqV9ry2MhetRWzVSTYmBw5HDjgfv193rFlN6y870F3LK7vH
         qZAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500750; x=1798105550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        b=BcDFlJa0BPVYC0Iq/kLs5XGscefA6hpDuL+oYrLGXTZz7TuMNcI+Ye/YE3iMaEqGOn
         I+LUI/Bh8Gz3KqAxEHSZ67hZZ+f3lraLa12VK9pKDovBYr22d5gylAgMi6YUJiBRf2oU
         DOeXrH/xFwZrx2uvxnMMbbj9LQ0JugihVQ/XXsW2S3+ALBgtfnkrC/okYs1xUuZfk0rs
         dBRDlkRGls0zTohviKnG1qqLpNm+khWLxJ4LNh0RnMo8s7IfaQjW7MviqOQkgAzxvWUK
         wES9wREr5lVi/ICvf1vXZ8dsV81yhZo8OUOEJBmPcULUv5idzuhKmb3DNj4VZoPh+Hi/
         tYMQ==
X-Gm-Message-State: AB4q+uE+suNtSiMIujLfFjlKrKg7ljcPNyx0aFjJb5YiDHrSinoxbmYh
	036qc53xZfGEIGO03EK1uxMFhO7slMjSOxz8flxKgESinE2T+/xl2Q39cSPYmqOb6RFavY3toU4
	H37t6GtoGrR2d8qUsc7l+W3EVuN9WuktD63ouZ/Bgwx8H6Ho6+CG3IVc/Ca7m1rh84jMWUJvoe3
	lOPAXcdguKmGxiKPTAL2CrGsRh9L9ibZfWgbY2hbWiUah7xRPFmiXoqg==
X-Gm-Gg: AZFdTZf6Ujlj8v8+EnqFs5x3Y/Khs9V0eN0nT1eOR+5H9sS4dB+H8ov8YVIVs3vf5qC
	vl3dZH9ReLrSmHE3JK3wRL5nJAewwOwAbdKpTM1AazI/nZ0ONO+yX8vxdfvbHoZLpYLQfX0JHNj
	IVP5eP78Ty6XTMBQmWHk+Wpm8beTSxvifeeHo+ImBUgpoNuxacGRBGgbTvQrNV6U2JjQTU
X-Received: by 2002:a05:690e:c84:b0:680:2dbf:4f0 with SMTP id 956f58d0204a3-680bd3f2de7mr418323d50.1.1797500749534;
        Thu, 17 Dec 2026 01:45:49 -0800 (PST)
X-Received: by 2002:a05:690e:c84:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-680bd3f2de7mr418317d50.1.1797500748822; Thu, 17 Dec 2026
 01:45:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-2-29d639b506a1@oss.qualcomm.com> <sashiko-outbox-274612@kernel.org>
In-Reply-To: <sashiko-outbox-274612@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:45:36 +0800
X-Gm-Features: Aa3M54o3SdMIlGPEVsiqKy90GMIREZXP7eejcS9FQwlpGnUpP5YfgY3LQ2UocIY
Message-ID: <CAPTcHHS1PQYW1mu4HKYFFxWLMw1NPUGHSkYZWz-=GzJ2vt3byw@mail.gmail.com>
Subject: Re: [PATCH net v5 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23af4f cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=HK5IrV070X6ZHfZGPgAA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: MGLWpLxMz8JozTluh081TI-w84bC-owV
X-Proofpoint-GUID: MGLWpLxMz8JozTluh081TI-w84bC-owV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX5Pb+iYawSe2w
 /pwwmO1wVmtPENUvrTfMUxCY9u9fAq28btkKlrpdiT34s38rCHaD6jxDcnfxUkmP82m7aBq2NVz
 UVuG2PSCc5HFvDgvT3dhtzBt/T3Jth1P68wwoCQSYi59x8XafnNlGmz/GHLPz06fxIgPf6Q+EV6
 hEHx4FG8g1T6izz3ExjwdU1PwG8PabYup5milsjyqzlJg/LLw9RC5E0Fylg2sIBTWxRMWvq5tVV
 PyD7c4vRIeGhtKg/3+qjVnBdLkMn6VnVXLkhCpoLz8u7C8wa1ihK3cYJvkckdG+Z9UENOmkfJeX
 Ps3wXy8a+NsVSVDMpGcGFXq7bmBlfurusGqUPsrzXw0jOocSpQ++iyi2oDEKutaY1HUSKFfGOvR
 sWFvIgoXzAd3o3MFnGC3IytydGT2wLUVwIh8qP+JKGu0lDheWFcvUru8DjsflKq8ijgb8H9IClD
 2l+x/gNCePrRYt2x5Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX7Z7AcAhnjh0o
 aI2QAJx4kvGjzn9af+qKCPbsyTz4lxOzvQMMOMmSNCo30PzxAC1L/jpafCzNOwQZnwSF07gDEXb
 x6A6hcdlHt03jjE3oaQKzAHjLxb3AJs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

v6 is already sent and received review comments. V5 is suppressed.

Best Regards,
Hongmei Xu

On Thu, Dec 17, 2026 at 2:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: incomplete XGMAC_MTL_ECC_CONTROL mask and
>   ungated DCEIE
> - [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
> - [Medium] net: stmmac: XDP guard breaks safety lifecycle on link and
>   XDP transitions
> - [Medium] net: stmmac: data race on xdp_prog and TOCTOU with
>   phylink_resolve()
> - [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
>   sharing with state
> - [Low] net: stmmac: commit message omits hdmaee, 5 ethtool stats, and
>   XDP gate
> --
>
> commit de8a9d594c2bcd5dd54db6669178d3868f81ebd7
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains MAC safety interrupts during hardware
> setup and on link-down transitions, re-enables them on link-up when XDP i=
s
> not enabled, adds per-feature safety gating for XGMAC3, and serializes
> safety register accesses with a new spinlock.
>
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with a zeroed safety_cfg.
> [ ... ]
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
> >
> > Several functional changes:
> [ ... ]
> > - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
> >   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_error=
s[]
> >   exposes a new RXFCES ethtool -S counter.
>
> [Severity: Low]
> The commit message does not match all of the changes in the diff:
>
> - struct stmmac_safety_feature_cfg also adds hdmaee, and
>   dwxgmac3_mtl_errors[] exposes six new ethtool -S counters (SCES, SAMS,
>   SUES, RXFCES, RXFAMS, and RXFUES), not just RXFCES.
> - stmmac_mac_link_down() and stmmac_mac_link_up() gate
>   stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled(priv),
>   which is not mentioned.
> - The disable-and-drain path in dwxgmac3_safety_feat_config() and
>   dwmac5_safety_feat_config() runs for any non-NULL safety_cfg, not only =
a
>   zeroed one, and dwxgmac3_safety_feat_config() also adds per-field
>   safety_cfg gating.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..79114ec86432b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> [ ... ]
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Should the status-register drain run even when safety_feat_cfg is NULL?
>
> All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
> priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() takes the
> else branch in both dwmac5_safety_feat_config() and
> dwxgmac3_safety_feat_config() and skips draining the ECC and DPP/FSM
> status registers before re-enabling interrupts.  If a status bit latched
> after stmmac_hw_setup() started MAC/DMA, or during a link-down cycle whil=
e
> XDP was enabled, re-enabling on link-up fires a spurious safety interrupt
> and can trigger an adapter reset via stmmac_global_err().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index 1fd501728b184..36f16976abe54 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -277,10 +277,20 @@
> [ ... ]
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
> Each correctable-error interrupt enable bit in XGMAC_MTL_ECC_INT_ENABLE
> matches its 4-bit-strided CES bit in XGMAC_MTL_ECC_INT_STATUS, where
> dwxgmac3_mtl_errors[] puts SCES (MTL SGF GCL) at bit 16 and RXFCES (MAC
> RXF) at bit 20.  With BIT(16), enabling mrxfee in
> dwxgmac3_safety_feat_config() leaves MAC RXF correctable-error interrupts
> masked while enabling SGF GCL correctable-error interrupts instead.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..909fb1aa4a7cf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> [ ... ]
> > @@ -841,26 +843,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> [ ... ]
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTRO=
L_MRXED |
> > +                    XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTR=
OL_MRXPED |
> > +                    XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTRO=
L_HDMAED |
> > +                    XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_EC=
C_CONTROL);
> [ ... ]
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Can the raw writel() to XGMAC_MTL_ECC_CONTROL leave omitted active-high
> disable bits cleared (enabled) on the disable path and clobber unrelated
> control bits?
>
> The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
> and HDMAED, corresponding to DMA Descriptor Cache ECC) at 0 on both the
> disable and enable paths.  Because XGMAC_DMA_ECC_INT_ENABLE only gates
> correctable-error interrupts, leaving a checker enabled during
> stmmac_hw_setup() allows an uncorrectable or address-mismatch error to
> assert the safety IRQ before request_irq().  Using a read-modify-write
> with the complete disable mask would avoid this.
>
> Separately, step 5 still enables XGMAC_DCEIE unconditionally for any
> non-zero safety_cfg rather than gating it on a safety_cfg field.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fcc395321816f..997945cfb703b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -362,6 +362,8 @@ struct stmmac_priv {
> >       unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> >       unsigned int num_svlans;
> >       int sfty_irq;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock ____cacheline_aligned_in_smp;
> >       struct stmmac_msi *msi;
>
> [Severity: Medium]
> Does putting ____cacheline_aligned_in_smp on safety_lock alone still leav=
e
> it sharing a cacheline with priv->state, and add lock overhead to the
> single-IRQ datapath?
>
> ____cacheline_aligned_in_smp aligns the start of safety_lock without
> trailing padding, so msi, dbgfs_dir, and the hot read-mostly priv->state
> field pack into the same 64-byte cacheline.  When safety_lock is acquired
> in stmmac_safety_feat_interrupt(), it dirties that cacheline and causes
> false sharing with readers of priv->state in stmmac_xdp_xmit(),
> stmmac_xsk_wakeup(), and the multi-MSI RX/TX handlers.
>
> In addition, on ASP-capable devices without a dedicated sfty IRQ
> (priv->sfty_irq <=3D 0), stmmac_interrupt() calls
> stmmac_safety_feat_interrupt() on every RX/TX/DMA interrupt, paying
> spin_lock/spin_unlock (or rt_mutex on PREEMPT_RT) overhead on every
> interrupt and serializing the primary ISR against link transitions.
> Moving safety_lock to its own cacheline (or the end of struct stmmac_priv=
)
> and using disable_irq()/synchronize_irq() on the cold configuration path
> would avoid both regressions.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..d0ca4506c3a52 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,44 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> [ ... ]
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Does gating stmmac_safety_feat_configuration() on
> !stmmac_xdp_is_enabled(priv) leave safety hardware out of sync across XDP
> attach and detach?
>
> If the link comes up without XDP (enabling safety features) and an XDP
> program is attached on the running interface, stmmac_xdp_set_prog() calls
> stmmac_xdp_release() and stmmac_xdp_open() without disabling or draining
> safety hardware before freeing and re-requesting IRQs, and later
> stmmac_mac_link_down() calls (including __stmmac_release() and suspend)
> skip disabling safety features.  Conversely, if XDP is attached before
> link-up, stmmac_hw_setup() disables safety features and
> stmmac_mac_link_up() skips re-enabling them, leaving safety permanently
> disabled even after XDP is detached until the next link flap.
>
> > @@ -1200,6 +1233,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can stmmac_xdp_is_enabled(priv) here race with stmmac_xdp_set_prog() and
> re-enable safety interrupts while IRQs are unregistered?
>
> stmmac_xdp_is_enabled() performs a plain unlocked read of priv->xdp_prog,
> and phylink_resolve() invokes stmmac_mac_link_up() and
> stmmac_mac_link_down() without holding rtnl_lock(), while
> stmmac_xdp_set_prog() updates priv->xdp_prog and cycles IRQs under
> rtnl_lock() without stopping phylink:
>
> CPU0 (stmmac_xdp_set_prog)        CPU1 (phylink_resolve)
> stmmac_xdp_release()
>   stmmac_free_irq()
> xchg(&priv->xdp_prog, NULL)
>                                   stmmac_mac_link_up()
>                                     !stmmac_xdp_is_enabled(priv)
>                                     stmmac_safety_feat_configuration(true=
)
>                                       <-- enables safety IRQs early
> stmmac_xdp_open()
>   stmmac_request_irq()
>
> This causes a data race on priv->xdp_prog and re-opens the pre-registrati=
on
> safety IRQ storm window on XDP detach; the reverse interleaving on XDP
> attach can also re-enable safety features after attach completes.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-safety_f=
ix-v5-0-29d639b506a1@oss.qualcomm.com?part=3D2
