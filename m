Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627105;
	b=a7xd40YMtzw1E7nayi3Uo3oSDcwArb/j11cs+NnNXbgQzPIB3DkjgVyQTz0BUfcpVSOS
	 dAdCwUVtvXUT1MvbZ0ZGYMFPqVJS0f9T/lfltK5sPTKFXc9YBi5Mvrep3c4kkbyRLOmpp
	 n9WwImw+VcRHkz0KJvQfL9RoRpS2gv1IH82Aj9VDbx0ChOk3siI2y/p5SBwLabqsH8x9O
	 KlCBCX2pwVf7B70k5CtM/QtZmpdgpb4AWG9Kh/CfoiCiJQ5M/mfCfUQwnOMFY8VAsoXv5
	 ZSu5sfMlgoFZNmpK1gnPpzvD8xhGbTuPkNSVXELeocfuSqpBku6dSW46WZ7xkarjxxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
	b=OKO6SeyhccdQhEi3guQ/bB9cVwhEIfQJwtgfLL7PtyHInbRDZ0yMsAlP4R4ARkTeKUk9
	 vMKyeOpuRzMe4B4XeyZxGgCP4CATRb9bj1tPee2SSzefUxD6MjPcJPpLHYHGn5sly+GLu
	 Wlv1XKMN4KsuJOwSUZ165/rYv/Y668t1If8iPx7HW7VIwZG71KK/lRFHuK07jPimEzcn9
	 FC/M/c0Aos4B+0IG5g9R3TkVSd1bHRlv+TrJkxCLszTx6EO7zCOEOPt1ftn6mQt5bl03o
	 Uzjp19AlhW7UoRYAjhdEDSnVesZ0ZcbLlQlTnMwMx+rUdyQDBiIN3VFfnB1Mv0HLwOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RO4YZQBd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG72Ow4N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404E4606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RO4YZQBd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG72Ow4N
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k6WY3655954
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 07:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=; b=RO4YZQBdqHeMip1c
	AW/J5RlYrEsub7U/uTILsAE4WK0vtrQYlgmOSLU1YdOecN3d5oB5wiDf0SV8CnM2
	+XGh+uFfzQEjofFiNokNPRvtETN9onEC9LHCW/AjoF12t76w6EUnxBO9zw7oekn/
	3U71ZzMpXCCSlUELVDjC6pY6Ikf1+QKdaIX0HP+V1+KaC7IIIxeWXQ2hZEx6EWA1
	iIL+PCD757A5qPGMHQyVgVOY1O98haeTKluRK8JLpCMTYtTZPbXTBqvM28uE+HE2
	WNKoOZ1BwCsKXeqr4jmJJV8ZRbKYmaHkOCe1WB0BJuX0LztNU5URahnYO63zxDRt
	bZ91DA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwx9yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 07:05:03 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67eca3417d9so5295481d50.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 23:05:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627103; cv=none;
        d=google.com; s=arc-20260327;
        b=ECudfg9u3PCm099DKm98AXhlszhf+Fi90ndkMdZJa626TxXFF0kEEtVF89qNEDIDIC
         o0ESVThDKRrOCVIQrC6McinASAQdoca1GpP8ORvapz9MjhgJIX6kpruwWf5KBJwyf90S
         rSzopcIhgb1YDIumlhF/AbXX0xiPjaDKu9y5MK/bztyGn0zffdDzoFM94OSnZQ332on7
         MaeckUyWQwLqbFDeUuSC9H0FDO3isfbI2/kYBvcH+BC6jfTF96+VFDOtGLs9n4lap6P9
         GBeRKK7/SCP2d//uk+c7Ak7aW2YwB34Lr+TSicVv0CMALS1hU1vVYtgaatnq6gOrHUDr
         +Bnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=b6TQeA6o2NS6rAe1gvYeJV2OWL/OhyqPLiDttBAV1BcsCHAK2QejuRV9LWLmafcWZf
         bPfEAlwBmDpD3VsIDteMB4wUFncMunnX31N8/OfphGDcbXAOB8kdW6ttI6b1JWZpm3EL
         NsDW3yJfEW5AYwQ6fri105HiuXzRmMa8EWSD1ijGxk2DWXOvvuKjT/grbt91qGUU1CBj
         7B1M1LH38Wmtse2Kczond99jPIjIvEKhwpw47TOC8PsoTST3jdLTSO5C5E3B9vucBO3M
         evJi9GhiZbbtfZmbrljipd6ehj5e9yxuoPdk6JkX+pK625b8UPbU1qN+fwC0RH/nUqFV
         +O8g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796627103; x=1797231903; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        b=IG72Ow4NSVKYUv72FZUpZ+nEBOScRU82/NftYGiC3afn83KzpePNVa11SwC+WefPvC
         TYbnxwHpDqBT8xKtY5Oyp+lBXIFpT3Ar+Be+jfBQ5y/6U+JX856N5xY3FkZ5ll8+xUCj
         Jmf64wwGeZfZFLxzqwvxTEDy7y/bg7w6iGcU2kvGI+LgCRt1IRIhYhl7aGr5g+Sxln9p
         w7q6OzKxX3MzzI2hhsyTcQMAUURVSr1MMwxSQSZsVJxXJCdxRsTngmceL7gWxMBms+n3
         IE4wQSiqUFcaug/RvnS3V87+H78GxxJxThF/1NFlSOti+8VmyR6ujg4gdZVYfBjfEqX/
         WEpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627103; x=1797231903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        b=vNCmKts16PSM7rqFqkxDk9T9nDmmEocViz5pKgE2xLkgmdhXywm/dKf+Y4o9saze+W
         91TP+j/UXas48if4sk3FIaknONsNABwi5c1fvbYaUn9m2a2p+NG8yAaSmWqwJQIF2zHI
         NbB1GpAOWmjgjcqPA2JoXH+0u49pQn6/j1coUSRI8jtcLLn9SYoeOqyt+yIpFZFi7ihW
         gerdqnZKDPrhuq24hM2EJc9n+QN3hIaU+yzsVcpnO2tM6fK/no0qBau39r7ZfcJub4BG
         DcLNsQzryax/7EG9wqFJPCC2LaUH38RTRkFuK5tijgCvPWxCro6A54RDXW/soQeHiEkL
         DxGQ==
X-Gm-Message-State: AB4q+uGMdAAFXo3oBQQG3+F46rzBv07Rscze6nj8mpRONO7pudh/5oYR
	KTlVvtmisihOF1l4+9QcGYdStloISEnneG258IhKtQq69MN6sh0lB5MGEhYmkttoWzBwG6Tv+VG
	FxS44iJuCnVYlKfIqkrvgt5/BtynjWy5A4ijzLfDd/s8iIvr6HTl2OuE6QT+Dwur/yOzUNRKAuJ
	iHkBZdsn4t6HfFn936G+Yl1rN1dp6bhadJrnxXd6C86HEJycnTuIOEmkoV
X-Gm-Gg: AZFdTZfFrvX9Ddzy+Y8nePlSOYoFxUoHbKktH64dOwIs1rfx0GKxLG/mCOKH14MYmrv
	XqOY2820wPDQCiCwv/22Jkuuj+mK2sVb+fU/LA6gJJb2xd5cC9ArvXrRfXtizYKh+aUsJaBacst
	DIVgytLULDwssuuwKmJ4mP3f1F/ccw7cjTTMG1MPZPG3kNnD1Bde+2vSIBjQ==
X-Received: by 2002:a05:690e:4893:10b0:67d:e6f2:bd03 with SMTP id 956f58d0204a3-67f72422dd5mr2610319d50.68.1796627102975;
        Sun, 06 Dec 2026 23:05:02 -0800 (PST)
X-Received: by 2002:a05:690e:4893:10b0:67d:e6f2:bd03 with SMTP id
 956f58d0204a3-67f72422dd5mr2610313d50.68.1796627102270; Sun, 06 Dec 2026
 23:05:02 -0800 (PST)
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
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <sashiko-outbox-249239@kernel.org>
In-Reply-To: <sashiko-outbox-249239@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:50 +0800
X-Gm-Features: Aa3M54rbakDn3VQUu0czGdtdadQKvWgUNAxJG5jInpIO9DnHDgwkQo_DUYB7TlQ
Message-ID: <CAPTcHHTfSShTm7gmxCE5A3e-xxg=parqYdpbV5M1+oYUgiEwaw@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: UfCmD0e4duWPVt_Csbe3ts7qevMmtqGs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX+fQZHxU1ROp6
 Ok6M03pRUf9qldCgOVscZTHfiaVx0cAdojB+ALTRY39YJux9UXv4vHTiysiCSDoCIdoLM/bIxmi
 4AVJESxjvyHBxXbbcNESMdHwll73ay8=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b165a9f cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=9epPM8AGjcWEaf7ySm8A:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX7oP4nQGnUIKd
 ZEentbpMPVQE1/ciGUshC8ZCs9m2r/w3aDUJ4NxV6zDUuDWL3uezuPnVgo1p2c3Sx8EKlWv2Wgi
 HAJhs0mUjFLypmKKJ8pMDEtxHuulYPP+sp4KV7AwMESZ8dJx3Z61aqihE3MeQ6Up0qzVSWdkwLu
 kFUD3sgKBCE2FOLi73NfBdPMDJfKZgvPGiI14bvSL2fxsQr7ly/fwAZZKl4I2XCvcxTvP/sChJo
 IGTVOwkeHxgqgSblj8rfccjR3C3ftoOqRC8HKP6wQJsq0zgxryzch2vbqaNuArCJ01bumv1RJJG
 RozkcrrPQWiwE0aVt9E1URZcOXlkQzz+fQ7IaIRqO2t0SVn8U4cZeIDK+2fMp57ieKvCXTjYjhM
 ACY8izERrEMHJ3hlIvWCoK1YTF6p9GSV36M5gGhg3r3ng2+nPE3lwk0LdpMI5tNK9VX4szOvYEq
 yTn3M+oJ5ZrlhkOVFQA==
X-Proofpoint-ORIG-GUID: UfCmD0e4duWPVt_Csbe3ts7qevMmtqGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070017

On Fri, Dec 4, 2026 at 2:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: qcom,efuse-eth-mac.yaml unreferenced with
>   select false
> - [Medium] dt-bindings: nvmem: duplicate @0 unit-address on
>   shared-offset MAC cells
> - [Medium] dt-bindings: nvmem: example 4-cell reg lacks 2-cell parent
>   bus node
> - [Medium] dt-bindings: nvmem: byte-mask lacks qcom vendor prefix and
>   minimum bound
> - [Medium] dt-bindings: nvmem: reg size marked informational and leaks
>   driver terms
> - [Medium] dt-bindings: nvmem: MAC-only layout blocks non-MAC cells and
>   splits QFPROM
> - [Low] dt-bindings: nvmem: unused node labels in qcom,efuse-eth-mac
>   example
> --
>
> commit 83a0f7d91e8c47c792f2963b9b58a84133cc3b0f
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
>
> This commit adds a Device Tree binding schema for the Qualcomm eFuse
> Ethernet MAC address NVMEM layout and adds the qcom,nord-qfprom
> compatible to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 0000000000000..545aeb1741ce5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,87 @@
>
> [ ... ]
>
> > +select: false
>
> [Severity: Medium]
> Should qcom,efuse-eth-mac.yaml also be added to the oneOf list in
> Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml?
>
> With select: false, this schema is never applied directly, and
> nvmem-layout.yaml validates nvmem-layout nodes against a closed oneOf
> list with unevaluatedProperties: false.  Without referencing it there,
> make dt_binding_check fails on the example below.
>
Yes, this will be fixed in next version.

> [ ... ]
>
> > +patternProperties:
> > +  "^eth[0-9]+-mac@[0-9a-f]+$":
>
> [Severity: Medium]
> Can two Ethernet MAC cells that share a starting eFuse byte offset avoid
> a duplicate unit-address warning under this pattern?
>
> Because nvmem-layout uses #address-cells =3D <1> and this pattern allows
> only a single hex offset after @, sibling nodes starting at the same
> offset (such as eth0-mac@0 and eth1-mac@0 in the example) share the
> unit-address @0.
>
> dtc checks unit-addresses across enabled siblings regardless of the
> node-name prefix under -Wunique_unit_address_if_enabled, so
> make dt_binding_check rejects this.  A sub-qualifier like the one in
> fixed-layout.yaml (@[a-f0-9]+(,[0-7])?$) would disambiguate them.
>
Yes,  this will be fixed in next version.
> [ ... ]
>
> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Physical span within the NVMEM device as <offset size>. The
> > +          driver uses byte-mask to determine the actual read length;
> > +          size is informational and conventionally set to the physical
> > +          span of the MAC bytes in the eFuse.
>
> [Severity: Medium]
> Should the reg size cell bound the bits set in byte-mask rather than
> being treated as informational?
>
> Allowing byte-mask to determine the read length independently of reg
> breaks standard reg semantics and lets a cell reference bytes past its
> declared [offset, offset + size) span.
>
> Also, this description and the byte-mask description below refer to
> Linux driver behavior ("The driver uses byte-mask...") and kernel
> symbols (hweight(byte-mask), ETH_ALEN), which writing-bindings.rst
> asks bindings to avoid.
>
This makes sense, will change it accordingly.

> > +
> > +      byte-mask:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        description:
> > +          Bitmask where bit i means physical byte i in the eFuse span
> > +          contributes to the output MAC address. Valid bytes are compa=
cted
> > +          in ascending bit-index order; output positions beyond
> > +          hweight(byte-mask) are zero-filled. The number of set bits m=
ust
> > +          not exceed ETH_ALEN (6). Absent when all 6 bytes are contigu=
ous.
>
> [Severity: Medium]
> Should byte-mask carry the qcom, vendor prefix and a minimum: 1 schema
> constraint?
>
> Because byte-mask is a custom property defined only in this
> Qualcomm-specific binding, writing-bindings.rst requires a vendor prefix
> (qcom,byte-mask).  Omitting minimum: 1 also allows byte-mask =3D <0> to
> pass validation even though zero set bits conflicts with the absent
> property case (6 contiguous bytes).
>
Yes, this makes sense. Will change it.

> [ ... ]
>
> > +additionalProperties: false
>
> [Severity: Medium]
> Does restricting this layout exclusively to Ethernet MAC cells prevent
> other QFPROM cells from coexisting on the same NVMEM device?
>
> An NVMEM provider supports at most one nvmem-layout child node
> (of_nvmem_layout_get_container()), and direct child cells under QFPROM
> are deprecated by nvmem-deprecated-cells.yaml.
>
> With patternProperties limited to ^eth[0-9]+-mac@[0-9a-f]+$ and
> additionalProperties: false, no other QFPROM cells can live in the
> layout, forcing a synthetic 8-byte qcom,qfprom node as in the example.
> Supporting generic fixed cells alongside Ethernet MAC cells in one
> Qualcomm QFPROM layout would keep the full QFPROM block in one node.
>
This layout node intentionally maps only the 8-byte eFuse region
holding MAC addresses. Other QFPROM data lives in separate nodes
covering different address ranges and uses appropriate layout drivers.
additionalProperties: false is correct =E2=80=94 this driver's sole purpose
is MAC address extraction with byte-mask support, and mixing in
generic fixed cells would require the layout to also implement
fixed-cell registration.
Using a single large QFPROM node covering the full corrected region
would cause the opposite problem: any other node trying to map a
sub-range would get -EBUSY from the QFPROM driver.
> [ ... ]
>
> > +    efuse: efuse@360d4320 {
> > +        compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +        reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Will this 4-cell reg property fail dt_binding_check without a 2-cell
> parent bus node?
>
> Top-level binding examples default to #address-cells =3D <1> and
> #size-cells =3D <1>, so this reg is parsed as two entries
> (<0x0 0x360d4320> and <0x0 0x8>).
>
> That triggers a unit_address_vs_reg mismatch against @360d4320 and
> violates qcom,qfprom.yaml, which only allows 1 or 4 reg entries.
> Wrapping the node in a soc node with 2 address and size cells (or using
> a 1-cell reg =3D <0x360d4320 0x8>) fixes this.
>
This will be fixed in next version.
> [ ... ]
>
> > +            eth0_mac: eth0-mac@0 {
> > +                reg =3D <0x0 0x6>;
> > +            };
> > +
> > +            eth1_mac: eth1-mac@0 {
> > +                reg =3D <0x0 0x7>;
> > +                byte-mask =3D <0x5f>;
> > +            };
>
> [Severity: Low]
> This isn't a bug, but the efuse, eth0_mac, and eth1_mac labels are not
> referenced anywhere in the example, which violates writing-schema.rst
> and fails scripts/dtc/dt-check-style in strict mode.
>
This will be fixed in next version.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D1
