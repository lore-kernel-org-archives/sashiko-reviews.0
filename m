Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407594;
	b=CHohj7Ax3TI3lA11Zq7av3OvRRGefj6V5one01rJUHHN1PxFNCez8b1Re+h7DWE/DOUu
	 BpJHw6bQKLvct+e0LSFpfS0lHoj82knLAesTvCaSjyqvaVNjH0hV+mLPyboRhozhRTS4O
	 JtVtTwYLTXBO/LOx3fBqJbYMgw7xyHqVc+oz7P5Ih+55Eq37CX5KePjLOlcv1uVPQB+Zs
	 nVpcdlxb+6A+0mvu6/VRClcEuLKb7NXxZ2FMuFVpTGKyzAHmjy7F1SJS15vmA7IF8V7iU
	 U18ZtNFqVMAH2UmmyZvuJh8oj2YB/kONCb09Rui6JM5xKu9lVdr8CyP5TmzPHfRjBGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tRvddyAQvhK4W11UxVg9LM94K9A2zonjNGfnk6ga4Mo=;
	b=4yyKPb9QBNsRJ8iOXQFkb7Ht2PiudIfjqQgny7YRHsypsR14K2KlNKcqQBqN4Lags9Af
	 CHh2aj1zu4BE6pTMWuihI6rQOWpiuHWGA2XH5XL6JDlQPy0MkPBLVMpOyFoLeus28FRwR
	 juwxPUXFw9sE5jW1Y+BTvISX2E90yikGpsQxTaRtL1HfjpEF5iysoTsrOjMkBwwX+KY8t
	 AuFt6+7L+drmnjnXBq39Z/tijEDZBsA9bpDniFJlzyxtMgiZY8DgMtAhoPhyYBxt4pFTM
	 7jeBQ/5laW8WUbSwJzAY/LlCHwXBh3IOjStY4k+1eSoMRWs05oQl8wYsDe+nSpXXYdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGaxaKs6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUeB1B8q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E731606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 07:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E731606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGaxaKs6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUeB1B8q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hFJ7977903
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 07:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRvddyAQvhK4W11UxVg9LM94K9A2zonjNGfnk6ga4Mo=; b=dGaxaKs6+xoI5rfa
	qC4pM8b30gOcN+Om0DEM2Q7DgkeRw268Abq0ULwciCvsuLewilJ8aLC2AXIxJdpI
	pv7gFJtS0izK9zORQgcAidyod2uGG+e0oxJZcMT9nB3eDcTl6jeHvN/2oDvmNoV4
	cFx7+T4Ni7xtMKyOuH1liC101CG/AVCzRMjxoNo0Fn/wfR49H3lJ+5UJYyASbzov
	lEbUcLuVY92TR3Bj69JrmXlcV2wCWMhX9GqWWvrlzmz//t7ME8C8y2cOX7Wwl7z1
	soPchpFh5leAhMrAY28r0OmObt3x/3D4Qc6pWaoaAqlM3URKdvlZGRgNfcw6Ks9/
	KGj7Bg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52g6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 07:53:13 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d9d2e261so24834937b3.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 23:53:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797407592; cv=none;
        d=google.com; s=arc-20260327;
        b=tCtmtcItesaAGI92RjnT5I/MpF/l+66KgIwmC0LIUZ5uZ2K6DCRU5x5O79X+j4WA4C
         NkF0LnsmekbzR1ymTzw/K1f41zutr/Vq8PZJh56dbhx3+qYCCkasWwyMxurNErMsUM1h
         ZsPs/CrfB53L5rZZAYGo/XQKvvXbn1zuA60NYQGh/DE9uGG+4fR26jghECU3co7hKf1B
         qdWf6PskGoV7uCTI4HjM5b1Jp6TLSsEeuD6bMchIadMBQc1Ofz4nC1WG25UeWd1DVXVF
         Ll5IsZeJ4jMZrLPYIS3+2Pxcc3HNByOBN81h9Kfso1WIW+BueyCgwixXfFmuYbQbJ9Sn
         Thcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRvddyAQvhK4W11UxVg9LM94K9A2zonjNGfnk6ga4Mo=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=PHQGuI4TTLhxKSmMTrW9NH953y74TmB5sHCSrxTPT1VF4AtT0O7vTjqhzbpdHpl3r9
         cdlZZ4GbOoxgLjwz38IYgBQMQJNYyjaZOETFTEuoCHWcdHMCDxcPZ3lc/8Y6Jkt5/bIL
         7cfoIYNh7Eem4Cywmimf7pTxuNmLi480ioyUq4ig3CveGCLBzeAga8h3V5GRlKGPfGS5
         C1b4fP+BCnnA12Bnce/lyl9TuTv262gPEc7UV9T8jc6D+WlDR3KVodz0HjBz1b7mAf2L
         mTaeTD8Kd1dJX6ZAu29E8xYjnpkLq+Q6WQx9w1Uzm4OZjrv6HEOzt3OiPEIzc/Va1ODQ
         HaAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407592; x=1798012392; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRvddyAQvhK4W11UxVg9LM94K9A2zonjNGfnk6ga4Mo=;
        b=BUeB1B8qk19aF+QKDXo9wLxnbIQkOSMG+a1RvnAxqXdyp5u0awsdDW0zTPojfB2dgg
         ioYXVer/PjxG9ueEUWMjMGqfwwHu+YTyDs0MowXRLko3kujPyKy6NLu6dlg4njueyAHK
         6eL64B+vPcqzXW3T8WFu/9aBbJciV+fZKIqxYYIWhfERNMnwNwDO84TsLh5ZoESg3ymw
         I4KyMZGLLY9YRC5Dw7xi9IPFYSqzxVwEKHlfGofLYEUfvZKRoe2Jd4tmeD6OrlM75P3Z
         Fe3Xjz7gtIn6Mgb8iPeJrg/ubs2FSMfdYkeDiugTqUM7PAvJ2bF8D8WLER6flisahnmR
         KciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407592; x=1798012392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRvddyAQvhK4W11UxVg9LM94K9A2zonjNGfnk6ga4Mo=;
        b=QvroDC/8wneplZ9xotuKX/M/sAA/e1o6UG/fdIA+ZRyXpa6xzeivW0K10UELTbn0US
         TzTeWbev81W5BXvStX21yXDPzumXO2mT2T0kGZDuK0xThrYuYt5USzk1mBnzE76MSTu6
         Td8ZlkaSNcX3mIoWSGGZHbV3eLIyQjXS1RhkNEuOrQTX8aw6F7XW9oj8LjaWQqQjSD8X
         6K/hS+4xWlrrNBBRGqeguZoMqHm+vMbPTQ944Q/eDsoYIBwEIUcDMwEBwSj9s20FB3vK
         cyolpABM2lBDEFVGoFw0fhB/wgu+Gz08tn+0ZuxtvV9hLvsVaczu0iQ8/SBF78WUV4x5
         jwiQ==
X-Gm-Message-State: AB4q+uFciHcLethjDoZF7ut+jPDJ0vEQhXhJutFEHLibFIlOwFgQyPAv
	6NHaKZS7XYcmzvLnQIW98O8Jy0S1qdGtGOcz+TQEgjW0db1+aPMZbb/w2xFKjXz9vVyLZlai3cG
	cnNTyCxBN1YleYyGv5ciWfajp8XIJXTerUwl/isASjyTlSYFhn2+rEs0l2DcOV5Gtr7nW43Ohiw
	VfK2zhWmBRtmfXzRGf89KtTiMKSjj+fCZggth7kowy77JmPsmYlCfm5IUSvgg=
X-Gm-Gg: AZFdTZciaKbdYc060Yr/nKLFtcjVJOkzU8EtDK8EexhoCHdrdUnn2ZB2FETQxhX3aWE
	RwM73HT9fC6Q4+0bKFhIE+rmhxwt+We62FsMDFGWHExiSfEbG45zHc8XjZWYOMv407SpYIxvkCR
	t0vHw3orrRVSQfzBVRguT7QeItTN7ECyNV3XMIqXVZyiiSf38GL48M5MZT7mD8QIGWGiGx
X-Received: by 2002:a05:690e:191b:b0:67b:fe08:465d with SMTP id 956f58d0204a3-680a5c0293amr488572d50.106.1797407592140;
        Tue, 15 Dec 2026 23:53:12 -0800 (PST)
X-Received: by 2002:a05:690e:191b:b0:67b:fe08:465d with SMTP id
 956f58d0204a3-680a5c0293amr488568d50.106.1797407591676; Tue, 15 Dec 2026
 23:53:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
 <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
 <sashiko-outbox-272218@kernel.org>
In-Reply-To: <sashiko-outbox-272218@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:53:00 +0800
X-Gm-Features: Aa3M54qkIZfOePiy_Q6rO53k1Rh9d-KvO_pICtSThqoWI95RhXi6i8fnTWtbEis
Message-ID: <CAPTcHHS2cPDOtvKRYb_QfAPiA2q6c43RLOorfse+hsOd+KdTdA@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: UPPXt2RVKNz_JAdtuAf5vcGucjs_QIFH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxIJyPmAyvuuH
 EcXEc4GampaSZSmhDs4WFJ8OQCuu39stPi1RB003tCSJCcpRNfTIVERUbpCprbbb5gyD9cxTjBV
 1zfaXlM+i2aFerk4knoIB9yd9wjBiao=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b224369 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=drqFIU-USCjQs-AuTkUA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9vBbe1JXO2TX
 AHl2BSoFnBLVc+BRsmdBpKl1suayCkHmsDdNXalaDNTMhLnEKYr99WAzChTSGjAkYTErYWmtOSY
 q8C6ojwwlSz2UVrSkChVXYGrt+AhP2Z9Ga/XaUm4HfPxy2jSzwW68D+RB4+UCdwR7uvdkncNw4+
 BZpXBdxwd61+ZR6s3sXcgQU9kwdsygTYE9DwtO5sQDT5dIOlr14g2LGjPAPWVYcS4XjTtEa+pOa
 /U+GY7SSEluokQ5J4FYG4g6t8u9gbW2nuhFPc6wxr8MtkydmNm1s2cXhZOkH5bvHLC7yVMzGpC1
 BVqfjqU4e6sKKf/EFGI5mr+p5fLqv1HpNDjTDy6orGNhZohIfilCfarZmvbmN82Q8kumy6YKRUE
 8eTNmC8UtqGja1rXz4Ksscsb5XCOIiX8V07kLs+PPDm75GfArFvSJkp9Aj52UAzoo8JudBUfLCL
 qBYj5Bv5jiHzXlAPGpQ==
X-Proofpoint-ORIG-GUID: UPPXt2RVKNz_JAdtuAf5vcGucjs_QIFH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

On Wed, Dec 16, 2026 at 1:55=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: EUI-48-only layout blocks other QFPROM
>   cells
> - [Low] dt-bindings: nvmem: undocumented and 0-7 capped cell
>   unit-address suffix
> - [Low] dt-bindings: nvmem: contradictory zero-fill wording for
>   qcom,byte-mask
> --
>
> commit 6aa91820e2623026d6e7d1522205c8531e3829cd
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
>
> This commit adds the DT binding schema for the Qualcomm EUI-48 address NV=
MEM
> layout, registers it in nvmem-layout.yaml, and adds the qcom,nord-qfprom
> compatible to qcom,qfprom.yaml.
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
> Does making qcom,eui-48-addr a top-level nvmem-layout prevent other QFPRO=
M
> cells from coexisting on the same qcom,qfprom node?
>
> An NVMEM provider allows only one nvmem-layout container
> (of_nvmem_layout_get_container()), making qcom,eui-48-addr mutually
> exclusive with fixed-layout.  Because every child is restricted to an EUI=
-48
> cell without properties like bits, other QFPROM cells cannot share the no=
de.
>
> Carving out a sub-range qcom,qfprom node (as in the 8-byte efuse@360d4320
> example) collides with qfprom_probe()'s exclusive MMIO request on a full
> QFPROM node and creates a synthetic node solely for a driver.  Supporting
> fixed cells alongside masked EUI-48 cells would avoid this ABI restrictio=
n.
>
As previously also commented:
1. For nord SA8797 SoC, the efuse@360d4320 node is a dedicated 8-byte
slice mapped solely for the two Ethernet MAC cells. No other consumers
need cells from this region, so the carved-out approach is clean. If
in the future someone wants to map a broader qfprom region e.g.
@360d0000~@360d5000 which contains the efuse@360d4320 node, they
should split the region, skipping efuse@360d4320-360d4328 region.
2. Supporting fixed + masked cells in one layout requires more complex
design in driver and not needed in fact because this qcom,eui-48-addr
driver is a  small 8 bytes region dedicated for the MAC address
selection, no consumers that require combing with other property (like
bits). If this is really needed in the future, a separate patch would
be needed to implement it.

> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-4=
8-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-a=
ddr.yaml
> > new file mode 100644
> > index 0000000000000..fe5cb0a3bafef
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
yaml
>
> [ ... ]
>
> > +description:
> > +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetoo=
th)
> > +  from Qualcomm QFPROM. Each cell node declares the physical offset vi=
a reg.
> > +  An optional qcom,byte-mask property selects which physical bytes con=
tribute
> > +  to the 6-byte output address; selected bytes are compacted in ascend=
ing
> > +  bit-index order and unset positions are zero-filled. Without qcom,by=
te-mask,
> > +  reg[1] contiguous bytes are read and the remaining output bytes are
> > +  zero-filled.
>
> [Severity: Low]
> Should "unset positions are zero-filled" say "remaining output bytes are
> zero-filled" instead?  Unset bits in qcom,byte-mask are skipped during
> compaction rather than zero-filled in place, and only trailing output byt=
es
> are zero-filled as described under qcom,byte-mask below.
>
Yes, change to"remaining output bytes are zero-filled" is more accurate.

> [ ... ]
>
> > +patternProperties:
> > +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
> > +    type: object
> > +    description: EUI-48 address cell
>
> [Severity: Low]
> What does the optional (,[0-7])? unit-address suffix denote here, and why=
 is
> it capped at 0-7?
>
> In fixed-layout.yaml that suffix encodes the 0..7 bit offset for the bits
> property, but this binding operates on whole bytes and has no bits proper=
ty.
> In the example, eth1-mac@0,1 selects byte 0 (bit 0 of 0x5f), so the suffi=
x
> only acts as an undocumented disambiguator.
>
> Capping it at 0-7 also rejects a ninth overlapping cell at the same base
> offset even though qcom,byte-mask is 32 bits wide.  Documenting the
> unit-address convention for overlapping cells without the 0-7 cap would
> avoid this mismatch.
>
Yes, this need to be clearly documented.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-by=
te-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D1

pw-bot: cr

Best Regards,
Hongmei Xu
