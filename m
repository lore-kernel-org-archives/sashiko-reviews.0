Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622162;
	b=dQpgpgAGF3Rt6YpvwxWVy8Cb5Cqi2SH4wtraWAkNnsk2nvMU+Dcy4Oc44i6Ky1DQZHdJ
	 wuV3D+NI3asY6iwMlHq65sACFRQTc5rbPHnZH5H8kW5acp2SnaNKwkLT6uyDp+xNMcE2q
	 jM/eTmgdwu5HhiJNvpyiSP/dmCf0K411zPe9qxZjyFh2iNn1iIxO7T3X/8TkKW9rR9kCZ
	 rMBBqNJoJRY6yOKCPBbHTEeZNyenYKWYkAuioiAWfZRuLSUfgnxFrtJlGpNvlaDrTmubm
	 5UmXYcsWt1ifAPJKSdC2oEQOBSnm6Jaw0Px5oEgPWLqDAFD4FOFpcx5OLkgbKeJzeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
	b=0VbdbZXhMbYDaObzP8KOpP58G0FwMMd4AhWZZ2Vmg003MqmdjPI+M+cC1+5r0EfwBQKR
	 geE1j7vWZgaRW7sa1xXr4vd7xWwRMBVrnILVDnmnIBxrO3nhRfPZCnpe2j44afMJEtOc9
	 5qPJm5+ncE+ewS1zMc/1Hw90RArNUdwDogSeTcrVC+RwNzMRyia/QnDUbwP6U8LedXlKb
	 6R4ZdNNV3Pq3kMasUu21WqNOt5zkgud9ucTmNpUKDtzPSAxR3f6cetZdco1yPUJGFjbNV
	 ZnxlXfkiQwKzIZyCBL+GQpxXInXFEgIbR3MxOe/sGuJUpu8o6Qrg9HBzB5pttqT7p7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7ON+kCl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664A0606A335
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7ON+kCl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8CC1201309
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=; b=lGsovfFS3UBKqbsd
	5glq+VYcgBNl0BTgjt+gX1SSrIZmzxUZVv3v3HoXzaXyVrx2T+htCcJNmwLIGDC9
	SNW983ziNmeI+9u4YMgfQL7Fxi4EAg/BMdjsGalNRE1QMPmr3xbkf3VMjUymfuq4
	CIUpjb5GdHrzHf3WsVMah+EVuR7xYYLSo7udD0lSRo3bTovVkHjWn5oV62YfvNJK
	KhuvR5kezr9My7hW2+cEqWY8QW89lBiKVL4s4qmxnE2qxdvfYzv46Dk4ADwlzJk6
	v9ZUnkxrqaF1+rkgVSKJs4yI5mqchdqk7NEXGz5AzuwG/dwB4d1Rn9C04l/9gLR1
	/2KNFg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a6pb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:16:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so1815990b3a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622161; x=1799226961; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=O7ON+kCl/mv3qreLq9ZXeij1oAhK8HjR09SglEZ0xGWZOICLSZdEBYtBFlEGfWDRsf
         ao4XwlEYss5u5mvj0PiGS6eRcSjSegySCMKTtsyaypsAzrYlIse6kB7AYjZAWaZzD/xH
         UTD4XLcw8o8p2vqWj36TnS0m4wOE07Xh2H85Ek3ixvqyl9HTj6nqGGh5TyBYcj5Gh5yc
         NVq3/8srTZtaKrrk4pG3Ta78yMnHJiB8FPPiaMIYv1zrRDpK+FaGpGfaKBWhmRgPRtBv
         CkjxLtrK5gpCfY9oYSy99j752UA2hO5x0co/et6AykWH+2cCHb7DcpQD+al8SPNJrCNz
         b6wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622161; x=1799226961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=rizyaXlqHOjVZ6VBwu+e3uI6180xV4r79zP8huIgdSCLh+6utiH9160GHmu7XTCjdg
         h4tagHA+NlYFdRbaekABI7gie5uyqOrcKrzCY9aM0dkC7qryllF5BJ1l9uvfYcS95w4S
         kuZnUCCwttbPKSGwxxgionH1VxbQga+d3TatHXETWYUtBbKNPLUF7fbVj/fMNZ0GYlqW
         wTOQqMj48yUmfsJ1RrpYMzhyZhJrANPqaEKDkqPFT4aEEDBxk6NHXJ+vgxtqMGrd9BNY
         t/vz8r8jDg9gw4LdV0T/i5cz9gxEDSISVgAchyvEEmIB9xJpSW3swIp9yCNZ+JuhunKZ
         xB1Q==
X-Gm-Message-State: AB4q+uG53I7Heq5+TWFP8Vuk+cncvyWGRvmvnr5IGi8WDj4z3vTD4Cu3
	HHd8Pv8PxCdsXdu7hkLqhyrNi4Aib7STs+EyTL4A2guOWyL6rEx2v9FGnp1RTtlcfdatnoloj9f
	pMjiYvLS0+rMoX7cwy4lTeqtC0/70tSWpib/Tj7uB3GuNB5jQDr0eu4yGUhlPF0EhdCgJlFhHhw
	NX+Mk=
X-Gm-Gg: AZFdTZdt4fQ97muUxH7AYuMBH+uQpkivlSZRihUkDvq4AZGbAxbdbxz3he6L6q3Ti6a
	gwydl/0LCecqO51EtTHNbyfc6Ks0b5dTbA1V+c/V/d/f/WBOcfWw6MXIPjwcmnJyIKP/jUciVMV
	mfjqWa0rg4hpfbdq52S/3K+A/oY9NPyZTsFo+g8rTgd7j4K6vtg9wbN83Uc3OhUDN9/QLYiLO1w
	Z3NDci2JD6Ao5n42+MGFv6sjbLpfMepbxvPtzHqqpjFex9c/ZBHaYyWjCgKoanoOxsvY/6nVaap
	1zhqk3vY2MSXS5I/1pLWfve6GQSCdsBJZ3uwSHOlD5pOxYE3tvojcfKyPytCQBMFfaqTGYZxlpe
	gk1I+DBPSsqpEHjA/WtPYMNyz/wgLaKJfQO9yVbecr3LsFfIGkX6zMpw8htDlh/vdBUtU42YTl2
	oEYm2YRK1BdeI8d48=
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283512b3a.27.1798622160958;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283502b3a.27.1798622160485;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm23845424b3a.3.2026.12.30.01.15.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Message-ID: <4aadf693-8a70-44f3-b370-e2872eb5705c@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:55 +0530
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
Subject: Re: [PATCH v7 5/6] usb: dwc3: qcom: Support firmware-managed resource
 states for power management
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290509@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290509@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+LUQ+T5byA/I
 CL/K+fYIDWoW5SadVIbMEGGr6jkh3pYZFpuh80e9q4PVIB9v7YEqvEnj1L8hkW90OPrtjmqd6cY
 9BGgADUGDMRPQk8AOYrdVgNLsWCr6jZSlk/Hs1AUTAZEJCUF15Eu06u3ZXjwM2sbpnRIE/Q6Ff8
 2G9iEUJi+1w7G8hhUYPgQetyGql09QR9PIq015CeBEjCIn5tFsjY83WEKQ/AL7W2dZ6cNg2ZWAm
 eX21EEys5wrtajWEv+qR071XAzdvZ/oG4UDuTYiSX3K9WR6Uz8iOywkG2bT3sohTpolHNGBaE7r
 tf+GwvKuE8FjxeWqUyUucGYfzc3N9+7JoYzTwGVN+3Cfs54QcfGa7PELewt/tYe+zZyYu92JUmV
 E3hZHM6pOyBV43+KfWGzJVleLrxP8BSL2i9o2H8T/St7wCQgEtvQsA5bI77/YjQsjnKq4lx2Ygh
 eWFhWKMyAC2IJANagbw==
X-Proofpoint-ORIG-GUID: Ngv7drm9dXnd6qdizYKndB9FaOCfv0xD
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34cbd1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=21kyl6Tx6I3r1r0pf7oA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: Ngv7drm9dXnd6qdizYKndB9FaOCfv0xD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX26K7n6eMk9gF
 +ukRUDNeCy/KpSBdS80xmWojV1K9T+IykB6cs2ghUnnXc3bw6Mcxq3ZMzAwxhI95VWypCuxpmIm
 r39DxDH6EnzO7Hi83cFQoNQ+wyAR+gg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>> +	}
> 
> [Severity: High]
> Does system resume lose the QSCRATCH_GENERAL_CFG UTMI-as-PIPE clock
> configuration after the controller reset?
> 
> sa8255p_dwc3_qcom_priv_data sets power_lost_in_suspend, and
> Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml requires
> qcom,select-utmi-as-pipe-clk on high-speed-only SA8255P controllers
> without a USB3 PHY.  dwc3_qcom_probe() only reads that property into a
> local variable and calls dwc3_qcom_select_utmi_clk() once at probe.
> 
> After power loss and dwc3_qcom_reset(), Qscratch returns to power-on
> defaults, and dwc3_qcom_resume() restores VBUS override but not
> QSCRATCH_GENERAL_CFG.  Without PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW
> restored, dwc3_pm_resume() -> dwc3_core_init() -> dwc3_core_soft_reset()
> can fail or hang when no PIPE3 clock is present.
> 
> The !held recovery reset in dwc3_qcom_remove() has the same omission
> before calling dwc3_core_remove().  Saving ignore_pipe_clk in struct
> dwc3_qcom and re-running dwc3_qcom_select_utmi_clk() after
> dwc3_qcom_reset() would avoid this.
> 
> [ ... ]
> 

Same as the reply to patch 3 [1]. The reset in the !held recovery path 
in remove() is covered by the same dependency.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

>> +			}
> 
> [Severity: Medium]
> Can this early return leave dangling registrations pointing to freed
> qcom->dwc memory?
> 
> Platform .remove returns void and cannot abort unbind, so
> device_unbind_cleanup() -> devres_release_all() still frees the
> devm-allocated struct dwc3_qcom right after dwc3_qcom_remove() returns.
> 
> Skipping dwc3_core_remove() leaves non-devm objects registered by
> dwc3_core_probe() (such as dwc->role_sw and power_supply/extcon
> notifiers) referencing freed memory, causing a use-after-free on later
> sysfs reads or notifier callbacks.
> 

Pre-existing for the non-firmware path (early return when the runtime 
resume fails). The firmware-managed path only adds the reset-failure 
return, where the controller cannot be accessed. Not changed here.

>>   	dwc3_core_remove(&qcom->dwc);
> 
> [Severity: Medium]
> Does the !held fallback enter dwc3_core_remove() while host wakeup IRQs
> are still armed?
> 
> If pm_runtime_resume_and_get() fails before dwc3_qcom_runtime_resume()
> runs, the wakeup IRQs armed by dwc3_qcom_runtime_suspend() remain
> enabled, and the fallback neither disables nor synchronizes them before
> unregistering xHCI:
> 
> CPU0                              CPU1
> dwc3_qcom_remove()
>    dwc3_core_remove()
>      dwc3_host_exit()
>        platform_device_unregister(dwc->xhci)
>                                    qcom_dwc3_resume_irq()
>                                      if (dwc3_qcom_is_host(qcom))
>                                        pm_runtime_resume(&dwc->xhci->dev)
>                                          <-- use-after-free
>        dwc->xhci = NULL
> 
> Because dwc3_qcom_remove() is also wired to .shutdown, where devres
> cleanup does not run, armed wakeup IRQs are also left enabled after
> shutdown powers off the controller.
> 
> [ ... ]
> 

Wakeup is not enabled on the firmware-managed setup, so the wake IRQ 
thread does not run there. The IRQs armed by runtime suspend are not 
touched by this fallback, and the .shutdown wiring to dwc3_qcom_remove() 
predates this series. Making remove() and shutdown disarm and 
synchronize the wake IRQs belongs with the patch that enables wakeup.

>>   }
> 
> [Severity: Medium]
> Does this early return leave qcom->dev in RPM_ACTIVE after a failed
> system resume, bypassing the recovery path in dwc3_qcom_remove()?
> 
> On qcom,sa8255p-dwc3, dwc3_qcom_prepare() runtime-resumes dev before
> system suspend because power_lost_in_suspend is set, so qcom->dev enters
> suspend as RPM_ACTIVE.  If dwc3_qcom_resume() fails in
> dwc3_qcom_domains_get() or dwc3_qcom_reset(), returning here skips
> dwc3_pm_resume() without calling pm_runtime_set_suspended(dev), leaving
> qcom->dev RPM_ACTIVE while both domains are off and state_lost is true.
> 
> When dwc3_qcom_remove() later runs, pm_runtime_resume_and_get(qcom->dev)
> sees RPM_ACTIVE and returns 0 (held = true), bypassing the !held
> recovery block and calling dwc3_core_remove() with the controller
> powered off and unreset.  Synchronizing runtime status to RPM_SUSPENDED
> on resume failure, as dwc3_pm_resume() does, would avoid this.
> 

Known limitation, as in the reply to patch 3: a failed glue resume is 
unrecoverable, as in mainline, and the cover letter lists it.

Faisal
