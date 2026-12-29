Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798528489;
	b=suT6NvaHAlIE8RQbNe5RHqP5+H4tGgI0X3nKo/ca5yCY78bONu5zd24N6zbY8Ji+PgS5
	 L09q+bQGVckmVkwSiYGxWOVVIEN8Q8XWhia3dUALYqSsQrCmCUjfitkJb2XdYEciHgPXC
	 VGDmYm3udsdZbTBnNqzgPWhYzE4yJV+zKOa4oLv6jQi+aB2k1ndNDi2mg/YU1vyQyA/IN
	 thSY9GOIGh0Sefk+k7ZC2hQ736sr1lqkDq4sOh56vwdRidXFXmpHQ4Ve2m6npUx5cnoSX
	 8e4u25stTNhl0ZYxXQLoVZANrGk/yeZyWXM9T75YB81ty0zSicjL9BtJsw5aUdt1fog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7CkwSs4ySc3Iy0mjHkb/+dJfAYDBBNA5NTnxOX8HJ2M=;
	b=GtBCD0r2xDH1TwhtP2Wkn5RoOWGBP/pnH18uGyrAcK/vJFdmF83T4nhXLHgGvjFvdw0o
	 aPSEsEabO5JdgGenKeZ7HDF0oOlhuyB5wGzmN8tfgV/T38FSnanxGOzV2H2qMJ/bEHxwO
	 L7Snc/AmgsIl3j4+2qDw2q0fsw8VlnJtMrkmoEXkJFwqY5uKACg6K+7+Q5/bO23kPtptR
	 K+amDjiVx8M9mnrP+cxshFjQ9e3KDT7Qg2Z8OF2ndAbQIfUUeG2J+TXz62HTg2G88O412
	 +BDmQqGT51gAPG6WIP+PcX+7IuU5H5GRQ9Mti1kEgB8BM/RHCvt83KxbS0csWKoPYcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ic4tKPXv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJBGUaoe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A77606A689
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A77606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ic4tKPXv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJBGUaoe
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3msKn2150031
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7CkwSs4ySc3Iy0mjHkb/+dJfAYDBBNA5NTnxOX8HJ2M=; b=ic4tKPXvIQETnT+s
	g4g7EmkIvv8OBLYD0QGMD02ltAgyFWPLaqPwmJtNXaNcjwE3Gt4er8UVSILOY8Z/
	G63G+IH7U4bnVK/Lw5b+WU2tBhoc4ETY6KVi9WvCwDhwmw8jcOOKHk7gqhzGDA1S
	aSKL1KkAqsPSAYNxh1XOqsFCUcEKqTSjr4ZE4wCu9MMgoelHgXoQlFp2K3n6WnZM
	gLQVCKJnsqeeBYYr6r3l3SObTGU38Rfup7TDQYvP/8po7S3Bt+V1zDol+j686Z1c
	YPpNBo4GOHRySJfxwKVhMgTvneizB0fxwDOpvWOHu/9r9/l7NxAj6OOwt58sSlE3
	+hsi3Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7j0cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 07:14:46 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b922e41f4fso71412287b3.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 23:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798528486; cv=none;
        d=google.com; s=arc-20260327;
        b=CymJKUTcLr4RPYPL09oG12oto0u5sI7VAjHwNiWGd9EDyHWtSVYWE6NLVVaA4TYTod
         Xt2mXzY0NLjpI2TIYuONEAr3eZyuEtsk7Jr09iMBzoerc0JMwhggUKoV6vfO912z/MUh
         zfGLc1x39da768Lxv5rKHv/FPxcIfHk6fsNNkdRaSIPlSetUwYw419hv1Srk9/vjAjBN
         /CglP7zAK3++++Ipsfv/R52CR2Ur8Upz0MM5OWCcvf6ws/eYb12M4CWTqWtOrbE8Qq7C
         A6iiDyCxkVN9SLUqCMxRrfLVph9eWUfke9tNB5RZ4BnCKb+Oc0DWJfXBT1G8eilo/0x+
         rWjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7CkwSs4ySc3Iy0mjHkb/+dJfAYDBBNA5NTnxOX8HJ2M=;
        fh=Xz5k4lxMon2+VnXEtEpZsZiTFLj+z6oDa+NT6tEHFUw=;
        b=W+Gs0Lr0ahNXyYyeu0FzIWggQXCBT9WonHn9a6CoqMsR31phMov8eaJfMwqoNLwUDm
         wCcM8HkC3m/py4HYicyGrXMwsOJlVCBHJ3H91ImZ21+0EkNF8VvPo+nw1RaPV0lHw2N1
         03P1Kq6TVu0PcadMDZCGgPil8xxF9Ingmth/8iSJjMEewz7zxcom8qDRhyzZLZXZ7ZHC
         mwSTg3YBSKeJd1X4wOo27xQvfj/8+0PzIgIhO74ivPNdgB4ffnv5qBrYv3mTHK+zDn6x
         Xpc2zH22jLaKDRi5iLVAuUM79sq4Yfi448p3rZYNkYVQQGbw8arZ3DjMQNKxeO2uwM6A
         esnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528486; x=1799133286; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7CkwSs4ySc3Iy0mjHkb/+dJfAYDBBNA5NTnxOX8HJ2M=;
        b=iJBGUaoemdljqTk9/9j0mTWEnbzTV+lqa+g8jq0ttlaTWb2tYytp8CG0sOuFo0UXQC
         HzexZIet/GjRsCCFBtUi7AfXnfS4JD8NRiBWf/tDHrNQZ/HJDfyhKkUSPoAWPirwqV5l
         aOTrTpTcRFI1qGDAzwzPJPCsVgL+o7dnnr0Ht6rTosVWBSdflVRVok6SUgiAH6aFLbsY
         v8iEpfppJYj3gcQ2G0g4A1z167NTSvPp8eWJ70Xx3Wl6+DVWsJvGHbcI5ChddtrPfNuF
         AYbhoAi7IrPLjB3Jpz22A53pp1MCmpbebS+r84eicMap5+mC0Y8isPAV8yYRI46rn2Rt
         HHyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528486; x=1799133286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CkwSs4ySc3Iy0mjHkb/+dJfAYDBBNA5NTnxOX8HJ2M=;
        b=WVE2xD59HgRAQsNI0LDBxXReJ0fLcfDiygnsEDsH5esCp0zZUvVMunLbGc5iCLGrsv
         nwfvzwjiuJR2Arr1jEngw311I6dVOcp9b2fYRZt1vFMDQZPuwTHzoaMFQUzprwHcGbgT
         B06UofrUUizsXKMQVbsV2tJ14yVCE3gZgGb5h3EpJkrYkKdd+qHcshRj4gJ7zTlpa2YR
         RaAQE1whcO0H0zFDZqdVtsLwyD6dUE0JXoTnQFOKd6DDz9Zbh8GZ7Xx8tRUfozA50Y5O
         CoF3PPlSGx1TmhqaNjRE4/EMC7TB97aXMVnfzcRzOHvdBjpATMwZH0uTHou1Be+rW2mp
         jmpQ==
X-Gm-Message-State: AB4q+uEzkZ4A0JqDhgAFLAyMPJvUjtIE8SsgIJQ9MQIJ8qSIA7NSHkJd
	lykfYca8CkJ9u758ie3lcQeT9RsSmeqQeIsEm0I078YwKYV5VkTke9Nf5wvCBdfxao8JEhXBe2X
	bWZteJECFIPxSXKVCEzxYQ7iYYT3sqsIuHzAQ5QY8AYLi6a4VP6OhYmfG4RZ2IybQ1tGRy3vGNt
	mitZ7YrWlNHlwIZw+g3t8a9+Hu/ZPGb3FT85js2hiv2mJnOJOff+35v78nDbw=
X-Gm-Gg: AZFdTZe1EldEfb3tndGPldG5/ZdkeeHpHySLrVgpca9Phl3fTPw/USUbkxB4gHPSts3
	MuGZMgnAN4py/bPVZ4faH30D2rlDbO/zKv4YdjK2I1o2PbvDYnFLb4uAQayvS75j+UMpOSwii6m
	VxjGGtn8VtN1LxJkPLPKItcDWo/82SDNrC50HXj8665JJoOncZCgwLECY5fiGYbGscz+rk
X-Received: by 2002:a05:690c:1d:b0:8b9:f22:2d9b with SMTP id 00721157ae682-8b9192ecc5amr53624797b3.100.1798528486157;
        Mon, 28 Dec 2026 23:14:46 -0800 (PST)
X-Received: by 2002:a05:690c:1d:b0:8b9:f22:2d9b with SMTP id
 00721157ae682-8b9192ecc5amr53624697b3.100.1798528485522; Mon, 28 Dec 2026
 23:14:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
 <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com> <sashiko-outbox-288814@kernel.org>
In-Reply-To: <sashiko-outbox-288814@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:14:33 +0800
X-Gm-Features: Aa3M54qGGAtOdQph3g4_IVK8TNbvfxL6C5Vmp19v7MNrryIr4Oj11qWf65055j4
Message-ID: <CAPTcHHS0fqv3hfaOYeBxKLc8khWe2GbBm4CKpzKD5jXP-4qpwg@mail.gmail.com>
Subject: Re: [PATCH net v9 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXxIBPj/RpQceT
 I99mrxl5Vli3yy10t5hYGODDvvdUcalQv3p87DbgMTikViEM5WC5mT4AXB/1ZnbXycgxYzeNyRH
 0T8E/FQJSynKCEyBdReM1/s4VnJelfQ=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b335de6 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=PQYSsLPFGaw1NHz5BWQA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: OJhwavfPPNRpKIowJAPvOr0Rb4MZYKIN
X-Proofpoint-GUID: OJhwavfPPNRpKIowJAPvOr0Rb4MZYKIN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX8o5qPsKq+Og6
 ap48XqO9muZ6GT3urjisgIpQp3cBXmiPGIm3XERUrT6E72Grm4zc+irCRnPfry0jTUVTEwXNmbW
 2wxGXGf4dc1Evu0A/6TBBOQNHy+E4+gPmVyqHdUOqae/4Yvf6D4jqCc8rblDrI8xZqF3M6Bfh8A
 OK3f/9QyPIEz0P07oSxZboFSpooK7y2tu7LihwqxxXcPyoUR8IDJiPcMZlj8lSKYt1F0lh0YJS6
 +74KoicN2U+2btVWzjWbYeDFBFTYIu31s1Zqxcuv/FlwS0sAlshZEXYWiu5hTx27AAHvbhZjHxA
 NEQxcq0aUsuHROwQ8wzx2W0/iB7gdykvN4VRsqi2EMcp3vUOYVaIDbWTHX/Vz/GWpjfCZ9O005M
 HgbpLfuLKUPF400nEr46Sep5fT4zjkh5CeoIHL4HnRuRsnXMjS0ytyy3vXSOYgr4qRggySFaZzY
 9YUgkqjmLpxEPoDKvhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

On Sat, Dec 26, 2026 at 6:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() never disables
>   XGMAC_CPEN
> - [Medium] net: stmmac: XGMAC_RXFCEIE enabled without
>   dwxgmac3_mtl_errors[] entry
> - [Medium] net: stmmac: unsynchronized safety status drain races with
>   safety ISR
> - [Medium] net: stmmac: XDP reopen cycles safety IRQs and races with
>   mac_link_up()
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Low] net: stmmac: dwxgmac3_safety_feat_config() programs FSM timer
>   without tmouten
> - [Low] net: stmmac: safety_feat_config() uses fragile all-zero struct
>   sentinel
> - [Low] net: stmmac: Fixes patch enables unmapped XGMAC_RXFCEIE and
>   unused fields
> - [Low] net: stmmac: dwxgmac3_safety_feat_config() does not disable
>   XGMAC_CPEN
> --
>
> commit f98594bb526d8d3d0fa89d71159093237791d957
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains the FuSa safety checkers during hardware
> setup and on link-down, and only re-enables them on link-up after safety
> IRQs have been requested.  It also adds per-field safety_cfg gating and
> RXF/HDMA ECC fields for XGMAC3.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 1d1a36930ddff..72ce95641b2bb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
>
> [ ... ]
>
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Low]
> Could safety_feat_config() take an explicit bool enable argument (or use =
a
> separate disable callback) instead of overloading an all-zero struct as a
> sentinel?
>
> stmmac_safety_feat_configuration() already receives bool en and is the on=
ly
> caller of this driver-private callback.  Both dwmac5_safety_feat_config()
> and dwxgmac3_safety_feat_config() now duplicate long field-by-field zero
> checks that can easily fall out of sync whenever struct
> stmmac_safety_feature_cfg changes.
>
Agreed that an explicit enable argument would be cleaner. I kept the
all-zero cfg here to avoid changing the stmmac_ops callback signature
in a fix intended for stable; the disable request is built only in
stmmac_safety_feat_configuration(), so there is a single producer.
I'll convert safety_feat_config() to take an explicit bool in a
net-next follow-up.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index 0107c15e1d390..3114806fe8cdb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -279,10 +279,18 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
>
> [Severity: Medium]
> Does XGMAC_MTL_ECC_CONTROL omit BIT(5) for DMA descriptor cache ECC?
>
> Both XGMAC_DMA_ECC_INT_ENABLE (XGMAC_DCEIE after XGMAC_TCEIE) and
> dwxgmac3_dma_errors[] (DCES/DAMS/DUES after TCES/TAMS/TUES) place DMA
> descriptor cache ECC immediately after TSO ECC.  On XGMAC3 cores where
> BIT(5) controls that checker, the disable-and-drain path in
> dwxgmac3_safety_feat_config() leaves BIT(5) cleared (enabled).  Since
> clearing XGMAC_DMA_ECC_INT_ENABLE only masks correctable errors,
> uncorrectable (DUES) or address-mismatch (DAMS) faults could still assert
> the safety IRQ before stmmac_request_irq() or while the link is down.
>
bit5 in MTL_ECC_CONTROL  is not defined in the databook, so keep it unchang=
ed.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 7f94b92125c35..032546abf0d88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -851,26 +851,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
>
> [ ... ]
>
> > +             /* 2. Disable and drain FSM/DPP interrupt sources */
> > +             if (asp !=3D 0x4) {
> > +                     value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +                     value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +                     writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +                     value |=3D XGMAC_DPP_DISABLE;
> > +                     writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_ST=
ATUS);
> > +                     writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STAT=
US);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS=
);
> > +                     writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             }
>
> [Severity: Medium]
> Does this disable-and-drain block omit clearing XGMAC_CPEN in
> XGMAC_MAC_SCSR_CONTROL before draining XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> If CSR parity checking is enabled at boot or from a prior link-up, leavin=
g
> XGMAC_CPEN set allows uncorrectable CSR parity errors (CPI) to keep
> asserting the safety IRQ while the link is down or before
> stmmac_request_irq().  Step 7 below also enables XGMAC_CPEN unconditional=
ly
> with no gating field in struct stmmac_safety_feature_cfg.
>
CPEN  new changes ported from net-next tree, need to take care of it as wel=
l.

> [ ... ]
>
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     if (safety_cfg->mrxfee)
> > +             value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error=
 */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be enabled here when dwxgmac3_mtl_errors[] has no
> valid entry for it?
>
> Because all_safety_feats sets mrxfee =3D 1, this newly enables XGMAC_RXFC=
EIE
> on every ASP-capable XGMAC3 platform (contradicting the commit message
> statement that a NULL cfg enables all features as before).  Entries 16
> through 31 in dwxgmac3_mtl_errors[] are all marked invalid UNKNOWN, so an
> RXF correctable ECC interrupt logs "UNKNOWN: Unknown Error" in
> dwxgmac3_log_error() and dwxgmac3_safety_feat_dump() hides the counter fr=
om
> ethtool -S.
>
XGMAC_RXFCEIE is set in the reset value of MTL_ECC_Interrupt_Enable,
and the existing code only ORs bits into that register, so the RXF
correctable interrupt is already enabled upstream today. The new
disable path clears it, so XGMAC_RXFCEIE is needed to
restore the original behaviour on link-up; it does not enable anything
new. The missing dwxgmac3_mtl_errors[] entry is pre-existing and will
be added in the net-next follow-up.

> > @@ -879,10 +963,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
>
> [Severity: Low]
> Should the XGMAC_MAC_FSM_ACT_TIMER programming immediately below this che=
ck
> safety_cfg->tmouten && csr_clk_mhz instead of only csr_clk_mhz?
>
> When safety_cfg->tmouten is 0, XGMAC_TMOUTEN is left disabled, yet the
> active timer is still programmed, unlike dwmac5_safety_feat_config().
>
This patch will revert the per-field enablement and move it to
net-next, so enable path will be same as the upstream current
implementation.

> > @@ -899,15 +985,15 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >               writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
> >       }
> >
> > -     /* 5. Enable CSR Parity Protection */
> > +     /* 7. Enable CSR Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
> >       value |=3D XGMAC_CPEN; /* CSR Parity Feature */
> >       writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
>
> [Severity: Low]
> Once stmmac_mac_link_up() sets XGMAC_CPEN here, does __stmmac_release() -=
>
> phylink_stop() -> stmmac_mac_link_down() leave CSR parity checking active
> after stmmac_free_irq()?
>
> Because the disable path in dwxgmac3_safety_feat_config() never clears
> XGMAC_CPEN, a CSR parity mismatch after close or suspend can trigger an
> unexpected stmmac_global_err() reset while the link is down or an unhandl=
ed
> interrupt on a shared IRQ line after the handler is freed.
>
CPEN is new changes from net-next tree, need to disable it in disable
path as well.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index c311f4e5d2d5d..fdaa3eccfc3c4 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> > +
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
>
> [Severity: Medium]
> Can the W1C status drain in stmmac_safety_feat_configuration() race with
> stmmac_safety_interrupt()?
>
> CPU0 (kworker)                    CPU1 (<hardirq>)
> stmmac_mac_link_down()            stmmac_safety_interrupt()
>   stmmac_safety_feat_config()       stmmac_safety_feat_irq_status()
>                                       readl(MTL_SAFETY_INT_STATUS)
>     readl(MTL_ECC_INT_STATUS)
>     writel(val, MTL_ECC_INT_STATUS)
>                                       dwxgmac3_handle_mtl_err()
>                                         readl(MTL_ECC_INT_STATUS) -> 0
>                                       stmmac_global_err() <-- no error lo=
gged
>
> If CPU0 drains a latched uncorrectable fault before CPU1 reads the summar=
y
> status, the fault and adapter reset are silently dropped instead.  In
> addition, returning from stmmac_mac_link_down() without synchronize_irq()
> allows an in-flight safety ISR to keep accessing registers across suspend
> or teardown.  Sharing an IRQ-safe lock with the safety ISR and calling
> synchronize_irq() after disabling on link-down would avoid both races.
>
Explained before, need maintianer's comment for the trade-off between
spinlock overhead and this race condtion.

> > @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >                                  phy_modes(interface), speed, ERR_PTR(r=
et));
> >       }
> >
> > +     stmmac_safety_feat_configuration(priv, true);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, true);
>
> [Severity: Medium]
> Can phylink_resolve() call stmmac_mac_link_up() and arm safety interrupts
> while stmmac_xdp_set_prog() is cycling the interface with no safety IRQ
> handler registered?
>
> CPU0 (rtnl_lock)                CPU1 (phylink_resolve)
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq(...)
>                                 stmmac_mac_link_up()
>                                   stmmac_safety_feat_configuration(..., t=
rue)
>   stmmac_xdp_open()
>     stmmac_request_irq(...)     <-- safety IRQs already armed
>
> stmmac_xdp_set_prog() leaves phylink running and phylink_resolve() does n=
ot
> hold rtnl_lock().  Even without a concurrent link-up, stmmac_xdp_release(=
)
> frees the safety IRQ while safety sources are still enabled and
> stmmac_xdp_open() requests it again without masking or draining them firs=
t
> (as noted in the commit message), reproducing the safety IRQ storm.
>
This is pre-existing issue for xdp path, not covered in this patch.

> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index d01ab35bc7124..780b419cad638 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
>
> [Severity: Low]
> As reported by Maxime Chevallier on v8 [1], should these new XGMAC3 field=
s
> and per-field safety_cfg gating be split out of this Fixes-tagged patch
> for net-next?
>
> No in-tree XGMAC platform populates plat->safety_feat_cfg, and bundling
> these additions together with the unmapped XGMAC_RXFCEIE enable widens th=
e
> backport surface beyond the safety IRQ storm fix.
>
Agreed. v10 drops the XGMAC per-field gating together with the new
mrxfee/hdmaee fields, and struct stmmac_safety_feature_cfg is back to
its upstream form.

With that, dwxgmac3_safety_feat_config() only gains the disable-and-
drain path. On enable it programs the hardware exactly as before
(MTL_ECC_CONTROL =3D 0, the same interrupt enables, FSM, CPEN and DPP),
so a NULL safety_feat_cfg behaves as it does today. XGMAC_RXFCEIE is no
longer enabled, which also addresses the missing dwxgmac3_mtl_errors[]
entry you pointed out.

dwmac5 already does per-field gating upstream, so nothing changes
there beyond the disable path.

The XGMAC per-field gating, the RXF interrupt with its
dwxgmac3_mtl_errors[] entries, and the new fields will go to net-next
as a follow-up.

> [1] https://lore.kernel.org/r/00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootli=
n.com

pw-bot: cr

Best Regards,
Hongmei Xu
