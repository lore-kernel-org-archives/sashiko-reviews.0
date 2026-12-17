Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498163;
	b=KKjCU81RF0hueUVBvJYcyl1R/B0ybS4aNa9n5bNK2rulhdH+UFwQUyIYIs6LTalhWwv8
	 wsUryP18w0RXIj9QEYgHeSDdGw0GthTyU+8yjRgpzZISlYajbRnPW5CUiEnJ1JxUwyonp
	 2rLZZahkFDwTkC2/KQXemhcbsMKBC5XlNN6PR85O6HADXCKJgL7xg7FT1pBrad4Cwb9xj
	 E5mldQCWKcAJBl5aLNaGPHyBlZ378TW4IO/VGKcIwO3Ot9jq+GwfU4Xsd637r4zvoAb0n
	 0t8h2Rm8K3FoTJzD6aReB3XWXwwiqMIa8XnTa3ExalR9FRttFQ9FY51ScoxUcmpzCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
	b=HCpWKWsFCZw1Yq/Ku/JO3+AskWHhCB4x1+6UPhbDXon7A/9jzQjnMdGBbrYDkhf5mb4a
	 c4ZRyyGKoxFR6pGGZaIJkt388pUwRYwnM26Q45UhBm75J6Sk+is6HCvDueDvVr0wKa+Mi
	 09XFOYndViHHKeHNlUad+O0pzPmFA8NdHcaTmSwyMXKmoK7ZzT2XWVyusJIdRyeubIFSr
	 8ahcHSiixiDNDEWbeoBZ+/7TYXPIdkPidyIla/tAW7pN2ahl6Hja7uRDKRcNmRjOqbwJj
	 u0es9Xf4AFK1NKjgGH7USE4Ie98zWvgo8PykeM0ypTl5WgMyupZy+iaFr5vOtoxclKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU6I+955;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/+ZuNfM";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14E9606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU6I+955;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/+ZuNfM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3Jd2772848
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=; b=jU6I+955oBqhHTXn
	A3vMHhRJJJetqXCCWvMNVu96N1IkaHQYVPNLh/td+mvyeB8yCF5Z+NOVx2HIhvlv
	vV1MOkX9zBYHfGumdv8PbM+jItWqsnhQb3nonvQo8qptYFPfVXSwDl2XRleCIZvK
	rKXZhE2Yk7DKvSF1NI+elVZxlF6ygxr8+BpZyuysREPKwfAW+l7O02oA+Uusu09B
	xaM2CkddcRWpamD/Q1wXuafY5kyMYETB7XymVylx1fdsTLOfNtU+NXl90JFUqczU
	7r9QiZ7tG/d4lYusfJu8fEOAmlXoOfICpifPwCmSPys/4zus/5aVDszcs+zcOyjg
	3j6mJQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e32t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:02:41 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so435557b3a.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498161; x=1798102961; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
        b=Q/+ZuNfMFwt5i8kgAAQczowZsGQ123Ry3neRQ+WPseCkB1YxIoSm4Gz7Ux2TkMPsn2
         NttQKCp8C2Onwp4LWOmLyxKNdx3CUXayixIermJXXP/H8J1zH1IW/+xtOJn+N0RUEC9K
         d6tfpkDzwg3rDrPsuKhVRBH7CDcwCGIU1kr0Gzg4WdnVI0SwcEMtHv5LCLQsqooUtKAm
         I7cRDqLy1ALEqcgAwBplaNd86akymFg9cCxrjU+cQKIVw/wFoDQdQDlyMnR+F+bHaPcC
         CjwqNjWZfzZVG8ewBFlDKvMoiWZF8oWyBUrgkEvhrVE2PSZBpJYfdngchfiwsfqe4sNq
         yVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498161; x=1798102961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
        b=x/pXzRPGRcpxX+0+QtEXKGvOD5yr7DpGsjOfaEsB3NFQLZIdM8oPJ0AKcvokBm4sF3
         qOYAKr7ovvjGvx0paEUYI9wGhyDlZQM8BvShfbgi7ypB3jhONM/VN08J2FQAeOrzXn1A
         7yYf5mu5RTUhnb2S7+3u2Pmcwr+qot6HDTfBXHk6RKx8bhbB/63XEE6W6cBDlHF8AhPh
         qvHssrJh/cklTS4r2j12GJb8rxWVGd9c3+o6U390T5E9oYNt6GB5tqxQQkSWBG7j+iuO
         FrB5rWHolRqCQD/Dma3br8EwNxL5C8Q7wAtAMLXcux877nxwrEgG/IS6ivArjh/514j8
         FY8Q==
X-Gm-Message-State: AB4q+uGy5jNORIiFWLN4eUYI/9X+LKnBXZNH04dZhnN6RqOscbczEuLN
	JXKqd1IvUT9tQ/nwld2dMNQcdWfHzT+CP3ss5FqcJHbsZ1EMaNWn8aPZ7Xysw4e15Vac/w7Uekg
	685tPbx9s2Frm8V6Ot8qKf/13AlyNjRPBGVRcEOvC1oX8FViKkpFiXD4oEnMWgFxk7IdjLxx5ek
	kpJXM=
X-Gm-Gg: AZFdTZeRaYUDQbKDNOo13k5xToKCXBjAJcg7kNQNALWIY9NHrwgheWwvFn5Ja/UqLlA
	vlY3Z9d9dZmS0AsEuV++G2g3B4ALr2XERoHdk78DWTlp9a05C08/if742rIzsXJr5jOII880vLs
	9o44XMLITn/r4ft9cvnMlBvjFAbAzGPVIpHUvuIjzs05hX5EMCa9LcK97G/kGELgOWhdCeZfc6f
	q1p71HCiPqTvsEAUPIMwO35DcnCnAgsDcrSoS9tp+zz6/Wspseb38ckegFRACRzwrocPx7R/xzn
	VBmWABtJlH/MXs8gN64Ycnw2ZQu0OmHR3uGaqriPutpuwGRm8iUYL+/q2NJ9vOeEUGiSItpY/vc
	MR1G8IXopXTcbU1roG1wLH4YXzI12OL2qgc4bR7KsHS9DPvOfSZvuOeJqxIP2wzp3Bsn2JxdIlb
	T1ZBXCYJhe3kV6z5D53tnJWBckAQYXOIF8ZLMy2C+WWp/A11eEyGEZbgiIBAAsJnqevivsLLZAF
	/KRKwHX1FVCeQ==
X-Received: by 2002:a05:6a00:2e03:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f210609597mr1152184b3a.26.1797498160504;
        Thu, 17 Dec 2026 01:02:40 -0800 (PST)
X-Received: by 2002:a05:6a00:2e03:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f210609597mr1152141b3a.26.1797498159958;
        Thu, 17 Dec 2026 01:02:39 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm7380139b3a.4.2026.12.17.01.02.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:02:39 -0800 (PST)
Message-ID: <99dbd251-e7e6-4fc2-8f46-527bb2a5f1f3@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:32:36 +0530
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <sashiko-outbox-272366@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-272366@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23a531 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vDOcSIIOjpO8EeLAapoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: f6TdJJlzbdNYbhXPZlL63kMw9XpqaPPm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX7LESWKoIsjIB
 PqpPzJzv+Cglq/odgkSQU78KFAohRCPaYkNajZbCkOPkoQNJr862hEE6EUufsn2Oa679wwxr/e2
 HwNw/JYdrjAfaI4nW59k3mhT4s5Ig2E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXyvD8BWXClDRk
 Jjr+tq+wrSq1wNOqvqTXgesbnmOrulzQKkMiyErkFhPDuZf7aSzfnRavZIwW4fAgBR1E+GXXSHc
 89ma/jFSmj6dVw0ngQA+3dD0DZ258Q5Ymj0EgM+Eb7CVyEbPaYBqVHfDfpjI4v1XSouYV5MXisq
 lUyMf5PI0d964tBwxqE+Jii5HUTqwQumZKujCOuIOdcWn6WjWxo9o/F6AYLuNNVApC6mw0omZ1j
 C6rhFhpiSMmHBB3pSTnqa9VD01O1DHpWcWSMJa4L/SODHW2ei/WLmZpwuAsxMJ+6Nm273ioZaLK
 tPkMyvwwy2QwRPAYJsELw5ztgbTxqy2LzeLgYyNgvlobbXF4iietnox0w58ESeNJBAukOTggC4v
 47wNVAs5OoTKlJLuJp1hSjz/CovJ8uZ4M62ORKEf6z2NpqOTjE9naYY8wnGnbiUwjcqRm7I30iC
 eoyD2lAcsIkGdgIrCEQ==
X-Proofpoint-ORIG-GUID: f6TdJJlzbdNYbhXPZlL63kMw9XpqaPPm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 12/16/2026 12:52 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
>    without qcom_eud
> --
> 
> commit 4b21518dffbc4018c80ce403793cb580a3df0bd6
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add EUD node and route USB connector through it
> 
> This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi,
> enables it across the Glymur and Mahua board devicetrees, and re-routes
> each board's primary USB Type-C connector high-speed endpoint through EUD
> instead of directly to usb_0_dwc3_hs.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 2e347c7e8f432..357457ac20645 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -2550,6 +2550,43 @@ mdss_dp3_phy: phy@faac00 {
>>   			status = "disabled";
>>   		};
>>   
>> +		eud: eud@fd0000 {
>> +			compatible = "qcom,glymur-eud", "qcom,eud";
>> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
>> +			      <0x0 0x00fd2000 0x0 0x1000>;
>> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +			#address-cells = <1>;
>> +			#size-cells = <0>;
>> +
>> +			status = "disabled";
>> +
>> +			eud-path@0 {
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
> Does routing connector@0 through eud-path@0 regress all USB Type-C
> connectors on these boards when qcom_eud is disabled or not loaded in time?
> 
> Previously, pmic_glink_hs_in pointed directly to usb_0_dwc3_hs, which is
> backed by built-in CONFIG_USB_DWC3=y.  With usb-role-switch on eud-path@0,
> ucsi_register_port() -> fwnode_usb_role_switch_get() resolves to eud-path@0
> and returns -EPROBE_DEFER until qcom_eud binds.
> 
> CONFIG_USB_QCOM_EUD is an optional tristate debugger driver (=m in arm64
> defconfig) not selected or implied by UCSI_PMIC_GLINK or USB_DWC3_QCOM.
> Because pmic-glink and eud mutually reference each other via
> remote-endpoint, __fw_devlink_relax_cycles() relaxes the fw_devlink order.
> 
> On -EPROBE_DEFER from connector@0, ucsi_init() aborts registration for all
> connectors on the board, including unrelated connector@1 and connector@2.
> After 10 seconds (UCSI_ROLE_SWITCH_WAIT_COUNT retries in ucsi_init_work()),
> UCSI permanently gives up and leaves every Type-C port non-functional.
> 
> This also breaks booting the updated DTB on kernels predating b18b71f3f5f8
> ("usb: misc: qcom_eud: add per-path role switch support").  Would it be
> better to keep EUD disabled on boards by default, or avoid making UCSI
> depend on an optional debugger module?
> 

Thanks. The EUD node is already disabled by default in glymur.dtsi and
only enabled on boards that route their connector through it. The
dependency of UCSI on qcom_eud is intentional and the same as on Kodiak
(CONFIG_USB_QCOM_EUD=m in the arm64 defconfig, noted in the commit
message), so I would like to keep it as is.

Thanks,
Gopikrishna
