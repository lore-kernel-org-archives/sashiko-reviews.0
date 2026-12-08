Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718822;
	b=JKrSxAcuPfEU4LuzCam9wemMwjB2O1Gcln2sqHdXsAlpA9tWN46+KuC3UWrgzvfhP9QQ
	 lzH1i0AMCM5i2pMXc+UfPXUDPHrrf6IvG6Tb3gAWIfKGV8Ja40IkZKNE9Q24atPwktTTi
	 1yc+j1V+0tU2XzYhDV6AwW+xOaPHvZxDB8CEPrfdAk7a/gXxYW7avoqdMEKR0qE+IJP2t
	 ZiL9Hh3HWbkDJghBittx+jAXWHGGEsz0izWKAyKMr2nqmBmYNkouohSQggQhij4XXjLgG
	 uJeGIJgY274wWkyJUbQrCVvhMIjTV4ngvqROD4AzDF0qBlQOCzSes+wNw3bjsopPYaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
	b=WcoEaIzu8NKp/QKqYoCqX7v5SDmc6Up1W9KITIvy4QLLx8AWIS44s+VYANIZ1GnP2sUd
	 MEIqFyODNo88NzkwozbIhLPoBQo+Rx/5NjYS5DoM6ScWTXmahmO89W7fyMmh5n5x+44jj
	 YJzO7dRoxmy+/S3KPESlemNot55cYrTosXNii9hpCEW4/PCrYtRsZPozahDu2kQkRo4qa
	 IN/1E/bU61yr+UeCdU3GYDDZqbX60uq7YqIxAjr87sXzy0PKAQjIiLEknoMMVB7dZXCDf
	 ySzbDT/OnFt7W8AMDu87yqwOAogskxFUPc87pyUAvdJBtU4reZ3WoRxCYIPNMsJmg3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2kYtfZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXJqYF1Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF934606A693
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 08:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF934606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2kYtfZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXJqYF1Z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87pBMu2449691
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 08:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=; b=l2kYtfZXXAicx2bX
	KyJq60gf5BOcYwYC1NTL/AbLmH3rrLdr4rS30Eqgd/WwecKHoEuFftfiFKpaPm6N
	txyDnAv4SJyer/ofgp6W+jRw9hvt/E1O7e4QoKvww8fHP4ikSuS5Leu1IP1HT4TY
	J+OS2v8aL6BkbgQzPSVm+iWp843+kt38lz4ATBsRKl0UMaDeL3NAvhsT5cx+2pdl
	r1z++MnBPA7qwd9nt3ogwBOrd9x9GM24HHu65z7BcWxSxxJXtsnlOcS3RWt+Fclv
	m4r+E1Aa0MZEsdAonphdz6CnmCpN9d2qF+iexama0jh7eUVJDrEGvGGtbervS1an
	n38zyA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv685rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:33:35 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6755fef4f96so6585045d50.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 00:33:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796718815; cv=none;
        d=google.com; s=arc-20260327;
        b=Ua1atF9VHg4EROExubnHvYYibvoxIx+KOLUyIRJbFvd7aFZrzBRNiDmlOcNbKfcUFU
         +W20kVp2ZtvQiySQdtnk2WXhPzoqpk+S4c4lK1Re0wdNhr+7pVzEENXBAeZbVvsoVkEo
         ggh06KCWjAN0oCubOmgO0/lhGuYpfTsx0g8tt/t0zaXknlfj6GtPEchpWQrnx4cz6ng0
         AsA+QII9C+i9AtBYAETEvL9BLaGEbdn4bLPxCQnjFyBk8EyPcpQ/GqNSeV3lPvaeEztx
         sZAEi/yerjhepBJWXv0g0nzz+Vl016t+cqgVreV0ceFmRjeNMrpxSgJY11R/BF3qV8k8
         Ia9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=EKa9mS4cfmA2ojX+WSQdpVNuE+yn5xjX+W6s0h62d9oikl6+5frQxTvYIXmssJtp3o
         Fj4h1QyYonuWYA+zB9gtqx48OLvRfeMP1t+r55VK1UsthDWmaWdmwlNbMgCvc8La5kq/
         6T0dMoau8Pm+8nzqEiLhKIj9h/Howcjr0jDHyETW9z+fRqQSq4h1bxh7g57x+RErfSFc
         Vrq8djvPTkZQNVSS9tZDmB/ok1EOH//aiLJuXJardU6imAHN7x0VlqqJLuVFyMaDKUdL
         EUnlZQUw16MbheXBsC7ltdQQ55cM28/9IWcV4W0jab0qd1sufGeiLT0duORc9mOZU8FL
         Uz9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718815; x=1797323615; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        b=DXJqYF1ZW7BVK7BhKiTPw7w74opb+lPIBw/3TV1LutOWKRZKdyu4bUGbVZtagUV4YQ
         xWOJAtNF6i8UScutyb/tjRr/PVEvF1nlgj0NrvVZ6gd2SIlhoVh5kq/O8nWnJXR/I4iC
         seLgQ3qHjqQ9cmp6e6p+PUI6TfHCRtAZM/35GWo3T6AB8vprGOOCvzkKi0otrideueB3
         R/D2qi4xi1j3k78QAI98+V6xQ/oa4kZWo9ciM2DXCSxt7YO9E+HKnWiIgFvRNI1bILjd
         y9ZLJBUmvp+qFc9QgnkfF7VIsiIv7WYRheRauK33XVoT/fGS7GhLcpEzZKc6eszO6ux8
         iFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718815; x=1797323615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        b=xy1UlkJ4KIBYMyWZ1vgPo3hUxugQEJF5pmNPnAWDd989cBSWpxUjTfjV6fJYwURNId
         zMRqPsUuAXGRIj2uGYqwPW39pP+gJtmq3cayWRnnb0vFV/UHtUukplBqPVfT/z8hjwYX
         GneeZCmDvrjRk43fmrutnCPXPQXtFd1otVbowFZmOY7wS2aqTxSMDaEHYI5ey7UqNTws
         B9wfENBGiBBxbmdv1fmBMshlyNdPEgNiJl9HD6USr3bFSt/yNJiAf+Ddo8/JAsGZPyoB
         l/TH2FjNn42gyI/1JNMBW1KT3GBI6aguZxjJAWwE8Ntrq/eDRK/K3ZiF3C3pkYVoaC0d
         +jLA==
X-Gm-Message-State: AB4q+uHgRmRNjHFGlMWQtL4RKmnfArob7IfxakS9dMJTgG632UFMi8cn
	rzJF1ODW+4t3Ac+tPwPDloBlmAxDzGoLtG0xW7D8YN1Kpo5Fx/ZUDdV7GNjEITqbwX+RkCwm/Rj
	cRZett4Mp3oM+iJiZJ1TrRdYK8UQNBsELFU2VD8n0ocrYPtaowCxtzVyD1pYlPYtQYhyWKuQwAr
	Hhse6+rAaUCgD24P1hy95gkq48QdYoshXn5EbzWn7AsRngsZAY0DB0ZkjY
X-Gm-Gg: AZFdTZc1EAZ8YzUv6Asax2W7X2YsVajlDFR/OB9tSnW18yWcbHHt+GErsDOgb05W/Hi
	99kH1sq5Bl8HTd6PGh6dQSKZc/aNktBSYPlKbrvnzjsdxrpY+JqPkN/csJYBULWY2WKkmMV2D//
	vnhP6gdU5LtklYtDTTENit4516utFrC9lJnyKUKj2BA78F2m+2HN+nSjnHMg==
X-Received: by 2002:a05:690e:1185:b0:67d:e707:d67c with SMTP id 956f58d0204a3-67f72428d21mr5295030d50.74.1796718814829;
        Tue, 08 Dec 2026 00:33:34 -0800 (PST)
X-Received: by 2002:a05:690e:1185:b0:67d:e707:d67c with SMTP id
 956f58d0204a3-67f72428d21mr5295020d50.74.1796718814331; Tue, 08 Dec 2026
 00:33:34 -0800 (PST)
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
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
 <sashiko-outbox-253878@kernel.org>
In-Reply-To: <sashiko-outbox-253878@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:33:23 +0800
X-Gm-Features: Aa3M54qwJeeoP6p40ItCnvEzT6975nDwHlUwYj6FFzLE_LmdA17mcP2qeAz-6ss
Message-ID: <CAPTcHHSeB9VF7MHh0Y_3SQqUfJmkAH2s7rFTqz-j7JpZAyFMyA@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: -Pok_wVNfyCTA348LAcRnQDSuWnPeJlD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXxOALcH8el9Cb
 /6Iw72vIC9bo+jS9sNq7WvmT8tRxnaeHfyddQNOngkmG0nSp7sYyvHHUYdWHbofuFxXkcg3XEvd
 decDA20061iWNvBB1vzVWoVIeKwvUoE=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17c0df cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=XDRZs6hJpjYCx0LoA78A:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX+ZK369Fp8HHB
 uChJgYp1DeRBDhUbiH/P3gPLZO02SwLOjhS5htvUTlN1yKb3oA/ywXfsW55XDkyPTN0Mq+llOB3
 jjPdYhFaV5HszI1wgS0Jn6sKf0MnY4AkABkOkltB/BL12ToRFQKpVBDGmGcdU8vZdNuL11zz2UB
 q3UbKdqiz8ZHrk4FlEwcHu85ksVb+PBk39NxJ34bjgfcpYGxi4dTAgegGjfYcKiDUxWEGfKSg8J
 cFFI0Fr25e2IeaY10z0QJk+VbBVOPQeGraO58eVytUmGyWuhq0mCz/f0sgD+qzjnhqmgAnipPAy
 zn2Vu3D0U9CN3OJmqv4ZQg6CN2O71N5pY5ELyG5xfzkYlH13egkhb1rEUUc1LzHIT9ijPvRiekC
 j7PlyJIs0Bh4B03SMsUKSStj8aDmohm4khcze33nNzFzuy34Ut/mebK4wU8e3JNBO2hhH+Yz1GU
 nL6ztcfHCSw3ISxc8zg==
X-Proofpoint-GUID: -Pok_wVNfyCTA348LAcRnQDSuWnPeJlD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080029

On Mon, Dec 7, 2026 at 7:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: MAC-only layout blocks other cells and
>   splits QFPROM
> - [Medium] dt-bindings: nvmem: mismatched cell unit-addresses and
>   decimal-only regex
> - [Low] dt-bindings: nvmem: off-by-one reg size bound for qcom,byte-mask
> - [Low] dt-bindings: nvmem: trailing whitespace in
>   qcom,efuse-eth-mac.yaml
> --
>
> commit bcf67e2cadfceb286bd23d62597e5544611596b2
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
>
> This commit adds a Device Tree binding for the Qualcomm eFuse Ethernet MA=
C
> NVMEM layout, registers it in nvmem-layout.yaml, and adds the
> qcom,nord-qfprom compatible to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 0000000000000..5c87b2ebd6301
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,93 @@
>
> [ ... ]
>
> > +patternProperties:
> > +  "^eth[0-9]+-mac@[0-9]+$":
> > +    type: object
> > +    description: Ethernet MAC address cell
> > +
> > +    properties:
> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Physical span within the NVMEM device as <offset size>. The
> > +          size declares the byte range from which MAC bytes are select=
ed;
> > +          the highest set bit index in qcom,byte-mask must not exceed =
size.
>
> [Severity: Low]
> Should this say "must be less than size" (or "must not exceed size - 1")?
>
> qcom,byte-mask uses 0-based bit indices for bytes 0 through size - 1, so =
a
> bit index equal to size addresses one byte past the reg span and is
> rejected by the driver with -EINVAL.
>
Yes, this change should be applied.

> > +      qcom,byte-mask:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        minimum: 1
> > +        description:
> > +          Bitmask selecting which physical bytes within the reg span
> > +          contribute to the 6-byte output MAC address. Bit i set means
> > +          byte i of the span is included; selected bytes are compacted=
 in
> > +          ascending bit-index order and remaining output bytes are
> > +          zero-filled. The number of set bits must not exceed 6. Absen=
t
> > +          when all 6 bytes are contiguous.
>
> [Severity: Low]
> There is a trailing space after "Absent", which triggers a trailing
> whitespace error in scripts/checkpatch.pl and a warning on git am.
>
Yes, will fix this.

> [ ... ]
>
> > +additionalProperties: false
> > +
> > +examples:
> > +  - |
> > +    soc {
> > +        #address-cells =3D <2>;
> > +        #size-cells =3D <2>;
> > +
> > +        efuse@360d4320 {
> > +            compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +            reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Does restricting the layout solely to eth[0-9]+-mac cells with
> additionalProperties: false prevent other QFPROM cells from coexisting on
> the same nvmem provider?
>
> An NVMEM provider supports at most one nvmem-layout child container via
> of_nvmem_layout_get_container(), and direct child cells are deprecated.
> As shown in the example, this forces carving a QFPROM block into a
> synthetic 8-byte qcom,qfprom node just to attach the layout driver.
>
> Supporting both generic fixed cells and masked Ethernet MAC cells in one
> Qualcomm QFPROM layout binding would let the full QFPROM node use a
> single nvmem-layout container without splitting the hardware block.
>
For nord SA8797 SoC, the efuse@360d4320 node is a dedicated 8-byte
slice mapped solely for the two Ethernet MAC cells. No other consumers
need cells from this region, so the carved-out approach is clean and
there is no coexistence issue in practice. Supporting mixed fixed +
masked cells in one layout is out of scope for this series. And only
the nord.dtsi will have this node defined carving out this 8-byte
region.

> > +            nvmem-layout {
> > +                compatible =3D "qcom,efuse-eth-mac";
> > +                #address-cells =3D <1>;
> > +                #size-cells =3D <1>;
> > +
> > +                eth0-mac@1 {
> > +                    reg =3D <0x0 0x6>;
> > +                };
> > +
> > +                eth1-mac@2 {
> > +                    reg =3D <0x0 0x7>;
> > +                    qcom,byte-mask =3D <0x5f>;
> > +                };
> > +            };
>
> [Severity: Medium]
> As reported by Rob Herring (Arm) on v5 [1], do the unit addresses @1 and
> @2 contradict reg =3D <0x0 ...> here, and does the decimal-only pattern
> ^eth[0-9]+-mac@[0-9]+$ reject valid hexadecimal offsets?
>
> Unit addresses must match the reg base address and use lowercase hex
> digits per dts-coding-style.rst, so offsets containing a-f fail schema
> validation.  Changing both nodes to @0 instead triggers dtc's
> unique_unit_address_if_enabled warning across sibling nodes.
>
> Adding an optional comma sub-qualifier as in fixed-layout.yaml
> (@[a-f0-9]+(,[0-7])?$) would disambiguate cells sharing a base offset whi=
le
> keeping unit addresses aligned with reg.
>
The @1 / @2 were used to  avoid dtc's "duplicate unit address" warning
in previous version, since @1 @2 violates the DT convention, will
change it to @0,0 @0,1
And extend the address pattern

pw-bot: cr

Best Regards,
Hongmei Xu
