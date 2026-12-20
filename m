Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773670;
	b=oR01W7tB8okD+rlS5CgpY4fU/guAoSetx85wRF5XcMVjEtDuh9RPc/OPcG9/VLWkjhQO
	 TH+3BiuxEgDymdzv1ws+Y8Zh2fG+2WyTaS8/dpF3IObUvzH8lcVTKOZvZws8hFK8Wb9dQ
	 hy63eoyMC8ejxWi1qd2GEyGMuVKjvZWjsoeqHMRZWZ9P62f+Joh9Ndgn2R8t0g0kCYh+8
	 73oHtCYyXx1mpdiZjTvneBA3oafahWQglu61K2nCLCmd39Z4sQ9pUGKax+qxBX1Dt24SE
	 IrGHwRhtr0/endP4CAOIu/D8m1CNLhGK+IMVe39xNv5zM5EcpY14T0gaOlRZIF2gWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
	b=v9/TrXz6j4rfgvn6f3q1CVQj0BxdB6+LJhwXO2g8xE2DPn3YHevf0PGFYMTAodLsRCRJ
	 UmeU76KG9zX+jRQJHvJa6+0RLDKXjnXquBIcSJvT8R7K88Ny8c0jlcw2lt1Mhg9/qHJQw
	 VSoBP/ESqDdjLucMxmQst6EGL/m8eXa227kkd/F/fu/9LKSETOsYqN3Q2isHVl5sjwmUt
	 EJZUYBz1dc15YqjkzskLaSjzxZaZGKPidn6tvaZsPGL7LjMquIZK0s3B/qqGYAKZJwiJN
	 AaQbikJCsS1IG7EJv2SyRNm2RdXWM/MmGoqa8pPNGvNtcRFuysdGqRT1Uv81nBWM5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHB+2qMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivIwVoTB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7335C606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7335C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHB+2qMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivIwVoTB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9oooX3806146
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=; b=FHB+2qMQuyCScqHO
	K2h0Izk6msYFU8MZ9nWfgEAL+M1esYjkoQSlrAqpX4ws6CouNvrJpzFJYjTupq0f
	6roD4fJGQoblRKRnTT9QieX+90s/AGR1yMoNNaYOjs6KujPav9Yrahu6Tv2FVJIW
	dMGwu9ymAqQALK5eIlDs7epHjR74Riysf+obmRjj8ylWK5HG2bFsYkD4vPg5KoRx
	aHfqSpB63u9hPLAePdQAerf0/uj5ZP+SgGnH69HfQzmhcyJfLuDSnAcrXbQh+pIM
	+bzHOdctZrnNRb33cJA+kICl5sjdscPbTfehYf7DR4dA6m2h8fyUSj0DoIgzgdsp
	j7xDqQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrub7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:34:29 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7ed723a6eso43963047b3.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 05:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773668; x=1798378468; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
        b=ivIwVoTBDu0otoVzt1H1/0OvYwxv3UOgf3873TrrVC0ndy2IM16+VGI13PzYXMM7Aw
         Q+G5TMruypQhXq6NGy/RSd2apND380mYjhhytXA6miGOwKoTmJvoA9M1MbpNIz0+XF0u
         USwY0eXY0xKz37TGmmzgN0KrnDl4zqBKRtYc0+nTxgcy0XBrYws+F7l9enQROl3AnprJ
         xC1Q8s/6tQwr51o4KbmY88sYqatHpk7DXLq6l9b8OsCy2oF+OudJTxmkYzzLuMTXdlAs
         zfnDnWuGZ5xUN+1NDNCgavGmrPnMNPYEt9+MLN8TeAJ1Xy2K0gkNyHX98rN0kPGcAjL1
         vgkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773668; x=1798378468;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
        b=NwF45aDFqzt5OcjQDynM4964gOgN72PNiGSTe4GWP9MaZUMuOQUkGQl+8eF3HgqpdY
         uktYussSGOCHMzJCB5+iDCkxVgm2CGJduJfT8LJb3VgKzLWbos5Txy2+mI4P6u7Arkt0
         EpDy50+7k8qGMp9udlFCqLJ6GaB0aKHcrXxiaNLfNtWCc09yANkzolZjuVPLv05zDFas
         1sWK8ypx+CyqA71uM+kRCWRMPs8XHz7wJoBx0TBaU3PneBTyvh3N18IviJC0BbvWRo+s
         0JS/H1kDX3V2N/j0xPaeutWBXOqCNEaRFNmSc3gFvj+ltvGSWQRQzAocwzgWPaVmynnE
         XWdw==
X-Forwarded-Encrypted: i=1; AL+hErEiB8Bw5eXHCRduFuI1BzEf/KYtTRMdTrWQ2VVhOvlFsICgiwjH1XqY/Bx/TRMA3Ot+bjhMqUTNFFjhUD+WCWA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnklcEzgAoGF7/cHldgdPmKRTvofWNhNih81ingBVtmkNtWMDz
	zLpTLYz/KxQor2GAPn2Ab4/zmbC9jk4qDWXxrr17sBbZV/FIlphDHgsAivXwXEOgS9z5J1fugeU
	IFfjgXiNpNzutD0eojiG98d8evlqmXtsE+80WQYJhafyUp+wAc/OwkzxLjRQgVNXYkTHUEPM=
X-Gm-Gg: AZFdTZfrsrfzIExTV9Cjz7YKzYsejY+VUa5BN4Gw0xZJWmyfXgLJugbeSIAXLMwWyQC
	clOBSGMpOM8J6UKteRnSQa97xh8S+/Qz2MUEsxE1H9omuky+yPUKlvQYpeJv8XdnN0Qb+nkZ6Gt
	9IHiJuv1zbMAjmsRUTcs64kisyra25DCe0sQKfQpjHJu7ofjWcjBQyrjeWzuVOOxfmXSdu42/ct
	/OKa4bqq3Cpixg9huipvyrtiMmV6XCoNKOKDeATwKNiWiNsxrMZnUwMwbiYqVMXmg2B0a+xbR+1
	A8OuMHU8sUc10yDHE9JZ4Y+uT56dpz3TRUcydQgcQjmKnFaWFV/HY5fmJb3kwZPZEFXuW0nFqeq
	/P352pP/VOoVD4stgK1tGMTh1x2rWB6HD+X9nI44nFsCMgC+b64obsYrz7oxDBL3QLDNDQpDKum
	RkpUn5HQWdKS0fB8IhC9JO
X-Received: by 2002:a05:690c:c0d4:b0:8b5:104f:a613 with SMTP id 00721157ae682-8b8e33ddd2emr10841837b3.65.1797773668275;
        Sun, 20 Dec 2026 05:34:28 -0800 (PST)
X-Received: by 2002:a05:690c:c0d4:b0:8b5:104f:a613 with SMTP id 00721157ae682-8b8e33ddd2emr10841777b3.65.1797773667643;
        Sun, 20 Dec 2026 05:34:27 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm21003257b3.23.2026.12.20.05.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:34:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:34:22 -0500
Message-ID: <1cbd9d7859c5af3d6e9f1a391616e524.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
In-Reply-To: <sashiko-outbox-280345@kernel.org>
References: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
 <sashiko-outbox-280345@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzOSBTYWx0ZWRfX/f5IpJw2EC+0
 MpahqA7oYCGc3MPWJSogbU8RKIhmYLWjWVzLWF/W1UWnLZ+b6PsD0pZwjPtUGKJlmQyxtPzP1gu
 9jw4R1eNwOlKcv2s0j0XshIiNRiGULRh6CIMSW0Rr9wSdFfeYvMiaTY50/0sygh0uDHEPnvI/Ja
 ZjD62tQjWCwhNPBi2APyNLnpA2yfDyTqKAUjNq4qHRWbI/2UFGe6kou+lY0JLs68lhYmgegFo+t
 3vhfOPSVOjFPF65gPaEcKZENzpLxIRzLGDnnzoSjgTh42OExqY2zPqV56akzNp55avygniN4Zef
 +mvUK2TVEjbK1rIRIPGv2pUWVHpn/M8LH7gynPqWzCKR2kul4M4A5xcmK6Hrh2xHqrc9I65r1s4
 TzeStD7pOXuOz0JB0dXGGDMSTJ1i97gD5dIpygkWIDO0GfzqcIlKFcRhtBjV8Qczp3a/Rae7XDX
 VN93TPPIV5kSZf6eh1w==
X-Proofpoint-GUID: BdYqq6kau0TkpQ6x8FCGgn4AYKOGyiZU
X-Proofpoint-ORIG-GUID: BdYqq6kau0TkpQ6x8FCGgn4AYKOGyiZU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzOSBTYWx0ZWRfX7IWB/iVjD0Qf
 r5iCIaZQhCHqm0Eo0Y4RFT5+qQ2JZFrgOey4zFHu7FfqBFQgutaCf7acEBO3LeNJ3asvtZT9EfQ
 qM6tW0tlgvkNAd2jB6x3AssdQs4qLx8=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b27d965 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=sEIGDQuvwczmMGLYZVQA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1011 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200039

On Sun, 20 Dec 2026 12:30:17 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This fixes the boot-time ACLINT SSWI probe failure introduced when the
> aclint_mswi and aclint_sswi nodes were added without a status property
> alongside the IMSIC nodes.  Should this include:
>
>   Fixes: cc6371a7f519 ("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT nodes")

Makes sense, the nodes and the K3 match in the SSWI driver both
arrived in v7.4-rc1:

Fixes: cc6371a7f519 ("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT nodes")

Yixun, could you add the tag when applying? I will add it myself
if there is a v3.

Guodong
