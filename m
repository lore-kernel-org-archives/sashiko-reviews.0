Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565818;
	b=y2+j23gZp6S2Xe3sVNE0T3sevCBZYzU2tD/tXdFeUzttHb+u7mgzzmMSDIy8rC8FtJiy
	 88ukKII5h31iyg3lLzLgIahOKUNNPq9rVb1d2wvXsoX3IqnwHDnHIYBrBJuzNzgsU5Yfj
	 z0fItds//u2fCA7GwtORnmW1x1ZOgH76lfuC6voDqxrxSlg6Bs1uh1Y4e+PEsH6X6OVy4
	 rvSPHuPgGzk4zrR+A+IgvcVICuUe2Dh6hYdO5KwpID9/cavAZrYT+KT2p0fArBYhZ6OXK
	 mnC50eS//Dxc24lgxiVXzBlDZ3TkOzaDSus8GQw9cloJ9cOLNWLgYbERQrMkQPkFGMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
	b=OPeuv4PxrdBWJe0F98Uu4RuVvDGDcZr4ofNfSfZ5W+7ihm7cN4SZBdqlEFZBnPuAYFnI
	 HNyhM7xJb1xvJpTezZPKGQfGGaT5bZd9AbjYG5f8NZrnDRMnvzAy/WdWrfWrbShBfav3U
	 MTuS7XBhvGkSMH+43KDYumBZDnGGP8DFqzYO3fudc7Mmo+rixNr2+x1hO9rSbbECJCKAo
	 8UEWD3bWt24BX4FU1pTEWuuIT1Ufu5E4ybIBPY0GTY4aFhFgqxDdJS4cGniRqatc050v9
	 s2D4exqYV9HdKNpffov4fbzz0SZ7+/GFFCSmJ+QXq051QD2hcDHI+COotCTwUXHg5bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYwz49jd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+keiuAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5B9606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYwz49jd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+keiuAa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bZap3234080
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=; b=mYwz49jd/SGpg0ps
	ETWaZYOBWr0BaXkg+ApKZ79B3xoxxFVpszmC9wZh9WdcTgTDbv0WiOx3vGPiTcmS
	mpFQIaehq7odsFQ3DxVkCRURcHA43Hm0y5cnwlsMhefEXjRknbwpU6qENSKjg4p8
	zycPED5Iagvu3OdV2x2vlThpsbFw5/YWRqU81WpiCyFCVIg9esmdMjnEgOAbwzPw
	RN5sNYX2MlAt7O8/em+CjxtfcSusubqz1LXcwoVSlFIE6eD3SN2544nLI+FqOHHO
	f3eJeaVbdCbWFUl+MGgodPGXWk42/ar4ToY6qPDHyBuQnP3PJjNLB1atLZbp2U4+
	8Ko2dw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90trs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:50:15 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7ea8528eeso15248617b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:50:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797565814; cv=none;
        d=google.com; s=arc-20260327;
        b=hf3/nSUhsOkVn2Ljmgdj9u5X41nV8dRBzeDnjITWssE/pRuoLk/AvY7BHVw5h+QfIe
         osPaAmqlqGx1amQAFC7Z3+XofZzPH8tGi+g5T8g0BjnzzoP7A4A54emIgfZTERyqc+e+
         Euyu5RgFC1PQpqoJOy2N3ir2zqggdYxb3HofMxgh4JLD7D4hYElLegTLI0EFLAnuuhcz
         y8KJ54QF3/FROOyn7Yjeq8N+FT7MEIGFqESYGAKUsnyaYUcG1ES9Vq3/SVrIaO3fvMHo
         iRQGV8C+LFM14SPLaXvU/v+gXX4t7D+f1CpiVHNYNlzw4DCPQJykfz8ePzMjzhYusq43
         QLHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=EErW8AajAtXsQKIktUHhZwYbVvqA3xzsZ7Y53o526SmfdB/XId80ciFf1CCwSy9Fud
         8u32doiJ8wxLCiEjkPYEAGo/2Lc1oWAsOVfioGe00q5jKoUyvAP9KrpxU169OG+cCtVf
         +AAoCyYtdA9oeLT1wihhDnQObrKGN8b4a4m55+4BJ5sRcltGiLvZJdIYkkTUfPOW9xRB
         oh/3ZrC8MXGMR2mREtqPJS+hbD6ouyztoIBJXhJdh7X10YIMwxioNxYH7htjLKGmiDC/
         cKy1TLhiOY3GIApI5yosZ7cadeBOMtpol+aCi7yIXVUGnXziZ0vdy+h7u/k7FKS984yZ
         +Stw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565814; x=1798170614; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        b=T+keiuAaFh6/1HCx0YafSZ0kL7vQoiCDt1RdNUIYAsZbgMS1rCefVM/8BXo3qvD4v/
         H5tk3g4Lc/bzUjgFXIWX9MkDWRw3Y0JOVj/pnXu9BqJrX6GfIDDd7lWoubruLF0bDigv
         pq1lVcEF4u8r30mYqgv59iK4dN8HnHOwOoFjH2LW9JjUtZ7w47ltmXq0v9itF/+Q4Qi2
         h8/59oJCyDh/qaooHCdWfajYpEgmqqO6xzmxEGOvgrHUCG511GuK7PjM10m62xF9mY7W
         OqAw6O2gFXxynYkJA8JqJMYN6fUFgNSSvBxVJayODirCi8xadwpCofwxcfC1+pKGGa8X
         CcmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565814; x=1798170614;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        b=gthYE3gKc5eAcZVDQDhk9KkXJfszziLcfMqRvIn8u6GLAdwi2BwCRZjulwEIcxW9Fz
         DHUvXShaWkZwqGieqX1NUvbR/uTOx5jXYNXLnG10a//NNsdSarjCAHY+Dhok1Ugiq282
         qhd/17JY/qNK7GkGuiqynGfHs9lGzou0Gw56z9ER9+O3KMSNDuRg0OaqDwN1IwjPReuv
         GayGQEFiBsI0RDkPOWYmZT0VyrQnI0vRGGdPaMKTzFprBzl3YljRLKdxAU8yLwkPv9dE
         IRw8E659OfdJmzNV16B7dP7KRfkKC90w+v0er2NnAZTPELfSFwranipS0/3FuH/1WZiO
         lfJQ==
X-Gm-Message-State: AB4q+uGhYOBAVI57zu3lvHWtgRnbTQgdeUnRCuaY5Wbxhf778x1HVagK
	kwK0ExzIXmYXwm7kHqDSHeQ7OFj4jVah3XMmKhLPpO69Wh65veLMg3hbqpKkawPGMnk3DKL2gW7
	RYBrIAIz4NTkxRKyrBGX+K89h0Dk37nXlo7ohPjcn3f97jV5PjDVgVYYqIUdufzGF5Sv+YZZJGe
	L89ttl/VYeFnB+CJkcKbnCkjEIy08oXzTgg6eZo87LMh4kD4tsFJnCrXTfp3U=
X-Gm-Gg: AZFdTZd4Vgrc/BpIuVKIvL5x8RAYaO2hJ0s6O3G4yFt+bU9Hc+db7TltCGXLBcuKNG5
	/fryGOOEeRsE8I66EaijHpmZWn64pKUJ/+4kHGFg/M5ybEz3DxfZGQO+ePH18H7PDXViTmF9JJO
	AjKukLKyuZwAyckek6f7pXrYag/Dx9zfYDx49S8r/zuCa+eclOT/cFIwoei+ushzJJqfn+
X-Received: by 2002:a05:690c:302:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b7d89df2a5mr19037197b3.43.1797565813443;
        Thu, 17 Dec 2026 19:50:13 -0800 (PST)
X-Received: by 2002:a05:690c:302:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b7d89df2a5mr19037017b3.43.1797565812736; Thu, 17 Dec 2026
 19:50:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
 <sashiko-outbox-274789@kernel.org>
In-Reply-To: <sashiko-outbox-274789@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:50:01 +0800
X-Gm-Features: Aa3M54p-scxefFLQfO2o3HKwEtZmr0bWLZL5pUf1zEGjAurw_r3wDZAda2fKQe4
Message-ID: <CAPTcHHQa5pxak7Rje-B1vi34cP4p6g6VCL5+cNZ89Pr4oMU7LQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: MMuB8elmT4tlflrsa-bgxsjoXy-h_bov
X-Proofpoint-GUID: MMuB8elmT4tlflrsa-bgxsjoXy-h_bov
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX+3K0UlKFMPDe
 A8M1UXgjvYahfEBaUVZf1g0XNFSMaCQwfDU/N/Yy7PkLKo0X4Kj/mD9Ux556Sjv+tbvV6vWCk42
 SmUeO7lFU4B8XZGuvi9rQnbROqFAJ3xb+aEiGBY5fPTRGshkFA5lcFze6DtBOydEIl5XZwSsN78
 3rPt48S2PlyDduCMoLL2RAGttOX6CBcsQhAPiXLem7nU0XZ1YlAU891cuPmiIdspu4sQbV+CTsc
 94hfWGh074MMOf27yt5rRXdFGjA2XdlOS2b11YqXcdPVoWvz/R+Y1qhPcOWramNg+77yRUztL8X
 J/b5zAoY08bfJQm83e+52XhPgS+oQ456GAmXgeF1hFEbUh5TV7UPf/hNvCmDn1sT2G/YXnNjWzj
 J9cYtmRDflB/WJplNf8HqZIYK8ni9xNLrta2ErBbIjrzdNYnqtAtNWXKY9PfxZpEqkfmzqoPb6r
 4NxYV3ofF0Y1c3ESgSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX4IcpyVrZ8K1F
 klikDHcd5ZtuwiAHg/v+dqmoemUvcIJ1od7VBeorUbe9i1IU5W3s3qrhI+l+1evo2frXc1ytDYX
 FMthjjbpcjZv3BnL1PzvOjgzQij59rM=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ad77 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ZD60fR8D5OLEL43wue0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180014

On Thu, Dec 17, 2026 at 4:37=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: exclusive layout relies on deprecated
>   broken direct cells
> - [Medium] dt-bindings: nvmem: bare qcom,qfprom compatible in Example 2
>   fails validation
> - [Low] dt-bindings: nvmem: cell nodes use additionalProperties true and
>   omit label
> --
>
> commit cfff88a41d76d76276c4bbc3b2e1b804cda195af
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
>
> This commit adds a DT binding schema for the Qualcomm EUI-48 address
> NVMEM layout, registers it in nvmem-layout.yaml, and adds
> qcom,nord-qfprom to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-4=
8-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-a=
ddr.yaml
> > new file mode 100644
> > index 0000000000000..68b868a9e3895
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
yaml
> > @@ -0,0 +1,137 @@
>
> [ ... ]
>
> > +description:
> > +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetoo=
th)
> > +  from Qualcomm QFPROM. Every cell node under this layout must carry
> > +  qcom,byte-mask which selects which physical bytes within the eFuse s=
pan
> > +  contribute to the 6-byte output address; selected bytes are compacte=
d in
> > +  ascending bit-index order and remaining output positions are zero-fi=
lled.
> > +  Even cells whose bytes are contiguous must set qcom,byte-mask explic=
itly
> > +  (e.g. <0x3f> to select all six bytes in order). Plain fixed cells th=
at do
> > +  not require byte-selection (chip IDs, calibration data, etc.) should=
 be
> > +  placed as direct children of the NVMEM device node alongside the
> > +  nvmem-layout node; the NVMEM core handles them independently.
>
> [Severity: Medium]
> Does requiring qcom,byte-mask on every cell under this exclusive layout
> force DT authors onto the deprecated direct-child cell syntax, and does
> the NVMEM core actually handle both independently?
>
> An NVMEM provider supports at most one nvmem-layout child, and
> nvmem-layout.yaml makes qcom,eui-48-addr mutually exclusive with
> fixed-layout.  Direct child cells violate nvmem-deprecated-cells.yaml,
> which forbids that deprecated syntax in new bindings.
>
> The NVMEM core does not handle direct legacy cells and nvmem-layout
> independently.  Once nvmem_register() exposes direct cells and sets
> sysfs_cells_populated, a modular layout driver probing later returns earl=
y
> in nvmem_populate_sysfs_cells() and leaves all EUI-48 cells out of sysfs.
>
> In addition, of_nvmem_cell_get() calls nvmem_layout_module_get_optional()
> unconditionally when nvmem->layout is present, so direct-cell consumers
> fail with -EPROBE_DEFER if the layout driver is disabled or not yet bound=
.
>
> Carving out an 8-byte efuse@360d4320 sub-range node as in the first
> example also hits -EBUSY against a full-block qcom,qfprom node because
> qfprom_probe() claims exclusive MMIO ownership.  Supporting plain fixed
> cells alongside masked cells inside the layout would avoid both issues.
>
> [ ... ]
>
> > +    required:
> > +      - reg
> > +      - qcom,byte-mask
> > +
> > +    not:
> > +      required:
> > +        - qcom,byte-mask
> > +        - bits
> > +
> > +    additionalProperties: true
>
> [Severity: Low]
> Should these leaf cell nodes use additionalProperties: false instead of
> additionalProperties: true, and document the label property?
>
> No separate schema matches and closes these cell nodes, so
> additionalProperties: true allows arbitrary or misspelled properties such
> as qcom,bytemask without failing validation.  The layout driver also read=
s
> an optional label property that is currently missing from properties:.
>
> Because qcom,byte-mask is already required, the not: required: block only
> serves to exclude bits.  Adding label to properties: and switching to
> additionalProperties: false would document label, reject bits and unknown
> properties, and drop the redundant not: block.
>
> [ ... ]
>
> > +        efuse@784000 {
> > +            compatible =3D "qcom,qfprom";
> > +            reg =3D <0x0 0x784000 0x0 0x1000>;
>
> [Severity: Medium]
> Does this example fail make dt_binding_check against qcom,qfprom.yaml?
>
> qcom,qfprom.yaml requires a two-item compatible list with an SoC-specific
> compatible before "qcom,qfprom", so a bare "qcom,qfprom" fails full schem=
a
> validation.  Prefixing an SoC-specific compatible such as
> "qcom,sdm845-qfprom" or "qcom,nord-qfprom" fixes it.
>
To answer all the comments:
As stated in v8, I switched to try to support  qcom,eui-48-addr layout
co-exists with fixed-layout, and try to fix this issue: "Carving out
an 8-byte efuse@360d4320 sub-range will prevent other qfprom device
when the QFPROM is mapped as a full-block node".
So added second example without realizing that the direct cell n=3Dmode
is already deprecated. Now with further investigation and
consideration of avoiding increase complex of this qcom,eui-48-addr
layout driver, plus the existing qfprom usage (all are split region
mapping, no full-block mapping which is really risk and even without
qcom,eui-48 layout, the same concern is always there), the most proper
design is still the small sub-range split mapping, anyone who needs to
use the qfprom needs to map their own region separately, should not
map the whole QFPROM block.
And to make the logic unique and simple, make qcom,byte-mask as
mandatory is more proper, as when you define the cell, explicitly set
qcm,byte-mask property will tell users clearly what the cell intend to
do rather than let the users guessing if a cell is without any
properties.
For the cell name issue, to meet the unit-address rule, clearly
require unique cell name is the most simple way instead of using full
name like eth0_mac@0,0 or adding any extended property like "lable".

pw-bot: cr

Best Regards,
Hongmei Xu
