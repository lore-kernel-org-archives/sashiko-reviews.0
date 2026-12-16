Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403282;
	b=HnSmbw4tGOICNoCkPnG21kIbe/yp+NmAJDPrhZ+xFtKMT+lPKnztwwwI0U8vwcrK7VgT
	 DIQ2/B0jeaWPv+FWkHoIuz0JszSlWKO+Ruhz2GfDFQvoZN84znTdDQp+h1XPxgghEoCgx
	 FWGi/OBL1TluJzczhAzOiFeFfO+mPPNwNyZZgQJFOaMXVxCPuSC2PklQzKHCexMQnoYpI
	 sX/MbELX8k0s4ru5uWz0d7Oeohu7bRbtdqueeMiSZcCEyFgQD9/qniazH4jDxyuGUp2z8
	 fplCornM7wHQsvOqdckKm8rxq1+rndS3Wel4n3mGWULaxd5JIeYSth0ltwy/VBkXSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
	b=PiF8J9yqjs3DaBIzKhxKYomsD0IsDjjZ3v6oE2wVBjam/2ulw1B39ZuNKKlNCrhSrqK7
	 uvRbb440nBXsY9Fhd3GDX4OGg2y/RUo4S7Now8AY8VWfcyG0MngMSJg32VmtA29uMyjcV
	 IbF21eviZCtDfYR9DqFzFGlxcLs8bnmJYIZGNGAaMel7zLz1+ScfnOeUkfQHQqlhoMJgR
	 go6gcD/lMVBELLT6mwxLY/AFiVfWCIGp9vOysBachdRnm79wR4oMY5xGCqiOC0I76hKHH
	 3PfMGZ54LzsP+mDg5V7OOiEoqsyxVsFcutLMt5ZxIq+vOSYhgZsc52c1zAWJtiWDWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PTTbh7sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APuwjIII;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3D1606A324
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3D1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PTTbh7sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APuwjIII
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b336977981
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=; b=PTTbh7sdBgu3AD3Q
	9MDhD++NllEQnxt7D5C+3Ym6EkdaTGZ3YdtBIVE64AWZPY+4RC3gCCJQTtiUxSUn
	M2vfJRXGS4glwEynzuYX18zY68kmL/7uRE/JSbsIi/QQj4aisUQA+308pH5mZq+2
	va6LROoAbZeCI81QnBlNdr8M2COjy6ngkWU36VeY72zkmMgsQ9/j+PUZ6waNY6jW
	g/U7u+L7g1bPkhS204N1J3+/tU4zv5K+uSW5gvKn+TdYpyikmWtK8bWwiD5jnKjL
	0BlfqK31b/uUEUiHbVvVP3I2TYm/UCZBL/t2zHHN5PXdRes6Lct26/535TVxxUvk
	Y4BRxA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn5266n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:41:20 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1229853b3a.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403280; x=1798008080; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
        b=APuwjIIIn7437sBf275d7LDZ7fJkp6F7J2HsLuq+7u1QNIql29o6oMKDCsT9kv7KtZ
         ADSFSz6nzvvlZZPWadL8rzeuLuumPIraPzfOMKjSlvE7MbcP7zvYjuqFXujoLbrEv2CM
         w2risDrsFkKFsId+NDtxn7JyhQmzGGag80XuKMSb1vrEXjf0rB3fSeJ+F/oqXSvgpCLy
         79RMEHC1fZCJiFcOO4pEPU7KGtYTSF0VrRFZWMbx7Jo/it69kT9xeATO2+d92RJztAsv
         TdkB+wQ5rFpvEgDflAYpAg1qVTWHRFi/fZJtUXVdHKzqTil5T90+yyqFCCKCMwPTcnwP
         QF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403280; x=1798008080;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
        b=wZuMNVgPXItXwGv76E2RIPKC4sqiMtOzn6Nffk0dDSE3eWsUGd9ek0kThD2pkZbMnj
         HU/+mgty2uTdAMICZO1JhdYUenYx7PUCf95SDSGlI2YIcX2HTbqdP+ULG+R9YOP/ynJp
         fteqqYL/a1d9rgOb+YBSi5Fw1MTk++5C9jbBSJ+9qMfM5v2QPlEExe2vmeGNvlEakyPc
         YkenWs9emuUqgS9ZWEtsf7B80o796U4ibx9nhgbdYjXDQc1kjoQSwxf6ld6gsGgDOBBV
         ZCuEplX4iV5afIkb/e+EEtzmDp1YU/zvEmwXLBvuPExG7FauExjxCXBMnjspzJf7KWB1
         zHig==
X-Gm-Message-State: AB4q+uHpPhN12kyv8v5jzIG/MSC4UIFGHJwNAnMxaLOOQW8OA3z+Aj5F
	9WWQl3TJd6DhR+TD5eJ0cF/jf36j5WvacV5IQObeS3gZiTtNBxUvqWLcPtEFh8qqEtAMxI/2/j2
	NdtzPrUjNxgj5kBNRapD6g5VxNXRK2W9uWUe55w3ob3xzUJ+kxbUZSmuEoBKuzEc8j6/hctqaTO
	25YIzDOg==
X-Gm-Gg: AZFdTZf8jecnrxcD0veIRqXwW6swEE0G0DLOM2XYkIS809YS6J+/2eMUkreF/GrBw85
	iOPB6pRfCxtY98vsTD+CjvDO05YPmPxodM1P5F9unFDyeTQ2UTXe1Oa631Ro+0ZO4K2hQuvpSVv
	C+xxyys4Xm5yamBhzFXryf3qKfSNnvMwapwq8+H7DhKCeU6n66Ph4a2usM1FR3z8ju39rOe9HgD
	1TSUVZBVCJe+fRxEIxZFPkEHYKu8nZVu1UUcUwizsKnwoe/rjNU5VtzIQeHVDzIB1eslv1VSGCg
	jQEwgZ7UXB4hguR1aKheu8U3g1F/R80XP8hU9P/j1Cy/SdUGMczDdJHppJX51QlzN4p7Lb+A5fB
	TaySsGoQfQC/BYKroBViug1bt1xuuYkrxUaMiTvWBIKaz6lA/Z4lVwdwyzJXUZLXo91rfdj+yiB
	WjQPfwyYEoQxQyayQ+LzMzmNSISGHDKYxzbfQtJri0gfij2us+v9LeeFdifuKPKZ3cb/dJdPnNU
	LKZAFHOXD926l8=
X-Received: by 2002:a05:6a00:2e2a:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8f08c734d8amr1256748b3a.33.1797403279875;
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
X-Received: by 2002:a05:6a00:2e2a:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8f08c734d8amr1256728b3a.33.1797403279317;
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
Received: from [10.149.108.218] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm4093438b3a.30.2026.12.15.22.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
Message-ID: <53e4c7e1-1633-441f-8140-6bc8fd5c261f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:15 +0530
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
 <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
 <sashiko-outbox-270665@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270665@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jgtdyuoexqARLGjwittTkjXotimsPQ_b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX3pLlgRAgMdlk
 g5DXPybJLDB/ZkulXveOZo/Z/jWM93MRrPT402hbaUVKl3BhUjeXv2Zg6XafxX9d2CnDjyKpmj+
 b30zC0yzGNRZBccMWNvBdILiCMqCEWs=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b223290 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=E7hjoiygw2cdOyZIwpYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX7R78a3B8780G
 3eEno9EAxuqCUrO2qPw5yAJ3QxJqErLHLXGCShBx2Vkn7rYctJrIJnb5bCb63l4FaWX1kUyfQXq
 YxjxXGHzpK35Kln2Px+cBV/GyFD0/xdusMvPOon2PqNyaAyHS7ZTDZn3Gp8468AaV+aLkHsrPty
 JPguDB2TqqCLunYrsi0Qng8A+XwOP1tTGqRJg5vPvx8TWdVhFiExR+hxy2fNNxDGFldCNAgFBiA
 6NBZvyrU2fkLHcuGkQzzRq+s1XeITMrieSm36N4Rk8GO3UzQgV+6ssVg5GwD/h17pOSCBomjHuJ
 07lPQ4J5PFH4Fon8uLymfTCDCTO7lQoe/h7r6HBhw73vXSLvg0WkIhFuRPx1mdtb7ueaJK20Gim
 GAda1mgb59A0X/kSVqF0jq9H9tYsrkBwHcLi1szGXlWxgKdh3fqLo0reGh2y4Ccf/7eM7n/YqVY
 ejtui8B0E0mhExBMqcA==
X-Proofpoint-ORIG-GUID: jgtdyuoexqARLGjwittTkjXotimsPQ_b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026

On 12/15/2026 6:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
>    without qcom_eud
> - [Medium] arm64: dts: qcom: eud@fd0000 lacks status disabled, failing
>    probe on QCBs
> --
> 
> commit 247ad1cb2eb3e5e80300950097ed3d9287a96839
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add EUD node and route USB connector through it
> 
> This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi and
> re-routes the primary USB-C connector high-speed endpoint through it on
> Glymur and Mahua boards.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 2e347c7e8f432..23a4372e56fd5 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -2550,6 +2550,41 @@ mdss_dp3_phy: phy@faac00 {
>>   			status = "disabled";
>>   		};
>>   
>> +		eud: eud@fd0000 {
>> +			compatible = "qcom,glymur-eud", "qcom,eud";
>> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
>> +			      <0x0 0x00fd2000 0x0 0x1000>;
>> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
> 
> [Severity: Medium]
> Should eud@fd0000 default to status = "disabled" in glymur.dtsi and be
> enabled per board alongside usb_0?
> 
> Boards such as glymur-qcb and mahua-qcb inherit glymur.dtsi without
> enabling usb_0 or connecting eud_con.  When eud_probe() runs there,
> eud_init_path() calls of_graph_get_remote_node() on port@0, which returns
> NULL because usb_0 is disabled, failing probe with -ENODEV.
> 
> [ ... ]
> 
>> +			eud0: eud-path@0 {
>> +				reg = <0>;
>> +				usb-role-switch;
>> +
>> +				ports {
>> +					#address-cells = <1>;
>> +					#size-cells = <0>;
>> +
>> +					port@0 {
>> +						reg = <0>;
>> +
>> +						eud_usb: endpoint {
>> +							remote-endpoint = <&usb_0_dwc3_hs>;
>> +						};
>> +					};
>> +
>> +					port@1 {
>> +						reg = <1>;
>> +
>> +						eud_con: endpoint {
>> +						};
>> +					};
>> +				};
>> +			};
>> +		};
> 
> [Severity: High]
> Does routing connector@0 through eud_con break all USB Type-C ports on
> systems where CONFIG_USB_QCOM_EUD is disabled or not loaded in time?
> 
> All modified board DTS files move pmic_glink_hs_in from usb_0_dwc3_hs to
> eud_con, and eud-path@0 declares usb-role-switch.  During UCSI bringup,
> ucsi_register_port() calls fwnode_usb_role_switch_get(), which matches
> usb-role-switch on eud0 and returns -EPROBE_DEFER until qcom_eud binds.
> 
> If qcom_eud is disabled, or built as a module (as in arm64 defconfig) and
> not loaded within 10 seconds, ucsi_init_work() stops retrying and aborts
> UCSI initialization for the entire board, leaving connector@1 and
> connector@2 uninitialized as well.
> 
> CONFIG_USB_QCOM_EUD is an optional debugger driver not selected or implied
> by UCSI_PMIC_GLINK or USB_DWC3_QCOM.  This adds an undisclosed runtime
> dependency and breaks DTB backwards compatibility with kernels lacking
> per-path role switch support in qcom_eud.
> 

Thanks. The dependency on qcom_eud is intentional and the same as for
Kodiak: the connector gets its role switch from the EUD path, and
CONFIG_USB_QCOM_EUD is built as a module in the arm64 defconfig, so it
is loaded by udev well within the UCSI retry window. I have added a note
about it to the commit message.

The EUD node is now disabled by default and only enabled on boards that
route their connector through it, so the QCBs are not affected.

Thanks,
Gopikrishna
