Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021750;
	b=HF6jF30EI8R6Mtr8nggtE3eslid0DaAEWVtZbQ6vpfI+8AJfz2vwxVz4Iq/OLEtch5Rc
	 NM8OVoFFp14ZSgXgRbiCGNddsf1vDhMr2h1wsXIOuLW7t11UPTfDKQjVcGJFLqhoXjj+5
	 FC0Ie3i1FFQUyPIummxW7f8t/vx9MeTeB1/UmxvyYw3Aek+NZ+WMwrpEHorVYt7HI9rXJ
	 RzV4ro/26HTTxQOZ8o+vKEYtUfLW/C74UJRxZr1A3F3AAhZplAMQu6VCtqtVckjNLDQzk
	 RXDNydrJ3vBUqBsWxXOtuLRfW+ftV+VlTzipYKS4vOwk4raT/Ul7qTNR7J+nIynAD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
	b=N1BoHSH94FqE53dpkcZ5o2PFKWWXpaYX58nIeUsKK1X6E9LWF8nAAI2D67pY+/UdceLS
	 u33ko1vWlMjA6Yq03t2jjp6B0DXBRHbriOmoapK9IpoOi2Xt3DTtFXxVWYoz8CBG+S9wm
	 wsI8G5tQM6YbZFB3tUF0lsVA9Fjaee7l8XcKhXazNlIpvWSSqHGjDoUis9LD6sSg0oIxL
	 9KCR78JGb658DFr02iOqyj0c1ZVu7n6vBZv+a08dcXyjYIXiDS+oBqB+fK2xHIsKng1LI
	 u2Eqd5pS7PgG+36T0JPMKN4XhEPC5txGAUVlguQXyVqe4aKU3xyRHMDvtaemNqJNqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iaoNCnwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZosASfnN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46299606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 06:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46299606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iaoNCnwN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZosASfnN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHda2653263
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 06:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=; b=iaoNCnwNTtXqzgDF
	mjm3mE2QtS918u/DANgpDLd+aFtkQJK+14YO9COd3PutqqGIrBiNHRI6cRZqM+3G
	ynoVNADbhmc5wd8GcO0DT66y37qSPrHiR0vIKDM+AqOI813pTEk1ezfvRLm7LJmV
	HV3ltkCuv6JleLWC/xtqo8PExx526aliq0ym+B83Qg2aqcsF9ESfir7ERlp/Le2I
	RjVVNC89a3+DBHJlwarAuWMR2cUcwaPM1OZYtJxkyRnRYAAIHJ6UjqvM92tPUGE+
	yk0wdZOUV75IISExIHBn7pZo4x6xRD4NDEb3Tdi9nqwGoaUmbb1DHZJ/6m6oSjVf
	kuvorg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenbr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 06:55:49 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so8959971b3a.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 22:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021748; x=1796626548; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
        b=ZosASfnN4kWKIZFA2tJOVTZXrIZuNDed/a1KhAX7Q1fAdMveya/R3Ex77QapZXOP3H
         yNjyRYE50NLwrpy6MH44hkI2lAtMae5ry84vZYj6VTzZoaUoCbKBa6q2L7upMt6aFtGq
         4Bl+BN6ArOCDUNhiQc65rVJah9M/b9UW4rw6B8OE8yfXoUcwUkt6XcgkX5GoIuhtRD7/
         ogFYCruYRwLr7UzCb7ffCjYV3lQWss6XJjz0bDrRmpWRD6LoNzxOV7NaIc3PYKF5y9IR
         sa2AAw6b2CxrDx9xrqA1Gt0qqpKdrCt/1nGPezl9O8/3mP/XhO7dmfkvP4ZwioLiWLhN
         Gk2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021748; x=1796626548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fejq0GqhsyhNCSBr3Fwsa6hCnIuqKn6ZjA96f+kyQ5Y=;
        b=NtQRVAPF2plzoOKxaRttaBEt3JaZo9Vb6nZtnyEdLr8/pSI1LNnGdiGkubtn1PCros
         Un5kn1Oc2nSZfscpam8oom+uJ1z1F3qHOtyPBNvastswtl+z9+u+sytG0AJ+g7Ke9ruU
         Q0ufiii0Pbpf1k/4v+uEnsEzPfIGiXfJAgk6BgUzU1HN5DwDTLWi6TqSjB2jBJUSsmLK
         cVY/tz6LMg/Q2xb3BCxPg3t7iYrNCUXTHiQPs+zKkqMlUKniI9ALCrmsPZYBTceeLIra
         Wbz76cSqBhIQtTDb7yiR0RSFcAdL9YAbvwU4YkWbQqticocEhXz5yf0s+RPPdGX7l4FJ
         hgkg==
X-Gm-Message-State: APuU4Z+KEI2T28s9dGdx0Hz46TuxEuYAt8MeWADhnI5QfkTvPJBL/sSD
	nYe6aMXesbDWJyJsXfn9/fqteL2oYt1Rnt7TEWVYGSg2iS/+Yk0nitPyUCaeTc8EfkQzGRWbs5U
	I1VZ+RqG9MeCx4JJYJ59AreoAIlIiR47VWDV5NZd6WIToQpkjnjl1dekJ08ERZOHEjW+mwXb1Ur
	YgCCA=
X-Gm-Gg: AZFdTZewR4VQPz2JmbGZ+SH62dvJOcGWyIcpkIA0vl0fzFfeWNRC70PuwnkviKAu0dx
	GiTLP/0aMUA/6RzEpfoCK1I45oRnRaIrvTq8DTgSPnaB9l5OWLnCFIIEjXXLLiYQnqJDKl1oE55
	9e20ZEO+p0Svw87a9EDOVc3UrF1d5dpAosikFGs1rc2nMKvP4jbMj/es9fKhIZt//HDmeoFkTk2
	PI1r7fAZX4SYzYSC6A9AtgRjZPPPcOogtWsTg1+3OR8GwwwvV0KZD2GO5TKNUAIiZJwv50PP97I
	8uff7HFQrrpnWnw54YCStXgyVlcfozeQMzIdmv6PV3JfDoTPlUwmEVvrmgnMRr7GZ8xFaPhTLtC
	XHX8IxT4mp/w/pfTAxzhWVVnJPNOOiKXKaBmU9rbP6/fsy7+HK3PW76QCXc+xzCp5TZGapqDeIh
	3NaqOF
X-Received: by 2002:a05:6a21:6f11:b0:3f9:386e:711 with SMTP id adf61e73a8af0-4014c3504d9mr34945850637.46.1796021748246;
        Sun, 29 Nov 2026 22:55:48 -0800 (PST)
X-Received: by 2002:a05:6a21:6f11:b0:3f9:386e:711 with SMTP id adf61e73a8af0-4014c3504d9mr34945828637.46.1796021747737;
        Sun, 29 Nov 2026 22:55:47 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm7510499a12.25.2026.11.29.22.55.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:55:47 -0800 (PST)
Message-ID: <c0e71756-02cc-4b33-9651-a8181ad47879@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:25:44 +0530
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
Subject: Re: [PATCH v2 1/3] arm64: dts: qcom: nord: Add iris video node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261126-nord-iris-dts-v2-0-bb88dc5832ea@oss.qualcomm.com>
 <20261126-nord-iris-dts-v2-1-bb88dc5832ea@oss.qualcomm.com>
 <sashiko-outbox-235642@kernel.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-235642@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MvF5ms2rLpancsfnY4zwvAi3r6cN8kpU
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d1df5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wxIrF0aJdfHmNsQYYgsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX79+SXRYAliMS
 msQVJV39gGKH2kbKbqLTf2dM/k0KLBCe/YsNRIQLsqCYxrCUWEq5E5bc6FN2VyWES66LpyAHgPy
 +gE12mcE0qRdq71vZIhYv9QE9ihfjx2k1Pm1GkXzOECe+wtkJ+v0Py5agl97qgOJUozadwG1i3s
 uuMz+LUegZFDk1ubfMzKKEllTObVrkq9n27/ksKE39yh0pp29GyPo1YtGeX9gjPJ6M2P+re3Qqj
 ZCzhDE3/9yx22hmBT+qc+TnsgcjZTdS131T1Rh5I9MP15orkUViGT4Fhwc9WCgHFWAxKOXrmkqT
 Qe0tkBHfU0sGLWck0lWOTSA6dHXBfHziNB0joJnCG9UDAeEnpsiDCwp86ohAYla6y1l33+kK29C
 2kjiBA+OpRwyuqRJgODGu8j6HB9z8aSkb0MHRW7QC1PxftRm0Li/CztyKND4l5GjDUh+vorWBEJ
 JqV7wdzbXR6Y9Rgsl+w==
X-Proofpoint-GUID: MvF5ms2rLpancsfnY4zwvAi3r6cN8kpU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX4Uq2mx5V9wDi
 DC6heTZMro1IjVuatY+xNG6LwmJGOsdMS5IIqwvVVJtZnOsWK+SBt4Wazp/UhGCyDAgWz6v6ZBm
 hfmtHOB30y/DNTnXDoumECr5dwk9mSY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

On 11/26/2026 7:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: nord: undocumented iris binding and child
>   iommus nodes
> --
> 
> commit ab1d158c6cd044102623ff66075b408a2a4b580f
> Author: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add iris video node
> 
> This commit adds the iris video codec device tree node to nord.dtsi and
> populates its clocks, resets, interconnects, power domains, and OPP table
> in nord-embedded.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> index e6d0bd21744e2..8af7d13b30eee 100644
>> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
>> @@ -380,6 +380,94 @@ &config_noc SLAVE_QUP_2 QCOM_ICC_TAG_ALWAYS>,
>>  	pinctrl-names = "default";
>>  };
>>  
>> +&iris {
>> +	clocks = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_CLK>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK>,
>> +		 <&videocc VIDEO_CC_MVS1_CLK>,
>> +		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK>;
>> +	clock-names = "core_iface",
>> +		      "core",
>> +		      "vcodec0_core",
>> +		      "vcodec0_iface",
>> +		      "core_freerun",
>> +		      "vcodec0_core_freerun",
>> +		      "vcodec1_iface",
>> +		      "vcodec1_core",
>> +		      "vcodec1_core_freerun";
>> +
>> +	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
>> +			 &config_noc SLAVE_VENUS_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
>> +			<&mmss_noc MASTER_VIDEO_MVP0 QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "cpu-cfg",
>> +			     "video-mem";
>> +
>> +	operating-points-v2 = <&iris_opp_table>;
>> +
>> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
>> +			<&videocc VIDEO_CC_MVS0_GDSC>,
>> +			<&rpmhpd RPMHPD_MXC>,
>> +			<&rpmhpd RPMHPD_MMCX>,
>> +			<&videocc VIDEO_CC_MVS1_GDSC>;
>> +	power-domain-names = "venus",
>> +			     "vcodec0",
>> +			     "mxc",
>> +			     "mmcx",
>> +			     "vcodec1";
>> +
>> +	resets = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK_ARES>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>,
>> +		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK_ARES>;
>> +	reset-names = "core_bus",
>> +		      "vcodec0_bus",
>> +		      "core",
>> +		      "vcodec0_core",
>> +		      "vcodec1_bus",
>> +		      "vcodec1_core";
>> +
>> +	iris_opp_table: opp-table {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-240000000 {
>> +			opp-hz = /bits/ 64 <240000000 240000000 360000000>;
>> +			required-opps = <&rpmhpd_opp_svs>,
>> +					<&rpmhpd_opp_svs>;
>> +		};
> [ ... ]
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index 56778dd444e4e..c73db8cdeafb7 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
>> @@ -2371,6 +2371,34 @@ pcie_smmu: iommu@9980000 {
>>  			#iommu-cells = <1>;
>>  		};
>>  
>> +		iris: video-codec@aa00000 {
>> +			compatible = "qcom,nord-iris", "qcom,glymur-iris";
>> +			reg = <0x0 0x0aa00000 0x0 0xf0000>;
>> +
>> +			dma-coherent;
>> +
>> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +			memory-region = <&video_mem>;
>> +
>> +			#address-cells = <1>;
>> +			#size-cells = <1>;
>> +			dma-ranges = <0x0 0x0 0x0 0xffe00000>;
>> +
>> +			status = "disabled";
>> +
>> +			non-pixel {
>> +				iommus = <&apps_smmu_1 0x0940 0x20>,
>> +					 <&apps_smmu_1 0x0944 0x0>,
>> +					 <&apps_smmu_1 0x0960 0x20>;
>> +				iommu-ranges = <0x25800000 0xda600000>;
>> +			};
>> +
>> +			pixel {
>> +				iommus = <&apps_smmu_1 0x0943 0x0>;
>> +			};
>> +		};
> 
> [Severity: High]
> Are the binding and driver changes for "qcom,nord-iris" and
> "qcom,glymur-iris" missing?
> 

No, they are in the series listed under "Dependencies:".

> Neither compatible string, nor the 9 clocks, 5 power-domains, 6 resets,
> 3-tuple opp-hz entries, iommu-ranges property, or non-pixel and pixel
> child nodes are documented in Documentation/devicetree/bindings/media/ or
> handled by drivers/media/platform/qcom/iris/, so make dtbs_check fails.
> 

That is the intended layout of the context bank binding (vpu_iommu v7,
1/12). The driver creates a device per subnode (4/12) and skips the IOVA
reservation when the parent has no IOMMU (6/12).

> Because iommus is placed in the unparsed non-pixel and pixel subnodes
> rather than on video-codec@aa00000 itself, platform_dma_configure() does
> not attach the device to apps_smmu_1, causing iris_reserve_iova_region()
> -> dma_iova_try_alloc() in iris_probe() to fail with -ENOMEM if bound.
> In addition, placing dma-ranges = <0x0 0x0 0x0 0xffe00000> on
> video-codec@aa00000 causes of_dma_get_max_cpu_address() in
> dma_limits_init() to cap the system-wide dt_zone_dma_limit to 0xffdfffff
> whenever the node is enabled.
> 

