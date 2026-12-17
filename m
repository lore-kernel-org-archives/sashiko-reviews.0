Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513871;
	b=vejuZNg9RjA8VcxvF1PFPgWTo0lKTjM2CgZ6vqE7kxbDAt2A4smzX4XhNfaygrEMRhnP
	 aCcSEWw2XZCLD1JnXVlRVphniHGFOo1zlpfKFeMVoPrNFHtTFfL3WB1091KSvT0QnHmij
	 ouYg2gGSPIGP433nZz728wTxVd3+/a7ELOEcp5zfbvM+Jj7RaWrVwYxAZoOx/kPqUkrxh
	 SWPtf/lzAIUh0YSEUW+3Z139vIRp/B6XOFPLOmVYvSnHWbUPCo9W9tByzPZGercCPdOTG
	 Brx3eyxqultrbxxqSl7kFrKJKz0+pjaIR2DfHVMRKSivSwLCqhfWF7iIywVuzpJr1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=;
	b=43uh7mFEAAG3TKFcJLBnEOLdGC4JF987B+48oVTh8UHa3Hf95WO6r3i/ZzG4SBY7EPQJ
	 PCHsENoTqEGXV8pEl2QZy73dy4Q2OVXaPnNSmDHHPal+wy47B1OeQsVEC+pMuO1uTAgHM
	 bRKmtOiN88WK9ILLlU+Bs5mbWo67Jnp/NXBBdQTbByHIXfibYaS0N92gx/c7zhGijdRf3
	 lRqQSVsucXOs3+bOFSAac8Dg+dG/rDkITrn/emp880PAElxxXyif59p9DewIRjS+SEjI3
	 2XQWDJmH50/nM3u3n2zKLnl287UN8GaDMMZp92b0lWlyGu7IzxJfdUG4hcnBDEAE0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NQCg/DlC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UH5fSVlW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0458C606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0458C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQCg/DlC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UH5fSVlW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQUr5109766
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:24:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=; b=NQCg/DlCzfRDcVUS
	xAYyB5Vvkl8LEpFGDgvws4ov49QuIWes5Zyaf2mShuw9RI2QODLET+hO1eUsMf+z
	aSuFS9Nzh/e0+eNLXeHdwxaEs9XLQ9PjF0Nf+QYufmT8dfbp1OLe+FP0JbMV0FSW
	z/OZe0EuoPiYo2+DFqm5ozmv3sgGqCF6WLJiO7xvZgYi6MWcuX9EBFH2XFszEI4L
	pl+RgDCtqilsYvpPsJeePi6Zup44ciIAQJgcReOh3hOm1qzStq2u4mcx35iXJnhh
	iecYQqtor/c1q61YM7NzmjENROYLY6JHw8dHYDq62MKC0C/CbtD81jp3Z26ZoZ9T
	QEX3Zg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0hua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:24:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce18f535d81so461771a12.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797513869; x=1798118669; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=;
        b=UH5fSVlWUXN88i7I0lV1IpUG7muMniiWAR/SR4/uqI5VAOvmdSkDlEQ4obB8+xMHPG
         ++4Z11JY8YBhCOqioVASuP6A7imhVZxQ4eT+vE4EMKuZ4e7lSsnH+vQRJLnRFqp1OlRU
         y1BuCFnsZ0Tl6quLz9ZnP/YBlIImjAhGTzPNOz6qyN4e1o9PmEAWz+4Lu4AB4T5rPQgL
         tc+tD7yBLJAZSQL8iJd/pVCnMFFisFnitamdnpYl3XTl3MKv+uX52eU1+exqN3TpFvl9
         pGi61OZkw3DrS2XgBce63xiXmv5ywh+bc6wg2DF3rZortOeowqRhjlS4OjDYNRA4JN2w
         GKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513869; x=1798118669;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=;
        b=rhILj79uQsjVfg1/jK1A2oM5h6c2JvVnEu0me2JfD0+onX99uboLHtoLdTL4TAiERw
         LPWwVqZWLGoDk7ABnyqd60loSmm45XSbFMqvkYw/+w+6dz4tZtEKl2cirvKkw9lyFYxk
         qJGkzK88XlmdjqS89RrqejXDyo8u8QPDGdSfWOH1mGgOOlZMLp569qk8Jj4ka5EU53dZ
         7p+MygLO2mKPfeSHdQ8CyvOXuuw2H/egfIQ2DmiSMXACzFz1CV8pbGWyQQUHpssrSRjY
         9bZcCOZadEGe2EmPzaSbvgmYMe2dbC2J9dJ+3LG3sQil+WugxDwEmwDYvaXuhbRw1BMa
         Fp4Q==
X-Gm-Message-State: AB4q+uG/DUEQmkqdq24aJhF3lKsDTr3zujag4NnQ8dsBgZeootSrrW9W
	k0t63XgnFhVnRfN8qwnaSBH1otqTAtBqwZgO3j6ZX4/l+bofVvoJOo6ab3l9Bzbn/78u6pm4D6o
	DBsxMo+284c5O5mv80Gm6sRZAHsqbjW9/HR7xrSMB8g+KWLvfjRWixmR1vAfEKxnWuUBNiZtLuA
	LSU7U=
X-Gm-Gg: AZFdTZfpa2TrQ9391OIxEiBiW1ZbanILTv0Cl9nxiphmPCItJvKejNJn0kqTWmu6CKm
	iLgFwqfq2WabyCpCAMz4kt5Djq+I/y4XzfscHD8RkvqhbXp1RPc3lly6KZEShpBd75aXY/XGwW2
	PrM/5ds8X2o14BSwh3mxb7jENwDu9Yvbo6QVg1IEkow2TUKL+HSZUjgEfB+SeTbsXQkSFLgzqt0
	l5h/Mh0UjSAxR2wmLJsUgPWYfFSq4wriBMlLMEd9SgsPsX5+IG8SPsjVEMQHCHPAhKak2ciZgBg
	+SGYpjR1Lvs5UVCzteOza7HxuwJD9cXMRMr9J/ANjJ+Z+hDuJGnCJID7zRp5tdVUJ/LhnboYlOt
	hBFmvW4Y4jcnAHqtpc0pH9lRFSmLSte8/QQyNO2bGFvkvz1bi91sbtT095q3AxfeS6eMzL8SPvX
	xF729FcHZcvzkf
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1356741a91.15.1797513868562;
        Thu, 17 Dec 2026 05:24:28 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1356723a91.15.1797513867986;
        Thu, 17 Dec 2026 05:24:27 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm16791716a91.1.2026.12.17.05.24.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:24:27 -0800 (PST)
Message-ID: <3ed51481-95fc-4508-adeb-782f977a39e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:54:24 +0530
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
Subject: Re: [PATCH v9 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275295@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275295@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3477FCMRyG7GhtRb4cTv6pNvOxCUzTTQ
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e28d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8
 a=Bl-M3nNObOA2T15p2IsA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: 3477FCMRyG7GhtRb4cTv6pNvOxCUzTTQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX32ZlH4ir3yEi
 1GLIBEtDDL6ViGqJwflmyFe2SkaxCRFTRkp0dYJBdwwGhiJJX6BDc96kYRk2h3eUAM4cPmHk+yj
 3uzu7PD+teThCVVCwT0N4+u7ItK4CRzQsgsyS3MN1YCc2gmCjPNQxEc54SF26LK9eDM5bkNeiW5
 5KFW1+KC+pz+izU+u0Fxq0jTDIF6cPNKyc4EhAVX/R6obw3IY75C0jbCSTbafDh0k3Jwnfmd+sR
 l4bkJZ14RQnUXShPqAO1iFIqXN591qXWUmuLOBxCwHgQTBtz03Q4ZC84BqiOB+yzL4E0SRdEFUM
 8u7URdoTQqJ69LhMjiV8YJ12qW3a+zTHsGHh3sGBv+C9NrASujC8KzX6zjmTzF0JRDo1vHTwhCk
 igPHgZAsZIDsilnLPXSTfdFqtHPDGdErxGlhpsRJum0hxwN1LnXDPk8nzSRg989FRk6mwTBgFv2
 puIJPLC/7ffaj5IUaeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXxr3VHhXueojE
 uFPP9wgW6Vt65anHt86+BARNsWr3pFXTNYgkallvS3p8EBLDi7PSDglgbSAE+trpKRvp2DuOQjn
 A1ZAwERc1RY0P0ZUeBqBIZsau1jME8c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053


On 12/17/2026 6:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: commit message claims to add existing DP COM v8
>    header
> --
>
> commit 3fc0a778d54cbd0191d9fafc7e52a827dbf587ff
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
> adding a new header file?
Add means including the header file not adding a new one.
> The diff only adds an #include directive to phy-qcom-qmp-combo.c; the header
> file itself was already added in commit 212cdedcac11 ("phy: qcom-qmp:
> qserdes-com: Add v8 DP-specific qserdes register offsets").
>
