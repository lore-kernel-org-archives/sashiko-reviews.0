Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106846;
	b=aTM63Uu5HJp3OiQVg6ra/NX8n2ANKc01pK68UKQ5KsJZEaFF+K2AKARSSHiB6wXuJB+q
	 tTHnsz8CiH4nkx2okUngUntiUGC5L+01BatxzsJ573K94sBZL863REdJ+wMRRaFROzkpl
	 2y38/OXw0JdMf42GBdyqA/VmirS8+OszYPqiamfHdJWjPUGVPd87qEg6OrPqgTc2YjLOS
	 mbdhTGiUGPxkVx7N2gr0iwBwtytq1f+Qqbw8vxzqaMLDnu7Qg6r6/4lJqnl5e/cfRcpYC
	 CaSj+7hD9hEq2ozOGSSc5g18GDytDzUqqPCWUXnzsBZk3SofOXRonHB5PcxzDob5vXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
	b=eBKfirdYSsNwebUHztElgZT/x/NMmKD8sI4RaZ0vT6/cQjLnkRBk8WBz8UhJXSja/75l
	 fCFNKCIjTceBBWIr1YQEvPvmuz6rEpmxQAZipplndFhESCkZlMapJ7ejZZyaDDRhAUKSR
	 77wikFogwdHFHqRGvn08cQrsN5+k58CvkO+2H08iH74sVeLUMjFjC4FMlF2Kn12YTRxRh
	 qInUACKkHPRNU6XUV5+lC8fIYR95/omcgc/YGrZU+mbM2ihnJSJZ3gH0xsyYD6wN3jVI7
	 yrWtuZ2oQRxbE4iAtrWpDcUbcvjRZZKEV7EJybkdtKS0PuCzQ+p5GzlRF19HMTDLkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0PxbdJc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlwGF9jN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FD606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 20:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0PxbdJc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlwGF9jN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIb0aP829608
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 20:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=; b=F0PxbdJc7Fad/cMw
	zYV7Pr8wrwG9OdLtwzE6GJoL0p+/DNNiU8XVZlrg0veo7pKfsztRd7eyiE9OKX0A
	BAOQMJ7OiNFKh+s0pRTQQ2HNuL4LehDkxkvhz/YIT1R/3uYAg06gGcMa3nCW9jKu
	szAd574Zezva8fUH61lpb+PxUZKH0kH/iQZBbDMXpcD8b4G1NpDljMY89+Gc/fPJ
	mYQSEoNGY1CD5ErPVUah5Yi8kdbyQfy9g/0t60lnM7HZ0O40IY9B7rAHSmQMju4+
	AqPx/hHfh7av8VC11waTUZa6JybppCuAt+wTW1P3luyYkvG0sKHCkaMCodbb5iUo
	uz7AIA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9e6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 20:20:44 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3660586c88.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797106843; x=1797711643; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
        b=GlwGF9jNa0HUCKjSzkojHIO3LL/LWqWRNdDYshTGCkRRmU4fej/9XV6B2JFCP5qzon
         +JRNSbSWol2jw6kcUUL3+kkfhzld2RIi3PuezvUqG1PxOuakBobDQmP2yPORxSKsFTS9
         ejnip3u7iwBPAKiEwM/IjUe/FQ5FwJaG3PECdWx65liXB5wuMrLqQcSkVbNdN4VJQH9E
         dYMGLn12Ma13pXNIOBpgUAW0F/L0LqN828SJXdUgsnPxkuQxfCXalW016soXD8tL6OGU
         CXBAljoZC31WSTttnpLPm3Igf7A4zJwb0DThdxTrRHJMMD02OJQINYk33FsqKIIAsJr0
         G5Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106843; x=1797711643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
        b=2n4G4xkX8eGsbXPA2sTSA61xyOvX8GEn8/nVgt689s7GDSzkNiWGyq31DfsVuD6CVE
         1JtDXCUQkasPY0LRg89fr7IRPRgQdQLsOTaNSQrH3e293osKjFuOpbmO6FWqpzFHPV0C
         am2EYv0Tk5MlNnP8i+1EaLeuO8lH2eIz7ZdDhlMJ7YjSz1F/wyfdtXvx66if3kvN/UEy
         s5sMLCIZP/szmP98TjbfaJ6HoodJ25L8rIaTpxAx89aDiol7zCsuPLeQE4QK47Wm9jYe
         xBVp4GJfVd6du+c/0LFNgyzhtFxWvQRQnW2BjMjr1J+UmJbTOiTWYP5D9ePRz4rqaoj4
         Mqaw==
X-Gm-Message-State: AB4q+uGPJyZiCQCtpbHvsMeVPKTs02XmfWASCHWq2QyxGkwN2q713pVc
	Y40w7z7/HQ6YcDwNKdN+1a0LV/RhLGfI7wPRR4BVYAahP5MXHPR6CIsC5+7TEmQ8sIcpcLG5hfJ
	ir8T+LXNsNJ466NGShpRJfjCciJsG5tsxI5QRc0lnqyncu4qveYw1DfTPRoVQMsw+lAYtHwGz/1
	y/i9I=
X-Gm-Gg: AZFdTZderd9TNt4OTcJ720YCRTZdL2p5rarD4BZ4bqfTB5G+zETdpkFC9dDIKGkO5+Q
	UlALCkQcPT3RWRCYcHNZ2zO5o8sA711jR/Kr2oAZwSyx88m9Q8QfEFDosDOez4GbmH0nd/e9S2H
	Y2+G38AvQjzld5/WlGyB5lLBtn4QelWx7GhPtq6nBJ1qqmZtjpmstMLByehB0X58amlfKgNoEq2
	QXNJfbYlTdfcgyOxtf5dstiP7+X0gD10hob5cwDrHkJPp3EUf6HSAir3X8m+6BJLrpmZ1taC6Mp
	cu1zLM1bkzlHYxO1CyWGpDsO26+HgjuEpi/EzM14n4TFsnkQHrQG9d9jNPAUHLAZiVXZcdSZClG
	6ICdcCOAmugsqjasBTrIwWXuz9ta9ZcevioP5WZjYEJyFQB/wX9wp5H7G/uYtHmjcVXaCLnrgXH
	90wAFQLAA=
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr1882408eec.25.1797106843148;
        Sat, 12 Dec 2026 12:20:43 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr1882390eec.25.1797106842490;
        Sat, 12 Dec 2026 12:20:42 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm10056543eec.21.2026.12.12.12.20.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:20:42 -0800 (PST)
Message-ID: <555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 01:50:38 +0530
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
 <sashiko-outbox-263678@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-263678@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4MSBTYWx0ZWRfXzmy2sTDKTbT/
 +33rrOen9JtU1RajstvTgLUEhpCrPJYuY/vJAODjER+/AKjjfoD73t3G2PxkwGEst+rpTO+K+CE
 UsjEfV18RufeowueYKecJ4ju33kqc0bTwAhuSbLnNnUW2cSyFgdsESkjYPShEX9atl4vt1KV0i5
 a5rT+7cFPZc4sAiLYjaEOv4AbwkWwd+kktQVpWxtIMfOJe/fkA8HNsv0Vj0dm5JCoF2uz1OdHfX
 85furg0ZTifq9Kb5JEDrM3ZWWGF6P+XXt8NSzfaGlwHr/Z/uXZxjrstc6GJc+cBEiosKseimbqK
 Lzx1+zJTAUvSt6MuSPzWc+IAC/YQ8pgAYEvrq4uMJzmgiv1ClzckmlhP1i/3ly4Vl0gDncHoDho
 8m900JI15/wxiUmvOqlP9xySja4MiaWXylZl4HKmQQ7jM8Ieq77hiCJGmCpRwHjDML824ZnjI6G
 i75NDV8U8RM2Scy2rDg==
X-Proofpoint-GUID: uSbZxwzqjkcMkE__lqYjezGCY4cpHgdw
X-Proofpoint-ORIG-GUID: uSbZxwzqjkcMkE__lqYjezGCY4cpHgdw
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dac9c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fc3ZnfuqTHBSU3Fe1gkA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4MSBTYWx0ZWRfX0cMZ3xIALV9R
 E1iXAeaktakJneFXUgHUarASvS1TTzAVU7mB7CR/3xjKrymOenRdiRpM/D0o1dZ78cB29suKltp
 zY9n7QYL5AyFxu+d7Ka1dBKmSjQT5j0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120081

Hi,

On 12/11/2026 7:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit Glymur 3-cluster
>    SPEL node
> --
> 
> commit 8dd95c1322ba2ad26ae5324fb4c2c608447a4176
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 device tree node for Qualcomm
> SoC Power and Electrical Limits (SPEL) to glymur.dtsi so the qcom_spel
> driver can bind to it.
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
> Does adding this enabled qcom,glymur-spel node expose nonexistent CPU
> cluster powercap zones on Mahua and Kalambo?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and removes CPU
> cluster 2, while kalambo.dtsi includes mahua.dtsi, removes CPU cluster 0,
> and remaps cpu6-cpu11 to cluster0.  Neither deletes, disables, or
> overrides power-limits@ef3b000.
> 
> In drivers/powercap/qcom/spel.c, spel_probe() binds qcom,glymur-spel and
> unconditionally registers cl0, cl1, and cl2 from
> glymur_spel_hierarchy_nodes[].  On Mahua and Kalambo this exposes zones
> for absent clusters and risks invalid MMIO accesses if SPEL differs.

The SPEL registers are outside cpu subsystem and all SPEL regbases are 
available on both Mahua and kalambo targets. For those targets, SPEL 
will report zero energy counter for removed cluster powercap domains.

Thanks,
Manaf

> 
> Adding a label to this node and disabling or deleting it in mahua.dtsi
> (which also covers kalambo.dtsi) until SoC-specific compatibles and
> hierarchies are defined would prevent this.
> 

