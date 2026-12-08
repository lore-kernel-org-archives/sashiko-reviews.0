Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728054;
	b=tlBeg4qSB3P+avg8e3+3PJGsaRXDqXjy3G1iYKMUAIcDknoATy4fyw1PaN5P+Hpg1MKU
	 sDk2eh1EMAMQc6+9axjy2tZLyEt9BK7tZkv/b/WmGG0vs9fm5ElLa94hNpzF9c0dAqbzZ
	 shwa4R5aELb8NXbSxeO3g3uC/6HTOn+pUKVt5/rz5E8g6Gae6Klka+kOQHSwWpk1DSDLJ
	 EecKwswFSjaoxUiS+5TTAlicof32D3cWD1pu1x0nsgmZX6VXGzEwRYnMTtYQPbTjcddCY
	 uk8mPjeP6XEMX0IBT4CsH7k4HRERpMo+8HjfV8wRoGhoijFZw9N8W30ZnQCgA7UcE5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L2aAmd2IUnhs+W/4nzVaHlzHUZ8sUqLXnPhPJR2QCtw=;
	b=neUy3dwXJHK7lqdPzY3Gdw49OymcMFqYmwHKODfYXVcKvafU5lhSF+gLYVOe27tMpVrB
	 xmAzQsgzbqDuBsxDCJMNIlTPHd6uHIqpTKtL9sXyhKOVBMYIf+yQaaKA7vv4IzhmJgLyS
	 huOIFddyCVf7P2jDPMcaGc/mhwpCy/P4FAP4tB9wr4e1DD26JBAFQCFb/tOayXgqsdbRp
	 7bUxoilhnDB7AFjtOokwKsdTvMyO8EPvLBu8eH6R4SQqqWzZZsLibYQuAmsHA2kL1a5qP
	 c9Y6TKt7GWO8PaM9BDTY+IRI9cIhgVffqg0BJtx4/9GdTt6vcL1x7KUK2RyztHQz7ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNjmYfzz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PsYyt34c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D97606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNjmYfzz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PsYyt34c
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866r0k4098309
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 11:07:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L2aAmd2IUnhs+W/4nzVaHlzHUZ8sUqLXnPhPJR2QCtw=; b=mNjmYfzz7GRMzOHX
	xgXaB4+zVdXNkOKl5lWJCi/j6uOt+MuvDDp2FA3MPb8I64TWFNoXvE+bi53FHoYX
	Efu2r2kSv2VB7hXTdV0cnWdXY/zETuI4Mt1oGEnRmG8HtC4bmTs+5jSGjPp4JPCs
	AKj0VtO+rMAmt93conz+QH13xRbFI3MemD5NV4qVgY3uLAw7r6pONDZqg9N+j0vI
	IlljtNsnYT7kiGaPK43vmKOqCwPC7K66Pm8fiHbMsg+kNKPH1QpkD9UJe3fFHZNf
	ozkm5WcgviLy+gHGUggKKBNF1bOno+FrvltrSjXNsx2YLNrJf9CHLXkq+9qOoXsn
	tYeVDA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm6s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 11:07:33 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4e8af48c8so65223907b3.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:07:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728052; cv=none;
        d=google.com; s=arc-20260327;
        b=I142serqhNbcjQIXvJosPsKaxuiSJNzCVgMyIShcY45NKTwIo5+CdfcUVk6fgEnDWf
         Ec5EeLYRy1F6/XBT8YzIFtIHKRF4zk4z9M46u/S06kkgabb8C76DjEkkeCOAAxe8PJmG
         aQvdYEaEOILileLyNX3gtgPndwl00K8vds1Uod/mLkdKX77y55IZ9Vx312UugPNle2ig
         slpwc+mOlsmMQC7pJzY+X+t8pT8edezbcboGreyDMkRIy1Uqzt9uBxoHr+RE6jS+nN/X
         ET6IVRSC8Z9eKs+I3ZajeuqRhddscygT8P4amfgEExBgb61NYbUKafDLfu0XTcX2EH2p
         3gYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L2aAmd2IUnhs+W/4nzVaHlzHUZ8sUqLXnPhPJR2QCtw=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=I7LveAJYMqJ7khboYxN1CnMLVbZV/zMmnvqx+0jF9orDzCFDb0epECRatRdf240JxE
         AMQ59nmKeuRAGPo609xHiPbTBPppyEvD4+XtcQ2pEHgMDLbC5MrUigcCMbSUezOpuap+
         n+KANIwBa30h6sQhko8y6/mjM7d++gTB9vn9VSsZWEL1a//RNnqyNSTCk3As6U6BR3GQ
         VI8yD/+GfuldE7m4bmiRv23xWt8gqayIZdFR30iYb4ORgypcydeVR2wJ5iE/tfoIVg6a
         7BD1fMfHDKXjFBG5sX0UTp53iy7PwR5a/h8RORKYB05+eX/41QK6cWb3fmKIVMR8A6/x
         ykXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728052; x=1797332852; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2aAmd2IUnhs+W/4nzVaHlzHUZ8sUqLXnPhPJR2QCtw=;
        b=PsYyt34cej17w2mrnLO36cQ+BwPgqbVZ3Cu7lWqjrBuygeS9dt+QKXOpA8TGEFwDsQ
         p4Cif7lloMqwGeLGRbiVuYj9u5FQPqpb9c0aS8PW7AoaSCCjeEmGmwyIWAXJxOxKCJZt
         DvpjV6v+mogpVs6w4z2SS2tPA97miNGT112rhMZsbfILLTKWwi8S/4BGIXnV/g61bzev
         ixlXPIbLAXyK0Ea83EEUe1NhBeoaMJkdFH8c3jy29rLhpHMDzoyGjuLpPMOQR5RVuRKR
         mFr/QvcfipPuhUb94jBVyd9ZzBoW+FIxrMxTQMWpeKY1T6XQPO8HzRP/mmAG+zO29miH
         PZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728052; x=1797332852;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2aAmd2IUnhs+W/4nzVaHlzHUZ8sUqLXnPhPJR2QCtw=;
        b=sw9+FmVD1YhQHfEifd7BFOHB0vwxiX7nW+JrkHSot0XwwF0FgKpvJ/odzkm+Q/165/
         17ZCIt9516Vn5Db7zGMYTyHbbKDQYSKOW+JFC/puWIMXugEhjPpj6jy2Mxi4aaamZw7F
         cOdV4XZnsRsu8WOAqQQLqq5D3IBmdMrxo1wSBy1fDkMD5yYQx018V/XZsLZ5hfKLro7a
         OlsCmDif94GSOoEfgiwi3N2LswkQBZZd+88Saq6YOH5fdqFeccOCOZGcjTu1Un/+E/B8
         0D2ofGPAAh+SRlz7SRCe44yk/gIHEE4RPVrr2Sd3tzRzUozNZCq5r9kQNTg1h29w5eJ1
         9dgg==
X-Gm-Message-State: AB4q+uG/jAp3GWvq2mWOyHmQ0J17hp3TEifCGMM90yLwFMl7pCP9gV6A
	aCYDorAOR8+ugA0yhLOSLh7DqMf7PZF5AND8vLwF76EJXT0DkMRQk2Tg1F5zGXqH7SCLjzLSTL5
	YU+9kiwc+E5UI3oFCQJrzbnR2pOt0k40ae4E2v5HZCQWybYrNnI1w2i6/2S709xMnmmSZFEGqgo
	ihJfwnkpZjnSVFHmnnGy9Slujh5YnWm9bgVlU/OB9FUPqAkGyQ/LdLy6s5
X-Gm-Gg: AZFdTZf838OdIcKrIivQhuaOWWwcHL7+zFnnBNoT6a31rX3mbjjW0taqweeczyH/43A
	0Weu02uQe+CoGNlyt++ezkNpKCaJz0uEE1UwbS17FLaKYtPw60s6Gxa77JJi+FKl+GQ7h9maYV4
	C+5y5UgcAZVyYpozp0wwqfx84QbCDeGWS6NJT5PZPqbg+CZTXoUPFxQg4JYw==
X-Received: by 2002:a05:690e:120e:b0:67f:e7b4:5716 with SMTP id 956f58d0204a3-67fe7b45868mr6019917d50.90.1796728051870;
        Tue, 08 Dec 2026 03:07:31 -0800 (PST)
X-Received: by 2002:a05:690e:120e:b0:67f:e7b4:5716 with SMTP id
 956f58d0204a3-67fe7b45868mr6019900d50.90.1796728051099; Tue, 08 Dec 2026
 03:07:31 -0800 (PST)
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
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-2-a2598b14abbb@oss.qualcomm.com>
 <sashiko-outbox-253918@kernel.org>
In-Reply-To: <sashiko-outbox-253918@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:07:19 +0800
X-Gm-Features: Aa3M54on94CRM-ff-P4CvYokjqJ535SsnIINEE0Z_OabZ93eBptCwYqxfhV6SpI
Message-ID: <CAPTcHHSq7f-NOC4dvHsrijyS1+fdBP5ZJJPkOBDE1r36mRhbjA@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: IOE16oJpgg0MJ6FgJ3ag17m0GXLJKG8e
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4f5 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=rvHFxZIZ6k1vOEDfZ7IA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+2KlvokdhrRa
 nmD+0RboW0ySrR28F4/tBVtwMtZIBk4G+mQaUC7MzGTZDugFSw5BgkNIaCIqTYYu807XiLvu91L
 DPNSVYbEQnh12A80B6qVWBq+Idpy/Hw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0ZRiumd4WPlc
 mzfYbxqeUcgApGh5yW2j7RoJOD7feAYvBKQWDWnKF8iF++JSjGtmfGoZ0Tv8IaRLuusFcgz8Rfd
 Bi9WQjupIwmEcp8mikPtHIqKBWcF0Er/umKzaiyQGbDWuccWnY1PoNVw7fN6KyYF5WG2C4Eq4V1
 +oIT66E9bkqgnb/pG1N0kp2WlEjqR2hy7/2M9hLqpf+4Il13lZSR1RLYMz4/kJsqWbcrP6jelBt
 Xz/zk5aaqbL/3NxJxfTG2NTQk5eNVomUnP2JT5Xi+CH7m1a5HduieXW+mPRuJoisWKCr4f+LOAm
 xBrKB8yUPQizn+GNocClOOm2COTXs+Z2MCGo4shFM01vzJjHfq5ol08PmuOc/GrraOxZEkhgsct
 eZoKHObUUb8+mpJGiM6+ZB0gXViKdZzTJN59mnl/Svg1h2SoKBl7BidivnZr8eQOyZRZq8DeBMf
 ARYKzDxiIYwsoTePE9w==
X-Proofpoint-ORIG-GUID: IOE16oJpgg0MJ6FgJ3ag17m0GXLJKG8e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On Mon, Dec 7, 2026 at 7:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 10 potential
> issues to consider:
> - [High] nvmem: qcom-eth-mac: dangling read_post_process callback on
>   unload or failure
> - [Medium] nvmem: qcom-eth-mac: fw_devlink_purge_absent_suppliers()
>   breaks device links
> - [Medium] nvmem: qcom-eth-mac: 32-bit size_t overflow in eFuse bounds
>   check
> - [Medium] nvmem: qcom-eth-mac: use-after-free of priv during
>   nvmem_unregister()
> - [Medium] nvmem: qcom-eth-mac: priv on parent device leaks on error and
>   rebind
> - [Medium] nvmem: qcom-eth-mac: mid-loop failure leaves dangling cells
>   in nvmem
> - [Medium] nvmem: qcom-eth-mac: qcom_eth_mac_add_cells() rejects
>   unaligned cell offsets
> - [Low] nvmem: qcom-eth-mac: malformed qcom,byte-mask errors silently
>   ignored
> - [Low] nvmem: qcom-eth-mac: contiguous cells omit reg size validation
> - [Low] nvmem: qcom-eth-mac: header comment documents byte-mask not
>   qcom,byte-mask
> --
>
> commit 85ceb3e276917b05b5052d017949f2547a0c5a76
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout driver
>
> This commit adds an NVMEM layout driver for reading contiguous and
> non-contiguous Ethernet MAC addresses from Qualcomm QFPROM eFuse cells,
> using an optional byte-mask property to compact selected bytes into a
> 6-byte MAC address.
>
> > diff --git a/drivers/nvmem/layouts/qcom-eth-mac.c b/drivers/nvmem/layou=
ts/qcom-eth-mac.c
> > new file mode 100644
> > index 0000000000000..91ec5b513a521
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eth-mac.c
> > @@ -0,0 +1,205 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > +/*
> > + * Qualcomm Ethernet MAC address nvmem layout driver
> > + *
> > + * Each cell node carries an optional "byte-mask" =E2=80=94 a bitmask =
where bit i
> > + * means physical byte i in the eFuse span contributes to the output M=
AC.
> > + * Valid bytes are compacted in ascending bit-index order into output
> > + * positions 0..hweight(byte-mask)-1; remaining output bytes are zeroe=
d.
> > + * Without "byte-mask" the cell is read as a plain contiguous ETH_ALEN=
 block.
> > + *
> > + * Example (SA8797P eth1 =E2=80=94 physical bytes 0-4,6 are the MAC, b=
yte 5 belongs
> > + * to eth0 and must be skipped):
> > + *   reg       =3D <0x0 0x7>;   // physical span: bytes 0-6
> > + *   byte-mask =3D <0x5f>;      // bits 0,1,2,3,4,6 =E2=86=92 output[0=
..5]
>
> [Severity: Low]
> This header comment and example refer to "byte-mask", whereas
> qcom_eth_mac_add_cells() and the DT binding use the vendor-prefixed
> "qcom,byte-mask" property.  Copying the example into a DTS causes the
> driver to ignore the property and fall back to contiguous mode.
>
This is a regression from v5-v6 since v6 changed the property from
byte-mask to qcom,byte-mask. Need to update.

> [ ... ]
>
> > +             if (reg[0] % QCOM_QFPROM_WORD_SIZE) {
> > +                     dev_err(dev, "%pOF: offset 0x%x is not %u-byte al=
igned\n",
> > +                             child, reg[0], QCOM_QFPROM_WORD_SIZE);
> > +                     of_node_put(info.np);
> > +                     ret =3D -EINVAL;
> > +                     goto out;
> > +             }
> > +
> > +             info.offset =3D reg[0];
>
> [Severity: Medium]
> Should qcom_eth_mac_add_cells() reject non-4-byte-aligned reg offsets
> instead of aligning the read down and shifting byte_mask?
>
> The DT binding in qcom,efuse-eth-mac.yaml does not require 4-byte
> alignment on reg, so valid layouts such as two back-to-back 6-byte
> contiguous MAC cells at offsets 0x0 and 0x6 fail probe with -EINVAL.
> qfprom_fixup_dt_cell_info() normally handles unaligned offsets for DT
> cells, but calling nvmem_add_one_cell() directly bypasses that hook.
>
This is a valid concern. Although it doesn't affect the nord MAC
config feature, from extension point of view, it should be more
flexible, if two MACs share overlapping QFPROM words at
non-word-aligned offsets, the driver must handle it.

> > +             mask_ret =3D of_property_read_u32(child, "qcom,byte-mask"=
, &byte_mask);
> > +             if (!mask_ret && byte_mask =3D=3D 0) {
> > +                     dev_err(dev, "%pOF: byte-mask must not be zero\n"=
, child);
> > +                     of_node_put(info.np);
> > +                     ret =3D -EINVAL;
> > +                     goto out;
> > +             }
> > +
> > +             if (byte_mask) {
>
> [Severity: Low]
> Can a malformed qcom,byte-mask property silently fall back to the
> contiguous MAC layout here?
>
> of_property_read_u32() returns -EINVAL when the property is absent,
> but returns -ENODATA or -EOVERFLOW when the property is present with
> no value or fewer than 4 bytes, leaving byte_mask at 0.  Rejecting any
> mask_ret other than 0 or -EINVAL avoids silently reading unintended
> contiguous eFuse bytes.
>
This is worth fixing, it helps to reject any malformed byte-mask
property in the dtsi.

> [ ... ]
>
> > +             } else {
> > +                     /* contiguous: use a full consecutive mask */
> > +                     byte_mask =3D (1U << ETH_ALEN) - 1U;
> > +                     raw_len =3D ALIGN(ETH_ALEN, QCOM_QFPROM_WORD_SIZE=
);
> > +             }
>
> [Severity: Low]
> Should this contiguous branch validate that reg[1] is at least
> ETH_ALEN?  Without that check, an undersized DT cell span such as
> reg =3D <0x0 0x4> is accepted and reads beyond its declared span into
> adjacent eFuse bytes.
>
I think the more proper design should be make contiguous branch
flexible as well, reg[1] contiguous bytes are read and the remaining
output bytes are zero-filled, make reg[1] as the byte-mask.
But reg[1] should be limited to [1, 6].

> [ ... ]
>
> > +             if ((size_t)info.offset + (size_t)raw_len > nvmem_dev_siz=
e(nvmem)) {
> > +                     dev_err(dev, "%pOF: offset %u + raw_len %u exceed=
s device size %zu\n",
> > +                             child, info.offset, raw_len, nvmem_dev_si=
ze(nvmem));
> > +                     of_node_put(info.np);
> > +                     ret =3D -EINVAL;
> > +                     goto out;
> > +             }
>
> [Severity: Medium]
> Can (size_t)info.offset + (size_t)raw_len wrap around on 32-bit
> architectures and bypass the device-size check?
>
> NVMEM_LAYOUT_QCOM_ETH_MAC only depends on OF, so it can be built on
> 32-bit platforms where size_t is 32 bits.  With info.offset =3D
> 0xfffffffc and raw_len =3D 8, the addition wraps to 4, passes the bounds
> check, and leads to out-of-bounds MMIO reads in qfprom_reg_read().
> Using check_add_overflow() or size_add() avoids the wraparound.
>
Make sense, will fix this.

> > +             /* allocate against nvmem parent so priv outlives layout =
unbind */
> > +             priv =3D devm_kzalloc(layout->dev.parent, sizeof(*priv), =
GFP_KERNEL);
> > +             if (!priv) {
> > +                     of_node_put(info.np);
> > +                     ret =3D -ENOMEM;
> > +                     goto out;
> > +             }
>
> [Severity: Medium]
> Can qcom_eth_mac_post_process() suffer a use-after-free of priv if
> nvmem_unregister() races with an active nvmem_cell_read()?
>
> layout->dev.parent is &nvmem->dev.  In __nvmem_cell_read(),
> nvmem->srcu is released before nvmem_reg_read() returns, leaving
> cell->read_post_process(cell->priv, ...) unsynchronized with
> nvmem_unregister().  Meanwhile, device_del(&nvmem->dev) calls
> devres_release_all() even while a consumer still holds a reference
> from of_nvmem_cell_get():
>
> CPU0                              CPU1
> nvmem_cell_read()
>   __nvmem_cell_read()
>     nvmem_reg_read()
>       srcu_read_unlock(&nvmem->srcu)
>                                   nvmem_unregister()
>                                     synchronize_srcu(&nvmem->srcu)
>                                     device_unregister(&nvmem->dev)
>                                       device_del(&nvmem->dev)
>                                         devres_release_all()
>                                           kfree(priv)
>     qcom_eth_mac_post_process(priv, ...)
>       p->raw_len / p->byte_mask  <-- use-after-free
>
> Because raw_len is already passed as the bytes parameter and byte_mask
> fits in a u32, a heap-allocated priv struct may not be needed at all.
>
user-after-free is possible theoretically, hte most straightforward
way to avoid this issue is to store the byte-mask info to the pointer
itself, no heap-allocate at all.

> > +             priv->byte_mask        =3D byte_mask;
> > +             priv->raw_len          =3D raw_len;
> > +             priv->dev              =3D layout->dev.parent;
> > +             info.raw_len           =3D raw_len;
> > +             info.read_post_process =3D qcom_eth_mac_post_process;
> > +             info.priv              =3D priv;
> > +
> > +             ret =3D nvmem_add_one_cell(nvmem, &info);
> > +             if (ret) {
> > +                     of_node_put(info.np);
> > +                     dev_err(dev, "failed to add cell %s: %d\n", info.=
name, ret);
> > +                     goto out;
> > +             }
>
> [Severity: Medium]
> Does allocating priv on layout->dev.parent leak those allocations on
> probe failure or layout unbind/rebind?
>
> Because priv is attached to &nvmem->dev rather than &layout->dev,
> driver core does not release it when qcom_eth_mac_probe() fails or
> when the layout driver is unbound.  If nvmem_add_one_cell() fails, a
> later child fails validation, or the layout is unbound and rebound,
> the priv allocations remain attached to &nvmem->dev until the parent
> NVMEM device is unregistered.
>
With the above change, this issue will not exist anymore as there is
no heap-allocation anymore.

> [Severity: Medium]
> Does a mid-loop failure here leave earlier cells registered in
> nvmem->cells?
>
> nvmem_layout_register() returns directly when layout->add_cells()
> fails without removing already-added cells, and nvmem_register()
> still calls nvmem_populate_sysfs_cells() even if layout probe fails.
> Those leftover cells then remain exposed in sysfs with
> read_post_process pointing into qcom-eth-mac even though the layout
> device is unbound and the module can be unloaded.  Validating all
> child nodes before registering cells avoids partial registration on
> DT errors.
>
Agree, this need to be fixed to strictly avoid malformed DT defines.

> [ ... ]
>
> > +     if (!ret) {
> > +             for_each_child_of_node(layout_node, child)
> > +                     fw_devlink_purge_absent_suppliers(of_fwnode_handl=
e(child));
> > +     }
>
> [Severity: Medium]
> Does calling fw_devlink_purge_absent_suppliers() on each child cell
> node break managed device links between layout->dev and its Ethernet
> consumers?
>
> When qcom_eth_mac_probe() returns 0, driver_bound(&layout->dev) calls
> device_links_driver_bound() -> fw_devlink_pickup_dangling_consumers(),
> which already adopts child cell fwnode consumers onto layout->dev as
> managed device_links and triggers deferred probe retry.  Purging
> those links inside add_cells() deletes them before driver core can
> adopt them, breaking unbind, suspend/resume, shutdown, and
> sync_state() ordering, and leaves the links permanently purged if
> nvmem_populate_sysfs_cells() later fails and rolls back the cells.
>
This call fixes a rare but permanent probe failure caused by a race
between fw_devlink's supplier evaluation and the layout driver's
add_cells().
Probe ordering:
  efuse device probes
    -> nvmem_register() creates nvmem device
      -> layout bus schedules layout driver probe (async)
          -> add_cells() -> nvmem_add_one_cell() per cell
ethernet driver may probe at any point in parallel.
Normal path (999/1000): by the time fw_devlink evaluates the eth0-mac
fwnode as a supplier, nvmem has already claimed it, so fw_devlink sees
it as satisfied and does not block.

Rare path (1/1000): fw_devlink evaluates the cell DT fwnode *before*
layout probe completes.  The fwnode has no associated struct device
yet, so fw_devlink classifies it as an absent supplier and permanently
blocks the ethernet driver.  Unlike -EPROBE_DEFER this does not
self-heal; the ethernet driver never probes.

Calling fw_devlink_purge_absent_suppliers() after nvmem_add_one_cell()
closes the race: it marks the cell fwnode FWNODE_FLAG_NOT_DEVICE and
purges its consumer links, telling fw_devlink "this fwnode will never
become a device, stop waiting."  Whenever fw_devlink evaluates it
after this point it sees no pending supplier link and does not block.

Regarding the concern about breaking managed device_links: nvmem cells
are struct nvmem_cell, not struct device, so their DT fwnodes always
have fwnode->dev =3D=3D NULL.  fw_devlink_purge_absent_suppliers() guards
against the other case with:
    if (fwnode->dev)
        return;
so it is a no-op for any fwnode that has a real device behind it.

> [ ... ]
>
> > +static void qcom_eth_mac_remove(struct nvmem_layout *layout)
> > +{
> > +     nvmem_layout_unregister(layout);
> > +}
>
> [Severity: High]
> Can unloading the qcom-eth-mac module leave dangling
> qcom_eth_mac_post_process pointers in nvmem->cells and sysfs?
>
> NVMEM_LAYOUT_QCOM_ETH_MAC is tristate, and nvmem_layout_unregister()
> is currently an empty stub.  Once boot-time consumers such as
> of_get_mac_address_nvmem() call nvmem_cell_put(), the module refcount
> drops to 0 and rmmod succeeds while the cells remain registered in
> nvmem->cells and exposed in sysfs.  Any subsequent read of the 0444
> sysfs cell file calls cell->read_post_process() in unmapped module
> text, causing a kernel crash.
>
> Reloading the module via modprobe also appends duplicate cell entries
> to nvmem->cells while sysfs and nvmem_find_cell_entry_by_node() keep
> hitting the stale first-load entry.
>
This is a pre-existing nvmem framework limitation, not something
introduced by this driver.  nvmem_layout_unregister() is intentionally
a stub in the current kernel (drivers/nvmem/core.c):
    void nvmem_layout_unregister(struct nvmem_layout *layout)
    {
        /* Keep the API even with an empty stub in case we need it later */
    }
nvmem_device_remove_all_cells() is a static function and is not
exported, so layout drivers cannot call it directly.

pw-bot: cr

Best Regards,
Hongmei Xu
