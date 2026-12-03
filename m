Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264304;
	b=RJDgzGyiI50WmUO9OZ2ySc9Fo2nEldfArxKbRauZzhrBGdLTx0nIOOrFWioVrr4aSvc9
	 rXRwDSk7v+WGTtGbCJyahk1FBT3DZZVI9koKiyUhRIp/lpSOj50uMeqsgpqEjVn7eaR8T
	 Mz8ubYDCGY2GJBX3rWoRZyUAUotxjRwilOFjY2EGEUzPcHLRBWj9zEWR5++f15Uz8WgaO
	 qnXBkEVHiKoeuVJ3KhRS6COZcP4fqBhp+m5Oe3/SCJleQF46Ava2jYjRHol/cqyRqEZ3q
	 TXkPtgVwkRYlHKohFGyvgbWZqVqM1MLGYUa7WomL6frGqCQOyul/qD6sEjU/bzJ4/gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
	b=aHUjgqWIupGI2ZwOlxXy3wwFtQktUqe0Rpy/1gA1X3eyV3SmXGit3b/c6OCIUiUJ3c5x
	 E1SJuEkIpxhx3Mmn68/bzG/0MP/EMEoVUue5P9s+GJA/auF7bW4pBlQQcIqOYkCk1qi3/
	 Kuea9x0KWTmDll+p9unQAo8pOa19WDUka4GNEfwa3owzgh+bxkedbiebagR2zBlBxi570
	 7U26GhkKT8m0nA+8YW1JQHPmnMs/2qgPAYFrFoLYy6smhIh7pF6fUo3QXPhSRaRprSRZO
	 DQGiQiMzwkW0gtZD05/vWzpZKZyZD3mkU4L9sCF0jSnG7cTYoZIFcx6Ia6pUSB/eg3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmRbMaVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uhbf9tAq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CB6606A33F
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 02:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CB6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmRbMaVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uhbf9tAq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305soS2577630
	for <sashiko-reviews@lists.linux.dev>; Thu, 3 Dec 2026 02:18:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=; b=EmRbMaViUEMxeneS
	JTLqybyQCzFjQh+n/br7Q0+Fofsnq1UoDYRr/eulJm+mA4J/4hwgQYhdiKYumPHp
	ZaAsDVqJhEG28or1IKqNJQdjH8dcmmrhaTg33LnETnGLNiY9pIsMu7oRozLTvUdh
	sMJ+evHdk4EVI+AUgFv9ReemUjokgYWPbgxPZTyS6lHo6wcOo8njJigizhh5AwvB
	hjnQpDO0Ap/BA9HGAaqQ78nK3QzT5BuiPciAtNqw3BvPV++cSwdXwPwZdyceOSat
	v+3lc6W2x/R8Q0jGmi8bvoIjZ6AW8/1F8/mgaUcsKcVL0MlH3G/T+F7dJDcTQag4
	s5ENrg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj433cqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 02:18:23 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-86c3a053d9bso196088317b3.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 18:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264302; cv=none;
        d=google.com; s=arc-20260327;
        b=jtrDJdZ4l6on1w0M07v7pR5C0rV8nUNiZyW5LKLVS/H76itvcImt9mgYNLC/FW8CEX
         5cTo4HUUf/NzlZo0+bcHbbmJfhOr2fzuTyg7F/nLtdvS6vRfpTCxzu4+1GOy/obY5ZNU
         gY7P0mvf56H4X2Cr7Od92lkCUcsOrSzBV+RFZB8iHX6n4UIjXxirAi9jdSL5ZU6NNwOd
         EwY0Xp/IrkU1jMz5BM98TUbUKOJaQDmMILs/xhh0DfWLGHLhS31EZQ1cl6v/TZ14zBj0
         C7ZrOizca7ekLXI6fzQOJeLZWfqnEKYQ4po1UURaK3eMG4hWUc4SfegD5r+/MfuQ28Yu
         EioQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=YSCMDBFVho0hMP4r6r8EC8vIxxkwk99TzpiJkUGW0oI/20Db6iotOK91UoaQvtzAvw
         S2zs2CY/aIFR4KB+N27I/LTyDebycBgIC7iyrSODRfCdBO4IcnpE1NUmhkgn5jvxuyLy
         9hH83yVlCnDSodudGf3aIH3iaEHEBNBavwA3FmUpHSx7stFP0PX3Oagg4W8SPxiqBHBz
         nvag4FyvSwFo5ZZhf0M1Yh1XyI0TsuIZswzcaQi0tXopnZnXIOezsTxgyLGh76vtEI5l
         eDyiGwS5cC6Wv0ZWD51tk+wIKfoiE95PVTiBrsG14IpF1dmNKc83L72fcdzd1ggUt5dt
         MI8g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796264302; x=1796869102; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        b=Uhbf9tAqTf0u6bppqz/pFGbxSlLpfXhpAkYxSkhvnmQAzK3IN3xcDB1LkqUu8m8NEa
         WSD5T7Ng6MoaQv9NRW20BY90DQ5TKwKTTNs4YNblwC1m00baw5/C+zL7b6HLG3tF0fWy
         eHU1xV2HxGAIh1TNt/8SAzTQsISPVSmcRWJNBSwPnfZnOj8ZoF0q1E4OYQtid/UsUZX6
         cnhhYeRbjv0M/jkvcOD96vqbGMUr3bBACRrLeNg3lvgC/G1xiAauNejl1spNqRqV9Z78
         nU3UEh/Iy4tjnGh0yZsEBpX829rx2u4Th42Xj11P4QcuPDwW1evpvzXkPuhovIV7FNE6
         q9hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264302; x=1796869102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdS+zn6qCc7HiNvP83tuoeZRSt4d74ZSqyPxT+wiBk=;
        b=WG5quwnSvdZL3+i4qlwKMjLcmjUqNalC2VwjOazbzckgQCntbE6EhaFhrN9uTPi4Cl
         SWwkB50hNjrjWqNcOKLLWXmoLwW9REG8Dhd/7hvTbbkZqewQyObtpS9srxaRToim3hfc
         3GtVRSCFsVnkaIztzlfaVdcEbil7iGLfpO1SKcl3y69baW9SGXYFKb62u40zuZOUfhhp
         6xfFtYeSUacpLlK/GRzLFV4HUyarzbKcSByfAjQ97SM5GLvp4M64LpFHvpYisapuvpPX
         xQXX4gDIjdwMN35bDJTzbqdyaT2qR1l8xmQTyO3K/4orD/vDSNvhlwws0+MiFG1ajkwg
         yQng==
X-Gm-Message-State: APuU4Z8I/IaJnnYtjgSrBwUfmY9+bzsFTucbrIg9XiMO6cRGdq8/ghAO
	/hhhh+0zsSayPUU8dGvsnngHjyIu4Af93/Gm06QX4YkGx6rWvmH9W86fKxQRTlrkblazlZ5rdZL
	TpPJ+8+nOZO6o8hT+AyMDOhFl3boX2/sXvebsfwSE7AlJBz0MfWtIMy3aifUChZTY4m0KVN30sx
	TdznSUrIu9p08Hcqu0UWgdeUnjzrPByg/l4bT+6hw6glsSZiChesF/66xn
X-Gm-Gg: AZFdTZf5+bnB4gX9LX+gQgVQf1IaiDmQ9X6lWZGoE9t/MhDAGGPbdy8iahNOeKnkzGG
	F1CSlqpEUVy1WUFuAfcz2mDa2PRdMJ7fJ5UjY2G//MTRqN0zSVN8yh3NkFkC5e2yZW39Unr6xMA
	UpTGD9jOk9Zvy343pC0dD7m6wv9+jAj6l6fvbZ5XmIovriF7yalu8pilzj/w==
X-Received: by 2002:a05:690e:4890:20b0:679:a252:70e7 with SMTP id 956f58d0204a3-67df43d4e54mr13506511d50.22.1796264302052;
        Wed, 02 Dec 2026 18:18:22 -0800 (PST)
X-Received: by 2002:a05:690e:4890:20b0:679:a252:70e7 with SMTP id
 956f58d0204a3-67df43d4e54mr13506501d50.22.1796264301352; Wed, 02 Dec 2026
 18:18:21 -0800 (PST)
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
 <20261202-nvmem-byte-mask-for-split-macaddr-v4-1-039f1b0afeca@oss.qualcomm.com>
 <sashiko-outbox-245630@kernel.org>
In-Reply-To: <sashiko-outbox-245630@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:18:10 +0800
X-Gm-Features: Aa3M54rIKWnC-rq63kuezmXPRxlYEbcfkMfPVe5pSKKmw78HTC6qa8WgIQ_IRjs
Message-ID: <CAPTcHHTCZCmbYGSPF22gLv3L-gSXoHFud89onOxhqEjAU8d9ZQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: nvmem: add byte-mask property for
 non-contiguous byte selection
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfXwHyb2unL0epb
 xt8z+6pF9sGNdkUieA2eSquny+NzbSCvTKz6PuHEwkbnmnbkdSpB6DmC9yWq5oJMXDzObn0N7ia
 3BJwr8oAP3Ti7nYS4tDWg0U9N4n5i+tJQo0k4nSkRDoKqkdbLYsJYfkZSZlo8MScX4pz9+8PBpc
 4IZpn4XArBducYCFXiOUr1gCmkUyz3+60Kn2lzjvUJXU0XcPcN1pls3sslC3xr6jtjjLbn/JrSN
 EJn0c8A7z93KuLhlsElsKhe6/cvw5Njod+J/bW/QGGYJ+I/8yHwOl7LyxulHrOQDa3yG0VPGE+X
 rsnH8wYbQv/l9XpTlrtnpabKJxFr0Ex4SvKeqS+x3hWM4g2Yj4ctefs4hsLfQsItNK/s8l8Fs0c
 3+YedPdDcgIuybXbzZnJoPQryiFqAFDI7wlKFF7kFBO56PT76AM+sJ+crMKBmcdciRgi0jyHL8X
 ceAx5f+BoVBM9NJEWEg==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10d16f cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=_-Mov2zjDeuLEv4YjlgA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX6LTEzGOl1EXd
 mluJPcioSn76VvTOVErseDMrIJAuXINcDT3kAj1mrkGD2jni8V/sNYqqRiTWux/CcHPaJXFJP2w
 0VqqKhehwyxSqWiFSQgC0luIgv1oTV4=
X-Proofpoint-GUID: gMLWM7rDrblRtSfTmnbXgeaD9hNR_hqm
X-Proofpoint-ORIG-GUID: gMLWM7rDrblRtSfTmnbXgeaD9hNR_hqm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030008

On Wed, Dec 2, 2026 at 7:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: byte-mask redefines reg size and reads
>   beyond reg
> - [Medium] dt-bindings: nvmem: byte-mask added to fixed-cell against
>   maintainer direction
> - [Low] dt-bindings: nvmem: unrelated qcom,nord-qfprom addition in
>   qcom,qfprom.yaml
> --
>
> commit 4a212237811eb974de49d8b89d27971b7e08603b
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: add byte-mask property for non-contiguous byte select=
ion
>
> This commit adds the byte-mask property to the fixed-cell NVMEM layout
> binding to support selecting non-contiguous physical bytes for a cell,
> and adds the qcom,nord-qfprom compatible string to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell=
.yaml b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > index 38e3ad50ff4fb..46e1101ee98ae 100644
> > --- a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
> > @@ -34,6 +34,20 @@ properties:
> >          description:
> >            Size in bit within the address range specified by reg.
> >
> > +  byte-mask:
> > +    $ref: /schemas/types.yaml#/definitions/uint32
> > +    minimum: 1
> > +    description: >
> > +      Bitmask selecting which physical bytes within the NVMEM device r=
egion
> > +      contribute to this cell's output. Bit N set means physical byte =
N
> > +      relative to the cell's base offset is included; selected bytes a=
re
> > +      packed into the output buffer in ascending byte order. Byte posi=
tions
> > +      are relative to the cell's base offset and limited to a 32-byte =
window.
> > +      The highest set bit must not reference a byte beyond the device =
size.
> > +      The number of set bits must not exceed the cell's logical size g=
iven by
> > +      reg. Cannot be used together with bits. Cells using byte-mask ar=
e
> > +      read-only; write operations are not supported.
> > +
>
> [Severity: Medium]
> Does byte-mask redefine reg from the cell's physical address range to its
> logical output size?
>
No, the reg defines the output size only, the read size is defined by
nvmem parent device, this is guranteed in the code.

> In Devicetree bindings and in fixed-cell.yaml (where bits selects a sub-r=
ange
> "within the address range specified by reg"), reg =3D <offset size> descr=
ibes
> the physical address span occupied in the parent NVMEM device.  For any
> non-contiguous selection of K bytes, the highest set bit spans at least K=
 + 1
> physical bytes.
>
> If a DT author sets the reg size to the logical size K, physical reads ex=
tend
> beyond the declared [offset, offset + K) reg range and hide physical addr=
ess
> overlaps between sibling cells.  If the author instead sets the reg size =
to
> the full physical span M > K, this description leaves the contents of the
> trailing M - K output bytes unspecified, and consumers expecting an exact
> K-byte cell (such as a 6-byte MAC address) receive an M-byte buffer.
>
> >  allOf:
> >    - if:
> >        properties:
> > @@ -48,6 +62,13 @@ allOf:
> >            const: 1
> >        required:
> >          - "#nvmem-cell-cells"
> > +  - if:
> > +      required: [ byte-mask ]
> > +    then:
> > +      properties:
> > +        bits: false
> > +      description:
> > +        byte-mask and bits are mutually exclusive.
> >
> >  required:
> >    - reg
>
> [Severity: Medium]
> As reported by Srinivas Kandagatla on v3 [1], should non-contiguous byte
> selection be handled by an NVMEM layout driver rather than adding a
> byte-mask property to fixed-cell.yaml?
>
Yes, will move it out of nvmem/core, and implement it as a nvmem layout drv=
ier.

> The NVMEM layout infrastructure already supports custom multi-byte cell
> extraction and post-processing callbacks without extending the generic
> fixed-cell binding ABI.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b=
/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > index 566304ed4c786..d7f48d4ed1ba7 100644
> > --- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
> > @@ -42,6 +42,7 @@ properties:
> >            - qcom,msm8976-qfprom
> >            - qcom,msm8996-qfprom
> >            - qcom,msm8998-qfprom
> > +          - qcom,nord-qfprom
> >            - qcom,qcm2290-qfprom
> >            - qcom,qcs404-qfprom
> >            - qcom,qcs615-qfprom
>
> [Severity: Low]
> Should the addition of qcom,nord-qfprom to qcom,qfprom.yaml be split into=
 a
> separate patch?  It is unrelated to the generic fixed-cell byte-mask prop=
erty
> and is not mentioned in the commit message.
>
Can mention it in commit message, but I think no need to split into a
separate patch


pw-bot: cr

Best Regards,
Hongmei Xu
