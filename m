Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627629;
	b=aGwCeh7hVRROCCl3PEVqnb8t039pTGmhJVNaaRf6pZ6Z/2J5drwxBApxS0syDzjSdgu6
	 o3dokapFmGTiUa7UoqjNHxn03rXYrviG3nb6s+9aeK07pVhxgYGx5zhfgFlaFyse/vNdh
	 skslqiXcIahUfMk3/zhPE+m2MoMaAQypsx5UBxMqmEP/oOVZHQ9aZUPOb0SEFFvhWm6E1
	 oPKZ0mmv+PgOCH0JY7SWYjpR+IoQBD29ocMgQ7p0ANZ0gy7gTzvzo6b27XR037w4GZsWr
	 2kqlbcrfAgYVpVk7v9n9htaUeTxr7KuMLZvtdhvfORstkii2+WH2+JAxzIrIp9SVCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8sMfVWIxhUXJH9Xy/C+5XTESJLC7SGpFD0mQdO/5iP0=;
	b=Z3xC6ktsBbJslFjrvccvo6yiZuh6aTOD5KgRvX8JQuNYEwkk/gNWrnoMGxmhL6HvEeJd
	 OxcWH33uxV8r0wkIV3Z5y5G+8iWWJvqqhKpSMyC4R/hvoeTx7Jdy21PvWkbGhGvrWuPVI
	 VGRsDk9425q0JmyQgqlcbQD7kjsJLATI5NRlMelUG7pVGy99g1JRVvcH8gqdWOEn1288V
	 HabMC+rsoMaF15yBmR+pZ+hjUIa8ouiEcixId/VrF2SDarfNvemS3cTXmav5ErvJI/Td7
	 J0NTOBS16jAo0p6Ot2odqyXw3RUwRC8CgqlyWOC+/kQz8na03T1IDHeN3K3AwanDXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jmHXDlxt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzZ9NdwI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538DC606A334
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jmHXDlxt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzZ9NdwI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0UW2839653
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 07:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8sMfVWIxhUXJH9Xy/C+5XTESJLC7SGpFD0mQdO/5iP0=; b=jmHXDlxtM7YkyNRN
	VW2/qR02ChOGaSZL7uNGpTyuYtwYeeQb4BlaGH6aD2m3xrO/zj43FCuqezQwQFQC
	INMJHxTvAAWy2esmwGVEImtdULyGva0OOOraiu7a0f0xwyYS1ieQ/iPGQKSq3+ri
	SCHzfY8Yf5OChgMMOIsWFLs62XJFyso2aGQ676kAOIT8nQ6ZRlnTPJN5DsCGQBqN
	Q8egnudtUYvh+HEQKxok5Q4qaBoviz2T8BLKUMZ+I68CUmIrzMSFe1JIc+aYMXcs
	yHFj4ZV6LTjmJGFaA9vC0fU9u54bE6XV/YzyGdDcyuyTMOBanoHhP21jHVterY7U
	xrW0Ww==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk564y6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 07:13:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so42929375ad.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 23:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796627627; x=1797232427; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sMfVWIxhUXJH9Xy/C+5XTESJLC7SGpFD0mQdO/5iP0=;
        b=BzZ9NdwICrcSWx1dWb2yXZq4cjKgKIbDVhDYIeugHM3+CHHIzYDxJ8zKiJ6MFq9NvF
         qMkR39U1rlDqO3jIpRlp7MRu7V1NpNkOrIOVdgv7xxHMxb62s1Ciur4N2ZkEpMDTEC3o
         R5iOVJFndvM/l7H6CFfNMidwbpT2/uRxQ69dfjY/kRuFrExQDqvCRF4gg45hXcqX6AkJ
         ji8s0agMwIEHIuu5kDyf7no51FSXRVsaaGg+CMTgF8SL3nOnLdcN7VKwtBCU0FAdLvgo
         sQxg3OHLHtgBGlxW4/HWgmCxOY1Q0PcuyodH64QzwNAhzzJzdo/thyIlBWdFRCVmhF8T
         G1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627627; x=1797232427;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sMfVWIxhUXJH9Xy/C+5XTESJLC7SGpFD0mQdO/5iP0=;
        b=eyioLtBsW/bP//7PgMsLddC+gPXMrPOwQHjKYX+DVggbSfLTlqBo1NQtEhEnwiujfC
         ez9aHyCdZ21EKdaOQW7qQx3BONFt3oMRNunURt1n/LToesVEJWMYFUGVw5VcQ4qzRH8A
         5U+S/jW4D5HvNm6xF/xjvVj9bMAVvQKkiDJXmEeSC2fF+n6+yuRHvBq5ecHR2QB+tXWq
         z5lhgoUv+ayIh9Z8yoIaa/IYfWJZA/DIPRG4P4qsSf4WohsH15j97Eetc5pqq7zUAazS
         phmf7jFUoARHjtt+R2SXd886f8xJx9p7cAujhmOuW8QSG8oTqOHIvpgPA88l97b31uoj
         L9mg==
X-Gm-Message-State: AB4q+uEQj3MH3JoWXV1NyPOQ9Tens+WmvaMJc3QmBigteIa6i1ZaCikr
	WqX1xtUk+aP6cNce5BTwgZyRpF2p7lJp0kUUue9QQfCjTQZDoeL/7cbx1hgRn117kiNhj7pDXuX
	ND5a805VA/Y9eWa5g7iW+FjPZsutgYpyer8OAn3o7rzzpbX8HfLlFbZLUvdJkrvGk3Npknrcq1a
	nFEiU=
X-Gm-Gg: AZFdTZcufWwtHGfTvFSsCuGeyKuOOkJcfHDypbFoTzPhdh9620HC69PK4e9Tp3YrFPr
	k1fdXR9XmxetMAXCtpIg70PPpHt7jPX1X4HN2S9RqJBGLj5qyygCfNZEO3glRaXGYlnc900GPU4
	i6+CX3KjEymFX3TBTUqHx+rVREHKU0EyPg91WFkyNQ+EFCZB/tBN+ipiFoFLVbLZKdxWLPRzAV1
	Hx/gSrdZ9LXxQFUJsKy1FQMTNZs9qm10vPXyQvmXS4GuCubds/8ZChtbA8GhgjBC89dLwZdnSDN
	ao4MJjpdrxWcxoUL0oj5kQ952ku0CEc6p1YQw4+K09w16geiMbsn9Rzq4QIReqL1mv7opulp6FW
	ieL1TrsQZbt0ZLUioX1UzE429q3WS5cR9ykvbNHuc984C85S6EnshqJNJNUgTGIVJ5Akt7zRvQW
	gtOKZKsNqIj2v18d7M94VBO+2Y9s7/R6aIzkUMqbNBO4REJ+Gf9ynC9fcPHr1f8s0L1HIsH8dOj
	w==
X-Received: by 2002:a17:902:dac9:b0:2ed:379:158d with SMTP id d9443c01a7336-2f1ba13a19dmr94324675ad.9.1796627626500;
        Sun, 06 Dec 2026 23:13:46 -0800 (PST)
X-Received: by 2002:a17:902:dac9:b0:2ed:379:158d with SMTP id d9443c01a7336-2f1ba13a19dmr94324545ad.9.1796627626047;
        Sun, 06 Dec 2026 23:13:46 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm45494395ad.58.2026.12.06.23.13.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:13:45 -0800 (PST)
Message-ID: <51a965ea-7bfe-4a25-9aa6-e455d6728efa@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:43:42 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
 <sashiko-outbox-240571@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-240571@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOCBTYWx0ZWRfXw1eS7BwXXhM5
 JAzWTxbIWwUM7gNxV0GABVyb8JotiDEaS+lWmPZEkp/TWqYZQs2ru8xx+LB7+VWwqaB9+Y3TvKV
 Y2yJZC4mQ+4NH3gs/pUAA9pn3u6Ukv0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b165cab cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zitRP-D0AAAA:8 a=tIWAzGrGmGkS0l6WECgA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-GUID: aTaVpeNm1ia2Y65Xwm3GZnqQ7V5yaEm8
X-Proofpoint-ORIG-GUID: aTaVpeNm1ia2Y65Xwm3GZnqQ7V5yaEm8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOCBTYWx0ZWRfX3+s7mMgwoHgT
 FfFIMtrPlZeINLqmDn19WKQRq9cklb3cCaVjnFpSeEURoDVbXGzBGeM8Umt2ioS7XFbIJUhdZrF
 /KZDDV0XWywrNZ1wHhp4sTxsS4hbCco9R1bcpov+F3aV/9b2jxtFpkm5uY4EWz0jLHmq1WTNh+G
 2YGOtn8mTO3Ymh8z8mrTPyB/Hghe6+EaIdyWK/Ha0X5Yty1wJen2lJznjMhwar/ke90poUxKp3g
 OJoQ3UOlahd7w5T5i58szhzmTEyLij0jbJbBTRoTTUEIZdPgmv2E1oeKqztMrDJ/OM9+HK09e9A
 5WIMT8ae4nu3ifirP3O3o6nL5VOaNAbyHC/w/PL5EG7f8T5Xtapf8ymESeV618q7js3ttVBqIZB
 jjiBom3RqQCaHMcwQgKEmR2Ha0Yj4jvZu0i6SHPFQGClMl1qrgdQpqZFue9x/bVb/Y7Tka9HYqz
 kaCIHV0DLHOQxboafmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070018

On 11/30/2026 12:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:

Thanks, I'll fix these in v5:

> - [High] arm64: dts: qcom: root compatible mismatch breaks
>    ssam_platform_hub_probe()

the driver match is fixed by a separate patch that is waiting for review 
[1]. I'll list it as a dependency in the cover letter.

https://lore.kernel.org/all/20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com/

> - [Medium] arm64: dts: qcom: re-added L4F0 regulator and stale CoB rail
>    overrides

will use the schematic names from fbd35c7b770a.

> - [Medium] arm64: dts: qcom: missing qcom,uefi-rtc-info property on
>    pmk8850_rtc

https://lore.kernel.org/all/awfZQEs2PmbPtcHM@hovoldconsulting.com/

> - [Low] arm64: dts: qcom: legacy RPMh regulator phandle and
>    regulator-name format

will drop them. I checked on the board that the rails come up at the CoB 
values.

> --
> 
> commit 25f14792a9751d8f7285b0da2eaf22af4fd33acf
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: Add Microsoft Surface Laptop 8th Edition
> 
> This commit adds the devicetree for the Mahua-based Microsoft Surface
> Laptop 8th Edition (13.8 inch).
> 
>> diff --git a/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
>> new file mode 100644
>> index 0000000000000..8bb96cc73ebaa
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
>> @@ -0,0 +1,965 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +/dts-v1/;
>> +
>> +#include "mahua.dtsi"
>> +
>> +#include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/input/gpio-keys.h>
>> +#include <dt-bindings/input/input.h>
>> +#include <dt-bindings/interrupt-controller/irq.h>
>> +#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>> +
>> +/ {
>> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
>> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";
> 
> [Severity: High]
> Does the root compatible string mismatch ssam_platform_hub_of_match in
> drivers/platform/surface/surface_aggregator_registry.c?
> 
> Commit e93536b1fcf7 ("platform/surface: aggregator_registry: Add Surface
> Laptop 8th Edition") added the match entry with the v1 compatible string
> "microsoft,surface-laptop-8-13in".  When ssam_platform_hub_probe() calls
> of_machine_get_match_data(ssam_platform_hub_of_match), it returns NULL
> for "microsoft,surface-laptop-8-13p8" and fails with -ENODEV, leaving the
> SAM keyboard, fan, and platform profile devices unregistered.
> 
> [ ... ]
> 
>> +&rpmh_vregs_b_e0 {
>> +	vreg_bob1_e0: bob1 {
>> +		regulator-name = "vreg_bob1_e0";
>> +		regulator-min-microvolt = <2200000>;
>> +		regulator-max-microvolt = <4224000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
>> +	};
>> +
>> +	vreg_bob2_e0: bob2 {
>> +		regulator-name = "vreg_bob2_e0";
>> +		regulator-min-microvolt = <2540000>;
>> +		regulator-max-microvolt = <3600000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
>> +	};
>> +
>> +	vreg_l2b_e0_2p9: ldo2 {
>> +		regulator-name = "vreg_l2b_e0_2p9";
>> +		regulator-min-microvolt = <1804000>;
>> +		regulator-max-microvolt = <2904000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +
>> +	vreg_l8b_e0_3p3: ldo8 {
>> +		regulator-name = "vreg_l8b_e0_3p3";
>> +		regulator-min-microvolt = <3304000>;
>> +		regulator-max-microvolt = <3304000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +
>> +	vreg_l9b_e0_2p9: ldo9 {
>> +		regulator-name = "vreg_l9b_e0_2p9";
>> +		regulator-min-microvolt = <2960000>;
>> +		regulator-max-microvolt = <2960000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +
>> +	vreg_l12b_e0_1p14: ldo12 {
>> +		regulator-name = "vreg_l12b_e0_1p14";
>> +		regulator-min-microvolt = <1144000>;
>> +		regulator-max-microvolt = <1144000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +
>> +	vreg_l17b_e0_2p4: ldo17 {
>> +		regulator-name = "vreg_l17b_e0_2p4";
>> +		regulator-min-microvolt = <2400000>;
>> +		regulator-max-microvolt = <2700000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +};
>> +
>> +&rpmh_vregs_f_e0 {
>> +	vreg_s7f_e0_1p32: smps7 {
>> +		regulator-name = "vreg_s7f_e0_1p32";
>> +		regulator-min-microvolt = <1320000>;
>> +		regulator-max-microvolt = <1352000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +
>> +	vreg_s8f_e0_0p95: smps8 {
>> +		regulator-name = "vreg_s8f_e0_0p95";
>> +		regulator-min-microvolt = <952000>;
>> +		regulator-max-microvolt = <1200000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
> 
> [Severity: Low]
> This isn't a bug, but the board-level RPMh regulators under
> rpmh_vregs_b_e0, rpmh_vregs_f_e0, and rpmh_vregs_f_e1 still use the old
> vreg_<rail>_e<idx>_<voltage> naming format instead of the schematic
> format (vreg_l2b0, vreg_l8b0, vreg_s7f0, etc.) unified in commit
> fbd35c7b770a ("arm64: dts: qcom: Unify Glymur/Mahua regulator handles").
> 
>> +	vreg_l4f_e0_0p3: ldo4 {
>> +		regulator-name = "vreg_l4f_e0_0p3";
>> +		regulator-min-microvolt = <1080000>;
>> +		regulator-max-microvolt = <1200000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +};
>> +
>> +&rpmh_vregs_f_e1 {
>> +	vreg_s7f_e1_0p3: smps7 {
>> +		regulator-name = "vreg_s7f_e1_0p3";
>> +		regulator-min-microvolt = <300000>;
>> +		regulator-max-microvolt = <1200000>;
>> +		regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
>> +	};
>> +};
>> +
>> +&vreg_l7b0 {
>> +	regulator-min-microvolt = <2790000>;
>> +	regulator-max-microvolt = <2792000>;
>> +};
>> +
>> +&vreg_l1c1 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
>> +
>> +&vreg_l2c1 {
>> +	regulator-min-microvolt = <1144000>;
>> +	regulator-max-microvolt = <1144000>;
>> +};
>> +
>> +&vreg_l3c1 {
>> +	regulator-min-microvolt = <890000>;
>> +	regulator-max-microvolt = <980000>;
>> +};
>> +
>> +&vreg_l4c1 {
>> +	regulator-min-microvolt = <720000>;
>> +	regulator-max-microvolt = <720000>;
>> +};
>> +
>> +&vreg_l2f0 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
>> +
>> +&vreg_l3f0 {
>> +	regulator-min-microvolt = <720000>;
>> +	regulator-max-microvolt = <720000>;
>> +};
>> +
>> +&vreg_s9f0 {
>> +	regulator-min-microvolt = <1900000>;
>> +	regulator-max-microvolt = <2000000>;
>> +};
>> +
>> +&vreg_l1h0 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
>> +
>> +&vreg_l2h0 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
>> +
>> +&vreg_l3h0 {
>> +	regulator-min-microvolt = <320000>;
>> +	regulator-max-microvolt = <2000000>;
>> +};
>> +
>> +&vreg_l4h0 {
>> +	regulator-min-microvolt = <1080000>;
>> +	regulator-max-microvolt = <1320000>;
>> +};
> 
> [Severity: Medium]
> Should ldo4 under rpmh_vregs_f_e0 and these 12 CoB rail overrides be
> dropped?
> 
> L4F0 is VDD_LPI_MX, which is controlled by RPMh as an ARC/RPMHPD power
> domain and was removed across Glymur/Mahua DTs in commit b7ff5f19bb27
> ("arm64: dts: qcom: glymur: Drop L4F0"); exposing it here as an unused
> VRM regulator allows regulator late cleanup to disable or misconfigure
> it.
> 
> In addition, the 12 overrides from vreg_l7b0 through vreg_l4h0 revert the
> consolidated on-SoC peripheral rail voltages in glymur-cob.dtsi back to
> the stale glymur-crd.dtsi values that commit 6fdce1f4a17b ("arm64: dts:
> qcom: Consolidate Glymur CoB power grid") replaced, causing
> qcom-rpmh-regulator to program lower voltages on these on-SoC USB/PCIe
> PHY, eUSB2 repeater, PLL, TCSR, and DDR/QFPROM rails at probe time.
> 
> [ ... ]
> 
>> +&pmk8850_rtc {
>> +	qcom,no-alarm;
>> +};
> 
> [Severity: Medium]
> Is qcom,uefi-rtc-info missing on pmk8850_rtc?
> 
> Commit d3daf22e99cd ("firmware: qcom: scm: Allow QSEECOM on Surface
> Laptop 8th Edition") enabled QSEECOM on this board to access the RTC
> offset stored in UEFI variables, and pmk8850.dtsi does not define an
> offset nvmem cell or qcom,uefi-rtc-info.  Without qcom,uefi-rtc-info
> here, pm8xxx_rtc_probe_offset() leaves rtc_dd->use_uefi unset, so RTC
> reads return the raw unadjusted PMIC counter and pm8xxx_rtc_set_time()
> fails with -ENODEV.
> 

