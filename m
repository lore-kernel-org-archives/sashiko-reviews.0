Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922769;
	b=vCK60gBbPzcTPIyMukdiPnuAQTvjCAXcAFXU67uFILhIl5WZJFNvY4RevzvMKMrNHWLq
	 LM395DxQRs9e+PGIANhtRJyupBiYFVPOql1oK/l/20H+8QHGcWbnmMZyeacPatGIc+NRN
	 HkPIrBNh909Q+MlyzBkf+RXvCeuQAW3pP0X+FGbWyQDYboNu7XaiFFPs/lfsOgiAdS7pS
	 Qo9w7vT5PmQ3wEigjfHdq4JqFBHl+hnu7Xlx5/NF92q8gVD6gZK5tGUcuFhz1ICtwo+vW
	 v6snv7MtPVf5Juii/g8L6o4uZ4I1hGWpn5n4+xrqnW20yXjrmTthbZh6ldTaDqyailQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
	b=rcj1nfMA7eimdymU/t7HCaU26hY3iBbBRbdfvkTazGpr0IX+6Bjaj9+4wCQdI1PGNBtu
	 680WMNcDG/heKt2LVCYSyp6kEmpgPsWQoEtWfmJ8q9cKriEAdF9SCgQr55wFgxjX2ounC
	 wA1jrJtzTxPP3AVuscfvgCFjwhaLmB0yhbDL7Kx0F54j52oaoHRLF+I5J7iMbe0RYBKxT
	 7kZeY5FuPn+blYNKPUxx0N6GiYtF9O8Z7YtwCgxUx0hjFX+wc5K2uGHwb9HjfHbG1+zPU
	 Ycfs2PJnTzxs1giZ+XxZOW9DFZbCQM/TIUMTbwUWFXuUvoW497y5Kka64x/gxaz7d4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLyrzMTv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GODQdyQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A47606A687
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A47606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLyrzMTv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GODQdyQx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V92N572047
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=; b=bLyrzMTv3h9pr8nI
	GA9F3HTSWggcThutdEBl09Fa2LPXaeAj5g83RFFHNGM8bco7l/dlPG7hViiCEQJg
	jF8fabVxik4HXDrlMmY9RnVUVOKc+rXcZbJu45Ppla08IaVBz9KMa14DoTwKp+5v
	z1US+UQTbPHeMfXos6pYa0cwlZoTCXaHDVW4cWUzaWb1YL1EULtGwYmG3k45v0US
	QUijmpQrw0lVaZHngwdyXT6sOpK6nmz8Z4wms64AWF4q7TSrPhljVZnxQwI4nECT
	AfmQBgGa+LATcnLuRiOoPTHvma9IuykQAgyNtrLiDzyJchairbgoPkjKjxAx74Q9
	TwM9Zg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ua2ks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:59:28 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-68095659496so755123d50.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 22:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922767; cv=none;
        d=google.com; s=arc-20260327;
        b=ivOr75OT7cwCcGF0rseWBIJs0/MwYZ+UTxcT687bxYUaM206vcSCwfjvOPhXDqCWde
         H/m7b8RitG2P40/YEzMEBCYgtm7RxALVbcvSBmWytNRfrYUToLMlIRiZF2g0FBxM5FIf
         pIC/PbzMU8fDKvRYZjawbRElT2EKv5ONVIiCcIEhD8goXEEzUp1a9/xigWwTwlm1bHKl
         qiryZGENbktWwhLB4cUVKQwzWiLNILpbfo5pE12L8VdwAef686CXG/sVPJYMZD4ALtyj
         ftfuso2rFmsWQhPCgaAEe2TioSC+MiLUmjGDF7G4mQDFvRsQ9T49PO2Dr0hp8XSh2NcU
         XwNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=W2aTPZE7ESh8Y31Qp6jW2cF4YRn7IYc7Rp2Nq5ScxgS+fERenfGVZL2oPYKtQg28tH
         ehYoLyVDZ5lmyx44EHK+w4a3U7JDk5jwqnRk8J8ktO1x5U0DMGz1i4m4MPTKG7xhYUn6
         ZgznIT1tLWs6YhMwHU9eTr12t+I+LeNvTOszEB0Usx3oRqodHLba7RdSHcHKvdNTo0gf
         fI0zLgKcDk7O3RiWYncerqDgpCgt4ndCW8XBLCgcuITkUcwmH+Jm2FuwBwd5xMYwJKTZ
         odQqRKcztcR/nCdtlCkmbrZdimkOOY85scmUEU7TYCDbeauv5QAhdQDBZ2IlEt7ns2J7
         a1ag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922767; x=1798527567; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=GODQdyQxkozSt8NKfn/bdLex4U4DRT6ZtXwqh4S/7jjMicLGUOmpWbKNKGQRC0cfdU
         gL113psfvP4it5ZRIWNyWsYv3pUcpHzBqy1ygkYlqhounWPYO6a+RBRTNe2PeQZQuGix
         k/iEDHQmab27j679kzSYrL9Qk84CeuT0gTAJ6NtholNKnvxHGBbXTzALhPMwjpoA/qKB
         VcP2G2MGig88LGJh96sGiENeS+ztodLvRzfI4aj8maq4r6X/cRmLSCyXO2ydfv3b8+dG
         2yoA/R2lVyJIAexKv2xpgQo/gCCAQ6tMG47YVKVTJtdbWn+ucVOrhKqZ5gaRqIdpEc1C
         jE2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922767; x=1798527567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=GIm6+6b9BZk/dY/m+uZf2gJZJ6tBuM80jg+OOIya0uJMQENyDczC4iqciuyxDELj2I
         5s+wXvqjFOvMPkycpY97OOO0bwYNWRmp/eNbJu27HxerpYvWDnOVJ5rdFUYdCc6PC/jo
         wgYf4ktz9A8JUCXhgQoy1rgbNsGa0ZTbBs7taiMe0Qn1BIJP1ugqApS4qc8szWt8BugX
         J915fvuYJ/oWzPg+BHHgl1QJMYoeVVEJ4MqPXaLGzts9XQBdJ9cBVLFuSlkv/SXYlyZp
         OVvYlGupYpvNM6g5bqeRx3mkWl1TdL7w0uUTaqvw4jDRwfWz1anN2HoxMdFshmGKJwI2
         CFDw==
X-Gm-Message-State: AB4q+uFLSq21f0yqBRXLA3/uNScsn05jvam31ARkceSceDmPJH5mfKnH
	pLxXfgTiSc4wQJdI+K+sTrJsjktBV6b3Rvh+5M7qxwRLP6/0iY4F0j2GIJF3hdLL78Szmk5G/sm
	G4HVmykfPITNr0nfs/H6MSc3NMhlGaHWHU5Fa2fJq+oZsR7QbwRB/1vOnvtDCuCm2Eu4hoPXyi0
	LDQnb0noD9CkPHzOld7MnHJw50rBitgL3txCqvLr4s5cszONqZ//OsawaS6gY=
X-Gm-Gg: AZFdTZc/XP7z5h/PMMKeybr9q2BTRzzSCcUK+e4XTT2eswd41co1oK17bfLep5OuiRH
	Jjh1Ssdkc5QKVvwD1aDCTyDcuIZ0wWoBCboXqSGQ7Tkm/qXP7YTmoskiveWYLjE4073DWhLnr/A
	c0kWdE3gL88F5Tel1cpXIqF/wuSZJaZes8gmakcCVjpHfQm7nyJfjLMox532SArfq5NwqX
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id 956f58d0204a3-6820eb887cfmr235278d50.69.1797922767186;
        Mon, 21 Dec 2026 22:59:27 -0800 (PST)
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id
 956f58d0204a3-6820eb887cfmr235273d50.69.1797922766731; Mon, 21 Dec 2026
 22:59:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281183@kernel.org>
In-Reply-To: <sashiko-outbox-281183@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:59:15 +0800
X-Gm-Features: Aa3M54orUUUWZ3rF8_4LhfANDj5xXPApK_DCF3ElBAFJ6xguHis-r_eaFZBFHSI
Message-ID: <CALEwO==CsyqM=GsDoGhUgZ-i_MzakJYCt1BgP-yrVGaPJH8MuA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: IrmkVtrTwlClQCSstv5N9G4sTp40x4XY
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a1fd0 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bGRan-A8IkxxdQ56UrEA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX5YTDGLO19kea
 RS1RrWXJeWiBJ5kdsN+TRXJKwxHxAQ6X4kBU/cdhX3ooywFmMeVThbpDczqxjQHGlblmUs27KrG
 lDqfGAMkSByr6f5DxZUrhYzctshsYbs=
X-Proofpoint-GUID: IrmkVtrTwlClQCSstv5N9G4sTp40x4XY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4LiyHyxcRTpI
 ZpnE8FdUHgTsmoGDVBTlg8qc5WVJy3g8gTx2QXsYE/LK8INsSUwyYx8BiLnKmBW51awWxUq+5if
 aJsNcLS7b4/lBzBulrkMTpQFI6mvDptrlMwhs/pTmn1JixZ1VmXk0JoaUJT07ov1dGknDVeqApC
 XxaFtz7+C2cj7Nl9N+xGOQKn3RYzKe0oPiJay+GccW/wpq5wYSabRaEoXRC23fKpA9ViGa39nE7
 Y8w/ZCgJORjV8PGMZA6pY+PdCwMZMLw/12w67DMlulNnJldbAytJ5glq9hEjSQ2gzMksghKfYXD
 cfqS8HLtaTJoqrMTEk3xayQiYFrQQw8xZZvFwyUyHMJJep/LRLL2bqB9ybZ5v3dGpFAJkputZsn
 WYZ5C4MihxzH3jHbpcMEFLsRRbWsVoxTYC6B/cJLraCm+NS4Mb8KD2NOrLZKUXL/u/4aJbCsedn
 Xx3ChCKNV6LjG1ljhyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

On Mon, Dec 21, 2026 at 4:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: qcom: SA8797P 5GBASE-R fails -EBUSY when power_on()
>   precedes set_mode()
> --
>
> commit 200e7184912d9c7310488a7bd85cf241ab2120b5
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: add SA8797P support
>
> This commit adds SA8797P support to the Qualcomm SGMII SCMI PHY driver
> with two SerDes performance domains ("serdes" and "serdes-5g"), rejects
> domain changes while powered on, and adds a set_speed() op for USXGMII
> bandwidth scaling.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index bd4ed0f896c61..d1263a2ad89eb 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > @@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(str=
uct phy *phy, enum phy_mode mod
> >       if (!m)
> >               return -EINVAL;
> >
> > +     /*
> > +      * The SerDes is connected to a fixed-link switch port or to a PH=
Y
> > +      * using a single host interface, so the mode never has to move t=
o
> > +      * the other domain while powered on. Changing the mode within th=
e
> > +      * same domain is still allowed.
> > +      */
> > +     if (m->pd_idx !=3D priv->active_pd_idx && phy->power_count) {
> > +             dev_err(dev, "cannot change performance domain while powe=
red on\n");
> > +             return -EBUSY;
> > +     }
>
> [Severity: Medium]
> Can this guard reject the initial PHY_INTERFACE_MODE_5GBASER configuratio=
n
> with -EBUSY when phy_power_on() is called before phy_set_mode_ext()?
>
> qcom_dwmac_sgmii_phy_scmi_probe() initializes priv->active_pd_idx to 0
> (PD_IDX_SERDES) and priv->perf_state to SPEED_1000.  The Generic PHY API
> (Documentation/driver-api/phy/phy.rst) and qcom_ethqos_serdes_powerup()
> allow phy_power_on() to run before phy_set_mode_ext().
>
> When phy_power_on() runs first on SA8797P, it votes SPEED_1000 on domain =
0
> and increments phy->power_count.  The first phy_set_mode_ext() for
> PHY_INTERFACE_MODE_5GBASER (PD_IDX_5G_SERDES) then fails with -EBUSY,
> breaking 5GBASE-R bringup.
>
> For 10GBASE-R and USXGMII, calling phy_power_on() first also votes the
> SA8255P SPEED_1000 level on domain 0 before any mode is set.  Deferring
> the performance state vote until set_mode() runs when no mode has been
> configured yet would avoid both problems.
>

Yes, you're right. phy.rst allows phy_power_on() before
phy_set_mode_ext(), and the driver should handle that order.

I'll do what you suggest in v3: power_on() won't vote until a mode
has been set, and the domain check only applies once a level has been
voted. So the first set_mode() can still pick the 5G domain after
power_on(), and 10GBASE-R and USXGMII no longer get a SPEED_1000 vote
on domain 0 before their mode is set. The original SA8255P driver
didn't vote before set_mode() either.

Best Regards,
Jichao Zhu
