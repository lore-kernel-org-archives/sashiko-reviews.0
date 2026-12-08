Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723149;
	b=ON8e4K/e/7h3Jd9whtrVtm4I4ZHxXWEgNseiSNSojJ1nQVk3RzfIBTIcYx+TpUTJ+cOT
	 UOKCaJeVRnkQWhZyffXBg1KHSaPc24VfhS7mFciSk5I101NmwvSZT3ydZkMCmTl+spTaC
	 y0tYM9G697/4+LF3ttX3PsXnpzJ/CZJ/kTpUopOuCJAFD6F1K31aQRIx4xjpubzwaAO4x
	 4C0SDrl63agyNC8dr/6zn2w8V905KMII6ZInqIYvoD8AYia94ASXBAGLFQ9GS7YL2PKDb
	 iPAQuQfYBApw10blXZbg6JaLI1JX5R6oxmuj8eC44N/yndIfEub35IgU6Nu8D0iRvoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
	b=CFquMjVPzTpXy/ZdTU0PiAv6p9h4lJ2C9YvxgsCkZv/ox5202fzWld+YsXDJ5uJrQX8v
	 hiXTgLPQ1hog1t5Ld8nx8aqM15e5D7zqqFEir3JhvR1ZxG1kpHj3ke0/nJMiHOQPfIuXX
	 gncrnseiddkoN9GfqA8gbU8O4k0rKMUQrLV6RHK4GCJo4rXkc3RfPLXSOgp0+OePb6PMq
	 4+hR0mnF8Ewx+JzC2ZvEyAANMQgp1c6R/r+M2pN41gHVvXMOxH+GFM/rbWXH9PCcuX3FS
	 MfRvvjoCtlvoNFGHbeAZKvzzS5h9CEaEQVie4i3ezyPLaUM0yH6eNktxo4RNkrH7hcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlNYm8NM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OC2B1gJa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6A1606A333
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlNYm8NM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OC2B1gJa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85cS9v1775855
	for <sashiko-reviews@lists.linux.dev>; Tue, 8 Dec 2026 09:45:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=; b=ZlNYm8NM1d5ZEAQq
	8JgC9tLTWHuyhIV60gV4zkHjNy3GOa9lupS2ldZ0d/tZ6XhFUrLnIJTo0l0DAlvd
	mE7ZLh7Yn9P2PcrTyniXsP5pzxytuibZxjI5Wv8T5mO1Ahf2Kl0Y75ovqmac7RZp
	2UrEcDwO/XDXteiYOBF+tapaOe5u9X0NLo8NMM4s60ZlgHTHF6gut7Ept/EWstSW
	4Z7fAIOvUmpK+HSTGU/Qz2OZKlYTiQinInCDRb25Y6kfnxCrFtDhCMLb5Y6uvSao
	eyVUxGKAAN1gkSHqrulNajGnCEaezB6GY+oBAWbj+ylU+Z4KJoNYeddSktGOuN0X
	BDiGtw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmahk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 09:45:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3cce972adso805770b3a.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 01:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723146; x=1797327946; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
        b=OC2B1gJaosNppPk/Rb7bQfUyy/MJyfk4YvAgUEWkiXnLggcj6UCAzzM6RUWOloT5u2
         sw4SwL6oQjKjqw7UIZG8FsvBPh4wTjklviTU0vicy1eoGaK1ACO/zmTDC/NLQCm9Prhj
         j6eboUA0QK8dIpqHuujp7B0rEMUAQ2X+YbFRbRMcrJMIzFIN9qgzGDAVa/mYxbNg4MGQ
         euDHmgXL4weqkYLRowDMSYQLzeGcjcnLZXT1CJghDOBNMVWzef9Ta7KCbW5G2ZK5Rltd
         yreBHl0kwXNx/qVIsNthPsgCZtJ6xoX/qidruaE33lh226XsuFrLRbKgmra/twU5iv1l
         Ug/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723146; x=1797327946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
        b=Oe/xjM52hdy2cRkGtqQiZqDFrCG9Dqhk6wj7uJJxoxRoT6kWj6+N4rXrao0Y+ffUGi
         MCGhKu7rbCuSMB7HwQU1PyIVmwogoycI77oL6vrqw4rVZQVtlw8uYZzF72R6x4tXLVh6
         A2N+3hB0+EdtnsTq8mfy0PgQYGQaKDPV094KYgZA4Um6lydrCfT1hpZL6MqXUsGc96zE
         GYuWId7/ROFaY+do1T/om3KQLzbO4/EmSnTHjr/Yy43ydB1JI9BNJ+1Uy2Vi/CGxu3F+
         dsXHCqGgcMyDKDnbnoXnoazBgq8axJ4a5GyYbQ+3ek3xBX+pHkEAHS+CNsSTHyzba1Mb
         cE9A==
X-Gm-Message-State: AB4q+uFqYRfzXOr6RiYu5IeP4Puwk+hQ9rp8IBExn+CIT/UtDsaZYexu
	q6qScwzvn8csEjXNXss2Yb0V2sQOUsEA+8+P6YL1Y6NmsFrf8gyMGzC11fTMQeeYAj47Tj+W72V
	VpovNj4bfs/eeDDRVTwotzSUu6nujD4anZzUdC/GrO5iXKHVAykQix9nCr571f1jgAi1VYpUm/4
	DGy5U=
X-Gm-Gg: AZFdTZeXc/XpngHqydtVIHjzpy1RLNp/CHYjALIY+KGfMvIavYDcztJGOw6rbLC4Hox
	2Lh8hvrQ4V4CEXZA0vRYP2Jhnp8ZFYIPmbWN/g/LZpUjenIJ+fBXsVupGx9zdzh93yrDBpD+AJ9
	8x85DzSG9T7+01LRJmzuxDkVQ5/VtV/r1Pg4miCWZ3Xqp8DgQgc7HCi2FejBN08U4B24oiBT4L4
	EZvid2Hvzv07U8+fpjJXK8gBG/qC2t5CBXH56SeoOMGsgKq74DKeBj1iFnhz6Mbnwa5kMy6DqZ4
	UAI0Aq+JV2Ytoux2SL4JUnEQPXzLOOtnU4RAuGlUPPgamu5E/cnGjWUnC+cPR9EDY6QEHl3Db55
	vg41bBu5fg47jNqp4jxGyfaPMJjqjudwC9uGZfVfzxC9jPkEddvG+9spZOU6yiRmVqqybTE7m/A
	H1
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr11309310a91.18.1796723146039;
        Tue, 08 Dec 2026 01:45:46 -0800 (PST)
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr11309303a91.18.1796723145599;
        Tue, 08 Dec 2026 01:45:45 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm3570028a91.0.2026.12.08.01.45.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:45:45 -0800 (PST)
Message-ID: <9a291ce5-2008-4f09-8b44-93dba2756461@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:15:42 +0530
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
Subject: Re: [PATCH v3 5/6] arm64: dts: qcom: glymur-crd: Add ov08x40 RGB
 sensor on CSIPHY4
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
 <sashiko-outbox-256060@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-256060@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17d1ca cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=f61dwKNv_j0Hk18n2J0A:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX931xPjp+vYtB
 1OavqPbqgMH8cGk+tW/Lzz+B6f2zyv8T7PE7l7LwtwCwREkUmKoVUayVSHw83ppi9zstfEjuBlx
 VOa/32cVGmghU2WAZx5IfAJc1ZXcLmw=
X-Proofpoint-GUID: z0NlL8qm9JsWhaK-Ekud-E_hwLMPkW5G
X-Proofpoint-ORIG-GUID: z0NlL8qm9JsWhaK-Ekud-E_hwLMPkW5G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXxcaGxtPgI6ST
 sg5pQAeNJZBObzZg8eHwQFehnLkbrncHc/fMdaGVCIWNaBsrnmk8U5U4cIRjhFN2rrBq3hwWCDe
 hR4ca1i0806Jy+mpIRfsttxOS/igtzRPqewpmdbmXqpxNygRUAPM3Y8Tv7wxirNu0nhmc4K16tJ
 TbCHLWf3bIfvvII0pUS3oCbTCNNQBigYnnXWB+AutXPUrq2QOJWbCkEKnx7F+WH04R+cWkfV5uM
 BfNT1xiwdCWxA9V0HjnxM3TJAnFQzr4rfotE04OW5Ft5jAu3+O/qBHqIiHxWIDTC2XgDyxHo05m
 DYIggHCmBxDHoR16H/YlvN4/yIbI8O+NRwlh4UV/GyEEMWD9QxCelma19RR1zYtZP04r8jJP6UE
 PdHjReKUh8W1tJiVctsp5jMncSCtcBvKq1S8wY4H9ujXaf0cpxdf696ACeg0iJrDOiemwokEC+G
 gB+8pXINdKInlSE5uhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080031



On 08-12-2026 14:45, sashiko-bot@kernel.org wrote:
>> arm64: dts: qcom: glymur-crd: Add ov08x40 RGB sensor on CSIPHY4
>>
>> Define ov08x40 on cci1_i2c1. The RGB sensor is connected to
>> CSIPHY4 in four-lane mode.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
>> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> [Severity: Low]
> Should Christian Cortner's Tested-by tag be dropped from this commit?
> 
> In the v2 thread, Christian Cortner scoped that tag to patches 1-3 on an
> Asus Zenbook A16 (UX3607OA) with a 2-lane ov02c10 sensor.  This patch
> modifies glymur-crd.dtsi for a 4-lane ov08x40 sensor, and
> glymur-asus-zenbook-a16-ux3607oa.dts does not include glymur-crd.dtsi.

Yeah, I missed that. Will drop Tested-By from this commit. 
-- 
Regards,
Nihal Kumar Gupta

