Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625939;
	b=oIwxwh2kJdGcQW4AJKZfuAwkYD78BvBkPVTrUqbpzNmls5v0v1YwYQJQLO4Bev39EJOp
	 XytsCdkCv54V+dd841TmmVQEAJciouIO1G+i/79ibzDOxq0a592RQuh8Fexx9q0AX1HVt
	 7R1BAAnLQasMT8sqTbT8Hno6qUgQR+1Bu4GEgHvDBVzmuID4OJwCFVKrzfNAAR+9cboGH
	 0TA17QXnd3iRYZadhXYZ0HnBg3wyGKZOgaEUTNqX2+tAlKGUrDRL5foaNH5Y2cLG368ct
	 8euXdCjjaO8K0/m08In+orlOfQTH6ZjBqNCfyKhZfdqaa5x7lpWUUnzUURtc4Ysh+0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OAetrYDVEMTZmNdBUvFaScDpHpNX+3sLZSIZGz8w/oc=;
	b=ArGGkYhJ2ER/aWyIacv5MArJFiicImzcA7g8zvbVcvIQgNQIHBTnSQBtjZ0wH2n5OFZM
	 gmP5KvUus7ZWf/YlIwH/9fOpGcWIizCqmSNYg0xuzPmb4UPMWBAGAvHYAzJwCOeG2jQM3
	 jBaxhzBq5Ox0LSce4Dr7URHElAlhwiuOBo/cltarhuj99sbn/yYET/YkE+Qnszb3M6hLN
	 8KF2f9yrDlG50+eDYv1nzCtObc8Nt/bTVyjYsqutcdXzAOypiSmdGqNJ6ZWmK/wl9O1HJ
	 LmGg6kC8VkU0fBtfvkpmbQ+4i3Dpn17QD1XBVZSOS1kMauSRwp3wbyvdCN9cbLxHhKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDMLIG+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R03I2joT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5060606A324
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5060606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDMLIG+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R03I2joT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746ODK2575208
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 06:45:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OAetrYDVEMTZmNdBUvFaScDpHpNX+3sLZSIZGz8w/oc=; b=XDMLIG+VreKrO16q
	KHbRdWvSs7kJJdi8QmjmPLq9k8pShxZK2X4sE5bxRNNrl6KkmczLwK6qC8h7zM62
	iYIM3ZyAIlyi7oJ8it/9bbw/DYqFsqUC9ts6hJ2sg4NUBA+uoRECPEa2nG+ILH+8
	wL/gCX2kN9O6ScksNKUelPuHAg/AhImn+3K6QVUnpHnqKgOwzENUxmzyT/yWW0lY
	H9thAv3Jtx6sA4ePBITpPnqGiQZBhHLDubLZ+IpqGo1wvsFPbKFvtwbdcvK/EdRs
	kjh5GGVANJHM6XKdg6ZBQuhwTkZ1/+wb+IZPxDYBTqTIMdYp8qajmH/exLuhSQik
	tKEy0Q==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc61te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 06:45:37 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-677c2db10b1so4542486d50.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 22:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796625936; cv=none;
        d=google.com; s=arc-20260327;
        b=EB0JQUsIm/Ur7RrEogAyPqZdLf9ORBxz+Wh2JCfduaq03YfRCo+48AECOcyeZ4rTcs
         xjnKYbh9Vm5YreOR1xS0gr/wIOlDvHDvnTem2kWLUZMf+97Ho1Ln9euc83YEPZgp+d4p
         hvh3rVP9r/r57Nkr9FzbbTyaNd4i3YkNA6DLk6qVTTY7kRXzW8ZUIrZRuILqwGc8gl89
         zd3FGy0y2r5Q4B4kZFySGgXcAOTNN0btG56zEmwaCVMVmuzvWju7/cjijP/Y5yOPTOty
         qVoADcbmEePr0Owivg/2grI8q6J4oCjVkwB/tXdP1LPM8Pcbb5aEYX7DAURKBtot2/cz
         eLtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAetrYDVEMTZmNdBUvFaScDpHpNX+3sLZSIZGz8w/oc=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=KVxnqJU621Xp+xapKv3ul70SoXKr21szpJEJiKJdZkZsn9TpKWKda2k2q5YPR1grds
         jXB6JBxK9cvZzjdWsPU8odOeLQXuhjVPzUBrgZDsPxcjTeA1cBD6Dh3rWrTBo08PP+CC
         j0uWnRfUe0YeZuEktUIZvfHt0yKI05BI0wtDlXJVZl8bqvnsEjHDUcGpN1cOjKgPlh5v
         kbY8oYuRZUzDyobA5/pkOOpVxyvWtpsujXajChC0pxeFvNohE4kbIZd3Px//sK8Algr4
         MKZhZ6zev5kR65Oj7StQL1S4kSUwcDj3lY54eFeW6kimeuG5cqtJfOl6gVL1oXz0mRuc
         7qDw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796625936; x=1797230736; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAetrYDVEMTZmNdBUvFaScDpHpNX+3sLZSIZGz8w/oc=;
        b=R03I2joTnUzI3ro83Ta/wbK7MWh9D0puOh7rbs8pM2CzE/OnQEf3yCGkHHyOu8yQd/
         YzmcUi4Xdoxr7Resgd5MAPIzfH7cwb+ewB9/8kwN/8tNavoxWfc4n6JQzBJJyCzjsNXu
         BKq651iK8PH+GfAB1/jbtYexazIi47CRvSD23teAKXI3BbXSBrvBsmOrSFSIHlITlGH5
         rLxrPnRCXmxronWR/ngesS0YPeCId/stmBgg/buI5rCVhxLcNQcnE8MbhLAQrPWsv5+1
         tg5X6YJ9LdLTF2k9XfpbGiTLQuaGY4wC1ceIG+jb4j+C+uo68aqSMsHwrOjmWadbGOUS
         8oTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625936; x=1797230736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAetrYDVEMTZmNdBUvFaScDpHpNX+3sLZSIZGz8w/oc=;
        b=acrRG9SN0tijCTZ1HH47Vk+CFqL25Wl3heM4DQB/hk32O/udUYiW4/4XTXUKKmJAlc
         qG+0SmF/a43GGpCzZN7YkNX+atE0J+UxxaZf5uzUlYkBvidH8b+b3XBx8jf3BGIXj9fB
         b6lyzboE3aB6sYdmLjBZ/a/ZNRmorVZ1PA4Q4e7ucpqim+rySdQ24oZZ41XANBnUlsGK
         fIKLXGKuy2Zb2ZXRBagAL6heOxDBz1f0uymNq6XBPTFbhkv/vTPnNDG+1gl703ApY+Ng
         +jlZTOLh30AA5+0T7ZyDRL7XVSO76wTfpUA5V9PqEmd3TNmabU7T+vwQB3spMiqk8h1h
         nEQg==
X-Gm-Message-State: AB4q+uGJu+YCLpA5/vsJBOiiymCqkmD/mFMy5TjikdHYn4OjFz2jdt6n
	UEc1Huqf/eVD3MR1IxZYtmqWQ74OY8VfQtIO/kX6qr+zsWgsDd3l0ffLhmdyoLoeNtgGaGjZ8cq
	BiAQrydNF1aantqn1sKWmmCiTFnVjejhOYBxQHyyrKpDBiibEngYlN3m/ZXmcEqPDunwpVWNOGN
	l87tvZXGNpRiljVp0ZGyHAimUOx29PCfOwDvzCR9FpwQGpH1c0dz77o3Kb
X-Gm-Gg: AZFdTZdvicy6t6dQKaWt9LiUlGPp5vbSMvSTF/Z7UPa4NayUhfQI62jZFLDvnKei6Ub
	NExpOOdL6K5q6bBW9b/us2BZmfTkmxno8aRbz0ugqDwI1wxztXSjm3OqWxwOel1EEP8DvYu0/Ys
	6aMO1wU9Ae/WJ9Ega+chNH4mixILPp3mvu9REWaxpqrCqWk3APUWvakhNfoA==
X-Received: by 2002:a05:690e:4088:b0:67d:c046:4f74 with SMTP id 956f58d0204a3-67f6ec7b3e6mr4022494d50.25.1796625935338;
        Sun, 06 Dec 2026 22:45:35 -0800 (PST)
X-Received: by 2002:a05:690e:4088:b0:67d:c046:4f74 with SMTP id
 956f58d0204a3-67f6ec7b3e6mr4022480d50.25.1796625934529; Sun, 06 Dec 2026
 22:45:34 -0800 (PST)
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
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-5-13c12a99383f@oss.qualcomm.com>
 <sashiko-outbox-249242@kernel.org>
In-Reply-To: <sashiko-outbox-249242@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:45:23 +0800
X-Gm-Features: Aa3M54pwVZAnYvAd2ZrteCHuhHebA2Qs0iqMADXcxa2ezedJM1gLfEwhWe0oRx8
Message-ID: <CAPTcHHRFOd1oU+z8=rO4t_gf8JWnc3aUU2fMSfsD0jCBHP7__w@mail.gmail.com>
Subject: Re: [PATCH v5 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfX3Dv7zBv08EWE
 Dzj0x2VZjxeyYBYPSlrA8LPNJdAr7Dg/Tf1r6n4/5HqfJi3EqKK/kZjLGrHrjXUjkyE6Astux8J
 ARglnjhWNv0yxiXu5j9Ztvo5NgGuTtc=
X-Proofpoint-ORIG-GUID: eMBr29wOERcnu1uTIR4FdTCZw_YX7BAf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfXzGmm3O5CXzj5
 NB8U+aPmxZYQ2EOlexZFOUqJV/EEiIN04r3qlgaqQ2f0J7D0DmEsZye8X38jxg5gNEDW2hU2pjo
 +/wTucfgrAGwHfqAGnF4AVtyCczajiRqjl9DQ5L7XoKdADKCTTSQtAJa3zkPkz2ChmN9U8eQLPx
 Nn9qD1nOEVS8hMJkNSzPLHz3EJWHpUUaHF60kQzeUWssuPp/l7v8mTq1iTnqMjGYxZ/6PdoDv/i
 8VkhwnUKGuDACWZ1W4CKjqEAsRffhZwnaQHypsP87Ry8G6RllF8woLQCi0O/iPdROZcExZXZBQh
 Kuh46q/v1kxkc7prR0QVwI+FFx4Bjz4bPpk5pylVi6IXnScIxNVOO8iL7rJs3XgmyJ3DGL6e4So
 p13Y6VmC8bqUirlpLNfyxK90TiMAK8eR7qz78PW4S8tErwaII1VDSoUnsy4m548x+hALNhiucnv
 ByDgZQ/IxsWQ+zIpOWg==
X-Proofpoint-GUID: eMBr29wOERcnu1uTIR4FdTCZw_YX7BAf
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b165611 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=a_ydf7HPgATIb8MAhwkA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070016

On Fri, Dec 4, 2026 at 2:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvmem: layouts: UAF of devm priv in qcom_eth_mac_post_process()
> - [Medium] arm64: dts: qcom: dtbs_check failure for qcom,efuse-eth-mac
>   layout
> - [Medium] arm64: dts: qcom: standalone 8-byte QFPROM slice breaks DT
>   modeling
> - [Medium] nvmem: qcom-eth-mac: premature
>   fw_devlink_purge_absent_suppliers() drops links
> - [Low] arm64: dts: qcom: duplicate @0 unit-address on eth0-mac and
>   eth1-mac
> --
>
> commit c44ef6ebd0ca67b47b5b2f8c3e7c8472378a4efd
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
>
> This commit adds a QFPROM eFuse node in nord.dtsi with an nvmem-layout
> exposing the EMAC0 and EMAC1 MAC addresses as nvmem cells.
>
> > diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/q=
com/nord.dtsi
> > index fdbe290350ddd..185db2e19c39c 100644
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
> Should efuse@360d4320 describe the QFPROM corrected region rather than an
> 8-byte slice dedicated to Ethernet MACs?
>
> qfprom_probe() claims reg entry 0 exclusively via
> devm_platform_get_and_ioremap_resource(), so adding a node for the full
> QFPROM corrected region later will fail with -EBUSY unless efuse@360d4320
> is removed and DT ABI is broken.  Attaching qcom,efuse-eth-mac as the
> device's nvmem-layout also prevents non-MAC fuses from sharing this efuse
> node because qcom_eth_mac_add_cells() treats every child as a 6-byte MAC
> address.
>
> Describing a standard 0x1000 corrected region at 0x360d4000 (which avoids
> 0x360d5000) with fixed-layout and per-cell post-processing would let MAC
> cells and general QFPROM fuses coexist.
>
The 8-byte slice is intentional. Each DT node should claim only the
memory range it actually uses. Using the full corrected region
(0x1000) would exclusively lock out every other potential consumer of
that QFPROM range, causing exactly the -EBUSY problem the reviewer is
concerned about =E2=80=94 just in the opposite direction. Precise per-node
mappings are the correct DT practice here.

> > +
> > +                     nvmem-layout {
> > +                             compatible =3D "qcom,efuse-eth-mac";
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <1>;
>
> [Severity: Medium]
> Does compatible =3D "qcom,efuse-eth-mac" fail make dtbs_check here?
>
> Commit "dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC
> layout" sets select: false in qcom,efuse-eth-mac.yaml without adding a
> $ref entry to
> Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml, so
> the schema is never applied and dt-validate rejects this node in
> nord-ride.dtb and nord-rrd.dtb.
>
> In addition, the example in qcom,efuse-eth-mac.yaml puts a 4-cell reg
> property at the example root without a 2-cell parent node, failing
> make dt_binding_check against qcom,qfprom.yaml.
>
This needs to be fixed.

> [Severity: Medium]
> Does the qcom,efuse-eth-mac driver drop fw_devlink consumer links for
> eth0_mac and eth1_mac during probe?
>
> In commit "nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout
> driver", qcom_eth_mac_add_cells() calls fw_devlink_purge_absent_suppliers=
()
> on each child node.  That deletes all consumer fwnode links before
> device_links_driver_bound() runs fw_devlink_pickup_dangling_consumers() t=
o
> move them onto layout->dev as managed device links, breaking
> supplier/consumer suspend, shutdown, unbind, and sync_state ordering.
>
> It also leaves earlier cells' consumer links permanently purged if a late=
r
> cell fails validation during probe.  Dropping that call lets driver core
> handle the child fwnodes on bind, as fixed-layout.c does.
>
The call is intentional and cannot be removed. It addresses a rare but
permanent probe failure caused by a race between fw_devlink evaluating
the ethernet driver's supplier links and the nvmem layout driver
completing its add_cells() phase.

Probe ordering:

  efuse probes =E2=86=92 nvmem_register()
    =E2=86=92 layout bus sees nvmem device =E2=86=92 layout driver probes (=
async)
      =E2=86=92 add_cells() =E2=86=92 nvmem_add_one_cell() per cell
        =E2=86=92 fw_devlink_purge_absent_suppliers()

  ethernet driver may probe at any time

If fw_devlink evaluates the ethernet driver's nvmem-cells dependency
before layout probe completes, it sees the cell fwnode as an absent
supplier and permanently blocks the ethernet driver =E2=80=94 it never retr=
ies,
unlike -EPROBE_DEFER which re-queues.

Calling fw_devlink_purge_absent_suppliers() after nvmem_add_one_cell()
closes the race window: regardless of when fw_devlink evaluates, it
finds the fwnode already resolved and does not block.

This race is rare (~1/1000 boots depending on scheduling) and silent in
most CI runs, but when it triggers the ethernet driver never probes.
fixed-layout.c does not need this because its cells follow a different
registration path that fw_devlink handles without manual intervention.

> > +
> > +                             eth0_mac: eth0-mac@0 {
> > +                                     reg =3D <0x0 0x6>;
> > +                             };
> > +
> > +                             eth1_mac: eth1-mac@0 {
> > +                                     reg =3D <0x0 0x7>;
> > +                                     byte-mask =3D <0x5f>;
> > +                             };
>
> [Severity: Low]
> Will eth0-mac@0 and eth1-mac@0 trigger a dtc duplicate unit-address warni=
ng
> on W=3D1 and dtbs_check builds?
>
> Both enabled sibling nodes share @0, which fails
> -Wunique_unit_address_if_enabled, and instance-numbered names (eth0-mac,
> eth1-mac) conflict with generic Devicetree node-naming guidelines.
> Modeling the shared 7-byte region as one generic cell at @0 with
> #nvmem-cell-cells =3D <1> would avoid both issues.
>
This needs to be fixed.

> [Severity: High]
> Can reading eth1-mac@0 trigger a use-after-free of cell->priv in
> qcom_eth_mac_post_process()?
>
> In commit "nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout
> driver", qcom_eth_mac_add_cells() allocates priv with
> devm_kzalloc(&layout->dev, ...) and attaches it to a cell registered on
> the parent nvmem->cells list.  When the layout driver is unbound or
> unloaded, nvmem_layout_unregister() is an empty stub that leaves the cell
> live in sysfs while device_unbind_cleanup() frees priv via
> devres_release_all().
>
> Reading the cell via sysfs afterward invokes qcom_eth_mac_post_process()
> on the freed priv (passing p->raw_len to kmemdup() and reading
> p->byte_mask and p->dev), and jumps into unmapped module text if the
> module was unloaded.  The same dangling priv occurs if
> qcom_eth_mac_add_cells() fails on a later child after registering an
> earlier byte-masked cell.
>
This will be fixed in next version.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D5

pw-bot: cr

Best Regards,
Hongmei Xu
