Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573468;
	b=css+mxqOoHAlqG374YZ9JzqiGT9W0dQu+Ko2sjuZxi3sYmFTc/+++BiAJEWX9f8/T7+L
	 NJyNyYCo/RC8W10+59AESGfNU74NaRChymfa3pE3GGKkb/nWrxD1m0klVFhj5W1CY5f4h
	 5GlgPG7tWmA0+TAwoBI0kSD36y7x4gak7lbb7VNfJCj9H3hEMKUr+MaGrY5ymeQkrJV7z
	 2qj5/rUk+hGW9kpQFbKEx6AcPBGKV4U6NTjGROMiAJNM7ynelh2SuA89NMGy1m6hRHDfg
	 gVwne0VhApaTr5FhNf/BJOS9jsng65syRikMo30oWZaDRKKG4xdRMiSYul+BTwPN8bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
	b=MA22ekrVDmU6bsW7IAVzLCW7W4IIRaN6KZSIKzColf7vnveh50xRjo6N44/H/JNwAm1B
	 /lt/vAaV2G8Knce1xWht7PAkVwybPMr8nsK5X3Tbin/8pcwnbh7u+4UFc4h+KovEnbNUH
	 Tqrwn+pOMjVTKGsEVU/8lHaaa4pkVpqjW+p3dD3N3or9K0Lx1GIhpdibBiAhMId8wEXLT
	 JWwsoEYtIKf5Oi5BygBSJ1VPSTmd7OYMn0fWekF759Q4+9ogIASPdbnlSownmPcmaKX99
	 oY9LKiFkeM5WixU+9FuSJWwlQa6jp7Uqtc5Y+SRgZEBST27WyaL7mJBfhVB7UXCv0CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KORpCnBI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Hyo9Zn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB91606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KORpCnBI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Hyo9Zn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJwI1305356
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:57:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=; b=KORpCnBISaJ74ocx
	IxZVV8fht+HEszhkAPAz6PQeRogdVIwxW15RYrebWWCi8lLOwg2ngSfapSWbOEMh
	RQzkA9itkJyl0k6hffeBdn9x14BKWqF8w/xRWUQZEOw+9T2CM+Sy/eePvfR7ba/v
	guoIwGHoYJ6QFTn50EHfpvd14puz3XiSFaW3L9MDeF4tQhhCYV1JxWNHanwwHbqM
	CzRQPVqkZl+LGxz30zVFXnBav70FDu1WEq8QrLzqRGdBmqfOOyhDzAKWaR1kDqpB
	+ZW+FRoXRAFVgiF5Ln3J/agnDmx2qgAyDATXUuwziw/kAFulJdNovmWphwr0VXjM
	3JH2sg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a126t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:57:46 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7cae69b84so25206697b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797573466; cv=none;
        d=google.com; s=arc-20260327;
        b=TwBbnEkDVrAqvw7dxQE8AqBBU4q7qlLwStA3vvL/DhGdMj2AvD3qbQpHmRXg98tNHb
         V0fN7AQszVu8HL8RZBCYdN/b1kpxFyfb8P6J/arZeLxlSEtulyOScimhwyMFlJ1KzM7D
         u+7Gg8vHssQItS15TqStABdhjeFDYbu4r2xqiOq1ob6J7snBnnC29o/UxvCEY7SfYLln
         DV5uIYcgnvGsGagVlW/GY3zpyAAWrNgdyl/34l6zhc4lc5y0/PBlojWnTGNd1Gv2LTeL
         T7T0yBeKk5zoKku02OOK3xHv1UXHOpXnbzo8/a8Px2kMr+2h3p/BQLH0f/G8jo8QHYxs
         hiIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=A+PArDjMy6PQVHz0pGGgzOzGzf9MoOPecbbMbpMomBwK1FNmyBQpUh3EPxWoX6LizP
         Xc8ZT9mCX2BjdYxafNlFUSTkcQQWBAIEJVOY//+lUJj7E+bQnY8k0KOaui2Xkk3zCM3S
         xN63jteLWbj4LrWpCSKy4bGsXCigyFfXoVKBkd1dAA3qwyISHs9MazlUaG2JvLxU1IBX
         lmB1MmSWcPFnwHJrZBxh5x8fcpq4JH283/491Sf9rjKue36DP6gCh7XUirkFGwuJ/WZu
         ENE7fuQ6G6Fhb2ipLj99LFMvQBkDTZrsIZ/B8evX4fx2LxlO0QrY+ox7MV2X4VLyhCki
         sXqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573466; x=1798178266; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        b=f5Hyo9ZnfJ9M0J3t4EHFXr8Q3h5sWXLGR+/LAUOQyT1bwRyUehdGPrw6pZXQ2hcKtF
         QA7El/VzdoHoKfadwVPWBIaQMIiUUG1AY8BI4Y+ODS42XfdXMaCpBMVoKO/VXhgIbLFp
         bJykM+FSPt6cDSiS0Brd1mfweV7ljeDq3w3q2a9ZB51NWNJPdnsyLkM22jWPnVbTqXkV
         E5pJt2kCm63keQvLIw0TOqGOgxckCTn9YRglXyu+/kvOnxk8tyNn2r1eilm+gKlLPgnX
         3/usrZcg3XH8/e6eI/eZ1b1itJZJFR2gL4HdSNGsYumbPE2nsN2JqJVX7oZXie93ldSA
         Jq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573466; x=1798178266;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8xzxu/iEqDxXHaRF8nT9+uAKd8rxkZcz/qw2vsDzSc=;
        b=1vQsIRW8UbCWpn4F3B2spyQ5cCviWp1ptt8MjaLSEph3s7HdBcGLbcRtcFrmzfU12I
         rlLAvRP010Zzb820y/I1qVfZIq8AlNMx8G6GP1VfJbxJxRgYFwWGrA+gdYzLf2z9T6F6
         nT8q4NijQFha8CzEw9HEUANA48lmFni/3h3C/YThwIbdgzwOTVHkXIXkNZvLZwG3A9lg
         DIe2XrsMAjbVGw6STx0uQSElbVOypW3zxh/nKTyojlh1oUfdyy+eXAmvdrDjM7G+34n0
         E0boYTsO1PwUtNPJ9vlhUqLzsu6lcKtyCk/dv+H5kLQI8VJyiT1XXD+1VRz0je+F4/Gi
         C4eA==
X-Gm-Message-State: AB4q+uE87Mi5UXaIcqWKZUwasTartdUNGtbrhiiLf6aUBh+IEBrezTIb
	xQMvwAL01WKjXdL9KiYR/REBQjvDZBl0nmffQbLCjtP2oayuFHLcTHCIpsBrfGgNwssFNg/YPgU
	Z0pBKKHZcadrGAHqrnM0bezT6hsN3pZWA6vQmVKpb1GUueuNO62iJ4uZWSazhhTZ5pCtB3OQzGa
	tNGuhIU8GLjTOS/bCQDcaWxJQI1VB251qZnANVk3QEJWgsHVvf7TE8LKON2Fo=
X-Gm-Gg: AZFdTZedKuizpj3SgyNI904jifbl1H9RCIcYpzPD5QNA1AboQyW8gI1p70tVTX6Yj09
	nOX6SayM3ktUVVMp8eGm/e1UofDPT4ya0T6YmEpEX4jU4rQN/sHpcFTzAi1bKy/zQqlvQfVc7A9
	RxH1VzUXQzKP+YfQ5NS3IuO5TSyg0N3ovLnVVBsDRzKG4e8jidPm4tYUtR9g6BGBolsixW
X-Received: by 2002:a05:690c:7107:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b7d8a52229mr15247847b3.104.1797573465627;
        Thu, 17 Dec 2026 21:57:45 -0800 (PST)
X-Received: by 2002:a05:690c:7107:b0:8b4:f1a7:4190 with SMTP id
 00721157ae682-8b7d8a52229mr15247817b3.104.1797573465203; Thu, 17 Dec 2026
 21:57:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
 <sashiko-outbox-276705@kernel.org>
In-Reply-To: <sashiko-outbox-276705@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:57:33 +0800
X-Gm-Features: Aa3M54o8fcdS6-NLClNpb4z0ZHl2OPPQIXv2WDFkGvyGS0upB4yaw6lL-RNy-Og
Message-ID: <CAPTcHHRE+5Ur3nrxB3qNjo3-Mv=FC5i8vBb2dVDFVoFRS4OfRw@mail.gmail.com>
Subject: Re: [PATCH v9 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24cb5a cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=_mrioS_STtNnMOay7dEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX36FudaBXoGlk
 6cqekA+kTmmi0oBozMBZvUYVmO/LzNwbEKTVjGkJbu3u5Ds2HKNAY1bU9MkQOJ7bsFvxyAs+LN9
 vqlaKZ1auIWpWM5COwhkD/zcgD1cUpQcJW3iOoWw1i5TgxC+kBvwX8w+jsZMKh80oaWpuotEocL
 RhJ635oTDCrx7zKXy283T43aEcklelAhA7ERrIS3gvpLLLQ9jPK9LpFI2inGIGX8bgGdj4zZBeD
 hE1RE2dazaBd73pqHRZtNuPbbE7GB7QNX51aaAdGMn0avz3uZ5VJcKyMTl03YaODgsL7xBKOHo6
 2rA9lsDE3EdJaN9XY2d3CxxMIkMZECFH1uWyioNqiNwFdYPIwSaXOI+ZnGJd3Lcw0DWwCgO3guy
 x6P72Hzl1fEocCKhOhcJoqHZQTuulVnHOiIshBFUDXza2DleN6HJHnVTWcuSQJxF/oK/EON2qX7
 DtoxJObCArznRzkg3Ew==
X-Proofpoint-ORIG-GUID: fG8RxNg0CLj2G3XSPvoktkhCdnLnVZlm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX+eS+RsaBuR5y
 Hau5p251J8ot4nGbhwEXUMoAVoW9MGPw9IvLiJBplKElqnsa8iKI89jdPMiXtngK9IfhIj41hI+
 OLDGXZgcgu/0KPPlXYiHiFLWcAfKPhM=
X-Proofpoint-GUID: fG8RxNg0CLj2G3XSPvoktkhCdnLnVZlm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023

On Fri, Dec 18, 2026 at 12:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
>   module unload
> - [Medium] nvmem: qcom-eui48-addr: TOCTOU and unchecked reads in
>   qcom_eui48_parse_child()
> - [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
>   DT ABI split
> --
>
> commit c14232d775ac948c6ca1189c934643b66b2ebb18
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm EUI-48 address layout driver
>
> This commit adds an NVMEM layout driver for reading 6-byte EUI-48
> addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
> to select and compact non-contiguous bytes.
>
> > diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/la=
youts/qcom-eui48-addr.c
> > new file mode 100644
> > index 0000000000000..d563193ec6b41
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
>
> [ ... ]
>
> > +     if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_L=
ONG) {
> > +             dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer =
packing on %u-bit kernel\n",
> > +                     child, byte_mask, BITS_PER_LONG);
> > +             return -EINVAL;
> > +     }
>
> [Severity: Low]
> Does pointer packing create a 32-bit vs 64-bit DT ABI split for
> qcom,byte-mask?
>
> Because qcom_eui48_parse_child() packs byte_mask and the 2-bit
> byte_shift into info->priv, masks with bit 30 or 31 set (>=3D 0x40000000)
> fail probe with -EINVAL on 32-bit kernels while succeeding on 64-bit
> kernels.  The DT binding defines qcom,byte-mask as a full uint32 with
> no 30-bit cap, and NVMEM_LAYOUT_QCOM_EUI48_ADDR is not restricted to
> 64BIT.
>
This is true limitation, but as in real world usage, it is not
possible that the 6 bytes MAC address would be stored in a 32 bytes
efuse span. If so, the SOC designer should really re-consider their
product.
So to avoid heal allocation to store the cell parameters to a priv
pointer (which may has UAF risk), choose to pack the info directly to
info->priv.

> [ ... ]
>
> > +static void qcom_eui48_parse_child(struct device_node *child,
> > +                                struct nvmem_cell_info *info)
> > +{
> > +     u32 reg[2];
> > +     u32 byte_mask;
> > +     u32 byte_shift;
> > +
> > +     of_property_read_u32_array(child, "reg", reg, 2);
> > +     of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
>
> [ ... ]
>
> > +     /* 1: validate all cells before registering any */
> > +     for_each_child_of_node(layout_node, child) {
> > +             ret =3D qcom_eui48_validate_child(dev, nvmem, child);
> > +             if (ret) {
> > +                     of_node_put(child);
> > +                     goto out;
> > +             }
> > +     }
> > +
> > +     /* 2: register cells */
> > +     for_each_child_of_node(layout_node, child) {
> > +             struct nvmem_cell_info info =3D {};
> > +
> > +             qcom_eui48_parse_child(child, &info);
>
> [Severity: Medium]
> Can qcom_eui48_parse_child() read uninitialized stack variables or
> unvalidated properties under CONFIG_OF_DYNAMIC?
>
> of_get_next_child() only holds devtree_lock per iteration step, so a
> concurrent overlay or changeset can modify the layout subtree between
> the two passes:
>
> CPU0                              CPU1
> qcom_eui48_add_cells()
>   for_each_child_of_node()
>     qcom_eui48_validate_child()
>                                   of_changeset_apply()
>                                     /* add child or alter reg/byte-mask *=
/
>   for_each_child_of_node()
>     qcom_eui48_parse_child()      <-- unchecked read / uninitialized stac=
k
>
> Because qcom_eui48_parse_child() leaves reg[] and byte_mask uninitialized
> and ignores the return values of of_property_read_u32_array() and
> of_property_read_u32(), a missing or altered property produces
> stack-derived or unvalidated offset and raw_len values.  qfprom_reg_read(=
)
> does not re-check bounds against nvmem->size, so reading the cell (or its
> world-readable sysfs attribute) performs out-of-bounds MMIO reads.
>
> Validating and parsing each child once into a temporary array of
> struct nvmem_cell_info before registering would keep the two-pass
> behavior while closing the TOCTOU window.
>
This is explained in detail in v7, paste here for reference:
This concern is partially valid. Previously the implementation is
"Validating and parsing each child in a single pass", but got below
comment:
"nvmem_layout_register() returns directly when layout->add_cells()
fails without removing already-added cells, and nvmem_register() still
calls nvmem_populate_sysfs_cells() even if layout probe fails.Those
leftover cells then remain exposed in sysfs with read_post_process
pointing into qcom-eth-mac even though the layout device is unbound
and the module can be unloaded.  Validating all child nodes before
registering cells avoids partial registration on DT errors."

Then I changed to "Validating all before register" mechanism. So this
two mechanisms both have risk. But current one (Validating all before
register) should be more safe because in Qualcomm platforms
CONFIG_OF_DYNAMIC + DT overlay changes in between NVMEM probe and
modify layout node almost never happens, while partial registration
failure has more possiblity to happen(e.g. a consumer defines two
cells, one is with correct format, one is with malformed format). So I
would keep this "Validating all before register" implementation.

But the partial registration if nvmem_add_one_cell() itself
failed(-ENOMEM) is inevasible, it is the nvmem core issue,
nvmem_layout_register doesn't do cell cleanup when add_cells() fails.

> [ ... ]
>
> > +static void qcom_eui48_remove(struct nvmem_layout *layout)
> > +{
> > +     nvmem_layout_unregister(layout);
> > +}
>
> [Severity: High]
> Does unloading qcom-eui48-addr leave a dangling read_post_process
> callback on registered NVMEM cells?
>
> NVMEM_LAYOUT_QCOM_EUI48_ADDR is tristate, and qcom_eui48_parse_child()
> installs qcom_eui48_post_process in module text on every cell.
> nvmem_layout_unregister() in drivers/nvmem/core.c is an empty stub, and
> neither nvmem_layout_register() nor nvmem_cell_attr_read() pins the
> layout module, so rmmod succeeds while the cells and their 0444 sysfs
> attributes on qfprom remain live.
>
> Any subsequent read of /sys/bus/nvmem/devices/qfprom*/cells/<cell> calls
> __nvmem_cell_read() -> cell->read_post_process(), jumping into unmapped
> module text and crashing the kernel.
>
> Reloading or rebinding the module also appends duplicate
> nvmem_cell_entry structs (leaking of_node_get() references) while
> nvmem_find_cell_entry_by_node() continues to return the first stale entry
> for DT consumers.  Separately, unbinding layout->dev via sysfs while a DT
> consumer holds a cell clears layout->dev.driver before
> nvmem_layout_module_put() runs, leaking the layout module refcount.
>
> Either layout teardown and sysfs module pinning need to be implemented in
> drivers/nvmem/core.c, or NVMEM_LAYOUT_QCOM_EUI48_ADDR should be bool.
>
This is also explained previously inv7:
This is pre-existing nvmem framework issue which also valid
for U-Boot env=E3=80=81ONIE TLV=E3=80=81SL28 VPD drivers. If this need to f=
ix, better
to fix it in nvmem core rather than change this driver to bool which
mis-align with other drivers.

Best Regrds,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-by=
te-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D2
