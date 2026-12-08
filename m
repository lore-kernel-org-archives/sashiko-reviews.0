Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728642;
	b=fSdJ0VSlw3QY67hBisdGez37nF4WyXzR4rD/XmJ2fwEkNQ5ip2N7LdocGDAM4nFFKNJq
	 xFf4AFsS1EB4Z8s0aTzu/Ny8GDCWT003h0jIz7ELijKRI9YcnodImpmpFxYBZf4dMLsHk
	 dN2O3LcxoLfnLD+PzVFdyefgyj3Iv8PJyOsQlpnBHI91E0REktcUYfhvQUDJ/aQOriTCg
	 ItAcaei3aH/a60oZA58PHVoeq3WpLjvqoat1Kp2ugVCyZxa/cJTIN6wFdBHbp5rRPUzLE
	 TzqW4DtBy8AsWohJ/tzr2xWbIHw7GDuCFknogTadJp9uJ5IpExrxTEgjyGWMlwrpAfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
	b=gN//L660k2TNiJJ3bLhOZgzLdBlzJUxDbSdwhwmumFXojyqUsKYQUE04DKQGoAONyGmq
	 wyZfZI/rqroikMbrIlZgeIP4+IwoWhYN7b5jijhc9TDwO4yZSUPWg92SlYAYzEd2VeDu8
	 gyZsnlrbUtPtclKzc83Zl1dZps1jg1aHpnhn4e+MnHDgEbJ8B1zIHvlhjeqZt+fNBvD1v
	 YXbYqzKR5ydNMUhq8Y99RXn2bw/POZ6iavdflN/J+nmP///pwv8zuT7PXe/XqxzTQD36w
	 mrKsDcDIgFbgK/5XAK+8UZ9bFcg/PrVqyrJJrMMEqP6qcLHJe/UQ3FHtAU6guRiNQIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUlzERUB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5lNryJP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9D8606A330
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9D8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUlzERUB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5lNryJP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GitU136121
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 11:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=; b=DUlzERUBDnj5ozCE
	Qt2+CSEZcSZaUSierHrYRhWOACOhw0cWGpCM4X16X6QjMoREMvjMNIvXodXsLOb0
	N1H/cw1kPFoAL1PDZzZ3UprbFUJvC38poCHplZQ5pbZl1Xm59u7VaS86qTX+PXAK
	0QvUhtMI4lMK12/XA1uF39EVdBZfNW1QgXLzdNvHOAWX76VsBK3OWSnVIiwQRnhs
	6aQpyD5zD02hoeUNFliRMwJkcxnUaReIyPsYrHaCfbiyeIeA2ZByNWF4C1KchFkc
	aDfCsTAEuJpL0EI+m8/LLsij/hSNx/osZUpy1Wod/qxOBm0y7AMlPqPgIyB4IL61
	uQOyPA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890mcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 11:17:19 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6799288480dso6702245d50.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728639; cv=none;
        d=google.com; s=arc-20260327;
        b=nM3nL88Z+BklX9bvMjAAk20OfkKTWT6TphYR+I5B75aO6q3xHfPQ+0VhZwJo6EJzrf
         5rugeUPFlJxczcU8CdQEXDkwL/WzDlNW7s5slGlqX75FKgy9RwiMGRuqWvEgCTX4RiHp
         RKmM+UB4lb0LChsErsERQxhXU4lA8RX+XTnBXbNaecfutrpQAHpDh46ItEjNLt+OcZEr
         NEXOL0ZCXDcMhNWx37mRH0iAqVDM866vQv2+jdvGh6ILXT3/HEpYB2HvTwy9IJuvCDuV
         eIqeX13xR10jhQ3VcDG0I/HzNSec5UhoFHMxfeoDIfZ7DAlO9lrWrhveKxue+a5gp4/n
         rT6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=YXW4/Gynk8UEBCrEHNwSbqOc4UTrD6po55Z3ahcDb1KjM+ysGHOaLTJC/6ciPkubpU
         21Ku0fhN3XPYQcVwE8ivOucJMoc/477AbdJXj9mupcHR0Og2+bWCk6yYxpcoCl5QgjNd
         UrVcWYi1COvE5K5ownPNBMxBQO8mXJqU4kFGXKZI1wnU+RHEQaXhlmyg5J2G3X3bIJZz
         4MPiiRcQ9ZeRe4oPT5ShPlJqjpAZSXPf4lJhuZpTfTlLttjzaRwrApEv5VI9B44kz09Y
         aH/HEQ5RraiJVHRqokHWozY2jVuJN6uNrdxMLvUpZFLpUdwY4p3KydToNYelh/F7uxyC
         6iBA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728639; x=1797333439; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        b=N5lNryJPWT4l+NapIT6BulVh2gh0x6GdmlN+gsIqjLEf7/ySg1xcJCp2Z2GylIB9mk
         NqIF9MlJsoNcW0NO5/rLVy9+cKW08ids6h1A8bdm1L9+8lB9LMsXYzKM3762o1bqbIPN
         IUG7bq+0LoHX8uFabFcZ5KugGbZZSfqzanfShIq86nLDt9jlRBb+CdARJMsB8MRhx3PO
         LvuPoPjHwB0uC4fero6RcrQc3V2uzWXAC8QIriZJAGwrABQXynudADwNky+CCEDbymUy
         ssQfk1xKLPNoq9lmE6+8/zqK5OGG7IcP2pmdFN3gQlI0b1ohos56DsqPdz/eu6tTErII
         7Aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728639; x=1797333439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        b=XLenTj+XFruZMRAHab8CTAdi6KD/SumvSOoXni/9d20OffWUmD0rnJYetMePqOUz/2
         ueINDYSZz5X74KA/bBfggZBQt4+HRwuR7XbuvtUkZxwT9jyEc8lkp1s616HaddH7VGFk
         jhTLuJMYfepzmMBydhxSwzTReipPSob2DcnTKgFlZh8LtC4ZtxKH5Cd9ZiVi7PCG3WRy
         tOC/Mq1bHf+gWHg5X37K3eBQnjj1rH+cFqFGjo3POgmyqUOAT6O/d3+C/KeyhlX9IxtB
         KTJCfIJf+/Mjz40OiYrnZmu1y/wRs2V+k08e1Z9z67PGyJPF/VGZoXR6c8eby53GIbgM
         /5bQ==
X-Gm-Message-State: AB4q+uHGr09XooVNDwjkbG+LvVk8KIpv/wQG8Js22iZcTQRKe663SnxG
	4hoQLBUPc9h0K7ssa/QeZ0uE/5C94knVFMjInxz47O3whJKY21BZQG5yHV8dG8SVpGbDHLmb8Id
	87C0dIlpVzri6/JZMDtdbNpVaLzdQEP2gmBU8XwnRTDLCtlPv1OXufbF2RPvd8R/teuySLjFec7
	4kFdjSnVrNNp7PVNBzeptvsOALDhv4EYuqP5Q1Xrm4o7ZQiPOAnA622Bam
X-Gm-Gg: AZFdTZea3WvHwA3ynXHWclqKQQopDqY08tmaXsAIOs/cYQuzGbWDsq9P/RersKyTzRe
	4MRbgJnbvzfgMJxMCGDk27QoqAaqZcz5dGrsSQAJdgn5Pyoj40ekZbVksJkGIPgS+7uIBlDtm4A
	xlIIO8E1ukpm+VyjlFavjlmmXVol9qBV/08zIZgCyireZjkpaX534QxQe9Cg==
X-Received: by 2002:a05:690e:43d4:b0:67d:acc0:53a0 with SMTP id 956f58d0204a3-67f7247c469mr3149086d50.88.1796728639247;
        Tue, 08 Dec 2026 03:17:19 -0800 (PST)
X-Received: by 2002:a05:690e:43d4:b0:67d:acc0:53a0 with SMTP id
 956f58d0204a3-67f7247c469mr3149077d50.88.1796728638634; Tue, 08 Dec 2026
 03:17:18 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
 <sashiko-outbox-253974@kernel.org>
In-Reply-To: <sashiko-outbox-253974@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:17:05 +0800
X-Gm-Features: Aa3M54q-f1GHj2XsznUJQ8bFw7TJpjVY0_4EyvHgQSN0GnymEZRTp007cV4guzs
Message-ID: <CAPTcHHQMPVOreYDVg8=9RFytuyBdBFiSC-=ByOLPcSmzBT_L7w@mail.gmail.com>
Subject: Re: [PATCH v6 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: DDV5vhVPgRkZ6y6Eng3vcMw6vs8AEL_p
X-Proofpoint-ORIG-GUID: DDV5vhVPgRkZ6y6Eng3vcMw6vs8AEL_p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwG8L4Q2yPecT
 6/4b/08t0HL7YcZbrW5y8644srLP8ERlYxFSkC8TSbo4K3OjexIVCxoPSKi4YYFFNAsvEh2a9hd
 6EEM81aVpjcqhAmiteHNYVDgqeR/nE/jLzrOO++peSBjJKezbDrPmtwBNcTDdJwNAT4w6+pHToM
 78bbILMNlg/3EuGGwkrdY7tHA6f4yt1ezo0DO0GhPWrM8/n9dl16ZePcC5zmLDWAvR4Jfz+Sye9
 17JSgEYo02L9kLmkuk/f5IVURkIqS9VHtDwCweOh9poDldb24H0UpsSZfmGIwe0F5odV9jB2aNt
 atPn2y6funTWn6Urwh9JXujIQqhqxa1y2Gq5zmngxz7hSWUBWFUQ79YP5tvB/1HcTfZfJO5gNw1
 QgU2UDfehQUyPxE/7Peqq/RoadTVko6inUiPcGwBEEa/xYI4QIaAmcLEm8VXOEUi4S0zisafe85
 d27AmQxNDLhgWSPirgA==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e73f cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Mcwym6poZM1uTY6gbcUA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX55Dp2l2ZyKFa
 h0aa74WtsuPE6DnCxTUqo3WdsJJDPIQmGCvsd7nvWeDqsLpltkE/KpGfaevcJbQ2RCwNss4O6Cb
 4j3eKv7HSiRirmY178kripsshxsqLp4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

On Mon, Dec 7, 2026 at 8:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: 8-byte QFPROM slice breaks DT modeling and
>   ABI
> - [Medium] nvmem: qcom-eth-mac: parent-devm priv leaked on errors and
>   rebind
> - [Medium] nvmem: qcom-eth-mac: premature
>   fw_devlink_purge_absent_suppliers() drops links
> - [Low] arm64: dts: qcom: eth-mac cell unit addresses mismatch reg
>   offset 0x0
> --
>
> commit 45763e99cb994b3a5d46b12aed64edffa8a03866
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
>
> This commit adds an 8-byte QFPROM eFuse node in nord.dtsi using the
> qcom,efuse-eth-mac nvmem-layout to expose the EMAC0 and EMAC1 Ethernet MA=
C
> addresses as nvmem cells.
>
> > diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/q=
com/nord.dtsi
> > index fdbe290350ddd..8804629a99745 100644
> > --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> > @@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
> >                                   "llcc_broadcast_base",
> >                                   "llcc_broadcast_and_base";
> >               };
> > +
> > +             efuse: efuse@360d4320 {
> > +                     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +                     reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Does mapping only an 8-byte slice at 0x360d4320 as a standalone qcom,qfpr=
om
> device conflict with adding the full QFPROM corrected region later?
>
> qfprom_probe() claims reg entry 0 exclusively via
> devm_platform_get_and_ioremap_resource().  A future node for the enclosin=
g
> QFPROM corrected region (such as TSENS calibration or speed bins) will fa=
il
> probe with -EBUSY unless efuse@360d4320 is removed, breaking DT ABI.
>
> Widening this node later does not help either: of_nvmem_layout_get_contai=
ner()
> allows only one nvmem-layout child per NVMEM device, and
> qcom_eth_mac_add_cells() registers every child under qcom,efuse-eth-mac a=
s a
> 6-byte Ethernet MAC cell, preventing non-MAC fuses from sharing this node=
.
>
> > +
> > +                     nvmem-layout {
> > +                             compatible =3D "qcom,efuse-eth-mac";
>
> [Severity: Medium]
> Can qcom_eth_mac_add_cells() leak priv allocations on layout probe errors=
 or
> sysfs rebinds?
>
> In commit "nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout
> driver", qcom_eth_mac_add_cells() allocates priv with
> devm_kzalloc(layout->dev.parent, ...), tying its lifetime to &nvmem->dev
> instead of &layout->dev:
>
> drivers/nvmem/layouts/qcom-eth-mac.c:qcom_eth_mac_add_cells() {
>     ...
>         priv =3D devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERN=
EL);
>     ...
>         ret =3D nvmem_add_one_cell(nvmem, &info);
>         if (ret) {
>                 of_node_put(info.np);
>                 dev_err(dev, "failed to add cell %s: %d\n", info.name, re=
t);
>                 goto out;
>         }
>     ...
> }
>
> If nvmem_add_one_cell() fails, or a later cell fails after an earlier one
> was added, priv is not freed and leaks until the parent NVMEM device goes
> away, while earlier cells remain registered on nvmem->cells.
>
> Because nvmem_layout_unregister() is an empty stub, unbinding and rebindi=
ng
> the layout driver also leaks new priv allocations and appends duplicate
> cells on every cycle.
>
> [Severity: Medium]
> Should qcom_eth_mac_add_cells() avoid calling
> fw_devlink_purge_absent_suppliers() on child cell nodes?
>
> Calling it on each cell node during probe invokes
> fwnode_links_purge_consumers(), deleting consumer links before
> device_links_driver_bound(&layout->dev) runs.  Driver core then never
> migrates those links onto layout->dev as managed device links.
>
> As a result, supplier/consumer suspend, resume, shutdown, unbind, and
> sync_state ordering is lost for Ethernet consumers of eth0_mac and eth1_m=
ac.
> If nvmem_populate_sysfs_cells() fails afterward in nvmem_layout_register(=
),
> the cells are removed while the consumer links stay purged.
>
> fixed-layout.c uses the same registration path without purging consumer
> links, letting fw_devlink_pickup_dangling_consumers() handle them on bind=
.
>
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <1>;
> > +
> > +                             eth0_mac: eth0-mac@1 {
> > +                                     reg =3D <0x0 0x6>;
> > +                             };
> > +
> > +                             eth1_mac: eth1-mac@2 {
> > +                                     reg =3D <0x0 0x7>;
> > +                                     qcom,byte-mask =3D <0x5f>;
> > +                             };
>
> [Severity: Low]
> Why do eth0-mac@1 and eth1-mac@2 use unit addresses @1 and @2 when both
> have reg starting at 0x0?
>
> A node's unit address should match the first address cell in reg, and
> eth0-mac / eth1-mac embed instance numbers instead of using generic node
> names.  The binding in qcom,efuse-eth-mac.yaml also restricts unit addres=
ses
> to decimal [0-9]+ rather than lowercase hex [0-9a-f]+, rejecting hex offs=
ets.
>
> Since of_nvmem_cell_get() already supports #nvmem-cell-cells =3D <1>, a s=
ingle
> generic cell node at @0 spanning the 7-byte region could serve both EMACs
> via cell index specifiers without overlapping reg properties or fabricate=
d
> unit addresses.
All of these comments are handled and replied in related patches:
[PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
Ethernet MAC layout
[PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC address
layout driver
Please check.
But this patch also need to change, the cell unit address need to be
changed to the  dts-coding-style.rst required format.

pw-bot: cr

Best Regards,
Hongmei Xu
