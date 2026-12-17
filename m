Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514751;
	b=l2r1nnnoPoImfPxUv6NFGwolHh3HTM+sUluGfy8/nG0tmxnL+/0BwTu/SanFlsTxZtkP
	 tNSR/w9m44XEePuY0MZAeTPnMRD6BjY2ux/zy8qXr3MdPa7ObvnZUnNvjziOBmWrRZuvM
	 vpAMtkBU+I3z3i0wqp9WBd8QI/yHAkNq/qTIkPrtgTq8vdn6Rw+MHOQmFdGEX1adbFLjX
	 VIir/3fm12m2QN+ltJS/tjF2KvD27J8/fB2es5P7rCZ3wG8MYvmqkEOclXSZue2haTRXr
	 zjV3EIXHuSI0kcIMsIq0WRS4//BHk8Osclfjo8VaXnKmS4KmBfJuey+sAswSmQMHzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=;
	b=G1xSkXIphV85m0FYz6hppFaj+KdOGVPz4CuVAgIFmEKGDB9rNOxqv4EWwP6ka3FV7ClP
	 5aZTKyxoIW5N47v4Pm737vMvaKMwI8PPz5vb8gxR1WJ9lsSdeMFGrW9oWVLe+JZSTUYex
	 +YBjRe4bx6e+QQM/mY+Uzgt/kthQW6eHAq+t+PgZU/obwLbcjikHDPxoa9dYJSDCIbi1B
	 5hR0rOGagG3kTGUBjjLTERWTk/uTba5AdRChJ1qlcPxK38GM8F8L52VQPrTE7nQSx2ZTv
	 LJ4H4ikKPWOnlqPqE/tZYp8pxzHej4xnMLOjy3G2ueJF3rMyn2T6FUOj8DegCX/UNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjg8dwTH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AesFhPMK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5D9606A33A
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5D9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjg8dwTH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AesFhPMK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQMxW1322285
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=; b=bjg8dwTHx3JXpB57
	HlhGqVzNp7mVG4oEAD8NZemI0hocpSxUtZ7OfuaN/gieCd0UrZjkjRFCUDoEU0in
	YFIkfBc/eWWDvCaKAkLLT/+UoMzOfM4qCWw8ieKnmSvirtacxSE3hAGOMmuYKz17
	9R3GiIHDqtjUpOk04MPFQYfPPm30sQhP0kZO8p1qJvg3K9JTqPJS6nFTpQ0kG+Z3
	W8GscTLNaPzvhBQL4FhSrelSOxH9yUBESvWdFq1mDjYRd+LAlVLTJZV9LIWJhKQh
	m4qCXhV+PmzUqHdoZxciiqMRtToEwLZbtT5+DC7KLl5BrHBx+s8ADb672Kn7jQ0o
	M8aQuQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegxft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:39:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso574103a12.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514745; x=1798119545; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=;
        b=AesFhPMKuDWO26CGF/FndjcO/tO2Lu7EOvgIwt+WNJ+IzKvhJK3PCypQfBa9Sez09w
         17iqhz/NYqd0GGRFNJWUbn3BpayFFR5kA/RWtuEHc+hGPG0zFn4xY4ULFl51owray+72
         tzUaQuwLliS6Zqu7ZA0sins8zzwL2ahF8drpqVZu5D9e5ecWYugwsPeXCjqJLvEt/VI0
         HbpED4C+sgkZD3M6jajVqFPxOiDY8RgmmfbYLywBX5mub4mHNF4squcXjPGf4MJFE4K0
         u73zlfvC5PJBSlSgY/ScBg7+70095qv4WjFC9hzkBO9Xme43eAeb1U0h2D6IIFIBUXcl
         AV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514745; x=1798119545;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=;
        b=xrArizafxPw+L7ha3cDSQGVyOKyeMBKV5DyySDw4jdrFUTw7fQvcdMRI2HTX1qdlbc
         1aEnqe2QFeOiAKdlBCrS066TFQZJ450iD9dnErGwqbDdlHf05RZZTK+REAfa+EY8TK7Y
         vzgaOrlb2s/yV/0FpqhtSCk6W+GAAB6lsIRhcnnuD/rcG79N5z/x+Ac5saa6qOlY4ET3
         DGh4XEHBBJVAjD2LFsPeUlfXr4t3CLUYrdJb+hxxhKS0eoSe9P2T/bE4i+Z6aRTbOo5t
         NgAV4pE8zOsa2T0uV8RnUIRRckzVy/hh5MoIIwSuZMg34/ydPwM2oJ3Bc8xI5Ap9NxKq
         CZew==
X-Gm-Message-State: AB4q+uHPNRI78sfUezz/f8ay3Q8XYF+/Nk8NXN+5mMbKMeDZ/4v0g0By
	JnNlCCS8Qrukm/hG9g4te7Cbp7wNWBNNkTUvVs74z/XroKgpSQNYwxIxjbpdJkm3P6/1yyLwXeU
	JNntqhymIthsGU3nIZF5RJIEAwuazXAubq91Nlcc40mL0JRYxmkruLcju0LDj+rfYU+b0oJxHn4
	Nybco=
X-Gm-Gg: AZFdTZeN7vCB2/1SyVTu1oCEMhddAGfCHJwK0+5mWQ9oOaiZTUdfnAR+oVmxZVsyW7r
	c7HnzyqLCJznou25hcb8zwwMF36f5/nfQMugOKtEjE9Lrt+OOgxnDBzeFvp9KavK1oToJ7dpBKY
	IjVruYxZWZdNsAmScMOtnAIht5TASB0Vkibvy+YcxpwR0LflQLqtNV0A8t2Vg5L1yUV60IKRyFa
	nqJOARhEgBp1QRlrCq3qDtPnbYfJuyaBF2TqiiNwP+HdOpylklY2+xLe1TyD9cWxb9I347/hXOK
	Pbqn7vjJjKR+uWX2z3erE9cawhZV+Myx6Kk1rk/NCAnPdtku07BxTifDdi71EMvAp1oANx11ptk
	eadq7KTeMZIAhTxZUcx2/Pl7AvVA91F64WUzrAavJnfrdihFxt4+flxpMoXFusCT30X5nP70xDH
	6kNoeNAeBSqY9a
X-Received: by 2002:a05:6a20:3d05:b0:41d:f8f2:3b1 with SMTP id adf61e73a8af0-429e80aab9amr1946220637.34.1797514744672;
        Thu, 17 Dec 2026 05:39:04 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:41d:f8f2:3b1 with SMTP id adf61e73a8af0-429e80aab9amr1946192637.34.1797514744138;
        Thu, 17 Dec 2026 05:39:04 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm909225a12.25.2026.12.17.05.39.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:39:03 -0800 (PST)
Message-ID: <b77552fc-2e84-4ba5-8c61-2f15473ab1c9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:09:00 +0530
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
Subject: Re: [PATCH v9 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275328@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275328@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX8RqYu1uhk9vm
 Vx/FWx1JhE0jk0SvthAPlwv+Qnmu/321RMPE0FFStovSzqofIyjGVodl5M+QBE7KNU/E+my8yIm
 MDiQw4hAMxWcbF4U8sGSl0EmUa/Be4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2KwdMd/ZrrOa
 AplSNInTcU0zFQddsIP+FMEVa6qEhA4r6SI0VdE1/woiKZo6/Ik2UREWNueb0JbZBC9P0rqIbks
 GMk30FMqUvo6+vip3xn78uSBKpZd+Io++mIJJm5iZWB8jW0uRXWsaWB5Dycl7MhC7rPbozD2dwj
 ARFA3z8+dq/iPOmy1RwDUe1CzvgGlqyGk9KFDCp2FFvgpwV4R8YiWucVnVtjZnwWWGAuIz/JSF7
 ICsmsS0oGWB7T7kuEbevwKsexyh826jvmw7lk7XIu5W2tIM+uKGtXl1LY8J2Oyhsw1vknj0gVz6
 pFj4OlkEQwx5h/JVdZ3Iu2TWA/Cx/fhN4S+1FpJEGbjVHrubVcYl3AoGHvsAqOmOqO6idtBnzMT
 y260T46xkITq7y5sIFvpIT2f6cTAHb1TvaPHbwi4hk9A5pCGvifkcGl/6d8Qs6LY1e8BdODjhZX
 z/RS48fKrxh3v38C1yQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e5f9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=56bUSE8IkXhx668snaMA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: jp3x1OT0MdT-an-nrCY3vJWzhSEw02kh
X-Proofpoint-ORIG-GUID: jp3x1OT0MdT-an-nrCY3vJWzhSEw02kh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054


On 12/17/2026 6:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom-qmp-combo: swapped v456/common calls in
>    configure_dp_phy()
> --
>
> commit d1d8e2d2ff8943a847cb976a1388fb0a9934984b
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences
>
> This commit updates the Glymur v8 DisplayPort PHY AUX initialization and
> configuration sequences, including lane power-down, bias, driver enable,
> TSYNC override, and PHY status polling.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index f00ef2db23703..e609815019dcc 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -4145,39 +4148,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
> [ ... ]
>
>> -	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
>> +	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
>>   			status,
>> -			((status & BIT(1)) > 0),
>> +			((status & BIT(0)) > 0),
>>   			500,
>> -			10000))
>> -		return -ETIMEDOUT;
>> +			10000);
>> +	if (ret)
>> +		return ret;
> [Severity: High]
> Can qmp_v8_configure_dp_phy() reach this updated sequence while it still
> calls qmp_v456_configure_dp_phy()?
>
> Earlier in this series, commit "phy: qualcomm: qmp-combo: Extract common
> DP PHY init sequence" changed qmp_v4_configure_dp_phy() to call
> qmp_combo_configure_dp_phy_common() instead of updating
> qmp_v8_configure_dp_phy().
>
> On Glymur v8, qmp_v456_configure_dp_phy() writes 0x19 to
> QSERDES_DP_PHY_CFG and polls QPHY_DP_PHY_STATUS for BIT(1), which times
> out with -ETIMEDOUT and aborts qmp_v8_configure_dp_phy() before the new
> v8 programming or this BIT(0) poll can run.
>
> At the same time, platforms using qmp_v4_configure_dp_phy() skip that
> 0x19 write and both initial QPHY_DP_PHY_STATUS polls.
>
> Should qmp_v8_configure_dp_phy() call qmp_combo_configure_dp_phy_common()
> and qmp_v4_configure_dp_phy() call qmp_v456_configure_dp_phy()?

This comment is almost same as in patch7. The code was refactored in the 
patch7 and polling behaviour is preserved for different versions.

Thanks,

Nabige Aala

>
