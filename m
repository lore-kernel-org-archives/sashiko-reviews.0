Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416794;
	b=0xgAqlwegbHHYJOZC8KCe3UkdP2kgt7JKM5A04YHtOt/KG1405stTObYXSA90d5oS5Vk
	 9Rrjdhzzz6v+IUs4RgFph57c319+u5CZLmnWdoxaryp8zv7jk+0OMUe2zgF4uM7TFHHgS
	 +iuhZbmnWCxCfVBYibqiuAZGMCzpCB/OQSLIWZtQ2JAGJ54ZpiicVbiUK3zVuDHth+s5n
	 Q4amwJ/e3xE5UXAO46vygtRGjpn2dgjqIfqZdB1Lp+yV8u1k1UIMH9W3jZYd/0WDt8pq8
	 lBLPBTbkCIwCmfALeur2bjtIUhdeD4e8u3/4jPFT1qHObHuGHAklH4s7G8woMw2exnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
	b=Fpk78vKNAOBBtWQxlH1PLLRSyz4sDj2Dnfrs6Rh6bJo1vyQ9VK0e50JuM9J5fnnq/huQ
	 RTfd9TRcSNe+28laz5YorK+Vl/+3vnjfoKghWVft24Q5UcIc8sa/8I0KCi7j78YTuoSUI
	 p7rHxEQGvjzKW1u2xBl5rxTD8YjTZLrvwZBHVcMiPdMwIYvsjQK+0cp1W11+MavenV/om
	 t0fVhbE7lpMkZ8dQvAcZycdxwYkH5il+ltVyiVoZF/8hZnmqTsqPi+nj8hqElmjfulYKR
	 7jWFAhC8Jcp2XXpA0aK3Tg/qanUUci2tyDmCuAijn1p+TQc9XbL+gjc8TyKybig7Q4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS20TwUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrBaG9hg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC53F606A321
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC53F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS20TwUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrBaG9hg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Ztqo2965111
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:26:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=; b=JS20TwUvUOKlqLw+
	9MkYyPWJgc2luHrF+kni2tRKaLqhWWi3IVJhmoWhWLJHQi1dxosDKYgJvK0PO4wr
	NsclJ77o6fGR1rB62lbK5EFCSOTdsPoUHT1/8UbtNP6NPtffRzMZ3OPyMCVT+6or
	caliSI/fTI630PAYRT64RKhbXQhnag+t1hBc0DU93CZVp5ukC8b/X5F99daTsDMN
	TkN+js6DYnh8vJqECHJ0PkZvM/YnUkjnZ1vbPpB2Bhk6f78ugRx6CqVu5H6Tnei0
	qEtDACel+jBYfyRO73PjEa9kN13tr7hB+JctgkgCCqU8pCJ503o+wtBt1qfzoY/z
	nNiFcQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8gj4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:26:33 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68095460c3cso2491640d50.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 02:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416792; cv=none;
        d=google.com; s=arc-20260327;
        b=EWTXapqGQD52FqpRaf4dfuDXs9mmxBYIgpUUm7+fD89WtSdbNGYQfla7PQzFFuyUpS
         RM7gWnLyJdzGtQZ0NwVwFMxztG+l87n0/FWewnSjluVuUTtAuikUfiYat4gD7xQ9+a5L
         VTn0gh/b0YO3rVSfyKcqo8duADPt4Xq8Q8xi/b2E5HpU/AYas1UaFhd3FyuLvJ2Jh7D5
         BbVBjsAaCc7SHji7LYYw7b47REvaghLpn0FHZt/pK3FPvEPGFNHJPa8+I1THawYJtRDH
         XXR0wVLYHarhJRYQpSWODHB4c/u17OLEQHefuVkcKzJ9qkOYoF5iylSp1hBEPzJYu8sJ
         fPUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=JmkFQ+qnAgdlWcXhoObtu3tDWe3JScK6txy8zv8gAaXZjY0nnGbwLhuFFJ6J4fhFJ+
         FykGKuESpYXNARcx4StJnGzP7FEAo6BLZmdLFefbJxOaxYyPfpu11h6alEtswTcjDL+T
         w05bx7vrcm3DG1lBxTwqgizO/Y7W1CtulI2/UAW+nJsO07UiooPDbogVmIsCDP2AA9Qp
         l6suClQtN4SVgjYffhxiEjjq8+wN6M+qe/rqjfxCXxi101o+cMZtw5nIjdsNoaHv9+At
         xEG8sqHNUevQzjujlwuVeReVohY15N6dsAdYNC1ZUKEHgGpGy7b4ivftE/ASmVz6rLcm
         FWzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416792; x=1798021592; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        b=NrBaG9hgfxy2oXGbJqCz8F4unyOi0yI7dt4/cC7/t9EwkhV7nBVldaj305n8E6JGtO
         3Wok4hmjLOV/vciO7zsRx9ldlnD0qfRHfzEeIRhsUp+/564J8lJFKTDq8amnxbxSKIXk
         Mim2sT0ejrlEngvblyxbHvmn8wgdGUzVtougYlY08w/VBbDFUeNXg2sZPwDLXqTdlQHy
         yNOQGCbgNKHBIUhuuHVTentH3z88o0vb6KvgVflUjCwnMfID623K9pXOFDyOyUrAxhew
         dZ5WKPlzYjCtqPC+XrdvhooHXHkok6hEmYuDoYlaer9w7u2hppf/sI1KQlIeOCvepdzQ
         fFDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416792; x=1798021592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        b=yim+PiB/lnNJHplKYR/cgLChwdKHvNFS+Rfxnu1vrr7Q2kszntA8PqotPamR/RnWa4
         hSV5sXCfkKGHmPry3mMHYtVoTTqLSxYlq0fDNJ34PdaWRx6DkRFfvuLAyOp/MD3A9v4p
         F4Ts8JHyhljEGwIMWobjfmb0sGo+kHztvHWTAlT/IxZvXUP2BKeHmbKNkOxxE0E86rrP
         t37yJ0Nn/YTR0d2WUBOtRO500stW9Pd+eaYwOzdBGK89etcGbcCe5MssQVi5fpD6iWNd
         jh1upOYmmQxiuoQPk3Pb96Z6jbq7TzJ36x7B4qUeF+3u+CkylwJVaQNTXd5t+tf1HACe
         9WsA==
X-Gm-Message-State: AB4q+uE1L6QvE9MZN6GGvqvnooKbYpyL58u0XK3XMMa5B35ZYnj992+H
	N2g+FTiflm+ZJIOzIqmgMQav3Ms/X4H3p0MH39FCsFsXn5AKbbQVwnG76OVlM+U8nv+CYW3WIj3
	pLH9a3dG6J+rWdYPE2ugPGNfTTZRPL6Isrgyg969n1vK7MMVLLDv1U4e89n59YG85eZ9sDPQbOy
	w5LN+t4MGDIF4KuKqOM5o2r8j2AUN8GpTQTltM5hCywnHKIwS3Fq1qyvr+
X-Gm-Gg: AZFdTZdmJv2XSqYdmE42mps2tJVgYbBRm36cKAnqsG/GAvrH+iva3V+dje0YX/n2HwY
	SzSYaO/RQaoG4TCK8DcIl5E4bnq9sTloPHumaZ9NduXmiXh6oJLVo2Q/KG7oB2TcrvXvsgXhhfU
	3/HxWC6x/C+QHicAq8huOPLWUkV3lf1ut4jl9qv8yxi6d1yzxi3WHJDrwMYN60GSmrMUxt
X-Received: by 2002:a05:690e:4085:b0:680:962a:da70 with SMTP id 956f58d0204a3-680a5a7de14mr829579d50.49.1797416792001;
        Wed, 16 Dec 2026 02:26:32 -0800 (PST)
X-Received: by 2002:a05:690e:4085:b0:680:962a:da70 with SMTP id
 956f58d0204a3-680a5a7de14mr829572d50.49.1797416791412; Wed, 16 Dec 2026
 02:26:31 -0800 (PST)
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
 <sashiko-outbox-272218@kernel.org> <CAPTcHHS2cPDOtvKRYb_QfAPiA2q6c43RLOorfse+hsOd+KdTdA@mail.gmail.com>
In-Reply-To: <CAPTcHHS2cPDOtvKRYb_QfAPiA2q6c43RLOorfse+hsOd+KdTdA@mail.gmail.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:20 +0800
X-Gm-Features: Aa3M54qocjoFU7gWBNirPPfjcra_NnIJuEZfEZjFj4-I6KrgtYuY7l6_v_uHk6Q
Message-ID: <CAPTcHHR7TY6hw3jjT5EJ9NisN7NGP9oLaveBza28sDJdwaMvbQ@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b226759 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=71OFxRoDBIG-50CFt80A:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: rGJYrHFTId9Tj-Bys8daVH8r_v6wRzqb
X-Proofpoint-GUID: rGJYrHFTId9Tj-Bys8daVH8r_v6wRzqb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX1Bh3jrgdBjQn
 mxQT1y9lSVoGmXatMm8RpwQYmfAqpINw5dJ3TYdgRvM/cR7hfG6RokdED4frmyA9QadESBpPaq7
 4+CbQiBWsNG/ADk8Flnwnl9Zw6AUeXc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX8Mo1XoTUiWtg
 OEZCLQpP55Pv9i1CFaDxXNnLbJ9uymJ6ByIsUujWnRm00m5LNrQupFlYTJdXZuaz8f+KRW7GYx+
 K5mtJ0/AkAmbWsxJ4RK4//bjxPN7HJAbPKKuwDL8dj/UBLO2GOEvaNWyS4AVt65VLzieygB+mFu
 FovB7hZailwrl+YY5gxRpTHMPAfWnCSFPNKWhS1w5J+2L8p/kHCfUkjLLx36AShuWJPD4pICWLj
 GpORjdDkoQm4obh0Ef3ajwi8ucx5d6/fzZmdydB75g0TF5g3CdrR9Ba0mT8knOBg7NJtQzhQwDC
 z6+UkOTsYMLUmNQvBk8LPd186+PhqdgcKOMouVGAINQ5lSC9r2cKwDIHtYQpimO/kF6wxow79xx
 skQ/YwV+yzIBnG7SJpNlZPeO5T3K3OuudRwH9OcGKGlyIwQwEOgH/b279aFAuC0XOX3J/+gm7S8
 21J4jM4UoWS/MArgzsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041

On Wed, Dec 16, 2026 at 3:53=E2=80=AFPM Hongmei Xu <hongmei.xu@oss.qualcomm=
.com> wrote:
>
> On Wed, Dec 16, 2026 at 1:55=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] dt-bindings: nvmem: EUI-48-only layout blocks other QFPROM
> >   cells
> > - [Low] dt-bindings: nvmem: undocumented and 0-7 capped cell
> >   unit-address suffix
> > - [Low] dt-bindings: nvmem: contradictory zero-fill wording for
> >   qcom,byte-mask
> > --
> >
> > commit 6aa91820e2623026d6e7d1522205c8531e3829cd
> > Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >
> > dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
> >
> > This commit adds the DT binding schema for the Qualcomm EUI-48 address =
NVMEM
> > layout, registers it in nvmem-layout.yaml, and adds the qcom,nord-qfpro=
m
> > compatible to qcom,qfprom.yaml.
> >
> > > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-la=
yout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > index 3825070606511..66ebda995c58f 100644
> > > --- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > +++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > @@ -21,6 +21,7 @@ oneOf:
> > >    - $ref: fixed-layout.yaml
> > >    - $ref: kontron,sl28-vpd.yaml
> > >    - $ref: onie,tlv-layout.yaml
> > > +  - $ref: qcom,eui-48-addr.yaml
> > >    - $ref: u-boot,env.yaml
> >
> > [Severity: Medium]
> > Does making qcom,eui-48-addr a top-level nvmem-layout prevent other QFP=
ROM
> > cells from coexisting on the same qcom,qfprom node?
> >
> > An NVMEM provider allows only one nvmem-layout container
> > (of_nvmem_layout_get_container()), making qcom,eui-48-addr mutually
> > exclusive with fixed-layout.  Because every child is restricted to an E=
UI-48
> > cell without properties like bits, other QFPROM cells cannot share the =
node.
> >
> > Carving out a sub-range qcom,qfprom node (as in the 8-byte efuse@360d43=
20
> > example) collides with qfprom_probe()'s exclusive MMIO request on a ful=
l
> > QFPROM node and creates a synthetic node solely for a driver.  Supporti=
ng
> > fixed cells alongside masked EUI-48 cells would avoid this ABI restrict=
ion.
> >
> As previously also commented:
> 1. For nord SA8797 SoC, the efuse@360d4320 node is a dedicated 8-byte
> slice mapped solely for the two Ethernet MAC cells. No other consumers
> need cells from this region, so the carved-out approach is clean. If
> in the future someone wants to map a broader qfprom region e.g.
> @360d0000~@360d5000 which contains the efuse@360d4320 node, they
> should split the region, skipping efuse@360d4320-360d4328 region.
> 2. Supporting fixed + masked cells in one layout requires more complex
> design in driver and not needed in fact because this qcom,eui-48-addr
> driver is a  small 8 bytes region dedicated for the MAC address
> selection, no consumers that require combing with other property (like
> bits). If this is really needed in the future, a separate patch would
> be needed to implement it.
>
Had a double investigation about this, EUI-48-addr cell actually
doesn't have to mutually exclusive with fixed-layout cells, there is
no technical limitation. Should allow the co-existence with
fixed-layout cells like bits, label, etc.
e.g. below layout should be allowed.
 nvmem-layout {
    compatible =3D "qcom,eui-48-addr";
    #address-cells =3D <1>;
    #size-cells =3D <1>;
eth0-mac@0 {
        reg =3D <0x0 0x6>;                # OK
    };
    eth1-mac@0,1 {
        reg =3D <0x0 0x7>;
        qcom,byte-mask =3D <0x5f>;        # OK
    };
    some-data@8 {
        reg =3D <0x8 0x2>;
        bits =3D <0 8>;                    # should aupport as well
    };
};

But cells with both bits and qcom,byte-mask properties set is not
allowed, qcom,byte-mask property and bits property still mutually
exclusive.
e.g. such cell is not allowed:
eth0-mac@0 {
        reg =3D <0x0 0x6>;
        qcom,byte-mask =3D <0x5f>;
        bits =3D <4 4>;
    };

Regards,
Hongmei Xu


> > > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui=
-48-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48=
-addr.yaml
> > > new file mode 100644
> > > index 0000000000000..fe5cb0a3bafef
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-add=
r.yaml
> >
> > [ ... ]
> >
> > > +description:
> > > +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluet=
ooth)
> > > +  from Qualcomm QFPROM. Each cell node declares the physical offset =
via reg.
> > > +  An optional qcom,byte-mask property selects which physical bytes c=
ontribute
> > > +  to the 6-byte output address; selected bytes are compacted in asce=
nding
> > > +  bit-index order and unset positions are zero-filled. Without qcom,=
byte-mask,
> > > +  reg[1] contiguous bytes are read and the remaining output bytes ar=
e
> > > +  zero-filled.
> >
> > [Severity: Low]
> > Should "unset positions are zero-filled" say "remaining output bytes ar=
e
> > zero-filled" instead?  Unset bits in qcom,byte-mask are skipped during
> > compaction rather than zero-filled in place, and only trailing output b=
ytes
> > are zero-filled as described under qcom,byte-mask below.
> >
> Yes, change to"remaining output bytes are zero-filled" is more accurate.
>
> > [ ... ]
> >
> > > +patternProperties:
> > > +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
> > > +    type: object
> > > +    description: EUI-48 address cell
> >
> > [Severity: Low]
> > What does the optional (,[0-7])? unit-address suffix denote here, and w=
hy is
> > it capped at 0-7?
> >
> > In fixed-layout.yaml that suffix encodes the 0..7 bit offset for the bi=
ts
> > property, but this binding operates on whole bytes and has no bits prop=
erty.
> > In the example, eth1-mac@0,1 selects byte 0 (bit 0 of 0x5f), so the suf=
fix
> > only acts as an undocumented disambiguator.
> >
> > Capping it at 0-7 also rejects a ninth overlapping cell at the same bas=
e
> > offset even though qcom,byte-mask is 32 bits wide.  Documenting the
> > unit-address convention for overlapping cells without the 0-7 cap would
> > avoid this mismatch.
> >
> Yes, this need to be clearly documented.
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-=
byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D1
>
> pw-bot: cr
>
> Best Regards,
> Hongmei Xu
