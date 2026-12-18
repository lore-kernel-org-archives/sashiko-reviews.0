Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600334;
	b=wF9+icCVqFg1bzLa2ZzAfqmA7V86zDlgYU0YyAk/eJKDcxFWWYTmbsueDBv5D/szzEw3
	 wENoIR0PL0wxnC6YPfK+v6H4Tsfl4wArpnGLYSNF4E3nMeQXH/4poFj7cp2XgWW2Fb8om
	 7RMo4nCJZbhBA/fCpfXCTAII30eCm/AO/n54aPAmST8Dps4i1j0Jih4lG44GqT2sP7AvN
	 iVznrRy2fzP3kEalzRzAw0K6gJQYakCT36dmc4RilyCA58F1c8N5CHD26BeaGSALtk4F4
	 o/73c/4Jq5G+QD4KozbjT21VRWoy1xhRTCd84yJhyp5kfLWCa7vad7kn+66dz0jawlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
	b=dYLCxAWQ1Bvsuh5H2LD6FAhxJ4OZprPGjnyAJy04PN4JUZgKkDhrJHmxjWF3diUIn/ja
	 JVSXH0AIenb8iC+SD9Zb/S1h29GdJsZydMCvj5v+b5NEgHm8nWKbdQBkFykW1Grqe3Y2k
	 Vdn+0ITweo5i7KMRYl9/y+8/bWm8bFD2/i7dU81qouDcEOIOsdv/DCYvKLsv2oC+m/wEm
	 nsjPMY1TkIAVF7d6GHicV4XjgBWI9n5X1hFdWMT6CSNWlHSisfLEIYzsdp7H9TLlH69SQ
	 BRXmkUwW/e7PSeAGOw/Z6NXoRjcpHhxg3pkB42i9MTG9TQ4C6Ue5+16FF15g+QN2b/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktvSFGrZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C4C606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C4C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktvSFGrZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICxALZ3972265
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=; b=A16wq0wiEDC7yklX
	CvZCQ4rBL4if0yE+F1KEo0PRUlZY/OVdSkLUog2qk3m+oFr+5TDY1gWbI4LmRPus
	guB4zry6xSV08ZiAfx+JKumJAcp9mjq4cBI4Yq8+8rcke7oLeRw6khLQ2wZUExx/
	yBnyWMU56cwVs8xZM1ItOnIM/mf4G7zOwn+06RH4a6VznoEKLbrGfUGmbClxitIZ
	J+QYYEGemaZV0SawRzNth33KL6OBmmovfmG58XS7QkrutYkY/nqGC2Yta3cbIe0y
	has4sWvt3A/ZDscH/+Wrc8b2Lgi76WQmwGI8o9s2YKCodrayrx45xagSbsBzDHno
	cfqu/A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang35d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 13:25:32 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1111877a12.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600332; x=1798205132; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=ktvSFGrZjhRqLCFpyMSD1tWAn0wmSyDwC5INX3bgTaSj0HeUzi6TTl40eIZPmZV0LP
         2v+c3vYoOq3MMArU+2lfxoYHf0as5mSAWaMhTsrE4Piz0gn1pGhCjVxPy7ab8h3Kt7ZT
         2Qh/MQwQk7iLECUgeD92S44jhreOS6Trm9gaZz1/h8gzxiTFGDuNSuOTAMGKnZmVgz3n
         WQPP+rvEyf8UeGIbk0xdTDzwU+MXufP+jhEC2FwyoL4pYnstIEr+CVylZqOn2bKEvVCs
         6OaOpSLS7N8hIdnND9I2gLG90+hKsTnyoOLNMoS+LnZXQFnWxVyAGB1fZ2+8h+Bu4bVY
         magA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600332; x=1798205132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=1/o7xACNyuQKbfSWX1Ub5HL4Uwh7+WJ5IVHDSs3HMVZ8dPGQ3N9OrwWtUYiJl+B30D
         caC9Dl497VQxRBVg/Gbc5yqzkciZWIIJE9c3mtHVAKnhT3SksOSnj7MFMqqnR5MEyCVW
         /XlPpB2FVjP/WSb4QOR2XVnVhCAZWesD0w1trclAdHT3svEqF7FCD35aZMkKQl2WVHw0
         1872UO+VMaG0OtzPEyYu28EUlcORZcljScn3n6a3TjRn9zkduw2DNm7dDWpcxP06zA+7
         OJznlgYbD4L3HS56ENuWC1TBlVbmSAekBEi2Qy6hIlQ4YnlgYB3u5g53UjNphXAbe/84
         /dMA==
X-Gm-Message-State: AB4q+uGZFHDiPR/4n+8MAFRDqGCWnQvpaWyD5r5EHU0cmFR/2Uw3ct77
	4XHc1jY86ZVawHctAuVV4dNrXWTAI9VDuKacOjhl/Y/kYSfmpICSs5I8G6eXclllu0qXl39LtFr
	KK8b5tthhYKuTKYr3wTMdm6C0bSW37wFZKjroQ4dSQY059grzHT6wrol8qIb/+LodnGGPZCXa/a
	6orn8=
X-Gm-Gg: AZFdTZffF0Nfcf/9rivNC3HW+x1uuVd9unvm/lQi52Y/layy1satndXGSVaF/Sul7Dz
	AFe/AAMPbj0AP7Gea+AS1GuQ7ZfKD0/iBlaT1lZUyAnQJjJ9y1bAv7451knqlp/W2m5gedjbw1s
	g8ReyvjNPgVh3Lvp2OPW0JDqqXnpeu9Wv5u/wZqvtMsQCFZbJUkHIVLdVbfDFFt/zBh37/JWL5u
	RFG3VMTuLG6NCY6qUcImdQrh6ckJ0nLAmXkAHmjtrSKrNti3sEw5kfSgxAiR8qjy/hu5b4+YaQi
	Iv6AtGY5vl6lpt0Vag/siRatia8z1zFBaOLtc90mDBWfc6U07MWqNHwpCe9FtsJ80WaxGBLyjt9
	ju1EWwTX1Wl4+FFfteX9ValBcZPYUOY1JiEAzNtUXosMnPLBaX7dT7pK1uUY3BYqScN6YaVC1Zw
	Ewmbbud+XlHQYc
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587537a91.17.1797600331551;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587523a91.17.1797600331017;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm11368665b3a.56.2026.12.18.05.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:30 -0800 (PST)
Message-ID: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:26 +0530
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
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277762@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25344c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wagSx8mppmel3z3lW08A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX8sniiXQyKbES
 dlgClUexZZbNsX+eQrV7DNvuG/NjEvVt8SUI4rEjbBTjuM8Fp9IYcHubgz5iAm0rQTZMXhc+FIG
 9U3lcPX356vCfPXZ78sizo52CTFa7vNAfr2/tyyLRS6UIYU43HakHDK5M7ur1q8n/h1CIDhiUK/
 3Mh1WdiQFWgrQLQuIq05cCTQVUGpjsyKQTL6JVDjhp2HjNp+seufulaSsW7rTWfxEwl0OxGkIfR
 8xOF7+uKYduEr524pJAaKFPlxRN1iUchvKX6msN7aWYbYdBC0glB3Z3GusHq1NkgvHJFPKT7B2W
 K56HAyhiIqH5Uf0pjAqMG1upocNnnEHJqQ+o0Z96FTikvePhkqd4wVor7iiQuMvIUbMRBZD8GsI
 0MhkqK0INxfKYUavpfR/uIWEHnR8YbleP0nlPH6jH3xcpvLFpFGk9rLhzC+KJHvaT7R8C/Jw2dT
 kplgXCIAP2Qy3SzMr1w==
X-Proofpoint-ORIG-GUID: sKMvQeV8hm0OC0GcpYF1DqUvNWm0BO0D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX4sypEPa5ouPq
 73VfrugjCBUYzwLEdk+9PYM2DITlUNkkAw1EooROS0ghgaxIaGZtmEiF10GUMQynibpREan3Ivm
 TtQOdRljKNSzJXC15+EN5V+oxxO1lNs=
X-Proofpoint-GUID: sKMvQeV8hm0OC0GcpYF1DqUvNWm0BO0D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053


On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
>    in commit log
> --
>
> commit bce373502b4fdc78ed508e2029c78b12507c0e67
> Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
>
> dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
>
> This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> devicetree binding.
>
>> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
>> differences against SM8750 (v12.0):
>>   - Added additional DSPP blocks
>>   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>>   - Added one more DP
> [Severity: Low]
> Is the SM8750 interface comparison accurate?
>
> sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
As per the Pakala DPU block diagram, INTF_5 is present.
>
