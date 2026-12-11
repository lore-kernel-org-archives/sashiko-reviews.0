Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998293;
	b=aT5Hn/pgHgB0DKIH5DVwbRhtiPCX1eHuZoiTJjSa4USXjIi34sKOzP23shHnDsW4ZchM
	 GgD/eJWcxEOR2Ck8peG3WIg8Jxy0lVJDkBZHzH9/o1Xrx9UmnrqUU+EeN0I1d2Eu65Hnh
	 +XsdCUw4SRVNC7hc0fGXLGv96fgKYB0M4NI7yfoq6VizRsvpvy9G2uJWGdD1eU3ivd573
	 jQ6L5HmNmRtee5ix0Vn6U/B3WnbdeAuX8AbleBFSRiKgEe7Y0WTK5jKrz5K3URZ4PgVXp
	 sA4F9PyEhhSSQ/i0HGLWAnsYrjkRNVbph0mVqGmuDXCZXFb3oozR7MK+04A5T+0cJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
	b=Tp+bZZ3k/m97bpzRWGDiXerxcSVA3dAqIc14oaKPdDm7q8tx/32ernfGpj4P5wFyQGf1
	 EkoxAbjSFBnoB6DfY7ETJsZrWgo++povI2AtCxyckYm958SBHzW19QT3rX426KR4ikBDr
	 ZwLT1k8+dBH+d/28tXUqgNh/Ze5nmo5ZHgu1JXjvIsuu+OCyUVNw9c7hb8r/6VIJz2K9p
	 8n1IGRGg48KQmOAkLodH7HtVDZLGTZ/dhWhMgmiseGKtt+HAHTbJRznn6t6DEA9J4P3fM
	 BbXtcnritWuB2KQLc8jadsd0ejRXlk2kOnIbvVlL5uVBLwraT0MI0nQ8/gtFQH5qTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8UDQjMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtkaCAcC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29665606A691
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29665606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8UDQjMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtkaCAcC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pQC33882592
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=; b=R8UDQjMFKUem7bLG
	LuT4Nomp/KFs425jDLXT/CdF3cg2wNAy/G74yjjCfvqzXFzwHw+txGzOMz/WkMy/
	BgKDR1cA4sAGR1QnnJXwaaPoLt9Knk+DHrcEpNcfDB/y4roCTExbRvhBA/RjalVm
	I9CDc35ljIyWoS/NZudDPgUQQ+e6dXi4WQnKag94ebVOaDEVkgQutT9BXKLHZK1T
	Y3LQO2QXSgW+sF/aFy4PskB7oGTeqzSqB0zp3D/xMRONuCFEMFFfOFEo4h3d+8K9
	7y261uhFadHeFkWb46dq8np4YBR74cdRXdyIV7KOMUT5dhq3SAkKmDB4AyCee3r5
	2eNkFQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1kww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so6195505ad.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998292; x=1797603092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
        b=MtkaCAcCvp+dV0aUqK3Mb/ku0YeBbLcf5/HjjuajUUjL46kXNWpL1kONeZVVcnAgir
         sKgP4Su6LlSc2daPYaC85LNrCOdLOKwWQbMGXPySfko+es67oFWwudjGyAKFWuCYdGpx
         PjVkMiAfqVRHuH+s1Efgb14V+gv2xqmW8AcFGy+4IKQQ6PJiSXaTbWH4Hnf37mGpGL1g
         Cs2ZMP660VQGrKM1LlOUgfUHLC0VHUoJ9ecWuV4F8qIAsqerEnmpltONkReoxM6rZUeO
         Pv8tjnU1KmE1aIlO0QiPVZ9v0R+m8P6mGDggbiG1zaNM8GJK6qkeadGbRoXuG82zvdxu
         T1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
        b=A4Gd6RM+jkCXFD44jqxxgSFhC+b187RbJvtt6ARgXMnTRpI0yyx4YavbhSWrfIQzop
         38m6kcu94rb1w5oU/qTwIOlpsL+Rfax1BK78XB7ftKxdlqh0+w0IEZ98s/TITsHQYbWC
         Fe2zFigb8msZdg9zGaDnb5Cx5phDpuZxEaIAKN3/o00fTTZ5RnKNqqLdBAceXiVL5izv
         ar0LhJNGTzOC3nhCLWWNKjp26FlJlgk5uaR6x+mH6SiXlZpQzyNUPCFGNzM3SDq/nTQW
         rIFGuhwvkNRpg8cKd7bZmKDVv9MvNWh+Ik8Xg+np5iMlf5vAHNayCrF0aXYWCB51QETq
         T+jg==
X-Gm-Message-State: APuU4Z9pIKTz/lQGPrGpm3hs92jq7Tq9vtA+HnoRpvAaKoRGT+YxoSa5
	/wAl9rtvmcPSCtKOrUHF15YqFbLg3gRLVhhmpAYHW3lXSj3QgCiLeFe/C/yLoyOWBKdQfe0UMAY
	AZDtveInhIUM03H4qQ2bmK+yUtxbNRXEVJzQosahlJBuAWMV0oRoVl4enfj9hyHwKUX3e7sCMG0
	yWdVM=
X-Gm-Gg: AZFdTZd31pM7Hh4kNFA2gMGs/j/1pXwIRlfeLxc4KCxgG++nlvs+A2eqiKfONaO8Ydy
	fUfJeU8CCKYv6korWWIqY1dsEyxjOUrL9/gvJjaCTltU9V4jWa1sBaRfLdLNUzSjTcemhrRxfJq
	Z41WaudppJ8/dj8pY9gVLLzIcsnt+S8XezTrt5sb+/CdDHqLBXwnqFZAL5rVkguPfcbEhjx/naO
	Hemmg7feGZ3Nxk6yYmLlgTX+id8M8YCYPosZhIZyNXN2iibTdnOKvKMwGTI74M3NIXXLJ1jmNyO
	HFXYsr8641DK79598XaiKPxHhDq0eV/IAewxpGf+KQEsPRtu3VadT7veAw+BPX3iW1qllTXYtrK
	QtLbb0+SWVvPAIfP7fHCx6p2JZV79hScEFFHELYOmebL34PZ2wcHNZLAK/EHW0aM9tMM63zVyD7
	v11wgEbA==
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr25183505ad.64.1796998291625;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr25183225ad.64.1796998290965;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976634sm19091575ad.21.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Message-ID: <ba4cc75d-eccc-4bac-ac9b-20a8704002a7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:41:28 +0530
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
 <sashiko-outbox-252397@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-252397@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RSJHyr7UsLvN3H3rg7dmvdpc0p_HIBGU
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=EUE-iT6pL_2NRYl0G2MA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6yf8NmzxmmsH
 y2j1g0d9JyRooBSUULVEluaXR/mK5uGbq5ZqxhdhKvtaqwOCFlXJpYIJ8iNOgJ0Tjxhta5Hwdf5
 JIblT7sFiv14pJD2u55pFeO139qDQvUAMkvUQ9yQcI2mRzTs6oIrjD+oQax+AX2x9iIR+Iu5B6+
 r6skZ1k40eXvUBqOmf92Se4X2xPImUGl7l90bkhaL2Yhv/dM1sFyeAmJQt5oG8FmPcMM9igWZ5/
 Cz72YmQFnm3FmqUtNBFqlPg86EgOAOlaRRDLoEoq1aDjpYdtsI+7gj9m4Uu5Oy8Kwi/j1FW2YaH
 HXRdEUF+qusOdjg44Ap0pTr9m/Xfi/OZbZREyQ+lvJhp8LRXP8D9kJSzH/TqBrZTw7bbHn/3lzk
 9oWHGG7CivI9BtbKZpDS39xwKkCh5sbPKRUq8/ytM+ZJgUfPtodlfCKLizFI5U9kdGGm7UVxnLD
 B+dOkO6DXcMaGZXvLsQ==
X-Proofpoint-ORIG-GUID: RSJHyr7UsLvN3H3rg7dmvdpc0p_HIBGU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0ER08oXp3u8e
 wFXKNLWR8mT3ccn+VIohcqtE9DiswEDegKBWeg4yzHPoyImLrCBxKWpHz1V19PUYWrBFZlUy25U
 YalvoSHqyvsl7A1zMxTFzOZ2MnbAqbA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

Hi Sashiko,

On 12/6/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit Glymur 3-cluster
>    SPEL node
> - [Low] arm64: dts: qcom: commit title and body misdescribe adding SPEL
>    DT node
> --
> 
> commit 93629abacfb084bb47c17ce980cc267a7fbbec50
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
>> arm64: dts: qcom: glymur: Enable SPEL powercap driver
>>
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems for glymur.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> [Severity: Low]
> The subject talks about enabling the SPEL powercap driver, whereas this
> patch adds a new SPEL hardware node to glymur.dtsi, and the body only
> describes what SPEL is without stating what the patch changes.  Could the
> subject and message be updated to describe adding the SPEL node?

ACK

> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 9cb7506656fba..a4dfa01e55f0f 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>>   			};
>>   		};
>>   
>> +		power-limits@ef3b000 {
>> +			compatible = "qcom,glymur-spel";
>> +			reg = <0x0 0x0ef3b000 0x0 0x1000>,
>> +			      <0x0 0x0ef3d000 0x0 0x1000>,
>> +			      <0x0 0x0ef3e000 0x0 0x1000>;
>> +			reg-names = "config",
>> +				    "constraints",
>> +				    "nodes";
>> +		};
> 
> [Severity: Medium]
> Should power-limits@ef3b000 be labeled here and deleted or disabled in
> mahua.dtsi?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and removes CPU
> cluster 2, while kalambo.dtsi includes mahua.dtsi and also removes CPU
> cluster 0.  Because this node is enabled and neither file overrides it,
> spel_probe() in drivers/powercap/qcom/spel.c binds on both SoCs.
> 
> It then unconditionally registers all three CPU clusters (cl0, cl1, cl2)
> from glymur_spel_hierarchy_nodes[], exposing nonexistent cluster domains
> in sysfs with hardcoded offsets for absent clusters and risking invalid
> MMIO reads at 0x0ef3b000 until Mahua and Kalambo have their own support.

The SPEL registers are outside cpu subsystem and those are still 
available on both Mahua and kalambo targets. It just report zero energy 
counter for removed cluster powercap domains.

Thanks,
Manaf

> 

