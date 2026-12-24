Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106512;
	b=oCiPLpbGvB29hCXb9KP10uTtTP9iSmFJnmR3By2r1gOiCRhPra4ElV5EahlpvpR797A/
	 lx9aOfl/0wdb7rJw91kaiLUVNpsCX9JqcTpQBYoKaeW6J7SqTuKYELmzOaB/qLjyjp4JM
	 YqHxw7rDsn/nyHb65m57J41qKjBtzmLvz57aY5Ucly9tO91AZHbtGFkqgAyI+Ob5BBC7G
	 n8ghhIR0K6WzD9nx9yUYCajrEbtzzMsYcJbhuMDas9tRr933tWlagekB66k/ga/xuGpK/
	 07vKEW+kAr2t82YwJx8PCx3qsrTVeFk2zpuQk0DoFfKme/qGCRgR+phUrZj0fbtVnvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
	b=vFWP48sFwLC+u9W++PuyF2bXUBP83FLx1idNMcT9ESybdXvYbiZopXkwj2AJr01mw8tV
	 jDmCzK0VUnOOZRd9wwE54y0acr0Yt0+51SakKzWh5DvifSzfQDof3ocTOiNVscrETqFdb
	 xBZM51vuBXxPgzxiWdAKgPMGes/+zI6DyxzFM9SmHpG2mgJLnX8+iPBTaDTeqbtJ+X+0F
	 QF2xypw98q5Efolyqpeapr1dB03irZ3j4b3R1pQg20blMUiDAuaNqjjdSJ6o06ibcFzVH
	 c++ISR5dmB/16ojjboF3sDhilU3KwV8RA1kvMa5GdjbjpUKTsVakFtpDLVz1qMq6Rtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrEN1NxE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eiz1Ln+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB04606A320
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB04606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrEN1NxE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eiz1Ln+7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Olj1222226
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:01:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=; b=jrEN1NxEn0yGX/Bv
	/fLykdoJSp+s0AVrRFsKQyTQWc7YlDq0dL3vNEPyWAeBDa53CWTf3+mRSxC0wI3N
	C8gKYjPL6P2WARIzZXOVx2GiSwlHtlQ/R5jhoLc1Sd/JdWLHZX5kq4JOWid6ORSw
	rEkNKoTac3f6A1qHmKeNFlIS+TCQNFgEOs/WFKDWbfr81lupMRosCaC+dBUxI3YN
	JExNXFujBbV05Yxu9/22gRLQElHgFarCmlwZm/BndvaZ4dKg2o1yApulHnlt2LO8
	kvZlm0ETn4S/6cVPF2Scs80Wtc7tdhECHI2/SwpLcF7bldCql1Oqgq8IyY/PfS5q
	s6OcRQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk6f5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:01:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38acecf9349so1344417eec.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 02:01:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798106510; cv=none;
        d=google.com; s=arc-20260327;
        b=Fu9pNkthso1XXfaY8WhHjdxg142MX+LPSCas7+f/OPzYrqH5hcxWIFBS9/JOKIwNzs
         m27+97Hpo0eNlLPRA1DAH1fJPPvvdvp6mJAEhQLIM4Q0F9NnP3vixuWJOHHvB0WHsCwC
         f21JRuBs4iBsjfJUnKhXuVyE3nOwOUravRsdF0Jdfbl6lnA4R5gdeamjKWwISJadzLoq
         pI+rJjU/CHUSk4eZGrndk367z30e37FXaa8AugPCr6m6Of4D0aoyaLpEiEn+gHKDaFdC
         r+Re5NZ0VR/bzPkGmFderhlUFIfuo696sJ/PboH9tdGhVdtnuATjZQ8QSNpNttP1gtgG
         t1JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=Lw/aQhz28Ok01JIa8333yfE5Sz7ngauPoFUiTmuqendLAaWcZGYAg3MgiwZhDJEPXZ
         D4K64NjjKti+arqwpeLNh5JEjnZZ7iFtIeBXxbXnqAZD0hJyzd7mIlhT+eP8rlH7BcHd
         Uw61faqHd63zN+r8csnlCEacxwIWnNa5IBmt7oiViBQ8sSsqJQyUs+ZxyRDACMC7vrxO
         3JkNFuQBLcrAxg82D98JvHLohByl3MH9Gixf15Yeed97yJAZz90XS0q89d68N/SJaRot
         +iYdCE84fWXd8ESLV5xvenPKh6erisuI3TVNz9RZgGXJvju+oFERDcBzjfGEZZXGiz0z
         p0Fg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106510; x=1798711310; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        b=Eiz1Ln+7t9l6ZMRCyBlc34ORbsoNbkommN7zpR86o1mtYvMuJCfCtpqriQFD7clECk
         zvQh76uXicER9vuchigqQImH78TJ8a1zHO3krc9nO4kfDoRyNX4lJf41QotjT5NyHtMB
         qzQ4ndMhSdcclT+yLgj+fT3Ogd+1S3Pee0AJ1JNMkhdsB3tdDpallKmdD2Tdhz6YWEc0
         9nRQSLRGRMY/4pyxGTZ1B5orxAV6KfjfECMki3cQtQ//4Dic85g9NKq8NdKYrMFk3ad8
         G0+yg2jM3LlOagXrKHTLjBfjBCZNCrVf2jZkwzNmEAvhAuhsd1G533nPenXwuC4+Rt0n
         ItvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106510; x=1798711310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        b=Q9A+scbuFoV/ts13i7M3hDxAt1SHEBdNP/RkGuJGU3Yzc43JXJ2l6i9sxHKCAvZwQN
         vPsBVHILmdj8Va+SW26qmv71Ftb4JlmKhjM5pX7USBAET1S2lRtDUq0yqbyGn/3kYWiD
         QQxoDsSzrenSy0fdqVOa2zaJAEmeYvqNUerSDpuq154R0os66jjlN1u4+HvWYr5pxZtq
         CKeKX08eLVAvAmU7aTrK6BdOBi0Vue7+ckdclkPkPI9T7s9WXZ//IRoaVq9v9Emu53RL
         dHwELcyVpCr9Ku+wbJXrmCXfC37mwhEa/ldrUi3TTnT4C2YLMdgQpceVDw+oUCJYbUa/
         ml7A==
X-Gm-Message-State: AB4q+uEXNh6OZeX8edtRWTcK2vwWingOBZEjVBemI0x74wT0aYwKFDZ4
	L/KAQfn8wkNU/B7OxdgN5KBLRRmz4p2TTaN1FauDlEdOVTXJs8iPWpWQpLy2fECfN0U4Qu5WzEt
	o6ihgmEUgQORHQvUF99s1HGxgPaZIT1IJ/T1oxCdBxgwdQ1jIuKkgcsz0g0T2nRVfec2vZQIgIY
	65ob2pMXr1tw40vcMACv38jL5nK+5lWVRUA/NWpobzCTGIYK6129O2eiBm
X-Gm-Gg: AZFdTZfqn8aYr0mE5jZkyG4lbyEbsy7weVzDYWadAvLXrFtfBLLmZlTXDjfBhYxHEv5
	aPIfhWvRWtC7ZNUdjLxKlEIwIrAhd4gDB6reSBnijqZ7qm0QDK7NLwQ3WJKjRuPKMl72OHBW8KJ
	9Kg1CrsB0LV6KdOCClmRNx7NQbPjGsfA6E5ziL/6TL0yPPtcsnZFQMJuP+2jcuhFN/Jg==
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr11430192eec.15.1798106510176;
        Thu, 24 Dec 2026 02:01:50 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id
 5a478bee46e88-38b27895f0bmr11430151eec.15.1798106509589; Thu, 24 Dec 2026
 02:01:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com> <sashiko-outbox-287146@kernel.org>
In-Reply-To: <sashiko-outbox-287146@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:01:36 +0800
X-Gm-Features: Aa3M54rsctZnhzFpqCOHYn9aWTWieAD4kBD7cB99X9QyJNgHE8xKNF4WFxTAw4I
Message-ID: <CABEgwVM4eQ5Rv5q+iF-ZVzgq5q8QMtimcfRG2NVJ5MdOnZjY-Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 8PB2LLwRrZ6JCri0L72zv900NsdPN59p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX9OZAvviJrtWF
 h+1JgE40/2rspW+9o5nWdTjT2SRsw3yQ5mCU+Zp/+GzxXwGFHDqFFv0k/dQsA7EJiod3Ive6HoJ
 hw1M7kLA8yRblpjpH7hOOTSfseM8Ec62GaxL3yHcGoSEb5YtjWVIB1eoT4ZJjDbD6l8yskoPwGy
 hueWpvbOriFczUbIH59WdENGLrVS4W30p4aiwHrLrSn+g0rfhRZv8TRFbdkUSduxVe+RfQX8GSa
 HRt26c1JPRlMEmA4Yi0Rl+ezmM9LWwac/8W2KQ8hk/mCl1Psrji6WPaZZBBCeu2rThUqzJPGrCL
 3qRkQKuWLB2+zaRHyrQsV2lP3dIfH8hoZLYFbzb4nlqg+DUyQtsfpY9fOcs3HBm7rSI+QxUwJUb
 EJOz7MkUrQDFndN7DtPZptahFCqlVoeA4cb0ZdXLv/XvmhJ925OX55iIsKb0uGKqnn3Vq9kec3w
 lsUUgXCFyXWyyXfK1pA==
X-Proofpoint-ORIG-GUID: 8PB2LLwRrZ6JCri0L72zv900NsdPN59p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX4SKL1bjRwbQ0
 tN6xmruEed9+lSUeCz/qNo0p221dje59mIBlpfcc10qqv9L63t1G6pdSve3W0uICdSo3e5GrrW6
 ctXBWye5gebwxEwRyJTNo0Hjtm14UfY=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2ced8e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=hVoKHIYN7EPUAyYYJzoA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240039

QCA6595 is currently only deployed in M.2 Key-E form factor. No direct
board-mounted configuration exists yet, so the exact GPIOs, clocks,
and regulators cannot be confirmed. The binding will be extended with
the correct optional properties when such a configuration is
developed.


On Thu, Dec 24, 2026 at 5:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip supplies,
>   clocks, and GPIOs
> --
>
> commit 77601b5c1cccaf8b2991d3646a64df23bc2636a6
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> dt-bindings: bluetooth: add qcom,qca6595-bt
>
> This commit adds the Device Tree binding schema for the Qualcomm QCA6595
> Bluetooth controller, defining only the compatible property and
> referencing the common Bluetooth and serial peripheral schemas.
>
> > diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca65=
95-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-b=
t.yaml
> > new file mode 100644
> > index 0000000000000..67b0f247a7ab8
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.y=
aml
> > @@ -0,0 +1,40 @@
>
> [ ... ]
>
> > +description:
> > +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> > +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> > +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - qcom,qca6595-bt
> > +
> > +required:
> > +  - compatible
> > +
> > +allOf:
> > +  - $ref: bluetooth-controller.yaml#
> > +  - $ref: qcom,bluetooth-common.yaml
> > +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> > +
> > +unevaluatedProperties: false
> > +
> > +examples:
> > +  - |
> > +    serial {
> > +        bluetooth {
> > +            compatible =3D "qcom,qca6595-bt";
> > +            max-speed =3D <3000000>;
> > +        };
> > +    };
>
> [Severity: Medium]
> Should this binding describe QCA6595's chip-level supplies, clocks, and
> enable GPIOs rather than assuming an M.2 Key-E connector?
>
> Because the schema omits those properties and sets
> unevaluatedProperties: false, a board DTS wiring QCA6595 directly cannot
> describe its rails, sleep clock, or enable GPIO without failing
> dtbs_check, and adding required properties later would break DT ABI.
>
> On M.2 Key-E boards, the static DTS only links the UART via an OF graph
> endpoint while pwrseq_pcie_m2_create_bt_node() creates the bluetooth node
> at runtime.  Sibling chips handled by pwrseq-pcie-m2 (qcom,qca2066-bt,
> qcom,wcn6855-bt, qcom,wcn7850-bt) still document their chip resources.
>
> The example shows a static bluetooth child under serial, matching neither
> an M.2 OF graph nor a complete directly-wired QCA6595.  In commit
> "Bluetooth: qca: add QCA6595 support", probing such a node without M.2
> pwrseq requests enable-gpios and clocks in qca_serdev_probe().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D1
