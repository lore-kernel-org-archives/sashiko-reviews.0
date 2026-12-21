Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832912;
	b=nfifXkX9LM/FubI3N/2E1Ckgne2ipmJFMiSWSGmXpK1oR596gAHj59rmzwe1StZc05RE
	 izKbCD2Jqh1mofdYHcTCbnqi/Dkz9dSzjtdR1zxCGGMjwmlRg9D1vPH5FUcauy19s/Nf1
	 F6e6W5tC5rzoszdCcYmrVCnUTGBgTY9Uof+swnrdEsnGXw2ECUFglJJeOGWLBZuap4yhn
	 aUCvHPq3SE/vishv5uvQat2koy8MBZeP0fkoGX2mLEKD2582/+SqA2A4XYdrxgZsPlncC
	 gTtOcBALmsuCGXP9wdwDkVtxamMLBLgNbO6DX2FF6ITzfmEYzlmlWxhhQGqW7ks3+tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
	b=sp8NP9E9gJCia3j6cxK0oov7JHFGzQQbXyVopK12arOhXgb1TasNfGLsSxcD5/ehyylc
	 scDjNnhD0tOUbtjcm2Ii7UzpkIrQ7f2sIrRQqvsT7GEicVfZYuoHzwtIPrcOhffa8K7OW
	 70ELNFbJJZ4tweF7rgbI5jfL6KHii0XafcfPaCtnNRrdzGnxkfkdJYy+v04QUCEAYNrbA
	 Dw34q96iRTS9A7Z6nggRhXZb3geiAjfX5vqubbIZdSvOQBcvzR+3Sc0Ef2hod7XApPuxi
	 APYfzEOPLIc/njRTgbbI7vHmRHZUxYXjvMgHutoaiMLi3oBGMx93VlT/NSr2uirYZdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAonejFw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmsQOAy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B92606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAonejFw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmsQOAy2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aijI2309498
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:01:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=; b=ZAonejFwM989wlbJ
	gE2I443s4boUQIlQz12I96/5Ev/qXrNVCOnfcGzs2898XIn6QK5NcGl46iFQmsxO
	hiqrVT6cevD4BlTKnkhgF+aoX8qot5fUz5QGB+0MsgWLDOVjKTMf1uCckH67Qven
	utPYiByCn04g208ugUfO6EcN10+1RbECkm8pmUcw2IrZytODZhkI9F75F1snUjsr
	4Q7H2UPAcMW93xtlbW2Lx/JvPAusgil1syU9zavUnYKvS52QTN6d2z5j71PvmOmQ
	IZbmFUav2nHEn7fuvmUobNdF/C0w2w82Y20b7Ul7crD3/lWFp482D1IRDNf7m6zq
	z71RUQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew8d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:01:50 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-869553205a7so55844597b3.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:01:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832909; cv=none;
        d=google.com; s=arc-20260327;
        b=QKUIhh6maA8ANKTjzXZ/zOjJ5XjjUdJNkmsq2ccR+VoKURgHF44/hhn/3OltxPohwQ
         NKexOFeDqvOQauAC/qd6XvKYR+FyhGmLmvD8q5Z/JBVRyuaxm4eBhlbbeSX8uStH7iP9
         Bw4CX3hohAZRJvJF7M/kRn3aVTkTyPh5QFCs4pDhyqXMAd38zxlaXTvZ8VeKg+0c2/fB
         p1tNIZMVMt7l1YdIr9kc77bCe370ZE/8/yuzML0Hmfe0FmJVy+8MGDgbe9U04UT39e3J
         +kAW1DtoeJRy4HOEuBy75PM69vNKq0KTVqpQlJx+lcS+w3e0qWjflCEnLhFI7QRmkJru
         h3Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=aRDEcNipQUvCnkLU8y4o1CDcAFpp5dYOHLDWa91/YK4nSfaR4yfaJTv61Xq3J+61Sl
         4vOP4QNfsb8f+lXww/z379nx7u3CAi+dgYN+KFb7PXO2ukU/yymblTxp2yBdhKFt2vjJ
         x86zEYg8rMoQQpYK5dpBjjMdp/BR7pQYP4yluqZ1o/7hxZBRbARbMs5t4jNTLRgYeE8H
         aiQj2WgZCBOGBJxyzQBoyfohP1l2S9B0nQGbMCiJMnu1UbPcX0xMhKnVEBxyI4CpeyQd
         INRpU3CoDbQZqDX/fWQQyciG00p3YxGR391zfaoL0YjLY0yAzqQVLWI35MNDv4k+5F6N
         hbjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832909; x=1798437709; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=OmsQOAy20Mi8M1YxL7Qk+NjT+z2Hs3sMCE/54gdwV408mgu8jPgoIeMcOvuw9NoJro
         Y3FcDaQWhlp+QHPjt8cTrmRfiORI3IzHhTBwTpoDNZ2XaXTU73CEWUTBLhQphSjig2cw
         aFfOnsV8yZ0KXVOmYPZBuKY7cmQS3y1M70YSrA7u9EPC6/BgZB3cXw+TkrX8K0L+wI4K
         L6e/s9m6lyy9jcxoKU6/qGCjUmh0LrgE9xG77458uUUHUtuaWUKIlDsWoh25yckVmTZ2
         2ZXRbsWANISxhApdyzumioZMLiOIuibqzMPM2+w9pxBSf4ZFg9okFpa2aPw/mpZrkSZE
         dSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832909; x=1798437709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=h5Jww9+wBLODmfT+HN2l+HMiYx1unAJWG550q3CyzudvMM6X/qkNFcqNCFlwoSeUAC
         84/MkOy1Ab7txmsCuO7YWVEZaEDOC54FslOJZEZEOs0LrszxI1iOmNRkLGPxNK8qThre
         QGh2atz3/gYRhG1zUANE5jDgUUFlxfXhFe1uwZfSmLBN8KbcqASTCftVdBwzQvENFBlc
         JTm85mRg62XK11H4TA4UvT52PgljbwmOJ4Twus0OdZa7b628qbx2Wu/Dl8QDeOw0Q9+H
         Z69Zx/yClsq6/Bd1nm8Qaq6FNVGerIpW7BE2UjNv+H77hq5KVDW/L0vWuuInhw5XRQ7Z
         KiMg==
X-Gm-Message-State: AB4q+uELNdAFmTgP8K8OEPOkncrVTRcioWO33v0zWIs1dDSfMYQiIbfE
	t53qQu9IxDKPGXiFOl2x4DDg78XlCimOVYWVa1WtXwITSeLj1JRQPjqe/ZVonxpWuzJUCcw8h3i
	LvAnNECtkmX/BAtiD1KRVxU4gbug3K5qrB7sE/+Qff2ZkjggVicsnI9Wp3UCu8y2aKeGsJhVGx1
	twbkyvD1zQOgSN3ukb3pn5CTDhNefFAC4Vjd9hSjNUi3mIbo2xieh7duh45Dk=
X-Gm-Gg: AZFdTZcbBEAX0viKbk3Tu30QWYqg02S3zjIVeMzIeWka48AfxNH7XliEMkTMmjlNO3S
	NZ5OP/AQa7GFzg1a8aTC0D7TR0jWQsaIF149Iie3mcrH5Iu5r+wVos+zynUTXfVsG4OBs6RhvMB
	vpP/3+UrKDXOY0WYLki0uxW/IyBQgnOyBGvG/dhce6TtpASrocZH4lBQkQUGe/uPPRQf+5
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id 956f58d0204a3-681da664cdamr1455548d50.99.1797832909016;
        Sun, 20 Dec 2026 22:01:49 -0800 (PST)
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id
 956f58d0204a3-681da664cdamr1455533d50.99.1797832908520; Sun, 20 Dec 2026
 22:01:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276961@kernel.org>
In-Reply-To: <sashiko-outbox-276961@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:01:37 +0800
X-Gm-Features: Aa3M54qXl8jU88f-1iAIE2ETNaViILfJalaRLYyqHqPGkW7rL38SW4QC15eVG_A
Message-ID: <CALEwO==jkNXg=SBs+mhy1amU5y7jNDZkbJDzS96_XZNkgOLHzw@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 19V6TwsFWpcXRBXrbi8hxcTv-7jeHRT9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX9DwlHyLxdDKC
 oReU0St0p9aTNZJdAy8v02NNGAgWVraODAbWOK72z3wBbIyeKbyxNCNmYu5mdMQOJXjtdLbZtXc
 AL0GNcV3wqxOiwYKWNKt4CGL81y8dt6EbmxpLL6Bef2KL8F4NvkKKlmVPqwCNb404m3qZp/YO+0
 vITyajxUFBVE9Mde/R5zJg56VpNGYh0ZoyINqUGnLt+RQRmhj/KWkhv0W+xFiJlIPrZ6cl5k0kP
 oQSakbsjznhVdmFnNbQhpL3D8CkX74M3lHR0v4PCX7/Rj4lOj5z/zL5cy0SYjn2VcNfn3oMrxIP
 SyYS1Lp8uw8US7VtGB6MGt6WT3yirTriaYlDGqDWsNIb2gEsA/Zv8KXgDRJgXwRJO4QW+kVvSXZ
 EuRG7rekQ3nVTqp4jkEbn7KYOoTmthTp8AxA6Mz34dEYP0w+lnwUqQfy/OMMK0FRGeLGIRF2+wh
 OkgXgDnCjaCYMCfL0Pw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c0ce cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=IkhkbUSWLHfydMOrys0A:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: 19V6TwsFWpcXRBXrbi8hxcTv-7jeHRT9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX3txvz/qAJmvK
 ZWYnwQdCD2sptLW5e1SLOPgqGWHDw8RMaWrgjhjFcuy5dar0aqNRI/rvhorfgzdk821qbW2X3nn
 V9/yM1x8WeEXGA6aXqWHJU1HXQWyiAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016

On Fri, Dec 18, 2026 at 4:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: qcom: qcom_dwmac_sgmii_phy_scmi_power_off() leaves genpd
>   vote set
> - [Low] phy: qcom: missing dev->pm_domain check in
>   qcom_dwmac_sgmii_phy_scmi_probe()
> --
>
> commit a49f44ffa2ec2415ecd5295633a7cbf782b43093
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
>
> This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
> with the genpd performance domain API so multi-domain SoCs can be
> supported.  It also adds power_on() and power_off() ops that apply the
> stored speed level and lower it to SPEED_10 when powered off.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index 81bed5702bc17..8d9218d9568de 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > +static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
> > +{
> > +     struct qcom_dwmac_sgmii_phy_scmi *priv =3D phy_get_drvdata(phy);
> > +     struct device *dev =3D phy->dev.parent;
> > +     int ret;
> > +
> > +     ret =3D dev_pm_genpd_set_performance_state(priv->pds->pd_devs[pri=
v->active_pd_idx],
> > +                                              QCOM_SGMII_PHY_SCMI_MIN_=
PERF_LEVEL);
> > +     if (ret)
> > +             dev_err(dev, "failed to drop vote on domain %u: %d\n",
> > +                     priv->active_pd_idx, ret);
> > +
> > +     pm_runtime_put_sync(dev);
> > +
> > +     return 0;
> > +}
>
> [Severity: Medium]
> Does qcom_dwmac_sgmii_phy_scmi_power_off() leave a non-zero genpd
> performance state vote active on the domain?
>
> Because the vote is not cleared to 0 after lowering to SPEED_10,
> genpd_runtime_suspend() saves SPEED_10 in rpm_pstate.  Every later runtim=
e
> resume restores it and sends a redundant SCMI level_set request, includin=
g
> on inactive domains in multi-domain configurations.
>
> With the devm cleanup action removed, driver unbind can also leave
> genpd->performance_state orphaned if runtime suspend has not completed
> before pm_runtime_disable(), as genpd_dev_pm_detach() only drops
> default_pstate and does not re-evaluate the domain state on removal.
>
> Since scmi_pd_set_perf_state() returns 0 without messaging firmware for
> state 0, clearing the vote to 0 here and via a devm action would avoid
> both issues.
>

Yes, power_off() only lowers the vote to SPEED_10 and doesn't clear
it, so runtime resume restores it. Same issue as in patch 3, and I'll
fix it in v2 by clearing the genpd vote to 0 in power_off() after
lowering the level.

As for the devm action, I don't think it's needed. The driver only
votes while the PHY is powered on. set_mode() just stores the level
while the PHY is off, so if probe fails the vote is still 0. With the
fix above, power_off() leaves the vote at 0 even if runtime suspend
hasn't happened yet. And on unbind, the "phys" device link created by
fw_devlink unbinds the consumer first, which powers the PHY off. So
there's nothing left to clear, and since 0 never reaches the firmware,
a devm action wouldn't change anything there anyway.

> [ ... ]
>
> > +     if (cfg->num_pds =3D=3D 1) {
> > +             /*
> > +              * The device core has already attached the single perfor=
mance
> > +              * domain before probe. Wrap it so the rest of the driver=
 can
> > +              * always address the active domain through pds->pd_devs[=
].
> > +              */
> > +             priv->pds =3D devm_kzalloc(dev, sizeof(*priv->pds), GFP_K=
ERNEL);
> > +             if (!priv->pds)
> > +                     return -ENOMEM;
> > +
> > +             priv->pds->pd_devs =3D devm_kcalloc(dev, 1, sizeof(*priv-=
>pds->pd_devs),
> > +                                               GFP_KERNEL);
> > +             if (!priv->pds->pd_devs)
> > +                     return -ENOMEM;
> >
> > -     ret =3D devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_d=
rop_level, dev);
> > +             priv->pds->pd_devs[0] =3D dev;
> > +             priv->pds->num_pds =3D 1;
> > +     } else {
>
> [Severity: Low]
> Should this branch check that dev->pm_domain is non-NULL?
>
> If power-domains is omitted or has more than one entry in DT,
> genpd_dev_pm_attach() returns 0 without attaching a domain.  Probe then
> succeeds instead of failing like the else branch, leaving a PHY provider
> that fails every phy_power_on() with -ENODEV.
>

Right, I missed that when I dropped the OPP count check. I'll add a
dev->pm_domain check in v2 and fail probe with -ENODEV.

Best Regards,
Jichao Zhu
