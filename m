Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617463;
	b=zTaKg19i1cSGm7wLJRD2J88r1KxPOQQ17N/PWwHPYi+0TqYCTynLzBUVxqIPbNugzKql
	 fppQcMNLRNnvMsBM8faNKTmpHXOOvQyAK0aXV6OXWr1IvU7bsrpgXNR4Vgn+2ubrjCJgb
	 qqymFzTdnfo0fNZ5A3PTpg7McHe0zyKdArFcUhIvVlDdKJ4HcPcT4rPNfAHg+vv/67aRS
	 ROrvo/IiMgpDfn3f5QCTp3MyUe0XR6x8mbOyidUqIBOkblqMvWKTLxkPr7iahGeQwgswZ
	 hZC64xUeWv1eKuPotNZsTIwah7wgGJu4pAbu0N6JPmJ3TKM5GYgRAPB6E/dWdtzMcsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SHS2UX0K5GDEaFe4JK3N/I55QqWmPf2vKnGS2X0UAVk=;
	b=2WJkp+KOw+YArzvsbUrcVCrdt+Mp8StViNwvC00GtgSTYQPj2EMrzcL2tc+oULyfYtP7
	 iXU3iN35XmiIUQouqiLC3JK+mPTlE+4noWjxK793l2ItV7vAIVFAfs+Cb403K3ZnVYHSG
	 6fUTgzWW0ymyIIdeLeFcKoSbNGzlVkXWnjzop+lFiTJAoSLekRnsFloiSZZNHfDxtppj/
	 icT0YvWNuNPd3wsuazTFF/1OtfPwuH8tB3D750DRFosCSM0qs76PvV23Yhn3+KriYzXS0
	 Ry1Il/R4VKEnF3dyvEKPBvt9ni3ZAFZqtFUVMcmutpEXRkU1V5YkUT4sIEstHMBpzzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZLNKv2B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwRdxJ4D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740A606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 04:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2740A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZLNKv2B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwRdxJ4D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746OP93400505
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 04:24:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SHS2UX0K5GDEaFe4JK3N/I55QqWmPf2vKnGS2X0UAVk=; b=NZLNKv2BYZF1H2qX
	J2vTQmFn/lC6tyzyq83ZYPz6+juykH79P6Eq1jC8ytMPHZl8L6zkZtUerBARo04x
	BAYFQNGf4LRNJXEbonSrVW8LPqx6QvxAwRKGNzzwjncabqKsjIhefBwpyKazhUkP
	IikvLtftofQWzoyJfV2zlgT65gUKZiyvelEQvLVpBdlcTUvEwygclVSZoYGc8wgg
	qj/qFQY8NvMgiLBnipNB14a+l72wrnc+kfD9puCrK5+KOfggJZsoMWB3ThLD8Jpl
	RgQ8IxreJwevm5MAL4JZuH+YRKXBFJf2J1eqsvVJ7gBzYEr8pMo9M7BPH43XrLYy
	9BRUPA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh5gnw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 04:24:22 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67ede41f776so559296d50.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 20:24:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617461; cv=none;
        d=google.com; s=arc-20260327;
        b=EkFsM57us6vE/9lB9VIO6gNjKhb40FmtdWux5GHjpQdTNoggLhmk7tI7JidTGkX2Kf
         cOyuSIPnO6K1KPLE5nTJgFWpQ7+wZJJTgAIbb400iJqQmTVgHhMDiF+CboIlsyripH9T
         CiE27gn35rVw+xkflJXaoiVoDXtRC3XYB+ofW8TbR6n5wSFHsgnJWiD5djekcC4qVE2W
         s6IE90a3CKSdr8HLhLKOW44il4Lk+pcGqav+dn+MK9604M/h4BKsKUGcSKatfQxglSOM
         WPS+wvSC/EtHIfKjmbJMCcej9SUyZ4WP87kxwpJ73p/AC0OTEyRJxzgC/hFUarbGL4mM
         CuOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SHS2UX0K5GDEaFe4JK3N/I55QqWmPf2vKnGS2X0UAVk=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=GYctobQP0G2DtuTQds5KTnEpuS1yizouy1u3ugVnwGpnXxf7Ll3SWhS3yBRLQd3Ek6
         pwMUQuz1aGhCQUSKvissiMcvVMXxNsrG2gQIsg9usBro5feIo+vGvkx5yaXIdY4tz1xe
         abydQEGuLCwStgGGqlMln4UZdovtmN1e+sfXRv1UuJVry/xEohs+N5PYRUe3yAUeHgKy
         t19dFl3ef4SsC8j30Zg0U/6KYVikxV766ZWFk+/EfMdKyU1EA/r5eWqyTWy1lJO23+mL
         CQ9O+1I9kAQp3rjXljrasm7lC1kBMH6Qi2LFLpcHPXIKUrYHxmHSAcFar1wHuW7wzUGR
         JCnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796617461; x=1797222261; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SHS2UX0K5GDEaFe4JK3N/I55QqWmPf2vKnGS2X0UAVk=;
        b=OwRdxJ4Db6mS7Dpjb16SFy3LUzeh8LvUQtepN0cmVzWW6S/idai8gL0x0HZkfMedg9
         29fM3+SJJ8o41MJeMQ9pTcJF1ixD+PDIkIMNzsoBoRHqmz0VTZUVku6gIcSwz0sx6IrA
         DuiBVolIxIZoLQ2wsH0hWvYhqZZ6nMNBERbFK6d5CLHtBMtdvZwZfJRSN9R2dU2Hwn0s
         LVG62di6gRyAKWms6Pz9yMZDcZkbUVXKHPMC0JJEDnZdGfaK9SeROTOIekh06lMqMYqr
         ROJnwuQcNnHD501ff3/fDEPJ+eJVI4ahZ5amM/KX2nzAooxLcgECCW6Ls/HJGE249L+z
         Bjtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617461; x=1797222261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHS2UX0K5GDEaFe4JK3N/I55QqWmPf2vKnGS2X0UAVk=;
        b=I8YzSYE6IGjg4T60cTp8K6oqPY4xFTuL0X+QQUhbTLXAM2UCCCA48hg0U77U5+s/Jq
         er+puhlH/+c8JV9eqF5APJ/08Bc69AhXEPudjWhn8xQziQeElVBxZiKKuI4QaZAAb35e
         gwkcJOiebzPuIX7vqLKgzd8fZaZLanVwVA8e12QAMLr3ewEkQV7l8kACwmc02r+6Qk52
         Ncx65u3psyFg5E9osnkrn3SQ9ClWTeBD3kWHmSCcl2nZczLFIR4Tv23kIL213JwHc5rs
         9oUVswJoQU/TvpktCxWoP97rWewOOabf46l73w3GU+HwWPBqyNBBdOE58Cb9XtG0N+WE
         zodg==
X-Gm-Message-State: AB4q+uG+NNxlhCJwrrifZ7jtNFDZ/lBFwSz3B8/ZKxk4LJJY606de+Ds
	o4y/kiRDzYNp+abTazsIQE1P3v34lpDHUdBFbME8W58mx6pXKu0brKM8ceXE12Ekx85d2iFe4a6
	4MUNnj45eVQCKObab912v0riY1eVaEGyq4EjfEwQm1jTidrrKQizKRViSeBdtm8JRyPRyKemIcf
	E83BkjmMMqMIlReYMXi6LE5i5eWji7qYSuOPuUYsTbo1n6VTeAPv2CFrDh
X-Gm-Gg: AZFdTZeOXZC6rNnBgMLSvUeL5otb7BPsuJiSVanye1O0/VI0jRUdTgE+nH/LDVjEWvy
	PdF6gpV8i7Ln44dOA04IWWB2WrkAE6M3ge7htfe2oMy+kh0Nw5P1GbJ1msr6kI1GbqAR9erZsXR
	adrvFauKgPUOqezZtGUU4AqZI5k+4QT1FZGeMh+pbHMS1gU43/GOeAxajC7A==
X-Received: by 2002:a05:690e:4003:b0:67d:afb8:3924 with SMTP id 956f58d0204a3-67f72435d28mr3752404d50.72.1796617461245;
        Sun, 06 Dec 2026 20:24:21 -0800 (PST)
X-Received: by 2002:a05:690e:4003:b0:67d:afb8:3924 with SMTP id
 956f58d0204a3-67f72435d28mr3752395d50.72.1796617460707; Sun, 06 Dec 2026
 20:24:20 -0800 (PST)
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
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-2-13c12a99383f@oss.qualcomm.com>
 <sashiko-outbox-249260@kernel.org>
In-Reply-To: <sashiko-outbox-249260@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:24:08 +0800
X-Gm-Features: Aa3M54o47BFAzCRDBLD1Cj9wPrdu1lqvhFSPYABvW_QzLLfz9icG_qaUDO8nv4g
Message-ID: <CAPTcHHQjJKtJ-piVWhUHyMSgpV8Lq3YSkhmgk+6tMdRdkQEA9A@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwOSBTYWx0ZWRfX5Dz7wIjCaKsj
 ILFkVeOK/FuM/AzSOokX6SPwlzsEG410pvN4TBdiUida7MMqJb/cNxEp/dbt02fkmsXF0IWwza6
 7jyqeVMeBty2S4PIlpPdI2odLA0lL5ouoPtSrtJAbKPTctEjT0KWZQRpl/Ek7fmtZCCbqNo6Uro
 Y2WM9VTZWBxFP31jkxJ494AAdyAVpO76GhLWhDFuxFbZGm2HtM6vDMsgxmQ1RLGnM/bC1Me3RsW
 wilZHwDDigdsOUf1pDgfEMk3a8vGUMpBIP6ZwYqBbdDWKN+3zH70icGYxSV4D75brRaji0s1xHl
 iK03k8O6ah/TkkHiUPucZFSE/EKOeZX+ZHi4uNoWtJtiwtdFnyJ+9Qxkm3crBnEB13P+bYWN/me
 eOjAW4DZOJVwlLTO/x/kQlVvVvkiuYIS7+3xfSIpvNwWdJkhGNQbkq6TfV7Kfr5q9CwMifYadXq
 W9vzL9IIi+4BxTh/VAw==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b1634f6 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8
 a=baCW5HNfAZaeXFNpeyQA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: DuwXD_hatsQafgePcYyO-zhSMlTsZ9_o
X-Proofpoint-GUID: DuwXD_hatsQafgePcYyO-zhSMlTsZ9_o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwOSBTYWx0ZWRfXwOGZrwy9CzJa
 TjdTnFff8SdlpEefaxgaUfc3ijRet/ZIzuyapx7oknPW812yTY5Qw8HUSBCxrtDBDpBiX7SSNpm
 yaP8e6FZzZMdBX/tZzlFyuTDXi1huow=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070009

> commit 13f6b8a719713c9b87d23ea33aed9c0b2e45236c
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout driver
>
> This commit adds an NVMEM layout driver for reading contiguous and
> non-contiguous Ethernet MAC addresses from Qualcomm QFPROM eFuse cells.
>
> > diff --git a/drivers/nvmem/layouts/qcom-eth-mac.c b/drivers/nvmem/layou=
ts/qcom-eth-mac.c
> > new file mode 100644
> > index 0000000000000..990b096a0a5f4
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eth-mac.c
>
> [ ... ]
>
> > +static int qcom_eth_mac_post_process(void *priv, const char *id, int i=
ndex,
> > +                                  unsigned int offset, void *buf, size=
_t bytes)
> > +{
> > +     struct qcom_eth_mac_priv *p =3D priv;
> > +     u8 *out =3D buf;
> > +     u32 out_idx =3D 0;
> > +     u8 *raw;
> > +     u32 i;
> > +
> > +     raw =3D kmemdup(buf, p->raw_len, GFP_KERNEL);
> > +     if (!raw)
> > +             return -ENOMEM;
> > +
> > +     memset(out, 0, bytes);
> > +
> > +     for (i =3D 0; i < p->raw_len && out_idx < bytes; i++) {
> > +             if (p->byte_mask & BIT(i))
> > +                     out[out_idx++] =3D raw[i];
> > +     }
> > +
> > +     kfree(raw);
>
> [Severity: Low]
> Does qcom_eth_mac_post_process() need to kmemdup() buf on every cell read=
?
> Since out_idx never exceeds i, the loop can compact in place with
> out[out_idx++] =3D out[i] and zero the tail with
> memset(out + out_idx, 0, bytes - out_idx), dropping both the allocation
> and the -ENOMEM path.
Yes, this is also safe. Will change it.
>
> [ ... ]
>
> > +             info.name   =3D child->name;
> > +             info.offset =3D reg[0];
> > +             info.bytes  =3D ETH_ALEN;
> > +             info.np     =3D of_node_get(child);
>
> [Severity: Medium]
> Can qcom_eth_mac_add_cells() handle cells whose reg[0] offset is not
> 4-byte aligned, such as a second contiguous 6-byte MAC cell at offset 0x6=
?
>
> qcom,qfprom sets stride =3D 4 and relies on qfprom_fixup_dt_cell_info(),
> which only runs via nvmem_add_cells_from_dt().  Because this driver calls
> nvmem_add_one_cell() directly, nvmem core rejects any unaligned reg[0]
> with -EINVAL and aborts layout registration.
>
> Aligning info.offset down to QCOM_QFPROM_WORD_SIZE and adjusting raw_len
> and byte_mask for the leading bytes would avoid this.
>
Agree, can directly reject if reg[0] is not QCOM_QFPROM_WORD_SIZE
aligned to avoid potential reading errors.

> > +
> > +             of_property_read_u32(child, "byte-mask", &byte_mask);
> > +
> > +             if (byte_mask) {
>
> [Severity: Low]
> Should the return value of of_property_read_u32() be checked here?
> Ignoring it treats a malformed byte-mask property (-ENODATA or -EOVERFLOW=
)
> or an explicit byte-mask =3D <0> the same as an absent property (-EINVAL)=
,
> silently reading contiguous eFuse bytes instead of failing probe.
>
Yes, better to check it.

> [ ... ]
>
> > +                     if (info.offset + raw_len > nvmem_dev_size(nvmem)=
) {
> > +                             dev_err(dev, "%pOF: offset %u + raw_len %=
u exceeds device size %zu\n",
> > +                                     child, info.offset, raw_len,
> > +                                     nvmem_dev_size(nvmem));
> > +                             of_node_put(info.np);
> > +                             ret =3D -EINVAL;
> > +                             goto out;
> > +                     }
>
> [Severity: Medium]
> Can info.offset + raw_len overflow 32-bit unsigned arithmetic and bypass
> the device-size bounds check?
>
> Both info.offset and raw_len are 32-bit, so the sum wraps modulo 2^32
> before promotion to size_t even on 64-bit systems (e.g. reg[0] =3D 0xffff=
fffc
> with raw_len =3D 8 wraps to 4).  The contiguous info.offset + info.raw_le=
n
> check below can also wrap on 32-bit architectures.
>
> Because neither nvmem_add_one_cell() nor qfprom_reg_read() checks against
> nvmem->size, a wrapped offset leads to out-of-bounds MMIO reads in
> qfprom_reg_read().  check_add_overflow() or size_add() avoids this.
>
yes, need to check.

> > +
> > +                     priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KER=
NEL);
> > +                     if (!priv) {
> > +                             of_node_put(info.np);
> > +                             ret =3D -ENOMEM;
> > +                             goto out;
> > +                     }
> > +
> > +                     priv->byte_mask        =3D byte_mask;
> > +                     priv->raw_len          =3D raw_len;
> > +                     priv->dev              =3D dev;
> > +                     info.raw_len           =3D raw_len;
> > +                     info.read_post_process =3D qcom_eth_mac_post_proc=
ess;
> > +                     info.priv              =3D priv;
>
> [Severity: High]
> Can qcom_eth_mac_post_process() hit a use-after-free on priv and
> priv->dev?
>
> priv is devm-allocated on &layout->dev and caches priv->dev =3D dev, but
> nvmem_add_one_cell() attaches it to nvmem->cells, which outlives
> layout->dev.  On driver unbind or rmmod, nvmem_layout_unregister() is a
> no-op that leaves cells in sysfs while devres_release_all() frees priv.
>
> Any later read of the sysfs cell file then runs
> qcom_eth_mac_post_process() on freed priv, passing stale p->raw_len to
> kmemdup() and freed p->dev to dev_dbg().  Partial probe failure in
> qcom_eth_mac_add_cells() exposes earlier cells with freed priv as well.
>
Theoretically it is possible, depends on who lives longer, cells or
layouts. To avoid such risk, allocate priv against nvmem parent so
priv outlives layout unbind, same lifecycle as cells, as long as cells
exist, the priv will not be released.
> [ ... ]
>
> > +             /*
> > +              * Mark the cell fwnode as not-a-device so fw_devlink sto=
ps
> > +              * blocking ethernet on this supplier link.  Must be call=
ed
> > +              * after nvmem_add_one_cell() so the fwnode exists.
> > +              * fw_devlink_refresh_fwnode() cannot be used here becaus=
e the
> > +              * efuse device is still in probe and not yet DL_DEV_DRIV=
ER_BOUND.
> > +              */
> > +             fw_devlink_purge_absent_suppliers(of_fwnode_handle(child)=
);
>
> [Severity: Medium]
> Does calling fw_devlink_purge_absent_suppliers() here break managed
> device links between layout->dev and its Ethernet consumers?
>
> fw_devlink_purge_absent_suppliers() deletes consumer fwnode links on each
> cell before device_links_driver_bound(&layout->dev) can adopt them via
> fw_devlink_pickup_dangling_consumers().  Without those managed links,
> unbind, suspend/resume, and shutdown ordering for consumers is lost.
>
> Purging links mid-loop while layout->dev.driver is already set also lets
> consumers of earlier cells probe before remaining cells are added, and
> leaves those cell fwnodes permanently mutated if a later iteration fails.
>
Move the fw_devlink_purge_absent_suppliers out of the for loop is better.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
