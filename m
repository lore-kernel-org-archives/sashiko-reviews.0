Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797572790;
	b=FlcsMv9ahX8fSyZvG9PheceaKQhWmXDZqwdNThRbxsSfoSoZCzJO7WT+tqtFeV/SLEvV
	 TOfhUdRL26ijSo3xMoWTbxtVE4xXTwNNlPQD0Sg53NFSH0szg6M/TTK5G2/TyhVKfbG91
	 p9s7FPhq5COAt9WY+LvfxIF8+m3F6HxdAh3pycZxkq4P5od+gdR6SqYw3jsqGCGb7ujWE
	 Kx1kFpTaNUPVUgK29Ea7OY+r90A26R+V0GFn9p46miRTYtuS6Aw101vAAlmWnyv/3ND87
	 /5fRNSwyBZXlDXO18h8RP+iP7FZjJyduMDGOEFXIc3iVpQPJSEJG5aDqOTiKyzsCVRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
	b=g1GJSSiluWHxE7bXF/Wd5y1MNvGWgWoXtjhP/XMLGIhEIYMKIFnnVAwOvCNPBlu/sXvn
	 D4O9f608HpZQMqVfaoVsI5PxasPHCz3PH1UZVn1yt7i/cO/ju8pg7+qBZNI3PXqiGImgz
	 D6hbg4YUnAW+s+pusBqrEe4YmLNjUH9XKVxcCsc4L+YBh+58vVWYjzcDmgzlshofZbE//
	 HtY720WYQocP05m8bNtjEGPa2KrKSWY/R7LieBpsGE8sAbwJ52qAbeQnSe+950YRYNoIe
	 f3WZsdfIPhj3OSRTGP40ysGWHO+m/wrMVZo+hHVp3I3EKoQr5XDhPSSiDjjkOyqRuCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AN7qa9f0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EeRw05g9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3D8606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AN7qa9f0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EeRw05g9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b0DH938057
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:46:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=; b=AN7qa9f0QUGCeXSU
	Qs1g9BsO0L7an9GT+ZcqMVlOgc27Irv2s7PQi5bxOt3/atU6TMlJNEMurU+HRHbj
	Jk0+m4h5BQCGxfez7o0DEnXaPrxR6akPUH6smp/qAun5C5J9VYRTLTtStTanOLYy
	3GhGG7wA7ADGJ2b65Be8qtxB6jZMXqEprnIgbvV/Mm1nAyQDPcGgeYuTTbG+d8o7
	wdRwZVWsmLaD9pI+25n8N1DIia/5kBreZdg/z7U771+92IO+xd8/n3aS1wfM874u
	Nfo6/fUdLSFi517WPk2Xso/yXE/kNiSVodfCLn7SEW/clP7HeagGrgLbL+r0WoDX
	8rD0SQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58qdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:46:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0bf2140b7so25005777b3.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572788; cv=none;
        d=google.com; s=arc-20260327;
        b=TM9XjiGWHy76QsOcv5X8ivWUT8hFofL02F062ZxQ2tWt4OJMOMJ5gIULiB+z2hrDYZ
         ZvZ2XeY3G7YGCn33XlD7TihBt5Hfcl4TX5oemmNPi66d7CD7L9mhdXgBHJYnJIYrLS0g
         EGq/2sPTqaf8IOJSeJkAhiewoPOnK+wdyPiY12Cm2DFhUZ3qHzPB0Lrx4sAHF+7tL86H
         tS/VlWnshVUUO+Jm0PB+ELNhoYDVqPHmi/L+ub7MtvU8ufsuOdu4EUmHtjIohDVqIzw4
         ARQ32fTkl+8T5eKfrPFEogI7daAIPkwA3DeJO81cnnb31tVJMVfepIV9clk08UI8fzIp
         +8IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=SNZVnLR4bm5dhLN8XZrfURB7S0IAXNb0kHN+EuqBwsJZXcXqNArUIuYIixmhqGD5r6
         V76iR7cVFzjN2QC/X9XDddgx16qgbghOEUEuS35PEtM10leVNVFlZDIqMB8ewWuj0AcF
         NprHBx3ptGAMicEdbBf1GaJUKY5G6Y9dxTmWHZLgOh9PpoAQfkJVHiyNQ0+b7C+jqeTo
         1VLLp6gyUtOypCcRQA+kG4vXG8r6BfmaRnOxRMnbRK0K5rGzWvYW75uy7cLCPrU4jwfJ
         KtxGIuYMgpqOWoNq1XPwpmZOR7IKyBXPi/3jxzMlA96pARk4KA4AwcXqds3QJba49QRG
         WELw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797572788; x=1798177588; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        b=EeRw05g9qa0U8pWFP+6wVy770efXn1fD0ZdJkpHeTfbr5cn92i1fnUf3VQxFWyVzF/
         ye3uXZ0IEnL2Av5CW3KgF1b/xvNBo+vsO5zHGjt0CWshtMJTNBm1fp/g6M4U9QbaVBKw
         ugVcBssgTQ0p2+GNyRPUypERfzxcenXU2AQsJF8L5Gxuer5VRAUM3xAPx9wkN3SkdFh7
         zEyNFXWyABn8XviQJaWP6OJkqu3z//g2ZZ/PzQaxKhgMkJHL62jO25J45BFHTEV5kqPz
         ZSZeeKyW04LLUM8EX6kcwFw+N74ACGyh7kko2UeW3Dh/+Fua/37AgsBMyEIODS0h+Pzk
         wmPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572788; x=1798177588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        b=rGjCxQNJgzvZIT9wQXXOaOJO3N3z5c6EQRqmMVZf6Mh0COD/Ar/DJ5bGjSHiCtDiSh
         i5VxlJ7L+eYrLqsNjmURosPpouBky9zlQGQbztBWAlGioK1J0xzV0JPGHLt8X7itR7eH
         QIhzwineWuJ7ZWl+4GiJ5YL5F/lWtHrlWA+VMPq6DfYykD/fFVSOyVVlyxa7UdnRWMLl
         i/cxy7Wi0MHWg2eThxlVTQjPa3uciEFvP6H8FILpaDSOoT3Wm2yjwSlsYbZUUQ99zI8L
         kDC21s+N2+oV3J+bIauQeDOyzwkJ5xY7vRqKP/r2dRWPniWV5+0dS2hORw37bpGVMdmA
         ucjA==
X-Gm-Message-State: AB4q+uHUEOwhVOiMSN5dcllbIe6s1PSIQe64yytoHi+ZIHXLW9ODG/Vz
	K4ULv/n3RKoB9QZXg8VmYd7JlfuVlKXOX/JJ97KSDV+gM30l4jGZeurK7kX934TgZv6hbKHVYEI
	h3/gOIb+IzFPSBC9JdnWgYjOty2czopOVaSZjSMnDXmTkmIaz2C+OJBcH2Jl3SMkeXFkIjhk5Sf
	Rq/WmDMgn6VnxxWslWJ4LNBrTB35Wg0kxFId3G1p2mbnRHoVUFkr4fM21D/sY=
X-Gm-Gg: AZFdTZfi545V8qVkN6B1j8O/HGbE7ktMeJJ+iji3xYZWiYrtRqkArN1W76SHfBXEiFj
	fkZE2v+CS2fmSnLQdQZcumys69hZ4iE4ha5LWFM041T9RHGOzGSc/8mZZuR4bst6dx1gtoiN1+s
	NGYkCY7Bzp5LXZBVL/2qzhDQNPh9Ch07aGMd+03P82r0iqwuhea5fRRxF30VsiEfFd5LDF
X-Received: by 2002:a05:690c:31a:b0:8b0:d785:b850 with SMTP id 00721157ae682-8b7f3b18529mr5989517b3.29.1797572787943;
        Thu, 17 Dec 2026 21:46:27 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b0:d785:b850 with SMTP id
 00721157ae682-8b7f3b18529mr5989297b3.29.1797572787328; Thu, 17 Dec 2026
 21:46:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-1-9529640df916@oss.qualcomm.com>
 <sashiko-outbox-276703@kernel.org>
In-Reply-To: <sashiko-outbox-276703@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:46:16 +0800
X-Gm-Features: Aa3M54o-LAdWEiFDCT7es-W8EUGcg3KUG0ANsEiPTyEEmWKOjjy83zPhGW8aC6k
Message-ID: <CAPTcHHSUWwC1zRoS6-E1W6ep+6RaW2F2OZGR=87BP1sbkh6UJA@mail.gmail.com>
Subject: Re: [PATCH v9 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMiBTYWx0ZWRfX1yja7F46JfsR
 OT76OSXLtWW6s4zS0ZQoYHhWPFleTQC5/iG574o4Tdyg+XMOtfTG+KsQCv8z29tmJg9bZX0bDGr
 b4hcUlboFhWEhXsbNJpgs0pYy9UEBkqwPcTKKQxMdnqMpBl9A/tpe/j+/8DiTBDXw7GQ1bkTT4g
 4hMKGa0wfaBFmsnl0MvpLPU7sVKPc+jkYcQkfmCrR4pDCASiX2o4uEU2TCnrx+1j1XaRTfgjbnO
 emF1gDLuJ+FC9ixcDJavIvdAJ6ujFIZc04bOxh46DlLFxxIznQJihJnMu0jdjPs5AP8xpdTNLKy
 sh+AdwR1FaBMPusiYpsIVmkPXuu84brLeCpkSe3Qm/etxJES1Z1Lh0GD1KE7S58xtRbPPgUeRkj
 ekxGR+YQOfQ2VZGi0DfPyiX7LpnDitAyifKhiDoj0f1s+gh+jeIMfqNT9IjgZ2ChFD3xWTW8+EI
 /C5uPKjPKcm++YIcJew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMiBTYWx0ZWRfXzCLLWzZq8pwW
 cK7xIEyu8X5Wr4HroQEwNGQz7kVtZGgu+XD4OodNvIshh3nOUu4uP+roChlNCryCLdYzcW7O1bP
 eV76FdRqYeBO+ji+MrPBOJFg5XEDOU4=
X-Proofpoint-ORIG-GUID: AwExNFJvDjzZZytcMKTDUy35160CgryZ
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24c8b5 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=1F2p3Ai5x2K3b-bBoDYA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: AwExNFJvDjzZZytcMKTDUy35160CgryZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180022

On Fri, Dec 18, 2026 at 12:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: exclusive EUI-48 layout blocks cells and
>   splits QFPROM
> - [Low] dt-bindings: nvmem: qcom,eui-48-addr misstates cell node-name
>   ABI
> --
>
> commit d23c62c9a031642cd0fc437df6af3d5ef5d4f314
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
>
> This commit adds a Devicetree binding schema for the Qualcomm EUI-48
> address NVMEM layout and registers it under nvmem-layout.yaml.  It also
> adds the qcom,nord-qfprom compatible string to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layo=
ut.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > index 3825070606511..66ebda995c58f 100644
> > --- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > @@ -21,6 +21,7 @@ oneOf:
> >    - $ref: fixed-layout.yaml
> >    - $ref: kontron,sl28-vpd.yaml
> >    - $ref: onie,tlv-layout.yaml
> > +  - $ref: qcom,eui-48-addr.yaml
> >    - $ref: u-boot,env.yaml
>
> [Severity: Medium]
> Should qcom,eui-48-addr be a mutually exclusive top-level nvmem-layout
> that requires qcom,byte-mask on every cell?
>
> An NVMEM provider has only one nvmem-layout child
> (of_nvmem_layout_get_container()), and direct cells outside it are
> deprecated by nvmem-deprecated-cells.yaml.  Requiring qcom,byte-mask and
> forbidding extra properties blocks non-EUI-48 cells on the same QFPROM.
>
> That forces synthetic sub-range qcom,qfprom nodes like the 8-byte
> efuse@360d4320 in the example.  Such a sub-range overlaps a full-block
> qcom,qfprom node and fails in qfprom_probe() with -EBUSY when
> devm_platform_get_and_ioremap_resource() claims the MMIO region.
>
> Allowing plain fixed cells alongside byte-masked EUI-48 cells, or
> handling byte-masking at the cell level under fixed-layout (like
> mac-base in fixed-cell.yaml), would avoid splitting QFPROM nodes.
>
As commented in v8, this intended design. 3 main consideration:
1. Supporting mixed cells increase complex of this qcom,eui-48-addr
layout driver
2. existing qfprom usage are all split region mapping, no full-block
mapping which is really risk and even without qcom,eui-48 layout, the
same concern is always there, the most proper design is the small
sub-range split mapping, anyone who needs to use the qfprom should map
their own region separately, should not map the whole QFPROM block.
Existing examples of qfprom split nodes for Qualcomm SA8797 devices:
qfprom_tcsr_softsku: qfprom@1f97070 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x1f97070 0x0 0x18>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

qfprom_tcsr_qtv: qfprom@1f96004 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x1f96004 0x0 0x18>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

/*
* Vsense Calibration Fuse (legacy address)
* QFPROM_CORR_CALIBRATION_ROW124_MSB @ 0x360CA5AC
* Bits [28:26]:
*   0x0       -> Vsense calibration not fused
*                -> voltage monitoring must not be enabled
*   0x1 - 0x7 -> Vsense calibration fused
*                -> voltage monitoring can be enabled
*/
qfprom_vsense_legacy: qfprom@360ca5ac {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360ca5ac 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

/*
* Vsense Calibration Fuse
* QFPROM_CORR_CALIBRATION_ROW124_MSB @ 0x360D4ED4
* Bits [25:23]:
*   0x0       -> Vsense calibration not fused
*                -> voltage monitoring must not be enabled
*   0x1 - 0x7 -> Vsense calibration fused
*                -> voltage monitoring can be enabled
*/
qfprom_vsense: qfprom@360d4ed4 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360d4ed4 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};
/*
* BIST / SMC Fuse
* QFPROM_CORR_QC_CONFIG_ROW1_MSB @ 360D420C
* Bit 22 (SMC_EN):
*   0x0 -> SMC_EN not blown -> BIST capable
*   0x1 -> SMC_EN blown     -> BIST not capable
*/
qfprom_bist: qfprom@360D420C {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360D420C 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

Will keep this design and wait for maintainers comments if any.

> [ ... ]
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-4=
8-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-a=
ddr.yaml
> > new file mode 100644
> > index 0000000000000..b353ebc544853
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
yaml
>
> [ ... ]
>
> > +patternProperties:
> > +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-9]+)?$":
> > +    type: object
> > +    description:
> > +      EUI-48 address cell. The unit-address is <offset-hex> or
> > +      <offset-hex>,<index> where the optional index (0-based decimal)
> > +      disambiguates multiple cells that share the same base offset.
> > +      The node name (the part before '@') must be unique among all sib=
ling
> > +      cells; it is used directly as the NVMEM cell identifier by consu=
mers.
>
> [Severity: Low]
> Is this description of how consumers identify NVMEM cells accurate?
>
> DT consumers look up cells through nvmem-cell-names and nvmem-cells
> phandles; of_nvmem_cell_get() matches the cell by device_node pointer in
> nvmem_find_cell_entry_by_node(), not by the cell's DT node name.
>
> Requiring unique pre-@ node names (and instance-numbered names like
> eth0-mac and eth1-mac in the example) encodes a Linux sysfs filename
> collision workaround from nvmem_populate_sysfs_cells() into the DT
> binding, and JSON schema cannot enforce uniqueness before '@'.
>
The sysfs filename collision issue is clear, I think this is most
light way to avoid the collision, the users should makse sure they
define the cells folowing the dt-binding as much as possible
especially the clearly highlgihted points.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-by=
te-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D1

Best Regards,
Hongmei Xu
