Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622140;
	b=r/+4EgjK6yQ0NiNLeixxtv2c0VKOFn/HL7Tzda19s/+V5Bfrrdql6oSe7Ycsf1vV45cd
	 AGY4CMym+Wnnqb7gEZovQx0kH925S78K1KS5p6S4/8Q7taRwd9gNNCgXXHUlr4i3nNx1V
	 RSfcoyMP5TUlQX/mIbNqjgjtPD19//4mdtA43JybfDv39S2BD5u6NSDTHVKLu+CzX0WMw
	 yGhxtTUaMnNr55kLK3P1WMDtINym6jV5i2SvylnAxGlkvHrbqVWIhG51kO807HIw/QOSj
	 CtI38yr43pGi2WSVISo2F8ZlSQinY2F0GbhVCAsHuiiGzlhzVmHrqZw1ZU9xmn7rx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
	b=1J3tV72Wk+OmnNUJpfRjhJrUVH1SArCXa65XdMY4WdUajnpINfwtQatR8BjHRon+bC5G
	 omfvmo/wWpRwnIRObpFbd6+a3y4azijIDZRKJw9zMkFzkS1fH1SA2SxZ/z68jEHkLrWNt
	 tIScmneGUhAU+JZpHxXd+fEPOB9dgxJSu2EKlmdzV9/4ehPY05za94DBSI56LEA1Ngdgg
	 3z3sE4CXgA/CLf5gypSZpUo11Wtm1Ls0azm8ClU3STjJwkkctDSLCkNtjxLeHJTWD//4B
	 EbnpuUixmwUs4deEfso29V8rPXwHrlig3boXNpGM2Zx5Ka4xjS+r4SdRlSs2OEoAcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsKt8XV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D971606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D971606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsKt8XV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6agWX3308002
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=; b=Z3b3L7qVwMyN36kq
	23IKvKGsM0w0+97DebPLqqPeSaKg64oawtQJx/mwqZEEhnvjACM+dBo+GTCBuQF4
	ZXv1tiHdTagj+I1XNgLezjwZDzNxM/Qji/XBrT5ebKRjsjxhSw3bCDeDozh/bjUP
	r45JhWKwPn7UKc1mfyIstgAlWbHCjfVFaIjnZkcLn//0COaLe8Go/Z+wZCbOlMfg
	GFBNiErCcy8fx76PhXg/R/xuD2JaWQiUmWwHF1JOoBJqcIr5KVJWO6qKG7XfCpvL
	ceBlu14vTakECEcDwbKe2rW8TSYHtJKunaDF/ecFcOaW3FtrvAAgDMWeS5092GnV
	ZY1URg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt6tq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:39 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so4061705a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622139; x=1799226939; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=dEsKt8XVr+AD7yd32sjq1b2JL8jy9LS8t2MHhM5RAaTck30jkj/S6ess6f7dkFhz7D
         +XZRSoXUaLtRNtYJidcBTRb7tKTjMLAY0QDaVutE8LsQfvTk5pKlKayhX83b9xdfG9hh
         0y7uPaNLk2pi3sQVCsFLrJH49p0s1r6tur8opE++DYHEQ+EiurzLV/NwXRswmQT6vkWS
         HDDMoTABNprG81wvhlzkGXbn4dSfYJeyZAerl13dFWsyhiaqGh7g+ifZUC2Od8KlGSJL
         SUtM3jJ2+BcDmY3DtUp53bOaeeFfeM5M6+tNMJZBrHfBaRxiL9cngGhDgz71QhcN24ca
         QV3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622139; x=1799226939;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=qyvCkLlQ2EWWWWDWRiKAJKTr0swlA8VQKKEI68KhydIswTXdKZu6evQN625OHgVmGE
         myh6mpOHukk7u9LcXsUONMTCJMY6UtYdKDgrx9/4m2ivElKPhRQ0hq/P7ytzWO78wycH
         GpcFE3je36ibSdKLtt+1g90VjpUWkX+nevr5C8nXeeCcX2/6uSyG0pEqrcqD/NekF9Aa
         Jm4hyVCrmh9ypJoKgGnIeUkzcaXWTYwCV4G0YzHX7zqD37y8tzA6sbGrHxdanfS4Ky3v
         v7rV/k1Bh7AZDKzT+tF+fg0gQbbTNpOur6oNuCOpAMdZnnmhqxMzcJWbpy7W6AdTFMNP
         fWzg==
X-Gm-Message-State: AB4q+uHu1FKZvuY/yBBfThRZQmK+ugacVbXcvZtq5Gpkio7ejue8vsjc
	cLzfLA/EKDEGlL5NIcWpP20vnylRsVJAjqWp6j554jR2X5NM9Yz5gFFZkTBWG2C5LhHeIfTAk5K
	U1X4jZwvTGs0ZqsUrKhVuMnQKoHv/G+UAl26R9m/5IjgOJ/q8EqpDSQxObjs6o6qDf0GeZkw1HO
	6q4eQ=
X-Gm-Gg: AZFdTZcNov2rYCuuPXZaOVCYcQ/kEGSJyYlBlP1G8N1+TaX+Kf5bZMSNmR+AZZWJ/0v
	rrSU7iOqpvNfOcuGfIW0yaeSJELHybJ978B0jYWhg4XU+YBG22+Zql3wmPG9pAAuzumeuEZ3+Wq
	NJsVtu0iTERjiVw7qDCnS7WXMCTSjBITpnk3Ov3Y0w+v3LlolA+Krb6jUAwD4elsYHgs/E9kAQC
	4tFPU0Jz0irGz6yGD8ZkVAxNKLvlJotihIF58IIQfNXbg5+rfJIQ+m9BFZjHwE2ioEtVW8US+Du
	4qt1qBawA+yJIKeQRtIyknwzsb8yWJ/kykqChQJ8S+EoZUmNfJnCUyewjYQtJdYyEKGF5AfMRsT
	nZGu+uz3qBbaf6JJQ/pIyW+8QQy54wrXiTtouDMBJ/AWkwZMc54LtWWQa8N+ZuJmn3XMO6KqIqG
	6OT4Nrx34UmD8nz2I=
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724826637.45.1798622138844;
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724812637.45.1798622138360;
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Message-ID: <a802bf8d-3f52-4b22-9c58-d837c05cdc9e@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:33 +0530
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
Subject: Re: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after
 system resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290507@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290507@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwJlNJ0G8YwNU
 4fHZZ4IHpknT/r65G8F+BpoL5PPybDNh1fnGdzS5Oe1l2DKNjXkkRCdZDXHtxrfr6MB5wyeZeVC
 rxstUDJpJp5/wil6SttfFkL5oRZE/fc=
X-Proofpoint-ORIG-GUID: 838fUHfzSePGjQhMNF38qJbBSJM3IeNo
X-Proofpoint-GUID: 838fUHfzSePGjQhMNF38qJbBSJM3IeNo
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34cbbb cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=jQkre36gTu_3zxbIXJoA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwQPfrspi93KC
 umm+XMQ2SAhaglLLRvzYVXtRUm4PvU6/3b4cw9LOaKgaCY1pr+2cSk0isiqFtPpKVWfrmmhv0hY
 AH+k78t99N5zlqybO8e1LexP4wCB/MMTmD1qSXdRKOqaEO6j5GhWBOUREpe2D5gvFuNcwCkOLdk
 xhs2LeA98gZEI+g8K3SGgy3/0Atnvp5dL7cDnY8PMsvvLfFr0WeHyOIkCndIuV5Gc3HcreuuuFh
 aANJa/7XI2sKZbAmuB5IZl0bjAeMVmoV59UPb6kOFmPCOHwsUi0EyfHzQQGDQwGw6f2gjnUWSY3
 FH1NHXYB6rZ4sfHLubFUgRfqm8H5xpl5hABLdrKr9mT94KIp1EUEP7tnMEaVVWcMOa7b19Vgqh8
 yZGbNCT5bAmNs/tV94fFS0R2rnPZwQ26xB6VNfzDpB9IyPTD+zkWO+rk843CrQ9Saejm9sTeP/p
 6y4/u68VkRB8SXRALYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:36 pm, sashiko-bot@kernel.org wrote:

>> +}
> 
> [Severity: Medium]
> Can checking the raw DT qcom->mode here disagree with the core-resolved
> dwc->dr_mode and miss restoring the VBUS override on resume?
> 
> dwc3_get_dr_mode() and dwc3_get_forced_role() can force dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL (for example under CONFIG_USB_DWC3_GADGET, which does
> not select USB_ROLE_SWITCH, or on DWC3 >= 3.30a without extcon or
> usb-role-switch) while qcom->mode stays USB_DR_MODE_OTG or
> USB_DR_MODE_UNKNOWN.  In that case dwc3_qcom_vbus_override_wanted() returns
> false and leaves the VBUS valid override cleared until a gadget restart.
> 
> Conversely, on DWC3_GHWPARAMS0_MODE_HOST hardware with
> CONFIG_USB_DWC3_DUAL_ROLE and a DT setting peripheral or usb-role-switch,
> dwc3_get_forced_role() forces host mode while this helper still returns true
> and asserts the VBUS override.
> 
> Also, extcon (dwc3_drd_notifier()) and hardware OTG (dwc3_otg_update()) do
> notify dwc3_qcom_set_role_notifier() and enable the VBUS override in device
> mode, so gating OTG mode on usb-role-switch drops that override after a
> reset.
> 
> Since dwc3_core_probe() has already resolved qcom->dwc.dr_mode by resume
> time, could this check qcom->dwc.dr_mode instead of raw qcom->mode?
> 
> [ ... ]
> 

The helper has to give the same answer at probe, where dwc->dr_mode is 
not resolved yet, and at resume. SA8255P states dr_mode in DT, so the 
cases where the core overrides it (gadget-only builds, host-only 
hardware) do not apply there. Extcon and OTG-IRQ role changes do reach 
the notifier; only the initial state applied at init is not covered, and 
the comment says so.

>> @@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>>   				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>>   	}
>>   
>> +	/*
>> +	 * The reset above returned Qscratch to its power-on defaults, so
>> +	 * restore the VBUS valid override set up for device mode.
>> +	 */
>> +	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
>> +		dwc3_qcom_vbus_override_enable(qcom, true);
>> +
>>   	qcom->state_lost = false;
>>   	qcom->is_suspended = false;
> 
> [Severity: High]
> Does dwc3_qcom_resume() also need to restore QSCRATCH_GENERAL_CFG via
> dwc3_qcom_select_utmi_clk() when qcom->state_lost is set?
> 
> dwc3_qcom_probe() calls dwc3_qcom_select_utmi_clk() when
> qcom,select-utmi-as-pipe-clk is present, which is required on HS-only
> controllers without a usb3-phy (such as SA8255P).  The reset above clears
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW back to defaults, and
> dwc3_qcom_pm_resume() then runs dwc3_pm_resume() ->
> dwc3_core_init_for_resume() -> dwc3_core_init() -> dwc3_core_soft_reset(),
> which can fail or time out without a SuperSpeed PIPE clock.
> 
> Caching the property in struct dwc3_qcom and re-running
> dwc3_qcom_select_utmi_clk() on state_lost before clearing it would restore
> QSCRATCH_GENERAL_CFG prior to core reinitialization.
> 

Same as the reply to patch 3. QSCRATCH_GENERAL_CFG is restored by 
Filippo Falezza's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" 
[1], which this series depends on (see the cover letter).

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
