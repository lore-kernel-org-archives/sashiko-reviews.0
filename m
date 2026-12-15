Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303205;
	b=dPNL37mbHUTHoGg6DEXjL/AcMz/r8j5S0XkyNcZAKWxupBkAkJyMqpnII1CAwAfiSWsN
	 7NjNh02Yu/S5kUO6kDO61/+EkQ+pJBsbNRqi1nDpBLM/CKixd26EQu31aGSVs/XMiQeQD
	 I1/3rw4HP6xmbl/aE0B17B0J5Gr1Ewco0YSk9RAGs9sQ+aD5EMcMr/0HtyUnV7n68rvqD
	 z6SikfauGJFUCIEkUotvzjy/vJ1nVoD1mBKJVij/og0gPxQxuVCcV7dPqyngo5ppDM6yG
	 /FjnQbAZ8kT9znryoXImkqS1cerS6rLOn2wFnNHhmT0XHpXkJ/xNnk/l+vTdfCNt0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
	b=qakSvoGXZenpDyupk4RS32zfhd0Ht6RemIVTrOvF5jflJEoMpzGg7ogYVIPL1vRIIR/s
	 AwUU1sWPP7lPsypFPPnQL2onVmku1/7+5szF042DMnUIQ2rwhlGvpXs/jYplarqBl79o5
	 HcpPChjw89n4dwDQykxuXi8eTR+6uZSCKxezU76d8effTWcAuZm6iHDPcJD0c15jfPZ33
	 1NfjpaV35XcoT6dgoqxWtd56twCxasNwF6/X51KwoM7wGMsEYQPxMu+4gaOIO0b2ZJjgI
	 J00eqzjMB7sW1S5QiHqmKyOJ+hulW22mnckHkfMF1lemLwJ6y7azOc8Fwz4i2EQSbGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DozXQQK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+LzVf1j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6A8606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DozXQQK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+LzVf1j
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6SIX732698
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:53:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=DozXQQK64LfMgq5g
	2f6JNJCsJ9AHKefNdjxB1rd6bOpH2VEGQSn71e62i0keWsILnTUCrKpsNhkaEIg1
	YaQc7Gpo7bnallnvoV84mWQuWzqv7TWY/XC5s+R70yq9APh4VagvwGDSqkIQqz+5
	uSi9EGwKHGEJxSaIUYU3iCPmOP9vxFB+fe/zREM6Mspb4N4/OgZzOgXwxWRBsml6
	TzoaZ0ZwyjiN654QriatjfovLIchczNGiHJb2sPZSLiL75NkRNK0Gz8nar9+7NXu
	QhazEE0YgcRqwkVEBhwJpCT+wEP8N8Yp5fBiULZW66VPWDCh12Du7E3NjUBZuYtj
	xyscHA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kug2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:53:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso235512a91.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303203; x=1797908003; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=c+LzVf1jV/JD6UjSuK5uLtZu5rRUcVJszfyOhxac8ospIYPYQzEhtx9YvsZlv43Y9B
         yvPRW361cbEBc8zfI6jlEK/9Tr+S+Zb3t9v7hap/upZCxujhG8YOJdc4xXs/EELK3UJL
         16SRfkQOsllfXUdYQSWlaTu7OSnkfwIQekjUgdFrBv1rdw1DYOndqLSmxTfFvHfXQPd6
         VfZukVFcnroty0AhAK0Mx9x599OzXKm1PyqaKPYPREVTE9IvnmN8Al79/jFa7KImE+cj
         kXr2CgGpOVcVOixV5EbOrfm0dWqySXcFYxhcF2bH/3Guqf2zVomOq6taq49pK8jo5KYn
         tj2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303203; x=1797908003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=EoCclsfVDG6UMccIkryDO/AG2wqMHPuR55lomKvWLDUJ5S2yHbqVz0SfQ/HY/wPC3K
         vxAG/9HXp8mB7fiRrMU3KgXL3pIq563SHZFj8z3MWRKUdHfCDyDN+kvL2HVB6/dOMZiC
         O5iDCKdb3537gC5pJ7HVYDdWcHCcV+WKIf0JCbT0AomqtPpnjEshWTMfiiYDPPDo6+EZ
         PlrVj/yZ8LN/PDTQWgdgduZweD4HkIIbD0kbOtTUFvaubocarvemrjveOF/2Cl8AYcuE
         yh5ec1Ef076msstyRqKQ4lzzj0SBhntQNgWzURN34cXQYe4XTHXkLI0umiSLOyNLo3mu
         K1Tg==
X-Gm-Message-State: AB4q+uFa9sclgyU9tllzIH8+OZARo1UZlez4zJjotyO3YA3PEry+5xH+
	MsyX0EfzD/dbpsy4OGulTop6xbPRd8JeRQmaxivfgtdkKMneNHKiGXw0s/lWHOJA8Y795eghGQF
	SsQRoupVIwv5qxRzi/tUPR/u9wMF/KHPEgaYnQVGCLlYW227bEDtNWw3eiLN6pi51NkLM4YEAjC
	6caW0=
X-Gm-Gg: AZFdTZdaNFAbad+bg8NBtMWQdVk90i7hp9g4WsdDh9dFGQmoycPWjWUQUGuQpSJCleC
	8+KZdabrB9uLwtgi0iybqKchu3AAf+M2Jb5kv4DCOkXshZYWD5G22WVksF19TijSKJ+IkbcH8Nu
	+cbSA3D2XXxLLBtIzStBKUQJ2LuKAS87z4yoMMlhtuOQRXEh1dWauonKTZqsU8p1Hyz7ym6Fhmg
	o1EMqJ68uK+cQiNaD79hpyocDvTwh7XT+oBBDy7/kq78pS08NiZctZUZQKM5tC2hlv1JuZ6gvAJ
	IsS3vG93c1VWLlCTY3GgtDcDqLuZBfHrY2lFLq/NwI73cw9qCGc/Twy1V9UrkYyO6G0tdZkMo5B
	qTCSlh1fF3zKfB/g9V66GKMXU0/pDBlvK/dirWoXuAwuJVEgMEMxTVe2G2cOPeS+mvxdu5Gu0rI
	dVigBmLqwEKpIgaGJ4WHf+ULY=
X-Received: by 2002:a17:90b:1806:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b931359be4mr822703a91.16.1797303202952;
        Mon, 14 Dec 2026 18:53:22 -0800 (PST)
X-Received: by 2002:a17:90b:1806:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b931359be4mr822689a91.16.1797303202393;
        Mon, 14 Dec 2026 18:53:22 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm12731853a91.3.2026.12.14.18.53.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:53:21 -0800 (PST)
Message-ID: <e9286134-3f07-4928-aaed-23537cd11301@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:53:18 +0800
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
Subject: Re: [PATCH v5 7/7] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-7-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204889@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX4Hn6PZamU0js
 Sn8MDilv9U85DcMoh9Okh4UFdQNybtwxLn+648UX/5winO5BTl8VJfc2IVy3zyuoOoNhAPJYEKM
 gg8sqYb+dzz9bOgpcYRw5ehDWbIGTF2FgCLv3DNbrnq4sT7B8tDFvF/xiahUFqxd0U9XYAP9+/e
 aAS8nHvh9ddeab72tYWZ+nSKRLSIqjUInLznTYMd/BDOTaEL4xOlgVt/nE+2E/huoj5G9Ccf3U1
 b6qDvEvQXLnhum+LmR+neiR+Vxj/CWqjejV6xm5laeHwKksipaI70UWbveV/AEJBwm28MX+YeZU
 jsLrwADMyBTZ5sVeMTKld55hkSTNi+Ro/AFtwNA50gxUPKsgUcViPXVJvpaXxfnh89Dn8LOsUSP
 wByI722FsiwCAE2d95kvbk1knRn34OxAbTG+kzH4yAT0GwhhCtAj5sviH8JqA+/N8mhkPZDQq09
 KISh0W+26XWpx7WmWzg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20aba3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RBFpwuCq0pBYVnijJb0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: db-YYtUK7tHQvAnghGHqGkeUBnGCx_if
X-Proofpoint-ORIG-GUID: db-YYtUK7tHQvAnghGHqGkeUBnGCx_if
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX4YGgSLU5C2Qj
 Kzg3UJVQ5WYOlJOb9l9cv25lujmJLmNcdbols/1i3ZJ1sgvFJ++bAbWVOn/6t9949S5RUi27XiX
 t6jUi54STJStpCId/Axb2bqP6uOeq9g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011



On 11/9/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: nord: undocumented qcom,nord-l2-cache
>    compatible string
> --
> 

The v6 adds a dedicated Devicetree binding for "qcom,nord-l2-cache" 
before the Nord DTS patch. The binding documents the MMIO window and 
address translation and references the generic Arm MPAM MSC binding for 
the msc@0 child node.

The v6 DTS patch also moves reg and ranges immediately after compatible
in all three L2 cache nodes.

Thanks,
Yin


> commit 945c2648afac411c203b55a624505e915359df08
> Author: Yin Li <yin.li@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
> This commit moves the L2 cache nodes out of the CPU nodes to the root node
> and adds child MPAM MSC device nodes under each L2 cache.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index fdbe290350ddd..285c6a3e5cb7d 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> 
> [ ... ]
> 
>> @@ -907,6 +889,60 @@ dump_mem: mem-dump-region {
>>   		};
>>   	};
>>   
>> +	l2_0: cache@19870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x19870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x19870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_10000: cache@1a870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1a870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1a870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_20000: cache@1b870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1b870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1b870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
> 
> [Severity: Low]
> Is a Devicetree binding schema missing for "qcom,nord-l2-cache"?
> 
> "qcom,nord-l2-cache" is not documented under
> Documentation/devicetree/bindings/, and the generic schemas/cache.yaml in
> dtschema only matches const "cache" with additionalProperties: false, which
> rejects reg, ranges, #address-cells, #size-cells, and the child msc@0 node.
> As a result, both checkpatch.pl and make dtbs_check fail validation on the
> l2_0, l2_10000, and l2_20000 nodes.
> 
> Also, per Documentation/devicetree/bindings/dts-coding-style.rst, reg and
> ranges should be placed immediately after compatible, before cache-level,
> cache-unified, and cache-size.
> 

-- 
Thx and BRs,
Yin

