Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622149;
	b=S/4MFzniXr/DV8/Q4E+xtvzjMdFz0qIutZpX6F9UV5S9p+jc6faGVRFVwz5LNxQAdhSy
	 8IbmY5+Nt9ffq/6R7HMOC4tnNOhB4WETOcte8C8kWW4R6SzHil9/9LSQtkbjhOfylPKB9
	 KS/udwaCqBxEvntbUjY1qlSPVSHssErH+jKZZxLdcQ+V6eAhyksPvy5XeKbXyq3+JDXFp
	 ivwAFxkaiwXr5JdzOUaP1MLiHNP5W1ca1tm67MuihY5+QHWdoGMpxvthhwNHxcZU6h+JR
	 8d3twM/npVy1Q/67BO5UdXJYCEX+S5kAsbB4i3po+NCKp4PguaHeG2GaPDIetSaPvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
	b=NjdmC11GkVzzX3rMXz9ZSW98skUhWWNhlmRzFwa0SO7DUaeY5o3PB2we9F+eZEz5nfUv
	 TYTTG6JB5eDt9zlrhYAn4sCag22/10t0YCJ6oXHOAjRzfZAJ1YMme11exjJV0l04Nsn3e
	 Mey2DLf3NYRBVUTeBLlMs9I2/reirTduZY6M0x13tD0mgOclkfsFSQshsZIiYmhvKlPIt
	 kPFk+7ifwG09kvBfIxwYcm0MJ5B1ENaepA1vw7J1Cp+dl/9kSexklzj83N1bvQtyAYw6K
	 n0rR8jCEoXUMIwDapaJv0OgDjpYoNNZ4oPBWoJiF/iuknkpbkbCOBLa8FFrsHOh0NuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hexnp/1K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NRJp2S4+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9BA606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9BA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hexnp/1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NRJp2S4+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ago83307998
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=; b=hexnp/1KFa87nJGm
	68bxCLsevQA0gl4BhqAipYu/tgBp7LGa5mnvFPY3dRaVZiHVqdgMvxMBkggxlGNN
	P7HYtq4WCtThwD024Oe9qFeKl2oM2ygxz3+8Euc6nk7XW6etxvnfE8pumfUpsiPv
	Se4w3aOpa/tVJATKHgVQjg50lOx8C24LVye393kSmSFJLp23lcBL5YxKROx7SbZJ
	UA016FNuS8syFByrrPGdmUA9QWZoZ3421uVEEN6S+EQqK+x2r90Zk2uHj1W4d1sD
	9TD5IApHdtjiFqCbjjXdfRE+GR8FiP40QsKh2MpgFxv3F7gsLiX/EgcRMAYkBeuV
	osX0ZA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt6ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:47 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce4b5d97351so287721a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622147; x=1799226947; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=NRJp2S4+gqFMuPGBV6yZc824/DH0ehDr52BZ74O9V+F4923PO5Qo3SxYubG19jQoEX
         MXzbSTcaCxey0ploW+/jo93cuJDHycq8fG7lqEca74SD0DVeeWuvGWW3q0zAs7p3e/LC
         toLFGd1DnF7hnqZoPSIY0qRyP5c+TIoicqOPw7PZHOw0wHqkB7HZywIunNgQEtM7ASQP
         KZe1d5iMrLJUmAgLZKA1OiKNX0IjFEDeLrLT7aBCYFkfWYQCJN2IRlmNxPYEhwZG5+kg
         u6wWJnRu2+65KbUvsXNXp34wPEeMFIfmHrhw6L0USzORA4cebsQHl1NteEWzKmH9Z8lW
         qa/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622147; x=1799226947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=BeFj7q3y0DM/2a5La+Ka/oo1X+sErrGOIkeL4mPv9umChnpWw17SrTU8mudTMLZVu/
         bFCfgBiukr8UWnUKp+r04vbh/bxnl1lo6UBDRImIyGqCHtKTwODLVguEzCMYLr/IvWSR
         QrOPDt8ezkXquJD2MFb79/ryjLMO9p2zuehtav8cJeOEpukSI7MB+5TD3NJcopruqftZ
         PgbpDME0tJBYqTjpk5SRsA73vqutvJdZtOQrJcmlRFlPcugCQpnpR0RZcibBP0cOPtt4
         YkkzZOfVXzSLT0bhNyj7p6mydspkqka0uoJ3ia+2D3iPZEUYJV82uen008wnHqOcLk/U
         kJkw==
X-Gm-Message-State: AB4q+uHAH8eaxQeyTpBWLUW7fcbkqdq6NxxEVwkrKleqJi2+rRoXBLNj
	Zwd/q2ojWxWrlzKznhW9TZwtiwlZn5bFPT4FsDzssye/ij92fWsFqf3poUMu0eCgYQ/y4jRmVky
	VtFnR72MdJcx4qwjo4v0i6fukocFWSl3NohPWkUyUg56pA1PZbiF9WmA29n/3GB7DdG+9j3VEIo
	JdIto=
X-Gm-Gg: AZFdTZebmNn7eqPKhUwruLFTGOMMmb3UGTykKD5wd+COINx6g0v4JCECrYIjw+qTE2R
	pPk90anDRjQ44IJZi1ugHXf73mfW23T8hfKi8OB3mICIqErstWK+RWta4YBIXBD2fBeKL/Gh3IA
	1YXBdFi/2UlNCkFTwk54cbMG3CDjRnAq4lNVbuK+xH3IirzYVEBMuvjLLzQMjKRXfLcd1BTvbAB
	m1Tj+iGe5fxuDnWzeW4OXgur1epoPBvbjtNJNXlrqeRPvLq+MyilnWmcc7Q4MS7MJ62/h61M2J+
	u8wL4eAZwvO4ymz3RPwFoeIsfR6taePi4n2SBiS5SMU9VCxRc4ks7jwt01bOAovVN2H7Vc7BaLr
	UkANzDQe501CRv7cVfOFbaPJWLqgmcGLcCvyy1SkOyXnMOAA+H8wTxDWsRum7/fbZTrRH3zIa8i
	fHNReDciqHopV+YLA=
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036606637.37.1798622146796;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036597637.37.1798622146335;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Message-ID: <a467d24e-bd92-41d5-b7bc-b87986602a56@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:43 +0530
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
Subject: Re: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for
 default peripheral role
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290510@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290510@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX4QI44DCQALf3
 OPKY+jbxtJ2pv2Pln2D0yeiJQQQd0O0NERNMVgk47DnyiJLUrwSqehiDEuiJEB1AMhBwvm7IDOC
 /SukP0Xj7sES+Re8VAqfLN3yr/qWglM=
X-Proofpoint-ORIG-GUID: YwBtR6d7WEy3iDbkr5CYOobM16gYa2-a
X-Proofpoint-GUID: YwBtR6d7WEy3iDbkr5CYOobM16gYa2-a
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34cbc3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4X8d-wMobFMCbzPk4VgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX0AaWYMm1xsvY
 cjQgh3CCGJyW9qE25T91Q1gvFtwE5snaDEL93Zu0lUvZcDxky4t04H6YExpHOUiQbf5LI3YbAk/
 aNwWotGydwaVPQTV3vuL7KYcurDpIqWp4kKsWMX2jhIr9n8wUbVgzKa95B64TmyBLwAqwJO4hr5
 VBNbAC0GaBvwXIYX5qrxo+HuCl8VB6720kOkbVzl4YP/YUJej3dEXmn7KQI0ayDGpI87F69JoTk
 e6IBlHlTwquGcwPyGfpdstMFR9Oa3+KDSfQT/0csz78rLK21W0+gPiIKjN2L1aYZR9U84yQB6Bf
 akqmbJ3/4L/FLWIFb5c6/44yFC7cUCHPngFZrwX2tlzikTRKOKj1g1wG4eI95D0f1ndQVkY4Ox0
 8kfbFD/OuIZmqTuPuafR7BVNSM2hJgVEsV5tVCzKYrPHNOt6Zq4tJ0/oEDJVNs+d07CHGzuLju3
 Xq0p9lEakBoNcG8whHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:38 pm, sashiko-bot@kernel.org wrote:

>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a regression introduced when dwc3_qcom_probe() stopped enabling
> the VBUS override for non-host modes other than USB_DR_MODE_PERIPHERAL.
> Should this include:
> 
>    Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> 

The override was only needed once the platform started suspending with 
power loss, which this series enables, so I did not tag it. Happy to add 
the tag if the maintainers prefer.

>> +		dwc3_qcom_vbus_override_enable(qcom, true);
> 
> [Severity: Medium]
> Can dwc3_qcom_vbus_override_wanted() skip the VBUS override when the core
> forces peripheral mode?
> 
> dwc3_qcom_vbus_override_wanted() handles CONFIG_USB_DWC3_HOST, but not
> CONFIG_USB_DWC3_GADGET, and checks raw DT qcom->mode and qcom->current_role
> before dwc3_core_probe() resolves dwc->dr_mode:
> 
> drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_vbus_override_wanted() {
> 	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
> 		return false;
> 
> 	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
> 		return false;
> 
> 	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
> 	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
> 		device_property_read_bool(qcom->dev, "usb-role-switch"));
> }
> 
> Under CONFIG_USB_DWC3_GADGET, dwc3_get_forced_role() forces dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL and Kconfig does not select USB_ROLE_SWITCH.  On DTs
> with omitted or otg dr_mode, dwc3_qcom_vbus_override_wanted() returns false,
> skipping the VBUS override at probe and on power-losing system resume.
> 
> The same mismatch occurs on DWC3 >= 3.30a, DWC_usb31, and DWC_usb32 without
> extcon or usb-role-switch, where dwc3_get_dr_mode() also forces omitted or
> otg dr_mode to USB_DR_MODE_PERIPHERAL.
> 

Same as the reply to patch 4: probe cannot use dwc->dr_mode, and SA8255P 
sets dr_mode in DT.

Faisal
