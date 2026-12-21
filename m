Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834421;
	b=4pj2DfPh3gEsg2KVPgjih+8oOY7HJKXwicsYti0xZ4E8rlYjj0UwkQp6yU7epi8XUB4i
	 JXvJ8gJTtqpYDhb17eF4RYzEfGJjf1VBSAzYqQVA8YN9T6KwCbITLJIYy40rYRGwxCPe+
	 CzwIUK64qwmHz2qV1/84G+EfDfZMEv43oAoercI0/2sXoGbPlmn7HuSJvWJPqpeJcLu16
	 Qs++HOeV7En3Mvt3URWyRzjsrXHp/KgLQguX5jRLXGVvXBX8h00uew9zWvMbi0coM9+3J
	 eMFKl+Dg3Z91nPXzEHz3TGaBPOJj154rWKdw0uoTR8KP81hIZoQqkKfsUpxNvKlNU0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
	b=rE4lr/M2c7s2uhZq51bmQ1UjPXT3sgqF5wUvMsUAoLtNyaUHIVppOgjNtyZJQGyvawQb
	 ffEvGCMPZ5V32mgbsegG+ciHOxzBniR76hs9qZu7c48gsQPKimDV2f65LCYb519gPXud4
	 IQaN7e63EKCFH2FTRQzI7kW0vya+OH9A07Hi+KfPR72CD1Nu8vVmLjnr3CeXtpOaKCvbw
	 UztgCPFxJ7/iJXqoWO6E5+fB7Mep55GzCdYvGNTEHm2crEyUF4Cp8R2s7Gd0HaqJtxncG
	 GCa4LW169NdGkV5jEhNjc+wwDh1jfEdxMwPi9bZZPvENkFj+Owzhvs9I0CO0SsNCu2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUoTp5Uy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kINobq97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFAE606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DFAE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUoTp5Uy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kINobq97
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4abAc3666141
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:27:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=; b=FUoTp5Uyb0EGGyPc
	kMD7qN/FqkELaDORzJNFNfGI4pwDsy84YFT5TC6Nk08R5xxu7aNLgAO3Rob8fLtK
	c47nhBADOAaxzeKbcQU9MPNVZhfiRgwVsMdiNxst26Su/eB37BVaYX1sxkJMPANH
	W9MiDsWbF1Cuu+5TK7sjWfKhvfMPgoDGvsDPTTh2eNVyxyEiLI9tsOvmKjtGsBu1
	ID/kv5439xbIEo1vmb42K9T11OkW+vk4ybMyDRxUkW4S64CFVU+afLeopatspH81
	P9URvmJrIajrfkt7/biOtsqOxAFJJoWfMNFRbKzKsZZ0cT5Ph8UgkAljGfQkdhD4
	Cyoyvw==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw9tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:26:59 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so5846897b6e.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797834419; cv=none;
        d=google.com; s=arc-20260327;
        b=Tpz8ozvlJVhRExuVuEjSxxIyL30En9ecu6AzwKQCdBC+QYpVRkwc/IprnjeeTliY3+
         yn1PoHeej6oBARFhTs/sz/t2AEiPS/R0QnuSUGfCwu35SVjePG37+93HIFD8+cSGB6Ei
         yAWo0i22SrWSGti1ZsUv2L+hVsSnvB95ic3MdGV69GIgtUfWNMpQnHuWxIoVOcg5QQHd
         dmwDO0zeWnLsRZePgmjQdJDI/4VcHMH3tp8iqiQDFFrOawof0kAwVgDQA7edhEqhhlvn
         knjr15FEY/5uSlVdaKnKRbCEz0EpB4XcciMv+XGG1UUcmHJaqMso3LZp+7hJCzNyc9qc
         nt2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        fh=9ZK2fjd7yBJTnQPXJp3BVgx9kBwOnaPQBP+5kGjAU+Q=;
        b=o5OxH8XyY8n0fBUlTnauptd5bSv8Ql0JK8wI+utXvI6GX5MWXCGMU7Df94/LDN5xZE
         UZG+xrwX81PiVHVvgXmHFmfJwv5wZ2FfvoJG+08HpevsSjgzhux3P/bsoI4NhZobiYDq
         541PVVKv/matC++YpsvsXfCrZ5OgjuKmwO9Oe7ctNALz5D5FIuif1aSK8vcHNP2H9xMe
         glHP7IZxwo7IFItihwwd24w9y/yTlVR1bEaGj9cHYUohAyDVlVXRKd6BLGZMr4oznZ+z
         1MoVhnKHmHxCN9VRB9mwzGyZGXehKfwlVxH0QhCyZzq6Rm5k5A6BKsS1OXs8o+CKitlQ
         yccw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797834419; x=1798439219; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        b=kINobq97IE/x/R2UymbN0/mMwv2mPrv4n5D9eP86FA+vUKUnnEogywkhrdPvl58shT
         KYV92vZogvZs2UxT+t1c8vP6hrOTEwOTj8VxL4jsKPBoMuM2LHWNrK/EWIJR767xlE36
         VLaDlgKKyVH50czPGlpHIMReCv6fJ5Ky8QdjnGI6WGaYjMguQik8HnTZrzcWYJMAM0ll
         hEo4B6hflXOtQMMBL6DJJKXq3gROtiDJaMJ6YSDPB9UQTIBxn7gTwSLT2sqZraHxBgr7
         VWYA2MHSGTRXHaFNufiorl+O9rfnnesp1XwqoFUBCl3dAqSOO4IwEwwFdsOG8Am/1EsJ
         eshA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834419; x=1798439219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XoWNRJquiEov5YJHqX6Fp5HOWoglH5+hJY6OQwxqw=;
        b=YjaOJc7BkHy/HvMQytGbkfdpdBTHUkXebJFuf7X3VaEkkzg9hIAwTrkjc71kUVjvs+
         Msdoj1XLQu2ps+PMxDfc2PtCmRTEv4aLC0ma1OWjORe4CxLu8jip5kGulGxQydFVxJUk
         a8/TqkHmrSU/Ja21j9bbzJuoucjFF1kTNXNzuBceMgzzQiQF/bDzXUHT872yeBpai3/A
         C+IO+eSv5HXis9/JgIyImv9vuGyaMOXKoVyeagKMZ9Haxs+jGRht2Sd8Eo3xHhtLCxfJ
         MxITUNujZ4kK6Fftm4iekH7a2DIsbJUUwJxLISbt4pC8a7EAI8tnb1SI4xLpfyggHe+d
         ecpw==
X-Gm-Message-State: AB4q+uHzltofZWF7ken7bpVQYU/5oAL4xMPpt7SDYHDkVPvsWYzJ68z0
	fxSz+DtsLNQ/qalCvi3yrNWT7ziHmzZxd8oKEfA6lNyttTXQZGIfN9EeELx5ZM3WHRBrUSR0PYS
	vssBYN+FbERo1ttp894Y64/bSQRHFd9jvC53pKnOGB4zlO4CFtNOQ/K+fqaWjoPWr9eWFmwW2sL
	t+Hr868gB0GyHmcwsqgAvZQdD9KNEEhCEHaMeV41a61DlVrA==
X-Gm-Gg: AZFdTZfGPun689zB1p5FO6/1/M/MawEuiKdD8AFnBTd8jluGi66cW5PHkkSj/UGlJ5P
	wnBrieLfApf0DEzBqFP5PTzaJncLkJ2GXnmCwwTkLFFC7mkQn+U2kMxThI6a97T0mVNqDZLH2uX
	cSwOIQNDYpAyWkEziTww6ra8FIb8iOeLSbXJbrHuIy8zMd6Xkdorg91kgTmuDYjMG1I1wG
X-Received: by 2002:a05:6809:4a:10b0:586:85aa:f250 with SMTP id 5614622812f47-58685aafa3bmr2207244b6e.30.1797834419235;
        Sun, 20 Dec 2026 22:26:59 -0800 (PST)
X-Received: by 2002:a05:6809:4a:10b0:586:85aa:f250 with SMTP id
 5614622812f47-58685aafa3bmr2207237b6e.30.1797834418829; Sun, 20 Dec 2026
 22:26:58 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
 <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
 <sashiko-outbox-254409@kernel.org> <ayE54tcqIJMg1PUC@debian>
In-Reply-To: <ayE54tcqIJMg1PUC@debian>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:56:47 +0530
X-Gm-Features: Aa3M54oQKZ4jPrZ1Eh4AH2uic5t6dCrQZpc5YsZDST34x5gGdemFvU58oPHw2Po
Message-ID: <CAMyL0qOSoC_L3QHLQf4v4-qM1cVAM+cWvmP9PFO3yJmkoGxDvA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c6b3 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=Ms22TNfDtZ08OKXQjRwA:9
 a=QEXdDO2ut3YA:10 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-GUID: RVg7en7turyNk0k-5fd81mDRTNQe-_Cv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3iuCOj/FH5W+
 qCtoTxptipZvPQ+JSF+OEwmdjfDYrSWcBgmi2UKFBFTY4Lx9urCfTNmLp1tDK9H0FVygBaf8IIz
 sqMUeL6c5/kDfWggvZelAE/7umubWovjn0fltJvLRq1WZV175c/miPW9Nfw/aY1KpgsXQTFfcF/
 liL3eM/DIZKdDtGqIde95Bv2+n+oMwdyfc0WAX5TU1yITcHMj23mDa4pH7STWtmOLOEGmjINnbz
 8o2mhMcjYPBRHRtfk9gdYROVcXCGulA6ET2WXYdW7USaPjLkV3SJ45mkOnLj0a6cVY2ehyq7WBe
 ZxCulUhLJnqV5+/V1geiOZybEXLZzZSCtmFxuW12tuviOLuUcFaVDwl1yU8e1wp1R6IcV3X4OoX
 F9fdrLQz6gcdEBNJeuLSEWDID3tSqBmnRxpfsnQPmV12x/lnDuXHAWmVelPqEcSNxlU12/aHO2N
 jY4qdr2tfDpPiteYRrg==
X-Proofpoint-ORIG-GUID: RVg7en7turyNk0k-5fd81mDRTNQe-_Cv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+zEfDklK/UiV
 R+2HMUJS7fNZKJjdZju8F/WILPa/wlFI2L6jEqLjT8z89pfIHNT6CC/gGga1P9xRJI+oTp94lGc
 m4Xn5FwA0buh1c/SD5TzZASq5ykS68Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

On Tue, Dec 15, 2026 at 6:33=E2=80=AFPM Manivannan Sadhasivam <mani@kernel.=
org> wrote:
>
> On Mon, Dec 07, 2026 at 03:56:30PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 6 potential
> > issues to consider:
> > - [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
> >   in reset
>
> I guess this can be fixed with pm_runtime_put_sync_suspend() and
> pm_runtime_resume_and_get(). But when there are active children during su=
spend,
> then these APIs will return -EBUSY.

Thanks Mani.
Since pm_runtime_put_sync_suspend() may return -EBUSY with active
downstream devices, it may not guarantee the controller reset required
for PCIe error recovery.

>
> > - [High] PCI: qcom: concurrent unpowered ECAM access during firmware
> >   reset
>
> THis one is a known issue and can be ignored as this has to be fixed sepa=
rately.
>
> > - [High] PCI: qcom: unmasked MSI IRQs can access powered-off DBI during
> >   reset
>
> You need to mask MSIs in this path as like qcom_pcie_shutdown().

dw_pcie_mask_msi() only detaches the chained handler without restoring it,
leaving MSIs nonfunctional after reset and there is no counterpart to attac=
h
it back. I'll add a dw_pcie_unmask_msi() helper in a separate DWC core patc=
h
and use it in qcom_pcie_fw_reset_root_port().

Thanks,
Mrinmay
>
> - Mani
>
> --
> =E0=AE=AE=E0=AE=A3=E0=AE=BF=E0=AE=B5=E0=AE=A3=E0=AF=8D=E0=AE=A3=E0=AE=A9=
=E0=AF=8D =E0=AE=9A=E0=AE=A4=E0=AE=BE=E0=AE=9A=E0=AE=BF=E0=AE=B5=E0=AE=AE=
=E0=AF=8D
