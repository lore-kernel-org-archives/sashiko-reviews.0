Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304351;
	b=DmKDWWgWVThQGU8mqNHbf3g03pSSy4FB3IF5Kdy2g0MRz2xlZfPMKR2yn+Tqq/IVsAB+
	 u0aBoBXGCEymN0tD9Qpm3tYxO9/E8ISjC1S47Trq8jmAIkxr6QTvNlHUPq3c7yVP4PZ4v
	 R2z5GrzJ5X2R843kR3jMJm2iPwcOSbxZI2wBoKlqXZAiNK2uOUjuLbUiRV5bGvuN/A0xT
	 pcAyMy0hAoz/JC3Yz+CMkCs1JOZ021Q9JBXpmhKS926mrg4aCSNn4bwdpt7KS99p7HSG0
	 31EDQJ9r3MFg7dZnfTyXEGyre12ShRVNVqQnA4I0Xif5Jbp+ZzzUJJ1xHg7TpywpYaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
	b=LY6iDCXEAKxzIKSLpOIyJILEAF75aBf1jwG3vEYP6O9Lwu0XyobRgaG3GPToX2dqz0T1
	 8IUqHlKYRaMwbtEUCJ7wG3tV2a25WFp843+pK/K5/oQLwCcQ6/gvsBFLTNCX4bTURaDDJ
	 aFIXn+dNQRXzncOTJz1cMq3mtPTYKUFqPaeFcoxui9avtTd1eSW+19yplwEjGgWT9OeMP
	 YYv8DCxOJm5ujraveNq1us5jBj3e9iOS3QvIt9YkHfnZPayRlU3Y0GRDGsVy6VKMGvZVp
	 cgpJ/yW+YZ28ioMRBqPxKwSPzfUA8SgwcPFzHvYcc7Av9+d//31Ju/80BjDG5DP++Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+D3F9kR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2A2606A33A
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 13:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+D3F9kR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQTc757027
	for <sashiko-reviews@lists.linux.dev>; Thu, 3 Dec 2026 13:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=; b=Jcrgov12fZ4A9tcu
	vrG/M8V3asP3cmUc7Fi4ZdG0PSuF7Jb39ZACIZnZB+zI7/leQPU6bmgbxneUtBco
	QvAuWfHlt7uejkblTwjV3kbn74dWYD8pOBfV5VJAgyrmXFrIlHybQKcGN8NIBzoh
	KSBh7beIx3G1HfRZa20AD4vTMXSGu6vdp5n9mlqUKme6klx983ztADkcDUixnJMB
	7Ju5JDK7tluIdpIZGukFwwZuPyaw8NvIb1sRPmEXcUXB5AsvnTLMBTtzlnLrqrN+
	W/h5x8lxnC1HzxiJxlir2H0nhVTiWWyKitFiTrrrUKQ/woZYgAgNg+fwRac+2aEH
	jKAYOA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhudj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 13:25:49 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so31589246d6.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 05:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304349; x=1796909149; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=V+D3F9kRjArn82VDnQxGMtU2KEn21F/oNxSFwC8QjNaETfRFd+X0lmsESML7KBynZX
         33XDRU3jb6mJbLI3zcaCt8cD52VqMuKwydKmCuaRK9Xma5i8pVw4XK/wiP9OM44s7H8I
         6rTeMhnUmw3q4VbwdpxT2pdwoUNk1bl2DupYLmJc50W9mMiDWyi9XqBZln1SAdFrKgYG
         v+UJIjXCDov3DtsOhR7okIA7XXqAxOR6j57rXNxFYd81+Y4a5rbcOMvBYaiT6oFz1QWq
         TI9tGURicrDwmVVdkp7MR+/RHAmiSHAY5spqeNGKX10KaBILG9BcZriwtyXaYAJ6o+Fl
         jiow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304349; x=1796909149;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=nnq2CL0enTjx7lq/O6Ou9iOvqiA3UCjKBl9HqWhuTsz6v1potdpGGY56i6RnZu5b0k
         sB1rk/3rCYCwxdsbNBelAU606kOc1Eq++qGWkBKWxsWt5vdzh5By3jmMcoYOu5eP2Z6Q
         845Ka7d5JuKl25WCLB7hNhQAap+l12ddrcP2AZ68i6g/0sOlRPSdBWGBn1WWzIy6covu
         1mNpFUMXvx5i4lS9zDKnrC4GkVUQAi2EJq9hSqxWLPJWHuXAJduKUc/ArC/uGdPdYnbk
         OdkhuuYcOWkgaFzOxoIP+mbqJIL7Uytng+EFswHeN9s3Tf03cqxblq5qRvuO2k7kd5t/
         AjUw==
X-Gm-Message-State: APuU4Z90mHsqi4iKranVYHxB+lIprhTaKAfUCSLFRIdU8+zNY64JFrO3
	n6spEfdY8waO85OEUsTtPk91VqpOo6af0wCQaWT9qmbaUhr6gz6ThcEgfh4CrNwJnbN71/IWcuX
	JV/NA1EQRc77aRQsY9OuOkyUKSMZI5MofbGKaz5F5w2aEU1mC7mq2AooLGb0U6gtoyf4q70c+ox
	ICIM8=
X-Gm-Gg: AZFdTZfr5gSH/CbrBO9xx/TQHbbz+76mFMc4eqAAZPqPC2Aj9hZyLF+GcxewYMKANDq
	fo6YylHdbWiEqOczqmGMAi+4/D5SXCDroV5RoeREDYkvPX7m7SsOaqI2I1l4ijj4B91FjRF9dSc
	ED58C74Ax1V7iuH3J9Y8avMFilqwTzQfKemq0QWIszr+ZY5/i4FWbd2OUOwTfcThf1lPtwzxOKl
	YRooROMc4fG2ZNsv17iHNsiM9XpVINHMWJzFqSdWFLgtu+svJ0w/KTLegR671so93bDDB/jGP4J
	jyRUdYdNKdd6kXsyxPxhYy84awMqK9KBdSeCpbZJMasbaP02E0HQaCUvC3k01/5wpln6Ng4vHj9
	pxpkSiWvrF+BGwTnbY1Clb++GMWVsoyYh7NksJ99RNmB+LYfrs7LUx8cTilUC0f2kjHisjMsgDU
	G/
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603557485a.60.1796304348695;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603551985a.60.1796304348037;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm825160515e9.0.2026.12.03.05.25.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:25:47 -0800 (PST)
Message-ID: <dfd8612d-fb96-4f8f-9d62-a35a97f72b84@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:46 +0000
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
Subject: Re: [PATCH v2 1/7] arm64: dts: qcom: glymur: add LPASS macros and
 RX/TX SoundWire
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261127155520.358909-2-srinivas.kandagatla@oss.qualcomm.com>
 <sashiko-outbox-237869@kernel.org>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-237869@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXx4IZmGssL/I1
 haybVpL1uH0ggHoGS8I6LA8/vWtEwo54Pdw12sAeih+I/e8xuF7e+MNhAgpSWoEeWgTdw/bsr62
 VMocpOwxp6rfhOCveJBy0kzBcg2fU5HQcNaIjgcnXxe4kpe4oVBWUqMjvd5E4TVspfElJykaZLI
 k+1DZpgtXauuOQ8hVABghQCOcC1jR3J4pN8X8R9j/pfW+4M0CasYri+YhHK1PSXFZzKcqzBwUjL
 i/6ltH8KOLNu7cGAGZQqZig2jWT1qUC2X1sKI6iN2GM6QBPMeZ6B0bcJRRCU7yVp0Q9lE5X+TEI
 Wos7ie8EZ3xFgpyUYJaszn5G4+RgpmZk/3Sng6R1KnZ3Qco8nN/mkY8uY32qTkheYPqjAhyDDpd
 RFb9Md1lc/qKjPAdvxMuq69ADj59O+ap1MH1d5uNwEOq+B1aVMrN9vVUStUirMpSw96rSgqsY0G
 9KCRCcsFPcZuTahg7Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX8Rx+qGqJ5H9M
 FVYyEAXrttvSMKXRyIiUMUINnv3wSmwr1Uj0nMsiqiOuvihqv2F0NlzoImUHByG/sMTbfqmZco7
 cee7+0CuXmvlP1T7NStQzQ4blvw0+kE=
X-Proofpoint-GUID: bQVNQnTEeCNGEEPjJ1pCPnVn6rbN6y4c
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ddd cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MEsHMnc-0Csdqs2Sx3AA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: bQVNQnTEeCNGEEPjJ1pCPnVn6rbN6y4c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/27/26 4:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: glymur: unmatched lpasscc compatibles defer
>   swr1 and swr2

https://lore.kernel.org/all/179626972540.564856.9724686092948959567.b4-ty@b4/
already applied
> - [High] arm64: dts: qcom: glymur: lpass_rxmacro fails probe due to
>   unhandled codec version 2.9
this is false positive
> - [Low] arm64: dts: qcom: glymur: undocumented lpass-rx-macro and
>   lpass-tx-macro compatibles
https://lore.kernel.org/all/179571303906.142532.12603531757351486618.b4-ty@b4/
already applied.

--srini

> --
> 
> commit 8d403c82a4073e4e3d1e793a05a1ce2568c6a1a7
> Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
> 
> This commit adds the LPASS RX/TX macro codecs, the LPASS audio and reset
> clock controllers, and the swr1 and swr2 SoundWire controller nodes to
> glymur.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 165dfa11f17f5..9cb7506656fba 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -4669,6 +4669,66 @@ q6prmcc: clock-controller {
>>  			};
>>  		};
>>  
>> +		lpass_rxmacro: codec@6a70000 {
>> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
>> +			reg = <0 0x06a70000 0 0x1000>;
>> +			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&lpass_vamacro>;
>> +			clock-names = "mclk",
>> +				      "macro",
>> +				      "dcodec",
>> +				      "fsgen";
>> +
>> +			#clock-cells = <0>;
>> +			clock-output-names = "mclk";
>> +			#sound-dai-cells = <1>;
>> +		};
> 
> [Severity: High]
> Will lpass_rxmacro fail to probe with -EINVAL on Glymur?
> 
> When lpass_vamacro probes first as the fsgen clock provider,
> va_macro_set_lpass_codec_version() sets the global LPASS codec version to
> LPASS_CODEC_VERSION_2_9.  Unlike the VA and WSA macro drivers,
> rx_macro_probe() in sound/soc/codecs/lpass-rx-macro.c does not handle
> LPASS_CODEC_VERSION_2_9 in its switch (rx->codec_version) statement and
> falls into the default branch, returning -EINVAL before registering the
> lpass_rxmacro DAI or the iface clock needed by swr1.
> 
>> +
>> +		swr1: soundwire@6a80000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x06a80000 0 0x10000>;
>> +			clocks = <&lpass_rxmacro>;
>> +			clock-names = "iface";
>> +			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
>> +			label = "RX";
>> +
>> +			pinctrl-0 = <&rx_swr_active>;
>> +			pinctrl-names = "default";
>> +
>> +			resets = <&lpass_audiocc 0>;
>> +			reset-names = "swr_audio_cgcr";
>> +
>> +			#address-cells = <2>;
>> +			#size-cells = <0>;
>> +			status = "disabled";
>> +		};
>> +
>> +		lpass_txmacro: codec@6a90000 {
>> +			compatible = "qcom,glymur-lpass-tx-macro", "qcom,sm8550-lpass-tx-macro";
> 
> [Severity: Low]
> Are "qcom,glymur-lpass-rx-macro" and "qcom,glymur-lpass-tx-macro"
> documented in the Devicetree bindings?  Neither compatible appears in
> Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml or
> Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml, which
> will cause dtbs_check warnings.
> 
> [ ... ]
> 
>> +		lpass_audiocc: clock-controller@6a94000 {
>> +			compatible = "qcom,glymur-lpassaudiocc";
>> +			reg = <0 0x06a94000 0 0x1000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [ ... ]
> 
>> @@ -4772,6 +4832,37 @@ lpass_lpicx_noc: interconnect@7420000 {
>>  			#interconnect-cells = <2>;
>>  		};
>>  
>> +		swr2: soundwire@7630000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x07630000 0 0x10000>;
>> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;
>> +			clocks = <&lpass_txmacro>;
>> +			clock-names = "iface";
>> +			label = "TX";
>> +
>> +			resets = <&lpasscc 0>;
>> +			reset-names = "swr_audio_cgcr";
> 
> [ ... ]
> 
>> @@ -4787,6 +4878,13 @@ lpass_vamacro: codec@7660000 {
>>  			#sound-dai-cells = <1>;
>>  		};
>>  
>> +		lpasscc: clock-controller@7680000 {
>> +			compatible = "qcom,glymur-lpasscc";
>> +			reg = <0 0x07680000 0 0x10000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [Severity: High]
> Should lpass_audiocc and lpasscc include "qcom,sc8280xp-lpassaudiocc" and
> "qcom,sc8280xp-lpasscc" fallback compatibles (and be documented in
> Documentation/devicetree/bindings/clock/qcom,sc8280xp-lpasscc.yaml)?
> 
> No driver matches "qcom,glymur-lpassaudiocc" or "qcom,glymur-lpasscc"
> (drivers/clk/qcom/lpasscc-sc8280xp.c only matches the sc8280xp compatibles).
> When a board enables swr1 and swr2, qcom_swrm_probe() requests the
> "swr_audio_cgcr" reset from lpass_audiocc and lpasscc, and
> __fwnode_reset_control_get() will return -EPROBE_DEFER indefinitely because
> neither reset provider ever binds.
> 

