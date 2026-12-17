Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492304;
	b=gbM8x8LWE+h2bkgkX1ZphQIjIdJSN+PS1k6cKWwFtV3zIE4alaQS9a2+WVA8hEFz0Sk6
	 BrmQPCJIkhlZ5JQCUYXmvQ93msLZH7xE7JZbWnOB2xAeb5lzejukW7WHMYADxln1tbtVb
	 ZjYZ5I21qUzJbx4O1svfke/H8o0v+kIxPFXpXWRC+0f4jBUoOgfS7kMxXngXMlK1/AWwc
	 6qdS7gvZsNXF4ggCl8dzi4aCdusOppOn+vkPSd1w1PZ0hGb7udvcEqcwgDPEVO8pqHJ3V
	 tQluNA2F2irYWppuS9Y6/wRl+VOJVwX3vPqRlezF1/aLDZXzwbE7ussq72RnEYLWpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=;
	b=LY87rJh9SILt6yHkRSTspxsB91p1ICPLFXCePJN/CjSpf4zi26zoyDtSPwYthy7Sfy1s
	 5tq/Gop/9+g/4JK+mkGiGBSNibF0O4aJJS0KAx0qmbBzFsLDMndjggkMt9K4zQH4ulxNW
	 cOVxnZx3t/BV44GwIQy021QarHO6Zl5jpAKQ16xOiO7lMN9+gzaloq1bLKRTAt7M8PjTY
	 u6LOl6ibTbW5AAm6VabLDYhvN2fT/53UGvN3ZwVnVNID+xpj76jMyRr98UgSX1ZOqI+HP
	 3VFDq1v5muMErTD+euxfP9pdU1L3pDsFnkQWjM3j4cw/ftxPqp4N6/ug1EetEzO7BFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3YAKKbz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5hvB8Ue;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5EB606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3YAKKbz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5hvB8Ue
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bPMX264862
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=; b=B3YAKKbzrHPnGV9w
	yPpC0MU4fo//AnIrxnhao/dsMUnm7PU8ASwDeUOCwKPN4EcJI5Qqsx4pq4PXu6A1
	IKHO2ELUIMHZ1qgWla7dh6LkjZuTGjtJof5UIKEdhnGdSl/1SmBCPWsFmZY2Tee1
	BdlPichApJVxP8wKxuyHJKA/oLo7kgWbGRCv5ohMqo4oOsIGk4dCpdoLqQuuJpSc
	8oxcIaYJWVC71SFEcScvSAWFYyOQCcbLUxxVouzchueY8BKCiJoc3+JLv9Xze22o
	4oirXBuW8rGSXU1eGAGZSGJHKqQXmPrmomXGwpilYwLqcyqRLlNrJEr5KiKYm85f
	86UjgA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuuvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:25:02 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso481113b3a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492302; x=1798097102; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=;
        b=T5hvB8UeFWSqbqdKpLUvaWbvvNMZ2JsNGWVkUr1q9xq30y5TLQkAZXZ0zDLUmk1ioj
         p4RvZ4XZsIebCb7lJfM3OU/xTg+lBicXBs1abVowwqi8ku5vhIlag4KWJe4LdbDLocIQ
         79zGuh1cP45Xh1i8pEgYzqqe2cBvKa/j9PLGBMAOI4XUGMBWp0OtffyzhRJ9NBh9VVHv
         9l+ZID3F7NviGCk9BP2JzffLGfVDT48c3sxziFibj+viCXSaflQUkWQwzhH0yWhc9k7F
         lye9XIxsXhLm7gKqc6WeFEovzf5QAmnkKva6sm2V4kK/4h2HmMN0/7l+y5rzBq5vZgQj
         yi+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492302; x=1798097102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=;
        b=qxhnhgm8zbrxADz+CyuR9aESqqjNjwG5QZJErjWCeARrJ/hSO7UdKjNfspV7HbTKSV
         5pyuwAw+5xvWkbYvUDCo0Syr7YlQ3zR+sgYLpw1f7KoIzjgCjfQp43/7zOHx8f33+yBs
         ZJVi1YERFlx9kl3zFHfOJmY4YyB/OHSaQ99xVlM7OUEaso8b0nYrHvNif0ZpAlXfBiQh
         tBhc78w2o2BveFX95tl+VlsClqf0NP/8K2ZxOEBRMUlq+D7Plmd20kXVcJbv/iSWbhi5
         o4NO/KCo0th+yU4TJ4RzLoeddr1DA9Z/aPflBCWjIIlEpLynExIjtQnE2uYXieB7Yu6g
         0Odw==
X-Gm-Message-State: AB4q+uEuGscf6FQCY/nFSKWAR0xk4Rl/n0sVMUU1RS8qotvMqtqp89TJ
	LMjb9jAws4OVEq/tNDwgUKQaso8PKMcP86cvAHIhIsLExtBZKxqKr/hOlCCUSqYZIe7YaOBFtLC
	s1KfqT0996IVQxrROke1VfVQnovKzMwfpWz8IzJ0bDFsbxrhAXaM6RlO8Ov2uySc6kcE6EnkhFV
	S/e+Y=
X-Gm-Gg: AZFdTZcAPKaWlMTPgxd2yjgXebPfxCxWjXZK/vbIvEouxo2jEe+muT7rQM0o/rPBbdL
	j7gYUpFMQDKzblQASY7JYJdHulbYDwdBw7tn+AIiv819Aon0UFrBFOxKsa0g419359CdTofIfzC
	A5CfZSmMfCsmi4npnsyxEEaJRDEXGUJgp9aqtvZFSwmdfk5eAi0TleyJkkHgrg7m6TmvaOCoyCS
	HRn18NvMj6qEdTiY01ZqNXb8oiFrIgmWt6/xcZgRhbwwP6Ehwn/KZlCYIQZqb+vPoLTvxUwAmJy
	mwFVzNPTpgCJlx7oteWa2WKitMFILmBQWzaREgYoNVkTrX8F0f0bksL2Ar01QTlxJl1BxdtLGX9
	n8YGsIRviM37xotKcCjxUWqdJCEFWWgRR0iQGgRV6SAI/uf+gc9G7F3MNAbvFmkbW4KBcxzoKVa
	fA4q2hPXebAbJC
X-Received: by 2002:a05:6a00:194a:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f213086df3mr722714b3a.50.1797492302245;
        Wed, 16 Dec 2026 23:25:02 -0800 (PST)
X-Received: by 2002:a05:6a00:194a:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f213086df3mr722697b3a.50.1797492301724;
        Wed, 16 Dec 2026 23:25:01 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm7530533b3a.50.2026.12.16.23.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:25:01 -0800 (PST)
Message-ID: <3acc3d12-bb73-49af-839b-acfc6eb7ece2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:54:58 +0530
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
Subject: Re: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274624@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274624@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238e4e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8
 a=Bl-M3nNObOA2T15p2IsA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX30XXLQuCK/v3
 R+UDgfTlD6Nst7lyHf0t4zoXoIKe0PjwaRDQ7m27xBH0vOFqlC5rkJn3aD3n69+ipG/AB7TL0in
 0cT7xbJA9sg/CHUmDZbiZqKqIt694Mg=
X-Proofpoint-ORIG-GUID: GHBe2j4Byf_i3ZFwV_3IFS2ND055FmGD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX6+cE5biUU5jS
 5AZROrUxR55BJStUoBY51YhzGXr4yZO/7RatpWbOXsZe8BOozBKy25n8QGGhIIpRGDXep/YpHiC
 zWpRTHE97rU6lDN+hJWz1v7TQe4DoxhVFYOPwcVQoxxZQHkjGch2AxYe2zU6mB++xDsj2Nm2jgG
 6TvDBbuSA3a+ZBHR8JEdPuf79CoJSVqDQHllJI6Rj8iYSLZpuSm6tJr5VisA6lqi0DAz2PT+QRc
 Z/OzoTC/9sJh8IjLhesxxng+IGGrzi+gcSV9cfN2JFQpCqUbFNrItbJTRx5HGy4QTdtEHy7SsVt
 c0/ack93OclEi5BAdZ0f1FX+CkH3f31FUCH3JmA3enOeyEiU24SFLTlNXQ0yaFlGgKatSBPW1rL
 lZHPJzJpTjF7a3OWiILKyGmjFwBclMrhN4U1f+E/yxcta4KYOmNq57F2uEGFu/6D+eXrZClQxXc
 Nn0qq87vKnFNKf3p/Ug==
X-Proofpoint-GUID: GHBe2j4Byf_i3ZFwV_3IFS2ND055FmGD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: commit message claims to add existing DP COM v8
>    header
> --
>
> commit 8ccfaa2d03cb7fe45d45d2a8e59f2c1ceedc8c9c
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
>> phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
>>
>> Add the new DP-specific QSERDES COM v8 header file and update the
>> register layout to use DP-specific status register offsets for
>> C_READY_STATUS and CMN_STATUS registers.
>>
>> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
>> Tested-by: Luke Macken <luke@phorex.org>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> [Severity: Low]
> Should the subject and commit message be updated to say that this patch
> includes the existing phy-qcom-qmp-qserdes-dp-com-v8.h header rather than
> adding a new one?
Yes, its mean including the header file.
>
> The header file was already added in commit 212cdedcac11 ("phy: qcom-qmp:
> qserdes-com: Add v8 DP-specific qserdes register offsets"), and this patch
> only adds the #include directive in phy-qcom-qmp-combo.c alongside the
> register layout update.
>
