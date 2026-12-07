Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637565;
	b=xCKzMcgG5ONPtgIl1Wfd4Z788E39wBErx7Mglb67Bbh+seBM6O1HMgS89LZiSNysvGsl
	 tianQbH/Ru1DfFntCmRx3DsDwYgA5You39FmchJKZZ0t/AwDtN410tYTTNoUsYU6PN54F
	 OIwJfmmkCMCo4WT+Ww9ZwFLHgrs3eqJQdNwr3ezE2uKkZnT0okIP04Qlz9DD+w+zmTrFX
	 pQPr4GZQbiKfROQ+yEASbYgtwLn7Nsvw0jYoNxcDeFQRFNEk4zqk1EQFCbtwYoklaUGmT
	 n0E8nxFNXelwSdhV6qGsEXeeIkNaiSHRjLq+GP/g2l0sF/y+u7bxZ1JoWSIFmle9KMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
	b=0kaFvX2lJGnvnI1/MgqD5fzvIozrpxk1lzI3WJuEAPkc0LFTY7D9BMdIQvzjSqLaTm3D
	 L/abho/TtFMTDtTyOPUCstKIpJ6NaG2F3I5TbzyN4QsRTJM+yA2dZnScCLOXgp2hKFj8q
	 0Fc0q7Jzxinna+8BzkVKTzOOk5N0ogMEj/LbZxEAABFz+cjkEkhlr//Y6ZrOOQltc8+a+
	 wk/zMl3hdSJbnzM1/h6qzcvgdP1N/Yy4hWUgN4izSs+HX+uJqjjg09CGarooRmdh101QY
	 8hGCYSqsTj40PwkyrugtYOguCLDzGKQTR47gAWRFC8GmBtmqqC+nA+3gN8G3H+/SnfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTGMmnJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KmckNBjq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6686B606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6686B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTGMmnJF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KmckNBjq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jx332839648
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 09:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=; b=XTGMmnJFVifOOpZL
	M6j+I/wJE+EGuu/jW9J1AwudKWk2taglx6cxliE8jqogBT/DPzmeQkZyqQbdlFAl
	BNROe8wuvJhK/zUNcGCF2YjjNt9e20eJXXYS35UGqj7xT5VxUpOjoFTy4Soxs7Ta
	FXZeK7vGp7WOVVBy6sbvM0du6/5hSnUaViWNNOtgVZQuCFfMtj/40Fr1tUoKul1H
	8Os5DHO0zzjP7G0ptVQnJ0iLDmOKiFTYP4rgpdv0pk3aJUCDNMFdHFy3JiCyiKw1
	wbKnXHOJT+5g0Q3+zMEGUbIY/al1AMOyFIjvkVgTAeKBBfcyX2I4yugynDdhmMhW
	KEJJ4A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56t0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 09:59:24 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dae919cb1so5729854d50.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 01:59:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637562; cv=none;
        d=google.com; s=arc-20260327;
        b=rvzkKPMsUjyVGo9CpgT0WH+dYKm6trnPPzrcYIiakdNVePACZvwFTGorvewnyKLqUH
         hVMhElcUZYVMC/RyMr3MB08gQsiGEH3jc76Lr2dPebpVax7CIA9e01f2Ie9DnI7nOveM
         8HX3JcxatPny0VCSvyIT53fRs7sTdHPY+2nD9QpH5kdekSLaF+AgUBajYVZ5EF/Iwmh6
         D9TiQ3fTAIcuVQRtPQFuF2vevNHuaZ4YxpmixJ+A6IjWa5LOy21oliRvdLVBtJqgXZBN
         BasiTlkJIMjEl9XWfWPkGeGsRC17ZTcQX+jeceBJVC9exM9hLfotblxgOudUXlMHt1yp
         8jRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=hi/l5+EBdfM7kKmeLH3q8jDsa/tMT9nVgYQsJ4w+ngp6a/Mcs5PEkLT/oz/pOzYfnU
         rzohNXEKRe7Z0lKT8AKr6eGR9AI0MvtX/Fu8afUZrkLQw8x1wAqyg4ppk+u0XLeOW5yW
         xG4RB+b7SXV7xvaZ/+ClLisoVG5h8PZ1uWUYb61YMEdh2TL0fLJqIfusrgIUGIWIOSA/
         p+bJLOMgZBNEOYmWBawFR4tC+Usp5fcXljbNYlK51NkSbgzbKF5HT0Ot8gRMWfz8JBjl
         xiQnwlKy0beonIhFPpEzJEIsgKllGE4/6vJ7AcEK4dOzGfhbZayzRhcoVGcadcokxdq5
         Ggew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637562; x=1797242362; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        b=KmckNBjqMga5D/KgciBUXwgVE1yQqxC0my7dfK4L8dlNbX/lJ2LolSl+wcGcHrpIAQ
         ej0+wdT74lcDxkpQ38sg/qoNx8aMr3bjJgs+X1CG3Qo9IZGvHLb6EllN8iES+UO86PyV
         HPBJgxUDt3eGM5sS7OTmGTsldg1bj9fi8lkcV2mAoEt9Oq3DWPZ9yMBnbIbPTNHENAc1
         3cieym2zbcACD32n9/cZK9ZQ+cHTFHe3YY91x3BrsWvpuZ6K6sGigMQWk/oB1S5PlOBC
         wz/nJmj8x7LMvjcd+lxLbtn40UAOFSzRA1bGa0t+AdE2Zxz3sLcItqb5gsZFHq20HGPL
         Z/kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637562; x=1797242362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        b=U5kPO0AdUBnTDJXR9nLOmYenDkVt22I7c9ZENQnlBSc2i50fWP0MQS1tlfe/flMBac
         GMKS4bMPk5OsP0EhrZJukqcO87iFMNSplRvm567LIPc/ZX1qa2IIhsc/+wyhbrHuEyN9
         C4xGFGjbmC/YPOwL7OSR55PGeL4+SVTaQAHFSWKgZhSrkP/pQCBDm5OE/JAYGipsLYhR
         iuFgG7Fwk0OfEPw/JZgLa59O07i2PQel1zNGPqpxkmsOg2ptHVK2ZfJgbLDAHyJBO7Ax
         kT6wrHAv2PE/U9EUBEDiDMMqe+J5+ZC42JSvpQcUCB1f+k/DDun70lq0oiFHdwxLQv5L
         FtrA==
X-Gm-Message-State: AB4q+uE9jSr2Nec3sSJsY+UNlY0s4h8h1Vjev2KBlmb9QyKK4r52iqLp
	cL8VZwZDwOGL3yV7N0JuRxb1cN7OPmJjgT9M1WRAtBBkMLICH+HbtAQ8Y/uJ51kzsrs1+JU20Qt
	gGMU4nvU+TyX0Iwpn2aP57JtLmwFZFj4GvK6rQgk3Qe2vM0tWKmjnmXMn8KboIyUoYkmUQ5J7zh
	brK56N83B4uWo/axUNFWl4w+7ZS43YKDxZMx6IxLtAEhzJMXhXQQ/JR72k
X-Gm-Gg: AZFdTZcnFok2siCFuxC+vWblC/gTvXLkZSY4pZM0qAXlMuGJ3lk8EDbfds4qYJpHFqw
	vIT7UiU8jb6Cj2pGI/JBLm8DV33+ASys4qXP40cM4d+0GSYGbU/J0F9O8Bfwa4atb8rpIxKKpeZ
	/uGWgRu/mqKd/wQuKje1FfrKFdDaokxM8pX7OG8qzCq1KxTxVZjQCzfcuzHQ==
X-Received: by 2002:a05:690e:d07:b0:679:a5fc:2f35 with SMTP id 956f58d0204a3-67ecdfad73bmr5859500d50.19.1796637561995;
        Mon, 07 Dec 2026 01:59:21 -0800 (PST)
X-Received: by 2002:a05:690e:d07:b0:679:a5fc:2f35 with SMTP id
 956f58d0204a3-67ecdfad73bmr5859495d50.19.1796637561574; Mon, 07 Dec 2026
 01:59:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
 <sashiko-outbox-249228@kernel.org>
In-Reply-To: <sashiko-outbox-249228@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:59:10 +0800
X-Gm-Features: Aa3M54pDlClaS7Co-NprqUqMfc0rrdx7wiKEPVq_0TtDD4bSW_cc0W_BvZ6lRyA
Message-ID: <CAPTcHHTLuws32Khch9xrSEsnncEDnxJZWMN6honAebkUVo9rzQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXzbXRd3l8Vq7P
 NNY4sE5RZGUwUawqh5sBlpssP30hbUTeTbIx3D8qXM9ozf3hIEJejxGGH8h4NYvX8vOhsWcbKXI
 IN76km5wLf2U8pDddmz6W404QpiHb3A=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16837c cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=ZLYmAoYsv3YE3flRulwA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: MN8QuYXZ9eW9qiFjrB8GFBNiiudxbqdY
X-Proofpoint-ORIG-GUID: MN8QuYXZ9eW9qiFjrB8GFBNiiudxbqdY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXw0w/BGQlur0F
 E1/Pqeftdn/XG0LAwO7fDY0LGltq/4e2mbi3xSPOScv2I0OAjYbS2c1sWrpC/LS4FgE5uXv9Gh1
 jgxBZIKwrioFZuTir8MFbJECgleSquTJ0NqG2ifwxKeKq5iCsLWNnikwKWV9Yb6aluRICdBEvLi
 1P5+Yodu6wBICuTomlRJrgOmUxV8sbWA1jHRRu8UXkLcFFnu/2gAAqoGou5O5uldohpNDy7KVly
 22F/uX0nhBMkf8QCT5lp/2wf6jEaxxtjuE/dS/Zj1upOHJ0Jnl9goqnYTGa9lEnC5ys1BIB4xni
 9FHqC0ex0JafBu0DZYWOk4A9h6RXmKzXXGHLFtH7MGG6p9ycut4Ztkg470mKHkwJzDulBwYtZhn
 bq8uTQoWHhjjAK5OeftZp7b4746wlhEgzbvxfObkDXkcJmwMnsm2ue5MIEZr36omgQbLHATwUE7
 nD45xZcwvOr7o2g4Vaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

On Fri, Dec 4, 2026 at 2:30=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC as module
>   instead of y
> - [Low] arm64: defconfig: NVMEM_LAYOUT_QCOM_ETH_MAC out of savedefconfig
>   order
> --
>
> commit 95a7c71fcd811c52dbc5f369086db485010b7e63
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
>
> This commit enables CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC as built-in in the
> arm64 defconfig.
>
> > diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfi=
g
> > index 7b4985b29b21c..f7355450f22e8 100644
> > --- a/arch/arm64/configs/defconfig
> > +++ b/arch/arm64/configs/defconfig
> > @@ -1728,6 +1728,7 @@ CONFIG_NVMEM_IMX_OCOTP=3Dy
> >  CONFIG_NVMEM_IMX_OCOTP_ELE=3Dm
> >  CONFIG_NVMEM_IMX_OCOTP_SCU=3Dy
> >  CONFIG_NVMEM_LAYERSCAPE_SFP=3Dm
> > +CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=3Dy
> >  CONFIG_NVMEM_MESON_EFUSE=3Dm
> >  CONFIG_NVMEM_MTK_EFUSE=3Dy
> >  CONFIG_NVMEM_QCOM_QFPROM=3Dy
>
> [Severity: Low]
> Should CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC be enabled as a module (=3Dm) ins=
tead
> of built-in (=3Dy)?
>
> The driver is tristate, its Qualcomm Ethernet consumers (CONFIG_QCOM_EMAC=
=3Dm
> and CONFIG_STMMAC_ETH=3Dm) and CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm are modul=
es, and
> the NVMEM core supports modular layouts via autoloading and probe deferra=
l.
> Building it in unnecessarily increases the arm64 kernel image size.
>
Make sense, and I have a validation, m works fine. Will change it to m.

> [Severity: Low]
> Is CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC in savedefconfig order here?
>
> drivers/nvmem/Kconfig sources drivers/nvmem/layouts/Kconfig before the NV=
MEM
> device drivers, so make ARCH=3Darm64 savedefconfig will move this entry
> directly after CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm (before
> CONFIG_NVMEM_APPLE_EFUSES=3Dm), causing churn on future defconfig updates=
.
>
Nice to have, will put it after CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D4

pw-bot: cr

Best Regards,
Hongmei Xu
