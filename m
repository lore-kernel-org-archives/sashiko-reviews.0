Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496003;
	b=RruMeS6V0cuXSPuc/xAV+IR0MWS3L0kA8ilCdd99CjANWtdvoXFFpyeCURnZc/18o7gc
	 CgTCin9mvQAsxqlirPYwoQ+/LlASQ8IBJEU+Oo+nk/fjiWraJWbfPmhUOuOeQRIzwKk81
	 WFslonpNdU3pb90t6IWeptYq6NZlC2/l0W3JnBdAQwBfYxIPHKtEbsSw3F+pJCOMJRzjU
	 D1LMDLAqD7AlyB0cTHq+akFt4n76XSBYurdtw00tdYVvS/SEaL7UFy5qIDKuQCCNonA8v
	 kv3brQDwwxe2QQTs08Y53GE9oH4XSFdWfRm7Z6ZpyvK88WjxS2+cQFqEPuJyXgroD0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
	b=QQBii/JVrsKNnXwVE/o1vfe3C5M2tRJe+PAuumzu2hUjzs/7LkZaBwWunPlBIfHQ6yXI
	 P5EsEGG9v9S4ASmQYqXzgO7aHaCL9cxt6g/cKiCQE6STik0PmQvJyxc6ypoD+uMB81xmu
	 ZLmFUfGGU/kzkNnU3wJm9PJqPrR8qD+uFohV0HyLZOCQf5g6Hs3QSXH/h4IK1iZ5RcXbp
	 bN/jEjxh012jR3d4mxDa0ocexbD5h3H1BkLtcJZ7ow9WQP5aMYhQE2/C0Ef+scDpYP6Nt
	 mfdhaqjHzqWQNcnTDcqTgcYpyOY4/THaomUIdjfA4cNOrZx8ckLJYLr1vTslZCSj0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5m3dk1l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B31606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5m3dk1l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c65H4071363
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=; b=Ye4UrA3SxiGiAlfT
	vECJbij6JeMTtqTv7WO8TNfWducmR/jnQ5fCFbs0itANRQ80DK9N1rxiqCfVHIoU
	8YvLA0L0ApRxTroebRYz+tUfGRKXQ8iNiOs1YZY4U0G3IR1jLujp5s93ZV3SD5rt
	Y9yeRYbgZP8e7R2QR9aOhPMDrs9S04o4Cc4fHuH+AZIJmEghHIAczVlkEtJcF2h4
	Aee37hSAMaWuM5xg+fv8vd+DOKObvFxKbK3rmgwvW9fhsysPgs9XmbN9QGC7ATKX
	K2iMxFjRNOZAhatAuf5fo5v9kRzDs71dy3E04rhxUFPiKV2Sbwx2MQ1h8gN2Cg8s
	2y8zBA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h42gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:26:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so3976285ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496001; x=1798100801; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=P5m3dk1lyZsFn07Z49qNi6UyHJh0tJKPBXldDRNEFY0yExh/C2h/hElyGFJf9NOy3f
         r3vib9PAMsO7d+aEMqzXcrFiZCPvJmw8UCZjroMCh+vTs0+TL5UqWDVpQOR8MuVZy7VH
         6tVGax+g78Ejcvc342x37LPzFJqu20lSj+AeQrhmUPs03UQW1mJaILiB1c1peFsKMetv
         uTJ9BgzMj7RVPxobN3kCUFfSlAmr5CGPCxGdMhVDnGT2tGSkTGJKQrWOD6yZTENpCHdf
         KavbuQP9HjIPZERHR39qyk1KdpC0pN2l5D2fczSmjBDlIN8PB+C3t5m6YbJcQ+r6EHN3
         HWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496001; x=1798100801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=JXj7RugOQ+IVGLK4NOgTSG2/IUhGJHnwDwEDJLApZIFCYWLyf1aHzuMY/7LtPeNfJs
         1eFGOM1dR0KOLhghJg6IqVG0tVpXuqtPhaG9bJjYLQKxsH964RSCkixjU7NOhVsFFwfd
         d/KLPHnra4Rru6Q14S3HgSgwVVBTU/u2ecTBEZmw/STvW/96QAsS/V6e1kAL46Mq8P4c
         CnORc8HwWQCg0RsrE0OdpVdBO5axTHY8icesVknl5ZosMTfXLMP9V1Q8+X/RA1pegRc9
         NHe/OlbTBhzqYMP/3gnXj2lI4tK9EmfMGn1oEfRXrF07rbdkTzlmWC5mDpTFaWny5r7h
         CpVg==
X-Gm-Message-State: AB4q+uGUHsMKLWIqrZ7YZWw+V8gDiF4tCKLCWumvJJjapVljZbRIfn7y
	GbtyJeiana/FKitP7DlIpXUStoi2bcc8j2l5OEH0IWEbMS4z+4nRJIJ38JeVPuWRSUKXMO0Y41A
	3HQuO5/6d6dXPy2Gs+iqavWaxRu8bql1Yn826pfoyyWu/lR7+WWXCiWcjbkE/raD9KI9sz4nmYr
	XNbjA=
X-Gm-Gg: AZFdTZeR/z2hV83bvcWYbrP2hKOD5yjFgM9iuJXFF/S2rDpT+POJQxpY2YZ/vY32D/g
	z6MUoVymjac14lmHDoR3O847iBzzb9ghcOmu8BbWkU/Ux1kdcpRn782DLWxxru+ylyt9uh3viVu
	X3+IPCwpd69iVGO5PI2AQNRMbEfhs3ETmEVKxGYsiikre7FR2lXnTQukuQUaUfeZ6COJYQ1Th0f
	MtksqfzEdt+d7i2p54MQEwm428gw9T9gbogZopIvCib7NpqMlTXlLVh6XswzzCg7WnSkwE1z7LW
	M9xCI0nsG8s1GhITtny/80fPpQ016CvpQN01gqi6+DvyA7OvBg/pcoku5o/hFZy9WOvMQ9IZuUA
	KsMS2WkK93SwUlOJajEHGdosEJ3ffJCXnG++pBHjm0N1voxKLzYka58afeneApWH3kqvHSl/UeE
	5D4gHGpSAn9zpHxZHxIfdKtTb4dx2oIBZWrW5TaBARotCLO6KHmdsuQQ==
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483635ad.59.1797496001205;
        Thu, 17 Dec 2026 00:26:41 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483445ad.59.1797496000697;
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm70267365ad.6.2026.12.17.00.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Message-ID: <6935beb0-6004-4e41-9946-8896a21db61b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:35 +0100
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
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253366@kernel.org>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-253366@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX7fO/hzJ3MdHh
 vMVu3F0h4joPCmYfrYfM3YJaVsBEVuAVZbbHyKKi1FjuDSG5PtQK4fl9FLZUr91erCgNEVv1VSm
 0wd1HMJvgdzYcqD0w3H5Nrx18xcFAbl127pUWNP6CCxHsACNIem6bl4sBA+M9qWcrb9Hwv8Cwn5
 VHeKue3Ys8FSqm2uUcUhZ3P+QAYRdUIubtMhhuenNk1r7PrP5oZgfTxVs8qriVsRvUIgqmd1lMj
 000sFzBpr/EqZ9ykeQp8MVGs6bZgVMSHU9xoK0pKYw12WM2nGaRbY/wFlGzjtn06o3rZB8lFpCf
 L/8ZteZSRL2C213xnYxPA3MWEn/TivJUKoIhEB97/ea9IQzfPp0nTvUyLczz9Ck//Rs9awd4gta
 RYzZmaxIs7kZLv4LoQQWzdEozCs13jTxfLoSD3OE1zN/NvIAMP+jVxts8s/IVVyfBy+HLxUQz1I
 YLs3j/ry5TQdV92C2QQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXwZ9bOnXL3etc
 WiZDThDluAGihfJRYmj7VHZtyGLOXoNvr5j5LeDdK/OHWaUq8+0inJ4aFZ5WpGn0m8QTxgg3wap
 m4zKMledvaUQ6hdRxv9A6thIZ2RP+SY=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b239cc1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=wUVXLBlNjAIUu31doAsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: UOhAJC2MJ-2xNmO7qL6IUvC7ykXGsajJ
X-Proofpoint-GUID: UOhAJC2MJ-2xNmO7qL6IUvC7ykXGsajJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

On 07/12/2026 06:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: eliza: mdss_hdmi_opp_table caps HDMI modes
>   at 300 MHz
> - [Low] arm64: dts: qcom: eliza: misnamed dpu_intf4_out label for
>   INTF_11 HDMI
> --
> 
> commit 2018c36248afd5c5402a7884f9c72af46e52ccb1
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
> 
> This commit adds the HDMI controller and HDMI PHY device nodes to
> eliza.dtsi, connects the DPU output endpoint to the HDMI input, and
> wires the HDMI PHY clock to dispcc.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c02..289212c01c017 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
>>  							remote-endpoint = <&mdss_dp0_in>;
>>  						};
>>  					};
>> -					/* TODO: HDMI */
>> +
>> +					port@3 {
>> +						reg = <3>;
>> +
>> +						dpu_intf4_out: endpoint {
>> +							remote-endpoint = <&mdss_hdmi_in>;
>> +						};
>> +					};
> 
> [Severity: Low]
> Should this label be dpu_intf11_out instead of dpu_intf4_out?
> 
> In drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h, eliza_intf[]

ack

> has no INTF_4 and maps INTF_HDMI to INTF_11, while the sibling mdss_mdp
> output endpoints (dpu_intf1_out, dpu_intf2_out, dpu_intf0_out) follow
> the hardware INTF_<N> numbering.
> 
> This does not affect runtime binding, since the driver matches by
> phandle and INTF_HDMI, but it misidentifies the hardware interface
> block.
> 
> [ ... ]
> 
>> +				mdss_hdmi_opp_table: opp-table {
>> +					compatible = "operating-points-v2";
>> +
>> +					opp-150000000 {
>> +						opp-hz = /bits/ 64 <150000000>;
>> +						required-opps = <&rpmhpd_opp_low_svs_d1>;
>> +					};
>> +
>> +					opp-300000000 {
>> +						opp-hz = /bits/ 64 <300000000>;
>> +						required-opps = <&rpmhpd_opp_svs>;
>> +					};
>> +				};
> 
> [Severity: Medium]
> Does capping mdss_hdmi_opp_table at 300 MHz block all HDMI modes above
> 300 MHz, including 4K@60Hz at 594 MHz?

No, OPP does not block higher frequencies, but indeed we need NOM OPP
level for 600 MHz.

> 
> msm_hdmi_dev_probe() binds this OPP table to the extp clock
> (DISP_CC_MDSS_HDMI_PCLK_CLK).  msm_hdmi_bridge_tmds_char_rate_valid()
> validates the full TMDS rate up to 600 MHz with
> dev_pm_opp_find_freq_ceil() and returns MODE_CLOCK_RANGE on -ERANGE.
> 
> msm_hdmi_clk_prepare() also passes the full pixclock to
> dev_pm_opp_set_rate() while dividing phy_iface by 2.  In
> drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c, HDMI_PLL_MAX_FREQ is 600 MHz
> and mpll_lut[] goes up to 594 MHz, making those modes unreachable.
> 
> Since 150 MHz and 300 MHz match the divided phy_iface rates
> (pixclock / 2), should this table list the full extp rates up to
> 600 MHz instead?
> 


Best regards,
Krzysztof
