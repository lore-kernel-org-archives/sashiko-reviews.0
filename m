Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099662;
	b=IATC3nNMUa/zAcT3VROhwwKQc/ojBmHG9Ii4mZFsZ7uukdE1+Hv+hrLD0GjzX+k0uzIL
	 k5Yb838GSwCyJukrNRoBSok9zwGjm1X1wii+ZFUyANLD34KIr36swO5SzAUn/OOf1np1n
	 HCLcEPFIUmSaebgKFs2lwGvC8NgDFIEAo/iE/XJengrMKqmbCGr/33iZgZsamo4hKljV7
	 x0fEAq3BaZP3ff8tOKvzIiZFvtGRcp5vRWmH1XsLtcJHAsphLUp79VSWQKBD78kRe1wCi
	 MrB7QdvqLlEo+gQ3/R0AsVhDYD1BVYTuSJMoLdV3uS4Objjs5Xw/u5UwwSpGKx6aZFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
	b=aZjbzo+eyhuhaBRdIWqpxbj3T+TUgIgGDyYTQE3ZsC1YaTPit3N/nbZM1vyCeOsN5qxe
	 Vmocue9wY3BYpyKrExqvfY1Siv4nl7NyNR+iN5TaeGIIAACPOHUttjSyBRMo2hFSrPALH
	 nBhowTYcF41yGSeGXphmdci58NxRZoiQmiWUzC3goRpUS5mHEGyq4oldtYZS5lglsGFSO
	 D/WOSF+aV/0ZrddcYieokgp069k2ccGz+l+TgnRi7AhB/1o6epDHY4Zn8QIzI0Pk3t+8x
	 7pZaCY51kL6IVUVE4nFHjZHy2Cv9VavCeQU3xrt7COqluQhFOUxVGzaLm2wMPMFEPXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1DK9Lun;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A37606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 08:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A37606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1DK9Lun
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SQ3r518975
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 08:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=; b=Ktuy3KUSn6Xnhs71
	lAvR7ky+Vi7gEZ1kNSmBB7QxavC12B9J748DXbMhH6Jrr5YPCJNurzPW8O3iba5s
	JdTgCDjPqPjDHTrf+SGC8fSfSHPkiFjQjgHiT0lNPId7bz6oEC9xf3qdq0ws6ocw
	uz2UgmfUZXyGhcc5gouG+3jv/HWe/IgiH8hVDTwHIaoDE3KFX9uisX2JYtKb6Mk2
	wQJtsQJ+E3XbdIxwv3dcxMNQodThZzg0F+4egIt05iO967z4TxQxSPitmmNig1TU
	aRvgQqRVIScVmQAf3fFsGkA1V4NYGgKdvsT+owxbxmmV+D28DdkDCm8dOO3fKIkb
	N5anNQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamswnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 08:07:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso1234888eec.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 00:07:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099659; cv=none;
        d=google.com; s=arc-20260327;
        b=sgRWUFySGr4f6yj4qdN1DzxBNjlRvRDAc26fqM0mnUjEjNzYjIBdW8ukhuc6d62VgJ
         tsBNWi1YMyM2jInZFIhpNRB0XM8EktfHM1JECCEiOYa75RwHgECS9VVGwsDIQ+vxGf2C
         CVanuKSxdGWf4rtX/KI6NUr5gM0IHPA+ECDeKRI1HycBk/gLIIkk+lxdCqXKA6x0SvnF
         r6oKld2wYcKGWiEKwT0s4vmi50EfcdzlX6kXiz/kkPC3J3/NtFrCoPqB25r30+oXrp3W
         /ROLQiJqRfJ52Zi8CWj4m6pvTbujbBydTPR/jcM0g5ST3D9R+ezliVkXRhgtFq5NszPS
         0fmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=n9fOkTVRSKdQ74uOGSKJ0S2mQjF32KLOnf/bpXRosazKRIY4+IYaniv6VRK/NhZod+
         1SS9yrGv36hAow4584n2GQw9LSUjJTrQ7fZdu58IBxBnPTv6D2VuibAUXu2aiIGyUgYM
         y70MvVhehF1UR9Wczmue5ZFwFib99FlbIucgjYyAuQNNeHNrwf2sv1dMU769CWh0wiKb
         JKzUngz7YbRSmBB5QpvCbW6qcNxOFjJe1/HiCOiuRm6Gt/RXn187HE11DtQu5DQqBsbd
         ygY36rhS8/rpjXdmLcW2jZaTLATeplppAhBVAxzCi1U05Ij3fl429DChekTZIfrzItBM
         HHMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099659; x=1798704459; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=B1DK9LunW3tn/PWCjLHLYrigeAelaabLh0hHnwmjoOj9Id13DjV9GALoW3DgLPmLAJ
         UdVEDV8hsrQSa8k9rMryIAUF7trtakGsElQ/CthoTsh3f9ZEj7V6e1oz+anSdeKYG8Db
         wV3ChTezBCN81H7B3kPCpmLUOSQ27rg0aTaEZGGW/S8ODRnqfa0/pwrAo1BRJPxtonAC
         TFpruRc9VSlhvmf9rsRp5U5RaD0ZMIsFOZo7VR+yIzRxgxnix6YNjXNXFUGp2Yes1J9u
         fEaKfSikVzHuB775EnzLJKhdqSSyD1dbKBpZ8EFhrqR5yobi6Z4nX7XnCs+2zv7pLKOt
         K3XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099659; x=1798704459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=yP7gsFy+HjLBZD3WiOnkIepBlor3YPNydCSVoPp9mWuD7tTw3b+jxEieQ6mmGmtJoE
         hiyZRhuRXPZZqxGt8KEpu5p60Qt+hM2ZGnbrZ47MU5zs6WxO6T3LIJKnjx2GrM/MXh+9
         X1Bf4wyIq6hikRK8LCzwaeZJkhL7OewEcQwSKISJc3oiYcFP7HJErc2G7x69dHqdgBSk
         JHACg/bw+0oRAnH0zfY7IVaB9WNo9p6xX6M26swErPqD/tBKoXaKy5qrbiNiUS9lPqh1
         O94ur530uIFS0r+ecQwcBJ6cs7sFEjAmr6txMgFlSSr8PZ6/ibDh5etPQKUddTDLCeGv
         JznA==
X-Gm-Message-State: AB4q+uGK2fbAEUoFuyaDuHb/gT20+P8gklEUC8ofD6R5NXU8VOpVwohl
	JnTarGp2bkvWaxS/qRD3u6No5FeN448Qdcdft+t4POmVlsrp9w1P4IxIflA8uaE09GGKbVO1gaC
	dueOTImiqaI6dA8Io71QwBtD22TY5cuEur/cE2ecVq8B0WVNJRkhsTHiGF871LvU5+g0d5g6sbA
	ZTpnDgfSlxmA2iS8V/cDkFzQ/kj5rxPxvvlPaZz91epX+n4ZDo13Q7WPgJ
X-Gm-Gg: AZFdTZdRNG5D2GMzaItVXwkQuHOc0lR6OgIEf8od6Jq+3xCX4Bp729H4E6uLzChWvIV
	q55DU8tga8+Ikci75RFgs9N6rHdfEMYlRdRwZ8JTLYfUnRrev/Tdvd7Ty+seTSlJfmpkzbuKvcb
	pfGNG8giUsj0BAFVnOMbBZsxFt5Pwtk1FWftlBFllLbSV10PlsoQ9s5xQ3SVKFuKvPbA==
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr11585521eec.13.1798099659264;
        Thu, 24 Dec 2026 00:07:39 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id
 5a478bee46e88-38b182a904amr11585495eec.13.1798099658743; Thu, 24 Dec 2026
 00:07:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com> <sashiko-outbox-287022@kernel.org>
In-Reply-To: <sashiko-outbox-287022@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:07:27 +0800
X-Gm-Features: Aa3M54pF0DGCWt4Ej7BSQN3XxFcFpNTD9oRNSG_VmaFtpMzvH2iLw9KqBSzNSbM
Message-ID: <CABEgwVNhovBL5dAVCE97df__v2zsoMh3-VgL13uoz-fOK6s-3A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX3ASYIv6srEaz
 DlVe+hJan8AQBRftwEiEdr39/AbV42OLJfjqvyO/VPuNDRZSMHmT/nHorJNy+r/4HRuGhbF0+Ae
 s397lz7daypRBEc8oDaphRyWXZb3Y9c=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cd2cc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Id6OZTSu1CPwhTTulxEA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: jTPcR2YSIEaSQWmAsiVV-B0ABE7p6760
X-Proofpoint-ORIG-GUID: jTPcR2YSIEaSQWmAsiVV-B0ABE7p6760
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXz8dBo1Wb1wFS
 1zY8zKY09zgORbrW92MxtwOvpF8IR+71xjNHcg6+Rvy15w4hsB95v1obT1lx7Z+mSO2KoEjCuGh
 mXd6KIopEJQretYSEeBouEFlDDCsin8x46pgOWyfnfWnadq1LK5SlL1y81KgUb562oH90drzWHD
 gBymC2WOKpRTWZ9/TF+VM3eNBNleZnfOdLDrYs3xvHrmtfLHCgIBeAgQXWKeK2pgiLLOXxcHur4
 7zhNrRaYoYdznZ9t2jh3hNlEnnK2ej0R5UsDLZRhVHt2aoVyYxoAyWgpzhmnNxfwdvtn4wiX6fm
 njvR8L2p4n1IKk+uJabXus7gvcDpzSytyKuiWiL/zuP7Ai0gpT5fwfHZHYQGWfvbScDkBJV7Hh7
 W22vyaSgJ3b5et7q7kvSNcPswXjQWT5LPXMAGvmiAwolwJVdOpDfPBQxco7GjlU3HfBM6nXnTqb
 vDgfyG1iZR3hCQSx4zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

QCA6595 is currently only deployed in M.2 Key-E form factor. No direct
board-mounted configuration exists yet, so the exact GPIOs, clocks,
and regulators cannot be confirmed. The binding will be extended with
the correct optional properties when such a configuration is
developed.


On Thu, Dec 24, 2026 at 3:46=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power and
>   GPIO properties
> --
>
> commit acf87779987a27d45b155c99481de631f21211b4
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> dt-bindings: bluetooth: add qcom,qca6595-bt
>
> This commit adds a Device Tree binding schema for the Qualcomm QCA6595
> (Genoa) UART-based Bluetooth controller.
>
> > diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca65=
95-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-b=
t.yaml
> > new file mode 100644
> > index 0000000000000..ee06a53ea26ee
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.y=
aml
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
>
> [Severity: Medium]
> Should this binding describe the QCA6595 chip's regulator supplies, clock=
s,
> and enable GPIOs instead of assuming an M.2 Key-E connector?
>
> Because unevaluatedProperties is false and only compatible is listed, any
> board integrating QCA6595 directly outside an M.2 connector cannot specif=
y
> its supplies, clocks, or enable-gpios without failing dtbs_check.  Requir=
ed
> hardware properties also cannot be added later without breaking DT ABI.
>
> In an M.2 Key-E topology, pwrseq-pcie-m2 creates the Bluetooth OF node
> dynamically and qca_serdev_probe() skips per-chip resources, so other chi=
ps
> in pwrseq_m2_pci_ids[] (qcom,qca2066-bt, qcom,wcn6855-bt, qcom,wcn7850-bt=
)
> still document their full chip-level hardware properties.
>
> In addition, commit "Bluetooth: qca: add QCA6595 support" relies on
> enable-gpios and clocks in qca_serdev_probe() when probed without an M.2
> pwrseq handle, both of which this schema currently rejects.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v2-0-7c2117cba675@oss.qualcomm.com?part=3D1
