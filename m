Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127232;
	b=YoiYOaxc3QfxjcGqILMnudbGykcjf6bIplTAnBKpxTDwtIkMFJMAx1JhJNzM5zxg36KN
	 tuQuTNeAGvZ8k/ryr39GkefXn7LhBj/L954UqPcXdTw/oxaaO2xgP6FhBAMJa4/s3rGgE
	 C6xpopxf1vVfwfuRXLwtCaHge5krD/N+vEtQy17FnMh236U8GTbZqOigCisdt1wVwzjG7
	 2LzoDOFNXJ2sMmCvNjGLrBVsxfQWllzF6RewIXKiTkoJPdkE2f8qKFKVFKRNPzXE82cOP
	 hBJuqG+xWlz60RG1OrHkA2o01QZAx4BrmrFBEsKJ4+XF0G/L/lI7QqFqvJYulAzwmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-QCInternal:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lz5vBxrgGB9T0jkF7PwzjHEcnE307HAUjVaNnEAF9aY=;
	b=vZj2520xmpkAiniR5iP0YBVERhulc6hf6VlT/XKbRpw6TRNnKydJkvbeo6tyA4D3HetY
	 mQckVvplYO/AyFwGVOaucyOcY2pPl72acrPxkKCcHPcwkCkdbknjjfPmC2ddasDBAztl0
	 mbJRhZI5co3z7MHf39W5esZzrWRBF55LR+HXh3ZjzpyaAucvqpVTX/pKP/LRFzoW7xfVX
	 WXPZ2XYyHTykvg8SU9CaeIen7qFZ0+v11qVU91qpsUl43aVV2H3L2ogfayZ5dEHSORg8u
	 SZPKAzFhTjCwHf8d7yziLkz5NTdoDyvoOXeQ8ck3v+TBfhUCMPW4ltzADjZ72dQ8RAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9up29pY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE544606A31A;
	Tue,  1 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9up29pY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbXq1379151;
	Tue, 1 Dec 2026 12:13:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lz5vBxrgGB9T0jkF7PwzjHEcnE307HAUjVaNnEAF9aY=; b=e9up29pYiSPlzpuW
	c5b9QMgzVYGxn3GACCB70s1BJvOh4qOvJtV54UuWIPgnvIPxeiN/Ja7HhAw0OQxL
	f7X1PjfW9yylrDyW7WhxksoUN9BV1BJGWPVP4FREULDBKxYz7kKhm3y2+yeVKu0q
	LWuyC/zj3fK34Fpcl1+6uMT6TFPnRtW1+X/tX4CF4TVBGdJfAAWajL47ZlhZ/ntk
	zR+sG9o+26PL0AA+MQmVdCLwJQ0klzl0m62BeLWxCqAH8PjQNnsr4AgrT+ib2BBB
	ec0gRp0gzhgXAKEexMJSO1HrexpTg1a2vIl90oTWtX2lNRjsweG5mB8HfrSh22qv
	C1YrLA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbk75w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:13:48 +0000 (GMT)
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.243.199])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B1BiJtE1535860
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 1 Dec 2026 11:44:19 GMT
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4253010)
	id 942F25F7; Tue,  1 Dec 2026 17:14:18 +0530 (+0530)
Date: Tue, 1 Dec 2026 17:14:18 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <20261201114418.n7gopybqhnmlszbo@hu-bibekkum-hyd.qualcomm.com>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
 <sashiko-outbox-225305@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-225305@kernel.org>
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eb9fc cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rdknDPYIgSKfXa6WVBUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX5b/CQdBDPCqY
 CwSrU8l2bWkWvf1BCl6Xvl5lfraeAJWBkxmc9Cecs6g58wD1bq09tJhCr8VW30vqfI3Y+8g0y4u
 TLCAjhhYQf2vxIgFmpRZWrGmHrDFPnM=
X-Proofpoint-GUID: OdKYU6y7r2_rGpubRhvY4Vtvmptp3Rey
X-Proofpoint-ORIG-GUID: OdKYU6y7r2_rGpubRhvY4Vtvmptp3Rey
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX+DrSn11OTR6r
 kzs7yGooD+bBTgx4DQ9HTZ1XQINFBvGcu6inYmcUH92kk7xP8uCJnM1cgzGBml0DJH1hcnGTPtT
 iFw1eyyPSfIdJQneGgZ2AvazextaEGTtlKarWS/3mxyhWQX0DaI6RWLYbuuH7TDjYkEhDZhpNoL
 jQcrFxyPPORWVs2p6koeIdIHhOADEJCbdeMRa8rZs2Hi0kFUrXpNx8QfEIic7M4zW5x13LyhFJg
 rqhXoZE0DTASz0CKqo8TAJYjhH7riBNP8sMAZD2zrp4Qc7vO+MPbtc6P8y3T20H+ZdDH7BRBzFL
 TwAsmDCBTVZ01qIw2SNgf6KUiSbGLtHzr8D/3GZrWghMDaY6RVbTSDCY9mn7Enfwv2ZovSGV7Z1
 z2WH1HLNoXuAdEXIrgXM+ZV8JmC92b2KhwKBnF3DcjEDi2kVlGChmSVfBJ5G/X8Ruax3Pp9crwS
 npzfOCb9edcLi4+eVxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1011 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010048

On Nov 20, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [High] arm64: dts: qcom: lemans: adreno_smmu interconnects placed in
>  lemans.dtsi
>--
>
>commit 69c1b90a142a42fba13058e11d6ad8fe981b319c
>Author: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
>
>arm64: dts: qcom: lemans: Add GEM_NOC interconnect for adreno SMMU
>
>This commit adds the GEM_NOC interconnect property to the adreno_smmu node
>in lemans.dtsi.
>
>> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
>> index 20f329c0df751..be71eb30f9979 100644
>> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
>> @@ -3127,6 +3127,8 @@ adreno_smmu: iommu@3da0000 {
>>  				     <GIC_SPI 685 IRQ_TYPE_LEVEL_HIGH>,
>>  				     <GIC_SPI 686 IRQ_TYPE_LEVEL_HIGH>,
>>  				     <GIC_SPI 687 IRQ_TYPE_LEVEL_HIGH>;
>> +			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
>> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>>  		};
>
>[Severity: High]
>Should interconnects be placed under &adreno_smmu in lemans-embedded.dtsi
>instead of lemans.dtsi?
>
>Commit 1f90a2bab7f6 ("arm64: dts: qcom: lemans: Move platform resources
>into lemans-embedded.dtsi") moved the interconnect dt-binding headers, the
>gem_noc and mc_virt provider nodes, and &adreno_smmu's power-domains and
>clocks out of lemans.dtsi into lemans-embedded.dtsi.  Adding this property
>to lemans.dtsi breaks building any target that includes lemans-gearvm.dtsi
>(added in commit c1ef028799fc ("arm64: dts: qcom: Add device tree for
>Lemans GearVM variant")), because neither lemans.dtsi nor
>lemans-gearvm.dtsi includes the interconnect headers or defines &gem_noc
>and &mc_virt.
>

Seems like this is a valid comment, gearvm variant has it resources being
handled through rpmh, so I'll move icc voting to lemans-embedded.dtsi.
"reviewed-by" tags would still be valid on the change since it would be specific
to adreno_smmu on lemans embedded and other platform, so will carry it forward to v5.

Thanks & regards,
Bibek

>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com?part=4
