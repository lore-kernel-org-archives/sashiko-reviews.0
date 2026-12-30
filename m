Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622129;
	b=N6nf9KukZahowtdkqGS8Zv6o+Ej5yrIdB8drNOhSKc6uDLQd2tslfPYTVY8KdGjb/04V
	 KCWS4UH1m9Tu/GKEGq8E6SliQwoQh1y0arz+uwi/sq9kP6tlaZh4KgpE1beBwnZOiigOk
	 Xx6ELNXwfCI+9JbJ4DQYnB74c6l6vNwob6BVaozT5D6R+sdebUCrQyUuMMreCtdIL4mQ0
	 FeXwOV+gZjW/jz1i/2agdgx/qzbtw2RwUsMdQVRJncPijGcwgfjJl/rCLhiSvwy7TSXtr
	 yIiCsFq6nLyz6BVkILzH+W/kxxYhhBxoS7BN/KwqQyGzuMei3MODXErY1w5EVreMWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
	b=inCUzFk3ey7NZ4Dg8qrwQ8YCDA4+YmQFbS3YAbQyzEK+DZ6mpetUGpoHqst1MCzBbxGl
	 3Hqg1i+VlSD2VYO/bekyIuMz7X68mz2CCOYD9bdDxD4f3V7jlZTUQ8/IlW9lLfEa+ovUg
	 UXg0X3DhFeyXTnZiCAg6l3mfmvw2TCg1eVKWYg3wkDSmk303+od5UbeTMmXrWdaLY24bo
	 du5plz9HDaMiAkKE5Cf2eIOTfFz+N30Ov8N1UENA+FgHB7g4ol5OASIHT95k5T5N1EORy
	 fs/EF/RZ/azS6ZP7AloM9kxSC1E9WffnOCPYNJAmFWu2hQr6Wr9xoqzguNNhvD/wm+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YmYm/54r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+fCCuTl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A35606A686
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A35606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmYm/54r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+fCCuTl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8mF1201301
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=; b=YmYm/54rWdPz6In2
	4uDKGfIpRisSajw4Xo1j+C6iWgxvI2BskQNw3Ghszp9ckzePp434QoIv9OqRUjX3
	NEPjjUFhxt3CP3yAAgPNQEd51FSSjD9hOyxAZEC6M93oF4jB3MS3PAQ58RemWm6x
	XYZrff7WrmKCkS4yKqsYE2LG5CjIBTP6YE7aNQuqL7fD4jcZrSW1PQ7K65aH1lu9
	HMo62cq0H67EObVaauwpeNDge3PtmMZ2G4kcsnxwmSXWqN5g3rU7gMSZMRXnQpn7
	d55BG+fB2KPG+XcAb8JcxtVxqubL/eaR3DQJfKe2ZsnKkexyAPlLOWNFaBBbJcVC
	g+CfmQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a6kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:15:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so629877a91.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622128; x=1799226928; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=c+fCCuTlw3H9pHCP7NKEmL7XeXNZFMSgNRiJ7ahYzEARVPUDnJGJEMS4GQL0niG6qn
         mMs+ejMpM0Mpb6AZNpYhmgeLuez/YxN3a/Av/0NkcZ1A5rCxgPlc0At73bKiDLgkIJ7b
         oqvIPlQTYjPhdq3RxIgDOqg/nCv3YcqfBaYU2PqyQvYENQVexe57Lx6Y+vXVWrhIGipe
         ehakssmXFQVqdpm7K1V+HQsSOPOOoRZPHEj1TxJ4Fz/lh9HcGjiDB0bxHQ8zRF3R57J2
         XUBHAJNroJxCdzJEVO97dzjw0/+O4ntKUfyVBX4O0fWwAtkbW0lV0J+ixYhTJyDQ5Z/B
         cFqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622128; x=1799226928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=l4vqxqKUaukvPLNEvEO+etVpamaJXS7o0Mid2fabZlGZV6ucMVE5mql0bJdfp8LIpX
         cfeyAmz0yE0sGXakBeakNDmuQytngenZNK9QksxRj2y/0YtuIkRmH4Wz775J7liUa8/G
         FZg3YNe4HoPiTlK8v2xzkTg2xXekDQLIzhkGQvEb1SmB0uoGxXD6s8xyE97UiR7kyA/y
         3AcAdxV07j3ETTODBaXNDd78Jd2sFnPE3MHRlUIlTQHPIZF5UPR26kvuV50SvOGNJf/a
         cxCk4yCjsyaY61hPJRfIxUoV1tVpnFlPkrNoEVCncByO5OO4xL9KHKrpkBe9tYDyvtR3
         yUgQ==
X-Gm-Message-State: AB4q+uE7txyjfDKBNU1VCitvn6m4SntHyPZbuqz9jlwPATsgHB55qgqk
	pLX0Uy1g2TNYlBg33vbSm+BSrDRVOcmrngjEBjvG/4YUs+Rm6s4eZ97g78Scfc9KHBbaNRwQb1U
	WIUs3I22E7tZnRD6s9S1y8C6DBF8UWbHIAe9VRNrZyFuVreU0lQdKcabjI+O8tjhyH4toqnP9qp
	yA+YA=
X-Gm-Gg: AZFdTZdkDIi+N84AAorXWx/1Bm56eUYHrS5N9dXz5xdJpTduTSbjEn7wFXvtAwg5bTv
	nrv2LtYOYi3xWLfp5LQmzzHMGO+y6JjOkHvAuZaoH5yS+WkKr/SaJnXdlF+/n0XlOOEaNxfJgiG
	+svNA3zrNacVUw2YcyAOsIgdR5bp/eefMVyHM3dOP6KDyJiQkhHTRCUFhTj+WANIGkaZurPx+Yy
	NOkjLgg2zYCeMIV/sSj4eWLoV+vtF3dixZf2AHEvfSuAemR+v9hT9IhQhxERnBOL5VGOC1q7le2
	q7tAhhS/EHNj4+A0nsfzMYCXBIV8KTr7eY4+LaeFmNPwREDm0rVNlS56YBYpFBKH3yEgcO2Ho4z
	o66HsLpQEHVPIed6xd9eFH9W1Z8zYO8iXSPwBuQkf3VMpU0LSSDNdpWNBgq2kjyYxIjNDctZ9YK
	o9qEt3E9ZVLJfe1a4=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926211a91.49.1798622128027;
        Wed, 30 Dec 2026 01:15:28 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926183a91.49.1798622127279;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:26 -0800 (PST)
Message-ID: <26548e89-dad8-432d-8d4b-b68364df9df5@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:23 +0530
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
Subject: Re: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290508@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX7waN6ThCnned
 LmmOnaShY80RvseKjUV5WL+08JEiyTX6rxTcfoOlD/3eDv29YTC9BaBGOeUV+kH0yOQaX3Rdhra
 QyPJvcUJPf8EQw6u3AEKVVtSydIm22v81VNe2r2w5uAbl6ZJJgh3bYorJApIMuHU+rzdiaL+Gx2
 OdKtd4vGe37aFksFnhseVvOYvjZCbxICwCnL+YxM+vluKUiGTjn1dnELRAlkKFWwMzrr+PZlBQ5
 e9/HywGuvpsNlTblcwwDwyiIbMVrG4JTTAHlDntV8LKHmKWud20zm/t7qD/XPLEfSgTpSwdBQIc
 9EsmH89aFqf/if6UKxCVCqm09OS5axjMIK/p/NxoWdnVBMvtoP1sko9nPzd1+S7WM6RbE5P2rN6
 bLLcOHRjZRme+J/JCROjUPdqrR7viGUTGHmIloeE3sAXfuTyiqO6YFzpoypB75SJGozgQ20QKhL
 jyj3Qku4QG/+heICgzQ==
X-Proofpoint-ORIG-GUID: QjfMlV3Z1dDmYUawBduGKUk087bKNIuW
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34cbb0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KgLFhj1lbkuSEzu9UogA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: QjfMlV3Z1dDmYUawBduGKUk087bKNIuW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXzebRqyBhEhET
 a3twZEMLU3n6uoWQ97j2YzWYExPSgxZ0yT8GU8NjRdANAPloxJBu/FYE/+HoG38LiNCgqqGkyKe
 N8U5hARG8FetMv2OEgFEUiApEo+yV7s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>>   		return ret;
> 
> [Severity: Medium]
> Can runtime resume actually recover qcom->state_lost after a failed system
> resume?
> 
> When dwc3_qcom_resume() fails in system resume, dwc3_qcom_pm_resume() returns
> early without clearing qcom->pm_suspended or calling dwc3_pm_resume().  The
> device stays RPM_ACTIVE with clocks off (and possibly in reset), so a later
> runtime or system suspend can access unclocked DWC3 registers.
> 
> If dwc3_qcom_runtime_resume() later runs, it resets the controller and clears
> qcom->state_lost, but dwc3_resume_common() skips dwc3_core_init_for_resume()
> on PMSG_AUTO_RESUME in host and OTG modes.  It also leaves qcom->pm_suspended
> set, so qcom_dwc3_resume_irq() ignores later wakeup interrupts.
> 

A failed glue resume is not recoverable, as in mainline; it is listed as 
a limitation in the cover letter. The recovery here covers a successful 
reset only.

>>   	return 0;
> 
> [Severity: High]
> Does dwc3_qcom_resume() miss restoring QSCRATCH_GENERAL_CFG after the reset
> on controllers with qcom,select-utmi-as-pipe-clk?
> 
> dwc3_qcom_probe() keeps ignore_pipe_clk in a local variable and only calls
> dwc3_qcom_select_utmi_clk() at probe time.  Power loss and the reset wipe
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW, leaving dwc3_core_init_for_resume()
> waiting on a nonexistent PIPE clock on high-speed-only controllers.
> 
> Saving ignore_pipe_clk in struct dwc3_qcom and calling
> dwc3_qcom_select_utmi_clk() after enabling clocks when qcom->state_lost is
> set would restore the mux before dwc3_pm_resume().
> 

Known. The restore is carried by Filippo Falezza's "usb: dwc3: qcom: 
Restore UTMI PIPE clock on resume" [1], which this series depends on 
(see the cover letter). It has to run after the reset added here. In the 
next version the SA8255P HS-only case is derived from phy-names rather 
than the property, so that patch needs to store the derived value.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
