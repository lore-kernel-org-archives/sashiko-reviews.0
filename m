Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265158;
	b=gipQwi+tHOE7ViNbVPYMDED85FtBOb7IXvm56g75Veto35aoNRWCKux41m9uGlb0uIgN
	 wDv1hntfgvSZh+rPLSUm1wOU+t8ewLXct03DmhDwwfFb8lRmKAJzx44M7ZP1Y2GqXtloU
	 Nk5CU3RgKMAwuc6jBRZGsgibnH51QGrSfCf2xbcs2EvXVHBdxuPgepVfdMj0UXxVbf5Oi
	 bd5Z2maYALlmasyR6+VnzvJ9B/Nd+u5QTiGMxPGsCiOTL5IPTfIGdWE0MAXjlT6dOfQpS
	 3I8KOI+l0lZLyqbMlwTBnBXmdTusRTE9A2jBEnOakP2Rc0/85gBt1NmfyKcurb0IGIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
	b=TuUdYPtt3rxQy6sEQMS/jfxETdHKXqctFjZg/zgEaSk2eX+lFoXxHtk3EsF6K06932EX
	 aXDWjawjiYglGiwntQiO5UMmrhMfGEHbbZaWp8wmUXC9A0laMZRw49nGl8I/N7BDbLWjV
	 OxCWr3UUPo+TfpeM8XEZfMFOsO/MzIpQKG93bfovpNwLG3qynu5wy9FcSUrcY75kLebNF
	 /kTfKDhJvwAcy7wF0jZqRVvkDCP+4X632eDwj6xSMcUJ9f74Lqucc+/xL10ZL46kGSVNY
	 Kz/Gw+aLNKDdz8lEi9S4ir5JVeKdiSQ20+n5U0c2VXwy0QopVSpp31wZh5nzzJ5LcyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOEktMeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dLbVnFQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D57606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 02:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOEktMeL;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLbVnFQ/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3066pq306562
	for <sashiko-reviews@lists.linux.dev>; Thu, 3 Dec 2026 02:32:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=; b=fOEktMeLp9mwSVOA
	AeKdQD04oDq7IKNYNhYnP9TnQ64pGao4a5YqDT49qrJF/AT28fRK3Z7c7kWB8Pof
	JNeiNPhMAI4zTwPrwJu8ROufgyFOnXRzkvpnOpQwBIcKroF0D3bzSsrS/KvRIawg
	5xO+WHlg+U+pk7r5/Me9DE6IMb0Fkkz9X7io/aya27hDtlPOs2/JUdIWkhq1AFmY
	raWIOuMd/dYvs7NsSVOG7Io2FYa4+/NgAfF3s+iQh9z+egZ3EtgjjaAgSJZCIhgp
	YFCQDhjpT4xsRbtmUrr9nIa7MC64APM13TPpEFaKDagriC49th0GFZhuVcG+jKoG
	t9KTkg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt9vbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 02:32:36 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c041acd09so19923868d50.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 18:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265156; cv=none;
        d=google.com; s=arc-20260327;
        b=RQOS/FQISatJtToXf0Bxw0RvXMQK4dot+gj6Im0zZX1TvyinGL+xvomL/Z0abK0hXC
         76SlD6wQQg4MqFXGjDXXI7hkmgsziYmV5/1MFRAd5JXJ745KXr6H5vK41LBzME61stc7
         WE2oo5ysHyFcCTz3elG0n0xS61lWwWtv0TdzFkglP0UF8AmwafuyM1s8G1Yb4cU1dcyl
         NLovA7FAAfGkjYfP/EsxattoWcN93McW8C4SbpNqV0cs3Q1tT132C2uFgl4GySSogJ0Y
         OsgPzifb2ZKapNCmSCwPARUwSg9od9lLqfwnB+S/yg/V0L55f9wWxw8fQS5pbEH4Ev5g
         tQfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=adDir+XBkm4TpoQWaE5Kwb5zTjbirkwf5FzagJDFbcnDzZOLcceFbeiTRsv8QI8d/c
         xfDAu6VS5EAzrmRGvKwtNLj4NY2F5XOuivR9QKsE03JiP1KGAKfL6Sw14CZrRJW7liBZ
         5QtEKDrrL6szVRvjswZXRIy30zydOwmVNokO6509/+2PiokwrO4YO9wuf7Z7SbiOulr3
         EwDSAAzPjlHt5bBFcQhhZx8y0YoBkm764S7WeqAXDaIjkF3yVVc7erHTwYho2Tj7lxH+
         BwvckETeww5WqutTaJBu6uE6HLo5Zw9auKP9BDTmPNyTeZRcjqwt7IhODcEEyWvqspSn
         e7zA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796265156; x=1796869956; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        b=dLbVnFQ/4Nja1OoNWgdjpue6T0pIJXaiNmd98YQUTHPSvsMIFoffw9+cBtu9imF9IT
         DGzGvBmuO21q2gv0gZWcee7Dzo9EilpTbYy+8cm6+kae61cSKMXMbxrwhBKYaNBS8TEe
         8EpPoyIYMjHAwLw2Du27xW0WKbTliKbiWyOIKLFDVO/Mchu8aY405WdGV2snIKn0QZYR
         ejIuhSx1bDL5Ec5quVDM8biGBpiRmGDcBGlYOQwbPyuNcYhdkqeN8auGIOYoiHkxuHZD
         IbiJA9yV5hUYGyC/FjjEMIeNsdFUC+DsKmhwCE9KctoBR7FzZvKHCew8vgfdmpIlvdyE
         elLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265156; x=1796869956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        b=xDmx8R0jjEaOIfPFvfTeCmJkIMMxKOkxtc2KryAbxYeOueWofdROiV8a9RifSY/biH
         N42JbQ+n2eFZd+mah2yu/F7/+OwmdmMqfFvrO1lEv1DLBEBEkJMZpOKUzHbnfFdc7sd+
         7YwBoObWmJmXQ6Al8V/APgb8frdDu8dnWEj3822tYxOfR5fjkbBYWtdR6mfiTsCSN03I
         f6OLiUiojAuCIzDx27tvDIfTFHBnJZLUnzC+Zk1aRkmw/qNbsuTQk3nkWeqn0dyoz6jQ
         CYrwvLQLSbJQC9zONmVlCRj7NcuYykMmSOrs9vrQnfqmsWEu2n1E8Uh/rWLXHSFRgAVb
         AJdg==
X-Gm-Message-State: APuU4Z8rmdD8WDvc+VJ+SirqZq49EMZdM12fT9GtsKFtUuONRJYsre1o
	vqqT+OfAuP3mabvCs/GmihYjIQ1tny/WFK57j2vO7qeqLL1lnTrTt0y2pLoGZfuC8+g8RJ05SYf
	Nb0DfIZigjbS/2c44xYhIZCmtGtsblcfGRRsuLxSgE5Mfrl38AMC8DUtdOIeqqYuW/Wq9P9yKBh
	jwYniuEHvrcGMw6NsKHTOZLGb3Cjx5ccCxA8CROcd8GRq0bamN99J5/Ufj
X-Gm-Gg: AZFdTZdXZEeBbHYCs/5cUZB4c20KNdmQp1VNQvdK5AEJR6Vd2zi3R3N9DrtYPDbuzRt
	lr+UXzTpk5nQmpJ81o4HPVRyveiKR+y04Il2WoD6gj4IPkJ8/YO9jI5It4wquS7y77yKOuNm55l
	euk3bw3mbGRHeg2rPYuljAs4ZgdoEUCOXs3iQzOXfZuB6YBj3mfz/T+RaxcA==
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id 956f58d0204a3-67df42b5aa0mr16220709d50.16.1796265155913;
        Wed, 02 Dec 2026 18:32:35 -0800 (PST)
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id
 956f58d0204a3-67df42b5aa0mr16220696d50.16.1796265155290; Wed, 02 Dec 2026
 18:32:35 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <20261202-nvmem-byte-mask-for-split-macaddr-v4-3-039f1b0afeca@oss.qualcomm.com>
 <sashiko-outbox-245643@kernel.org>
In-Reply-To: <sashiko-outbox-245643@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:32:23 +0800
X-Gm-Features: Aa3M54obO6JOe7aR7iBEKB8GisQKFIANdUBV9UpnGmapGDW9G33GG2kU_VJQ0VQ
Message-ID: <CAPTcHHSgpTnSCXPs-ADcKvQ0mEJeN+WDvvPuEyXccDyPYQwJrw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: I9ffDiaGSdhsST89hPTi-joHYTmjn1yr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX+1MFtdLOKHyG
 EVPlgSHZmASyp8rv7xUYvNmcy4P/ImSJiNpjENpDg8qMMDaFXuSneHl6WuU/OWIYGN7Sh0sgg21
 jihPY4u1v8v6FCLxAssLnCMys3qC8Tc=
X-Proofpoint-ORIG-GUID: I9ffDiaGSdhsST89hPTi-joHYTmjn1yr
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b10d4c4 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=jNwqB-lXs22JqI-VDwwA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX685FFWUOtr2l
 2kE2PLOJ+R7VNR8rvwMKzTMv3nDsBI8jH4HN6mqeoH96YqVyZJ9IrABFNMoGpIwLzpPILEIFWGZ
 vR2AbjbOTPsuMJNoNLu2cfDd46gQ38Mu+sg0iv7zi399azs+rQE0UPZao11WRnZqGy41Wbenqih
 hcCA8Pk1EVjmyGxriVMDrlXpJbTApHiAOLQVDY7ekVWf0wVo1VIWFUour2UZoWW7uJHmgdmijL9
 WnH73RIX/6VcdO4XGkkzq3uW5bh3yOp7mPb3wCQDWH6V80ObJZk3wxzavQ3zB64Zl4AvoiYw3aT
 47vhLyk9E5lFAJGQXBDpNhccjsXSGIZyXcdCPrToHz0ylw+r0Wyz4RU8WxjB21q68dq4rUh21/x
 Vq69gQB+4U7rwt7TA3fFgVipVlH0BNzZ5uH+tCPAQ+1ArBIXORhnSlvZfTmIVSj7FiDNBxBpRkV
 LS2ixczaU17/vmfm+bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030009

On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: nord: efuse@360d4320 maps 8-byte register
>   slice as qfprom
> - [Low] arm64: dts: qcom: unaligned 6-byte mac-addr0 cell logs dev_err()
>   on boot
> - [Low] arm64: dts: qcom: efuse@360d4320 placed out of unit-address
>   order in soc@0
> - [Low] arm64: dts: qcom: unnecessary #address-cells/#size-cells on
>   efuse@360d4320
> --
>
> commit 0e88df0ea7f12e01b6e2d01adae2774d3c1a1151
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
>
> This commit adds a QFPROM eFuse node to nord.dtsi to expose the EMAC0 and
> EMAC1 Ethernet MAC addresses stored in OEM_CONFIG8/9 as nvmem cells.
>
> > diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/q=
com/nord.dtsi
> > index fdbe290350ddd..cfe1f39648fbc 100644
> > --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> > @@ -1471,6 +1471,28 @@ rng: rng@10c3000 {
> >                       reg =3D <0x0 0x010c3000 0x0 0x1000>;
> >               };
> >
> > +             efuse: efuse@360d4320 {
> > +                     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +                     reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Should this node describe the QFPROM corrected region at its block base
> address (0x360d4000) with the MAC address cells at offset 0x320, rather
> than mapping only the 8-byte OEM_CONFIG8/9 register slice at 0x360d4320?
>
The QFPROM corrected region on this platform is not exclusively owned
by a single consumer. Other devices are ioremap'd within the
0x360d4000=E2=80=930x360d8000 window (e.g. a device at 0x360d5000). Mapping
reg =3D <0x0 0x360d4000 0x0 0x4000> causes the QFPROM ioremap to overlap
those regions, and the efuse device probe fails =E2=80=94 this has been
validated repeatedly in internal testing.
The 8-byte mapping at 0x360d4320 is intentional: it covers exactly the
OEM_CONFIG8/9 registers holding the MAC addresses, without conflicting
with other devices. If additional fuse cells are needed from this
platform in the future, they would be added as a separate node at
their respective non-overlapping address.

> In Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml, the reg
> property represents the QFPROM corrected region as a whole, with
> individual fuses defined as child cells at their register offsets.
> Modeling an 8-byte fuse slice as its own qcom,nord-qfprom device prevents
> adding other fuse cells from the same QFPROM block later without breaking
> the Devicetree ABI or instantiating multiple qcom,qfprom devices for the
> same hardware block.
>
> > +                     #address-cells =3D <1>;
> > +                     #size-cells =3D <1>;
>
> [Severity: Low]
> Are #address-cells and #size-cells needed on efuse@360d4320 itself?
>
> Because the cells are placed inside the nvmem-layout child node (which
> has no reg or ranges property and defines its own #address-cells and
> #size-cells), building the DTB with W=3D1 triggers a dtc
> avoid_unnecessary_addr_size warning on efuse@360d4320.
>
Agree. The #address-cells and #size-cells on efuse@360d4320 are only
needed if that node has direct children with reg properties. In our
DTS, the cells (mac-addr0@0, etc.) are children of the nvmem-layout
node, not direct children of efuse. The nvmem-layout node itself has
no reg, so efuse has no addressed children =E2=80=94 making
#address-cells/#size-cells on it pointless.
Will remove those two lines from efuse@360d4320:
 efuse: efuse@360d4320 {
     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
     reg =3D <0x0 0x360d4320 0x0 0x8>;
-    #address-cells =3D <1>;
-    #size-cells =3D <1>;


> > +
> > +                     nvmem-layout {
> > +                             compatible =3D "fixed-layout";
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <1>;
> > +
> > +                             mac_addr0: mac-addr0@0 {
> > +                                     reg =3D <0x0 0x6>;
> > +                             };
>
> [Severity: Low]
> Does registering mac-addr0 log an unaligned raw_len error via dev_err() o=
n
> every boot?
>
> qfprom_probe() sets word_size =3D 4, and for a word-aligned cell offset
> qfprom_fixup_dt_cell_info() leaves cell->nbits as 0:
>
> drivers/nvmem/qfprom.c:qfprom_fixup_dt_cell_info() {
>         unsigned int byte_offset =3D cell->offset % sizeof(u32);
>
>         cell->bit_offset +=3D byte_offset * BITS_PER_BYTE;
>         cell->offset -=3D byte_offset;
>         if (byte_offset && !cell->nbits)
>                 cell->nbits =3D cell->bytes * BITS_PER_BYTE;
> }
>
> In nvmem_cell_info_to_nvmem_cell_entry_nodup(), cell->raw_len is only
> rounded up to nvmem->word_size ahead of the alignment check when
> cell->nbits or cell->byte_mask is non-zero.  Because mac-addr0 has neithe=
r
> bits nor byte-mask, cell->raw_len remains 6 and hits the !IS_ALIGNED()
> dev_err() path ("cell mac-addr0 raw len 6 unaligned to nvmem word size
> 4").
>
As Srini commented, this design will be rejected. It needs to be
implemented as a custom layout driver.
With the new design, the driver itself would handle the word-aligned
read and byte compaction internally, bypassing this core path
entirely.

> > +
> > +                             mac_addr1: mac-addr1@0,1 {
> > +                                     reg =3D <0x0 0x6>;
> > +                                     byte-mask =3D <0x5f>;
> > +                             };
> > +                     };
> > +             };
> > +
> >               ufs_mem_hc: ufshc@1d44000 {
> >                       compatible =3D "qcom,nord-ufshc",
> >                                    "qcom,ufshc",
>
> [Severity: Low]
> This isn't a bug, but efuse@360d4320 (0x360d4320) is placed between
> rng@10c3000 (0x010c3000) and ufshc@1d44000 (0x01d44000).  To keep the
> nodes under soc@0 sorted by unit address, it should be placed after
> system-cache-controller@21800000.
>
will move it at proper order.


pw-bot: cr

Best Regards,
Hongmei Xu
