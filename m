Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107594;
	b=M/XyaIZwvBawYBSOZ/YCLHj9VUwqJoLh8ydS9Oo1RaRpu4nsXIgwcvhv6a8yi0+Iletl
	 8MwQDPf2g2EkoFsPnHXT0SfbW4xxdes0fX8q90houDnrSfXfg8udHmNqIYAXx/Ks+wyvM
	 N5EV4AEzyoZJQcQy9IP8zAN3bAmngekcfuz8TPGVG0mbukF90m9F8Y72KhhOyitLGp53E
	 v4/z0iwHyuvkcFP/is5Qysy84bpzm+kc6n0Xcl5qMo4fFzKaZy2txCz7YfjFciWPex/FI
	 /bGW3GUIESazrdOWy20/Yv7wjvz43/ZFdG+xWo9noc39dJi4y+R1PWaZnse0IOaQeYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
	b=Tq9UHAQ2Jk03LhlKTcHt4STjCWMOmp3qk0e3E8OrsUZ2RDs6VstTubWIugOIvZZdrKdq
	 uMt2qciuoF4EpgybrfFJwMvNk2xJPz54Mi7QHLh6La8T1wDhPncNkxx1piI0E34+DWZHM
	 27yyBY7R4SKx47+4g5vSP7CdNJE9Y2+QZ8f45SxWTHZs2EIaixegfUBV3BFypva7qGJXH
	 WjdUmsa0B6avJU481IwS7X8ArE0yUK9Xgx/blDGgKgog/Af4CnOTWrp/Y+WltuojHcOSG
	 IxPUGZOy/aVT2o30Rhz+0fXJJQNujSHrgLIlUVuVQyJDuarnY8oS+WXlNdpnGByxXyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xg7lFiKG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9UhhF8O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5596B606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5596B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xg7lFiKG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9UhhF8O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93gB31284479
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:19:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=; b=Xg7lFiKGeHDH74SO
	Ym2RthDIJ04jbfSXP3szE4fbMVY7vLgdzTY5dWW5L4Yk7kqBo0SG9u+Www2BkTVJ
	7Lie8ijZQtaQKk39h/6vkWoRh4lOhuLWPg4hyeHhZe7Ql+/e6aPnuHusqZVExKsA
	UVLulQVuF/PfgcrztB+fh9fACMUFF+o86C2w4NWJirkfIlVwwcoqITxwOrDghz/m
	N91xaMdwAZ230LYtwYCym7x3tTjgulyTJfTBwTOHJTDg2vwdiI2ElUoy9wzliGO+
	5VSb5CeMTwnli++zIvTQ1tYkzgGL7a9y1Eq+o05ttH4k9Vtf4sfyKhLczkfjYpWH
	5iJI9A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stcn0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:19:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so8441387eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 02:19:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798107592; cv=none;
        d=google.com; s=arc-20260327;
        b=rslnaMJpinfH7xUaGRXkhA3sfmAnmqYq6+Nd7QvurXPe+5WQBC26KKaHYAot38AECK
         OGz20HSTltoI8gBikiNBmlF8oKl7Ix6gU6r4vLhMFAvKANBJAmIYdQqMKcgD9dCyFqQT
         e9SwPt3knkMLa6EnDcuj5WLjPSEw2cR/WjVYsUVnyZM2rGO0zN+n19g4HNSpG7QSZ9N0
         f7tFXVjShdz4XXguUqSn8YD8cAa2hQfkGeNi3I7riQGMbObcfnQk77uT4rWz7iDSK9ta
         FfwfMkccrFrLR5acii5OMTomyExw/QEb2rhTkgXV9Bh6PAstQffQe+5rhc63U1LFKJHq
         hlKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        fh=2E8G5L5HRIhYv0SLHRh0bmuG4bK/RxhrEd6+zC1U6gY=;
        b=WHWyK2yjx8ChVWKC8bCJqWNGfSeyi/68Abc+KX3xVk9PF8KbMr7DJujt2Nr/JU0vaT
         /77Mj8MTX+HqLOc9iEkdN/xYgZjtduRgKlmVruQaOTEiRi5pQBZ213EjHbLZY+fk6ffp
         8xB5j/kRq6L0GWERkph9ohNInjKjegNIobeDBjkS/dHKaF659/1souvZL946bta3GU1G
         pIKZkny6de3DpDYg96BXo7Edu6NTnZhbgQL4Bm3oGATovIRxZxLy6haO/lNF66uvX/Vc
         8dvItlXZsW/SPwhAp1dZrXg2qp15NOB4lNMKiZ6i81sTBYQJmrk2mZRLBHxhOZRXe6DV
         F/GA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107592; x=1798712392; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        b=d9UhhF8O07vS9gFeJnv1O/SVe/mvcjNoGH3vOEtsdgxQoz7soKFYPqLyTCaY1/0d3O
         RnLz/1yVB4e839qfduUBxpSAmY7KgmBioV6fDE6qy6qKq7SC4JPHR6JOkVQduYlaQewb
         m0tZendk9X4ZEiLo7hHkIqHtZPSDoFOTUqBs8Bqz+GnQ3lNyv6zcwgklxj5koV9cYIYP
         UMtSw7Ey+BeklNfrHO+qL1Pm8DESD/8DTfehv61z3+Q2DnMY2qa5yCqby+SGJShjedgR
         HRsB0zoJOfElD2OBCismIkg3xljmz8s7oAz6oyAOQn+PUAwuyr9eHZhHqFalcLpIiXPP
         UT/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107592; x=1798712392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cijIUa1BA0KIwJw0dw4ajj3CAX45HgkRpu3let6M1jE=;
        b=Ma+HjpwgfMRvSVP+rRf3dcGEf0NEuuVoXEfvrAJJkAj/WjTiK5FtIn9Hx2cugJLJ1F
         v4UceQaip+/KKNVN8v7idQHyNtg7lf1vg/+2mqg95doW5dcgA+mQ7n8XsbJklQP9/q51
         DL5iDt3i9FJhbjVvyAdDCYNxUz/0tGO7jemsKZEMBNRaA+16gBPgS2hlp7KTIzyk357s
         TidzeGL/JJ/p+f6nkajjutlgqHfXma8vN8YxyHNkI7ilZGOhsWC6uCISarO+fKIP5r+W
         Hc9x3G6e6K3uD0EQk9bsTZa70It5ZL0yNmnPLFn7tKaEBoC1sY/IXd0Q/mKuUvv3jEOC
         op4g==
X-Gm-Message-State: AB4q+uF+oCgeIogO7nyveXQDXnJ7u5N0zlwXz4HTH2j20gGaAfCDso6u
	a7t95j/V2/d4uCg1y9SdedKYEvNB1fhjALSaqggLuzYcMWybFfQYYq01AayCw8zeEJ+5HLHgcTx
	PABSaQBSeUNgcr3VcTpVNLQZfYjOQ2qT/dVNtlEEDUt1GUCE9XSzlddsi6ZsNzIW9zBDEKT0PUa
	7HumlQVCOzV9fZj0CwmKenzfqjSeL5ar0aGBCZEqckiD3oCmY6aL28tIAb
X-Gm-Gg: AZFdTZfNccRyVBG5Ar22cdXrXNGHDH0hvk/ICp/ZMn5wroTkNceiXPCI8nPPLQM7QzU
	75zTIHNvlbY2FKHPXitW/3bw4YoUVO2OeqCmnzObiXgTC+NwyO3dpmMunRuZlO8S2XsMG89yU2H
	KukyW57x6vMVfU2ecat30k7t4Gv5NRfjZKbYZBNA4/yeDLjgnhBZrIqpQ8JpkqY3cawA==
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38b278cfc00mr11401419eec.6.1798107592132;
        Thu, 24 Dec 2026 02:19:52 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id
 5a478bee46e88-38b278cfc00mr11401394eec.6.1798107591581; Thu, 24 Dec 2026
 02:19:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com> <sashiko-outbox-286952@kernel.org>
In-Reply-To: <sashiko-outbox-286952@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:19:40 +0800
X-Gm-Features: Aa3M54pItztvLsbQmDv_tsG0rh0NxWIiALwwAT253HE8mhyW17Uzugq_W8URWMY
Message-ID: <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXy47Sr73FC+Zu
 rnQPTNP2/pXud/22ye2aju/2/RRQGIKY8oT0X/dZHqoXbtr3gRFNPTq0+yNrb9FX14HAtM0W2Ax
 SzBQPLX5cVDQOAwgiB/EMM8juIx3dTw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX2CblEIlOfR8B
 bFwZ519wBAOqqKZTsE5nBRtplDPhgbtTmn0GPR9lOJNrchR0u2dQcboCUJb1eVFLgeI6VzvJ3qD
 NMMMaSLIbF0GgtiiZM+pZG3op2H+/3450zVOVBze5vGb0RkoxggVQIOhZggTFH2ai+6Amlhbf4f
 v6RHCP5UL5BpDr7clLrBUi3kiC/zZYqGao35JAWLbb5s00RT+PCQg55LeG4WKQAs+t1dUtBhNc2
 bQHoXOvaOGAPXns9Svn9RyAG5ygH+PU9kcg4/jUmNrX0jzLv0PPaSX3MvOttkCFkYQpPTaNPhR+
 dC0E7sJdy+MRLme9w3BM9k+FV4zUpzCrqtUkltLGc9cEa/EBqxJgfyEKjtITbPTGW6ebIhHSL+K
 EpjI3WaTtsj01yoa5BuvmowJ5a5/HMZGJECDDlfheTA8b6Z7BpFBhUaT41a708+bS544JG2KVYN
 vwolo09oymvC27lwjTg==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cf1c9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8
 a=JYCcb4I7w2o1SAtVNaAA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: BvDmhMmHpV_OfH_QZhtcW6qkzD2phdLx
X-Proofpoint-GUID: BvDmhMmHpV_OfH_QZhtcW6qkzD2phdLx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
=3D> comment:
"qcom,qca6595-bt" is defined in a companion bt-series submitted
separately to bluetooth-next:

    - patch 1/2 adds
Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
    - patch 2/2 adds "qcom,qca6595-bt" to qca_bluetooth_of_match[] in hci_q=
ca.c

    https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d=
@oss.qualcomm.com

  This pwrseq patch targets brgl/linux.git; the bt-series targets
bluetooth-next. Both will be merged via linux-next.


- [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
  0x1102
=3D> comment:
A search of in-tree drivers confirms that 17cb:1102 is not used by any
Wi-Fi, MHI, or other driver.
PCI_DEVICE() without subsystem matching follows the same pattern
already used for Marvell 0x2b43 and Philips 0x3003 entries in this
table, where the device ID uniquely identifies the chip.
No change needed.

On Thu, Dec 24, 2026 at 2:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
>   binding
> - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
>   0x1102
> --
>
> commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> pwrseq: pcie-m2: add QCA6595 support
>
> This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
> pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
> "qcom,qca6595-bt" when the device enumerates.
>
> > diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/=
sequencing/pwrseq-pcie-m2.c
> > index 56c5d51293c10..48f437c867950 100644
> > --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> > +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> > @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids=
[] =3D {
> >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> >       { PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
> >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > +     { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> > +       .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },
>
> [Severity: High]
> Can hci_qca bind to "qcom,qca6595-bt"?
>
> qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry for
> "qcom,qca6595-bt", and no binding under
> Documentation/devicetree/bindings/net/bluetooth/ documents it.
>
> Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
> compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
> serdev_device_add() still succeeds and leaves an unbound serdev device
> occupying the UART controller.
>
> [Severity: Medium]
> Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?
>
> Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
> WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
> entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
> combo cards share PCI device IDs across UART-BT and USB-BT variants.
>
> With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
> Bluetooth or a different SKU will still get a UART serdev node and hit
> a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
> from in-tree Wi-Fi and MHI drivers.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
