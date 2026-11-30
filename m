Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022977;
	b=DmPaQm3A059bB0iPYH8f48CNPb7M0L4gdWNOw5zcRol7sb1pF4upaBVCj/WHd6H+iPc0
	 H7oA6NpVk3Pe1O58SEz570GYGROTfI0IsWxgZJr6KBj4fBxxvMVitkhG+9DquNaDtmIoy
	 bmVJj5XfP5Y7S0TJiIpOVDYI0Ap1wxtrCUmkO2LyLwoMo8rccLiIfqzoeOMJbAGiECpM1
	 pML4+nfnpdvZZzDpkRQgVfe1ZSUdLQ+Hmo55iTeIRFUXpG70zmgTisGwOJ+HOJ7KCjZ5M
	 lSJi/w/ookCjxfW6W7LdGgMFm6rcMgiF3Cn8E1MeFNmmkJnxC5GFRtktm4hie17UKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
	b=qUqPlYXkGVts7rvdystD9rysZPHns892h/FoAkTha+2RXyzaW5AbESWH9/Makk8wZ/OO
	 hWbpDdsY2P0mcDk1nTe9PeiZb28CS+zlA8XIQDEpOsdeEi+wbjUN+bd46ddOtCgLAu8XC
	 Amk3vlU5L/FI0Cijg+eJqn9Aa1+BQhtFvnSzbdXjfUwdj0yXNCLPrRuAAk2JZ0mfKG7am
	 hOjLJ3hYPdjy8CHbCk4aWpbRVeDqLA4aW/KrxO5i/yx/kGoqM2MBd5dvKZcPwg1tXDdPk
	 4WD4Yo0gYnJoGDc4igeHAwupnsjlt3oJfsYuFcK/WxmTfzf1dJC/A1Saafug34oVJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kei6jyZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U4WgIVWg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4F3606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 07:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kei6jyZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U4WgIVWg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhL8787200
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 07:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=; b=kei6jyZ7vggChH/f
	jd4BA2OvhCcqX/A72Ij8BxHalyNN1dkgmsE7rNaBeeeoyhBWz90btb6EHG9ldOh0
	wVkNJGVrdLBHVhYlx8td4k9ylNkgucQC3pyYpTfokyMijK5zyehHfBCwIaiZg4WN
	1+n4T89D4U0Gyi+fW/m7uXzm3JURUTIhj4n0+Q0XkpNR2ytH4e6y2uvsfv+5PFt+
	WIfiQ7cxud6NiOe79P7gntwK/RU5XAbwtwCsfpxadmySxgQw0b+p+R2E9mtj9bzP
	cE+ElMzzKPrwvgFv4HVQ8vGk29XaVHW9Zh9HmoBVWhxe+iLmsqY5oEbNFD2nq7eJ
	yruZxQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cy8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 07:16:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso7641552a91.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 23:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022975; x=1796627775; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
        b=U4WgIVWgpFtlX6510520kzKOmUkg4ZTFF/qI+ARifXYCwwWcubhTxputDlVGgPmDVK
         swv84pr84LQ0EH9I6SmKbsa69IthCBMNbPPnV3sbTf5liiUdNZU4DLqX9hmBIpFOx4oV
         HjqtdTt/f6P+eWUI2QD2H/DBI16e3M2Y0YKYruCXmLoWSmFTEGhtGzHM7r2pot95XeEh
         Cf075tyXOUJ74CEbdi1fpxh08NbDkDYb/tTP/vnm38Xhz1cqu/Zkvgia3qf8nKTS0zez
         Z9GH2wBomFVkJvMOm/KFsPHMneIhGHFZrhq6dIl0Wu3IX6G891/irmHlIqhZuomWm9Oz
         ZjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022975; x=1796627775;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
        b=Os4qo6XXijvuxGrpYlsCzsyGIYWh1L51vwejLtYCTirNK0XJRph3fynhSndqunM1h8
         TotlTOpRYW0zFYLPmDl8AcB2Ie6ySDIf9IbNeaL7vz8Vf3mNvGtgnozZDhyPuisiKn1u
         vj8zyyDUFXWCXpDfjuZGsLAm2cUsCARiem1GRFBISgHZRKjo2DOx8ebbvEtl3UGMYzsD
         RontxBFEDFu29GYn66Lhc/73gSWs9NqqEKN39LfHYoIyDd+drDo5L/UjO0hNLjJ/qg0D
         ozDCmkN8/NLbeRiExmAxkN0a8Vnbh73Dmm8dqP/bCl/b1AEwIEDhOpzMDP+bYxvzJcl1
         MEzA==
X-Gm-Message-State: APuU4Z/twma31Hx5200aTrjM0SclOT78Ifrn4uddK+y/9Wkqxa7Xaazl
	f4A3EJrMSaSr7z3SFgctOo1MvavCxcBfYl7Vjv7M6VY32GurPuWG5zgZpbwupzIPwEiO4bvSFlk
	Zi0yOTff0c+C5xjZqMQOcZ19hiEdK23x5hGgxbj6exG3W7PIFAQU7P0+IuEpTnPyr0/KOtNQNVd
	iRnbE=
X-Gm-Gg: AZFdTZcvGqcEWhkkr04pp7OUffxHJ+nq8mCJ29y1EDeqG7vdqmdrxnOYjdwP3GzAkOS
	MzS95KJVPgbvure4Ld6ZGCkGIK54yRMonFVx2g3JG9v7JP+V7O5425NUd0+93HGz6y3HcH6VrSB
	+xvoVtFAjL/tu4neLWHRa7dPBKE2fA0mZV+hZ6q4Yg0v/NqXHJeNbdWCfc9PlbO5hWN/U5fHG7n
	KKAWoxeJU4YH2NWl1KvLYkR9BvMZOs3RUmC/V81wDAx5LXX0lyW0M0pTHlFRynaEjATFqJ8hjyE
	5BpcIvzuT6SRrXu+LlQadmgekzU8nhhM4jyBnGl/d7tnM5EVg2BKthYbQBM8kIUkWFAcRiusSzE
	wYv2uZKRH0uwj+DVQhiS1cz6UJjoueeoEKCYJ0dF5IFHTN2pGDsIdiT0yCzRapX7k7YLNZ3k6fR
	lYgW9P
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr32404863a91.13.1796022975174;
        Sun, 29 Nov 2026 23:16:15 -0800 (PST)
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr32404840a91.13.1796022974676;
        Sun, 29 Nov 2026 23:16:14 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm35644554a91.14.2026.11.29.23.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:16:14 -0800 (PST)
Message-ID: <d98707c8-1096-4d76-b204-d225441c2d8b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:46:11 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
 <sashiko-outbox-212822@kernel.org>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-212822@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3LTTiwE92celaPBAqygbU25U3bVD1MhO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXzIyxQ0oDapGS
 MjdgDriZbw3HGWwB+SgbqlbDCeY7Py+6Pd+yNIYD5vW3tUlLYUg0C2TVvSvzYkCyg2fJ2GYSWFW
 y87jKMsaKxXmTpcin+xDQiepyUIB0oc=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d22c0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8RXn9NeHe1Km75BPpvgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX3ttfTk9U+U5x
 uxmjrcAEYONgabVPJXZDB67j9cFSIe0GdLSYpWYVLgIZEWKe2UF4ruymxubkh8a+lxjOK8qopHD
 Tgz3Gxf6/gUNNFxGF6a3H9Q27ZP+9SLIE1y/sTgv1pYi0mDxFlY7IaKn5ZpE0lDyolGazIwu5QZ
 qHnzLp9twS9Rd96+AOO4UCx23aUhQ5V5Q3f7Xi5GcDgb/7CdaT4kQXltejpq1PazH8Bv3HoreCI
 8szWV2hKDXb4Ciije3hqV2d02yjOXqLlehkpJrJ3aTzny/YFyoWPOx9CxYapiC3af/LIQ4beKDQ
 L/MbosRs1TBUK2gqgRUWO7c+4AatTi70z+bvXAsue1vPZv1BFRJFiYLi7bTVGk67n338Hkjs+jm
 Gv1BcjjHS1s29AZp/s2IzR6m1efBKhA0waVMTV49XNY2IYmA5/65v5LYL6EeYMWa7OK+3TnGZ7z
 ZuNEg3lB3LwIM3ridUw==
X-Proofpoint-GUID: 3LTTiwE92celaPBAqygbU25U3bVD1MhO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1011 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300028



On 11/13/2026 6:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: unresolved remoteproc_soccp target in
>    nord-embedded-el2.dtso
> - [High] arm64: dts: qcom: remoteproc_adsp iommus conflicts with
>    early_boot attach
> - [Medium] arm64: dts: qcom: remoteproc_soccp iommus exceeds PAS binding
>    maxItems
> --
> 
> commit 7c3911549648c2c9a04bb237b67646f8107b1680
> Author: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
> 
> This commit adds the nord-embedded-el2.dtso overlay to define IOMMU
> streams for the ADSP, CDSP, and SoCCP remoteprocs when booting Nord
> boards at EL2, and builds -el2.dtb variants for nord-ride-embedded and
> nord-rrd.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
>> new file mode 100644
>> index 0000000000000..50c5057f6683a
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
>> @@ -0,0 +1,32 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +/plugin/;
>> +
>> +&remoteproc_adsp {
>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
>> +};
> 
> [Severity: High]
> Does adding iommus to remoteproc_adsp break ADSP bringup when booting at
> EL2?


   The remoteproc_soccp label is added by "[PATCH v4 0/3] arm64: dts: qcom:
   nord: Enable SoCCP remoteproc support", which is listed as a dependency.
   With that series applied, the overlay applies cleanly.



> 
> In drivers/remoteproc/qcom_q6v5_pas.c, nord_adsp_resource sets
> .early_boot = true, so qcom_pas_probe() sets pas->rproc->state to
> RPROC_DETACHED and rproc_boot() calls rproc_attach() instead of
> rproc_fw_boot().  Because rproc->has_iommu is now true, rproc_attach() ->
> rproc_enable_iommu() attaches an empty IOMMU paging domain to stream
> 0x09e0, while qcom_pas_attach() never calls qcom_pas_map_carveout(),
> causing immediate SMMU translation faults if the bootloader started ADSP.
> If ADSP was not pre-started, qcom_pas_attach() resets state to
> RPROC_OFFLINE and returns -EINVAL, and rproc_boot() exits without falling
> back to rproc_fw_boot().
> 
>> +
>> +&remoteproc_cdsp0 {
>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp1 {
>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp2 {
>> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp3 {
>> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
>> +};
>> +
>> +&remoteproc_soccp {
>> +	iommus = <&apps_smmu_0 0x1960 0x5>,
>> +		 <&apps_smmu_0 0x1966 0x0>;
>> +};
> 
> [Severity: High]
> Does targeting &remoteproc_soccp break the dtbs build when
> CONFIG_ARCH_QCOM is enabled?
> 

   The ADSP is moved to RPROC_DETACHED only when early_boot is set and
   qcom_pas_is_running() returns true. Otherwise it boots through
   rproc_fw_boot(), which maps the carveout, so the "-EINVAL with no
   fallback" case does not happen. On EL2 boot the ADSP is not started
   before Linux, so the attach path is not taken. I will make this clear
   in the commit message in v2.


> Neither nord.dtsi, nord-embedded.dtsi, nord-ride-embedded.dts, nor
> nord-rrd.dts defines a remoteproc_soccp label yet.  When Makefile builds
> nord-ride-embedded-el2.dtb and nord-rrd-el2.dtb, fdtoverlay fails in
> overlay_fixup_phandle() with -FDT_ERR_NOTFOUND because remoteproc_soccp
> is missing from /__symbols__ in the base DTBs.
> 
> [Severity: Medium]
> Does specifying two iommus entries on remoteproc_soccp violate the PAS
> Devicetree binding and driver expectations?
> 

   This is handled by the dependency "[PATCH RFC 0/2] Add binding and fix
   SoCCP carveout for booting Nord devices at EL2". It allows two iommus
   entries for SoCCP and maps the carveout with IOMMU_PRIV. The NordSoCCP
   match entry comes from "[PATCH v2 0/2] Add binding and driver for Nord
   SoCCP".

> Documentation/devicetree/bindings/remoteproc/qcom,pas-common.yaml
> restricts iommus to maxItems: 1, which causes dtbs_check to fail.  In
> addition, qcom_q6v5_pas has no Nord SoCCP match entry yet, and
> qcom_pas_map_carveout() maps carveouts with IOMMU_READ | IOMMU_WRITE
> without the IOMMU_PRIV flag needed for the privileged SoCCP stream.
> 


   Thanks,
   Anurag
