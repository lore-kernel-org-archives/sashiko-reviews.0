Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876628;
	b=egBcxQVtBMMhdB+PiqnhuFc9Kk1GdkM5FhHpLW5Mdu18Cs7WTDGWIW6vLfB8WQggt4dO
	 7XOKBIJvFdJ/tLqO/3vj1D+omjlZCkDCN+CSiDtqQqA+j/kydqIsWscrMJZWMtfm3bwmH
	 PQ2BO7UvM0H31FeK5iN9R6FQxn1vJP1pGt8BaER6j7KuXZxoBfHzOAj+SoF1ZCLtFHs8t
	 T1z9M+ZuN0BX5PfFwDc7URy+hrc2oXdR2X8O0hU6Gaf2A2cyvRSN9pBvyiHMzZIUlhO6o
	 3Q5OUEa1SrXfy11P3Cqsd2uUXbAFEDdkDVrCzOvn/gDMNkc8cjkWOLOAT0/yu3ItUPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
	b=YbrwGI/MuFLa8ZE8zj1KLKXNYyQzVou3EyZkRmuE7jE2GK1Hd6fCTAyib+otCzciXjcm
	 40oux6U24+2IBRUwVaPFlNKks0onPExHmqVuVJt6EugR0PTY2b7yfyErZg5v6P1oW/F+b
	 n/p/6ZmSABRy28BB+GxCDWwlMO06RJ7s0LF5oEf10WOXM8KvCrZGw3oakxvjCT7PDEQRI
	 aY/xgLktoMRXTCMBiOGBizpUHqH7lmQyttibCYlk4a0+0pmue4RxUWhPzHkCxeO/ecFnJ
	 O4HfJuOibCa8PK7IhzwwfM3LlhFy6xT3JJPSYmbdDKCGLlD2daWSpBU6o4gpdsjRjfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FvVo63/N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18695606A6B7
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18695606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvVo63/N
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQKPR874404
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=; b=K+Ou1gm84MoDG87s
	k3OxhpteGTzPeKx+SqqJkSdGAzXNcuZkpu2vpKg4xQfe66t6tNaJu37vmXq42aEF
	NsBcmxsa0lAy3rx2Bhln4Ym6un0qKXj1CuD5L51Uow+0DGp3bZRCsGDyqhKZ7mpj
	w8QwEEsKkcp9Mp71fo/aoGKSagS9AC1YS3czgR2VwD8n7mRSofFlEtIbyEJoFCnK
	gCLJgrD0kwCi/V9sm9SpdV0Ft+LA33cRFt4pBvarUIT3TQ9aU19p/zjnVipVlwWv
	U+JbcpFRfR+kFkRA82iZE7elSQM1kwwnYmPeHs/37WTsO9Aa5cbXwpNxuDYlzJ4C
	i7EBXg==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1j2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:10:27 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso6021214b6e.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:10:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876626; cv=none;
        d=google.com; s=arc-20260327;
        b=Fge0xhqJEH2uV85UvAyl1fv1QZJiJUqG2DHtVjc7DQfLCkh8vxY0/NEp5566BWEf4g
         8yTlu30v8NdNrb4a55cuKYC3tgGKOdTWgiapl3yktXezP1GpnjMqBeovaHWk0M15Xn66
         FMkuPSI8Jwp516yQMCZspkYsgYxGE/3G/NYeydJc3p3ZCejM26y0grDb0Prrve5sJEYA
         yMe1HzqvvqXti6ZgrPfPOimpVRjX8hD3k0qD81ddd3Ww15r5DoXyyvO2k0D8eNcstU4g
         3DliJmCYmH58cFJebC5aPhc15Cw/71zHYx5bWnXupcBCEKlck7XZ1im1RJBT9Bcw01M5
         6opQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        fh=kN3DSR9XEPkbZ48CE4zt2andyVY9vxH+gqDzgUsxeWw=;
        b=eMPbFKgizmqPy6mrM3tQKRmggmTQgi0vGPnn5dFnNLnuesn5lx34Cq1Bk1BHgdNtcu
         +ZOGE1AtILRg9mL9Evb6EwuhYADuI4ApVKd77MQ2vmZaT2whi9+s8pnhoi+GSaLpVEQm
         wEdjW2c4pRAqtcKuC+BsGqmiVJU6v6HTkBeJ8S66gTlwYe5/kA08odOPHr+91iIznjaw
         VPs8bJ10CRmH22XSuHyQeIiT5gOnt07fyNOuTB5DdTdJ006FQyeZOR75Z21g9ICWmAt1
         2xSEs+7OLDRtp/8NBpV+8yHAqvdqVgQILNQz+KUTBHlzcxq614na7NawDd5grEZg7bYf
         SIhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876626; x=1798481426; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=FvVo63/NWzOVvy2d/YOu5GOSqY3oHbMT1dEurL/mTG+Q8ClbAWk9dc85WVxOkqhBf7
         jcukAiCZ1kW500KKPWZsF4wHPdlhTyvNIeMUNU1uL8aCd3dYquWXyagMkGpGtLaFPWY7
         ukzq4Z3sTcObsAywiQ+tqrOMv8UPn4BNiH8HGX6rXOoAgh9hU9PGiMh1t/xvaoXhRZzK
         FPEouR1xYI8TVRKtMMN7knOUUfMqw2pF7r6IY6k6Ylp8JAxogUXZ6gKeliGs3w+oHJUp
         PpcgDzSGUaha3BfxI88u1ySeJmAQWpNrxlVYFXbAGAn3rdy7Tavzp485hO1YWoliPvs5
         tM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876626; x=1798481426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=HBTzdTY4CvemzB7a7mpC1PoTAn2bincHTS7vJLV86XlVBAsk8hDL2fxco5E+qEaYP4
         rvwt4QCmNlmmLHRZzc5QUsXLN9eAJF8TwOxzmVvsd62d7gnR4T6aE8QXFRTerxiLX5Lq
         UnG5/bSQqRKJuGtYMbxgcIFXV+cyHnUL55ORUmemUb92x6jbClrffbyXW8eLe7NawN8X
         K1cxB8eSqMY8ItxoHpcr7tTESrO/ZONnEaCkZsO97/Potk1B3/76eHS+upqo97rJKO9B
         wykpMVqfalyvMySOip7XHzq17xFQ3WMu8DjfyOcjqt/U6ap4Cq5KIJmar+CZNb1e500j
         d41g==
X-Gm-Message-State: AB4q+uErxWYCv6G6E45TKN/UA/JO9wk7BxxIZ/uh2yTvmVpMLAj6XDV4
	e4A9J+GfcQw8ypXpwt6a8KsPzuJhHuWUhXUiu0mXhe9jpCQhGxWxUZ1H+gpInsYe2I/e59iMKE9
	YqxCi/47/+JvrNivot1geYIRI0+91b5Y4E14aSsFHs8XK7yeajXGSeDXk58W8qh3Pj+yZouMquY
	I0kgwMFQRdIzEdct00z6CHhZh7mLPXrqDVfe4CYB3gH0NU0jN3lUnNS3nVTmU=
X-Gm-Gg: AZFdTZffXLhwOcPpjQI2lli12XPh+jiSxkW6XJL6tah8BTjbSDjosUYo6r58v18bbSQ
	VwjLsyuNoxzUieM1fIi2RZVNOB7aKWb6bLH9JHZ1IwHr/xLWju0qPDeO8h0DI1RgPuC4dSpPPGS
	zPWgm+VYOoGQffPlGUkNIMg4UE2B17Y3X7bvtvxxqNp0rAP3PNVUIQrgWPi6MDBenlSsl2rg==
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-58541960570mr7245614b6e.14.1797876626182;
        Mon, 21 Dec 2026 10:10:26 -0800 (PST)
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-58541960570mr7245574b6e.14.1797876625556; Mon, 21 Dec 2026
 10:10:25 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com> <sashiko-outbox-281986@kernel.org>
In-Reply-To: <sashiko-outbox-281986@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:40:14 +0530
X-Gm-Features: Aa3M54pxvjBY93pAvNccTm8pS50Kp0ItPnPgdK2Tne3XLw8vu07n1LPy1m3wtlo
Message-ID: <CAMyL0qMQUx6XP=oxW3bsH2nf8S6gLdES10TgYMqvsCB2VRiYUw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX8rZozM+VRWoQ
 BGJrbhEmV6j0R0DwDoJ00RbWouMIz8Dz/5xIHKvZFJpAVQKS70n8R+dH8yPvp5sz/jLI/fA4fmF
 xn4unOfZ1s1oBB8JmcHVv+B16RCtaGJq5H7neTCUs0ENLiAiuPnoaKXVvkfpw83tVzTHWTV864N
 1K/YhSZTR+Y5pkZC29yahKAVBJaGmtc93LLO7YbNBmWcAX/Py56yPld5HW2q+YII4QKta71luNf
 osPtvtz0Rb8cyeGhIT6429ZWdBo25USZoQb21VTUvmPEZIUD4kmWjmdBvuJZl+isObMBZwecwkk
 sGb5zVYVit+JpDPUh0pInBy3hIMRjxzj+hCpl0NDmf9cWUc3RH+vzlTTvUFHQ22+keUxiEPPRGz
 qVoW9vvUyTbps1qf+LBIYdB1HK0Qlxpe8CgSWsjw9TdRFs6hk6VKRIo+swP7VTzTs4XHOJSI+B3
 wTuBDCzSkn0ugFWhV/w==
X-Proofpoint-ORIG-GUID: TOFCn9khXoKKUpZWGoKPXvN7cxndPOow
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX2r7b10ndgvZT
 KxHptqK8aK0bs31roMn6UXWfaYVVdP1LVvL4Oa7vJfo0weyqkPyJmDJNHDDejJxuZehR1Ho/uOq
 eRiJJ69NHomZhjjbH7bHBTO2Dnhuv/c=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b296b93 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Ex6YUc9Nz5_iNZTpMxUA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: TOFCn9khXoKKUpZWGoKPXvN7cxndPOow
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210042

On Mon, Dec 21, 2026 at 10:29=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: PCI: global IRQ added to qcom,pcie-sa8255p
>   without PARF reg
> --
>
> commit 4807df782f86125ef8ab1a296474fa81fbc1dfdc
> Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
>
> dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt
>
> This commit extends the qcom,pcie-sa8255p PCIe root complex binding to
> allow an optional ninth interrupt named "global" in addition to the
> eight MSI interrupts.
>
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b86384..fb99741a1e88c 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -36,9 +36,10 @@ properties:
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
> >
> >    interrupt-names:
> > +    minItems: 8
> >      items:
> >        - const: msi0
> >        - const: msi1
> > @@ -48,6 +49,7 @@ properties:
> >        - const: msi5
> >        - const: msi6
> >        - const: msi7
> > +      - const: global
>
> [Severity: Medium]
> Can a driver service the global interrupt without access to the parf
> register space?

The global interrupt can be serviced without the PARF region.
Its source status, acknowledge (W1C) and mask controls are
available in the DWC DBI space  (PCIE_SAFETY_INT_STATUS
and the associated mask register).
On this firmware-managed controller the DBI is the root port's
configuration space, inside the ECAM region already described by reg.
So the interrupt can be inspected, acknowledged and masked through
reg as it is today.

Thanks,
Mrinmay
>
> This schema restricts reg to a single PCI ECAM configuration space entry
> with no parf region (unlike qcom,sa8255p-pcie-ep.yaml).  In
> pcie-qcom.c, qcom_pcie_global_irq_thread() needs parf MMIO registers
> (PARF_INT_ALL_STATUS and PARF_INT_ALL_CLEAR) to inspect and clear it.
>
> Without parf or another status/ack interface, a driver implementing this
> binding cannot mask, inspect, or acknowledge the level-triggered global
> interrupt, risking an interrupt storm if it asserts.  Today
> qcom_pcie_probe() returns early in firmware_managed mode and ignores it.
>
> If the OS is meant to handle controller events via this interrupt, reg
> would also need to expose parf; if firmware exclusively owns parf and
> link state in firmware-managed ECAM mode, should the global interrupt be
> omitted from this binding instead?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pci=
e-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com?part=3D1
