Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303512;
	b=QiJ71XZhGffzvWKszqEUozJGhqKEs74EVBu5cdFa4gLpGF2S2yRB3gqf1fD+FWvhXuBR
	 zl03nV6Y8kXWYq8JhkWbkSYflqr8KJX+afT1NQN+cj4qqsK9fXNelgz1DDq8czWPmViqO
	 F30tlTCvdZxNd1UI/tK6BfOEzfIUf0IPD60Go964TCr2XJZuBpf0qG2o7YnXjy1IXXlgB
	 QtEIb61JvYcVBCwNWV/gVXEum4oaN8rguG2EbtOq4EAhnWormvnzVCrHin06kREZIk65K
	 V6c5NX49bCMtLF9MO/16IkZ12y/ark/DscN0BZto+lANhwd4IPTfK+ULnMmBZMsDT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/tjjz4UieLCnW4TNPeQUhOXqMPhW4zgUPDjbQ3nLpo=;
	b=Fuq3n88K9hOykNl1Qc+18RvvWRXPmJds0yNz4vTCkRwSKzpTh/vQ3Ah7MtOhVRvy1edG
	 kTVa0+vNOWHIqua5MNA9Fse1W0ucLmNTUykHF9lUBZyEAF9ffTcoyVPCxLFUeajEJS46u
	 sKwA3rEWedFr7RSZ5E6iRVsQNABwUNpQPr9YV3nlV+albUPFKtnbpjOWJj7gW2DvsAfAZ
	 ej9Blyw+rl7zTZyPLUt9QeNc0RADkJ0+0SA4cLYOS75+u58285R+SZ16KulFvHz0I0dSf
	 XAGfWViv1UokWatt9nSpSXNHgeOp+C7MAA7Rvcqd86HICJqou9gZtSxGIUrtXn+UioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyqmEUv0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GHZrcj/o";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7F7606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyqmEUv0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHZrcj/o
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6SSY2788022
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/tjjz4UieLCnW4TNPeQUhOXqMPhW4zgUPDjbQ3nLpo=; b=FyqmEUv0PyLFFbwV
	V0XUsXcKN48/KMm/SaOzZHFS4q672PY1EJUKms2Kaob4UEFmsZ54xl9g6O+Ev/YH
	aSltDw267dLixy4hMoXs/PPptEqOVxJwttGW2hKDZ+1WFVwXDQGrZ4s1sqZzhOyt
	In+ccNwrVu9SIQWIj8F1wIHtAkHwDmi8yh5o4Ll9v8umwsEFdBN/MtxOof84bQDk
	QbaLnwpUfAmGztPBByAhq9yTWio0PmnaGEMRTPMbkOnyueJ+s88UFPGGnOl8pm5S
	2bnQcXIVLGSnv4HOIkx9hyeHQBdxq4UP5q1owrepJkkWo5hhJ8ryRExCRLG2Gzcj
	cEkcTw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fbgrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:58:30 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b58617ecso507524a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303509; x=1797908309; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/tjjz4UieLCnW4TNPeQUhOXqMPhW4zgUPDjbQ3nLpo=;
        b=GHZrcj/oI49IRVPdebuX5sHN6eZh7hUSMOA2sX8zMM6CDgdy7YjC5f7YubCG5uKy0v
         m2VURdOfxVOi3mC8ia0k6KzPJok76jLae40+u9c30A/vZV9bG7X5utmZpz6GAUw5WpkK
         A5foYBaycx5efsjS6XL9r/o3cZJH4hcoiJmBQTZntRmIxWxfoGhGuC2LtoAKc/LPMUvY
         PAX0EPEg/thotGhoj++QZYHxNxiYhLI4zPRml7g2f5rf2smPXlxWwFIhLUIO01iwaEoZ
         7j8VvP/dVLJ56EdGyVaOUFR7guZ1RgaWFAu5IN0seImlBQOhg+myW81Z/2WMfSThMzVl
         NhLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303509; x=1797908309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/tjjz4UieLCnW4TNPeQUhOXqMPhW4zgUPDjbQ3nLpo=;
        b=FpcKdnwC4S9QwBPphkXUmikESLBWiQ8WsQ+ZyOxNtL8ha684cDyCJPN8CgBhfni7n2
         CrtMoj07LMXZRTCvAQaOPaUuPvSRZ3CtkPxXnt6lGw/HGveLet1HiByu45wIOyb1sM95
         IHPnuzvvBDNXjRkl23XnvieuTWxewwxlgSCczQI+DvsleGd73IaO7c2xsu1l49E6ulbH
         I6DCZHQ5MCQSRfFQh4XouQYawM7HrEdnaQJuPgr3wbz9/gtm9qLlJSoz+rBFx/vIDYSq
         kMCp2/okQNTwBuhfGHq4YpjpwuZrTqekBpQWrFoh0OwzibQLwLiCWOZ5aXzINJ/QLy12
         MeTg==
X-Gm-Message-State: APuU4Z/dSRsVShgu4kJUqe+7m2224DE5wiHoWWMs0BJSOwa9X/yqATq9
	5f9h5Ik+E8tFAsvPuOpb6BfP0hUjZuP8BgAoC8PLE3f0VwCEscbuLaTVW+APXg8PJ6RvVo0Qd3Q
	8vIitK4dM3E78wHpiP4wcciBzSy2jyb1ZZi9o2cU6xY2Iyd8zKaZbptj74Pqa1hbXjbyAj2JWkP
	fExCzxoQ==
X-Gm-Gg: AZFdTZcg/8DwYTS0f3bcn1Qt3Ke8Zi+VUvh3jJNWHry7OPKuyE16zi3LugkChUKdMEf
	/fNTBdAHk/UiqAXr0aaeursbE+nNRjmQwvhHnpl3iBo8VViWbgaG3SDQNUsarG9nkvEdfGxe8xy
	4zzp5LXiimj82pgSpsYYqEIamW0b0Y+kTXHHfH0ExudpreMUwM1lp0AYkLoqWccGjMj8xTNeP72
	K2dHPW49vB/fsLNlfT6jmjFXMEsXgeIl4hdW5E2llPdQmwsJXJhq6bcnUIBQvGRyZh8w6uHugkj
	FDI50ram0IzSS3Ab0gVBK30YRSxZAS+VDsVGkvMTzYw7p/FjcK7woZCRwORqADQCWK8jdixxHvm
	txj+0OMo2eFqi2+G5GXtiVIkceZrVq9JfD85DQwhq90wFUThu+GmgqG/c8zklnfQirScwnScF5V
	N7SZoesaAyhTK9nzfFlCuEx7oHUT49yQtGPFSJArFsNH103trv
X-Received: by 2002:a05:6300:4083:b0:423:ec2d:3eb4 with SMTP id adf61e73a8af0-426e6219130mr719980637.48.1797303508930;
        Mon, 14 Dec 2026 18:58:28 -0800 (PST)
X-Received: by 2002:a05:6300:4083:b0:423:ec2d:3eb4 with SMTP id adf61e73a8af0-426e6219130mr719959637.48.1797303508221;
        Mon, 14 Dec 2026 18:58:28 -0800 (PST)
Received: from [10.133.33.70] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c844731fsm102102a12.14.2026.12.14.18.58.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:27 -0800 (PST)
Message-ID: <d118fdd1-621b-4316-a604-06d5bf12f554@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:24 +0800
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
Subject: Re: [PATCH v25 7/8] coresight: ctcu: enable byte-cntr for TMC ETR
 devices
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-7-3b2a3b132149@oss.qualcomm.com>
 <sashiko-outbox-268422@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-268422@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX+zvKa+g1jf5f
 hVtwaZQvnBr79DeaqXTycVm5+XyBipZstk1n7pBOhNwOmn3YHhRpf4rJI1MPQHvVmtvUso58AZU
 ff7mRXoFxe6AsbC1N5W5n+BRMmxVWtEeVUu02onA+asE/MGRtmF1sttiz7CmkPt3oip1gqsFgE8
 pOa6j/g7T/S4uoXFvay7fABCIF3+8zkrYQnEZlBwXb1EviAHFOlGrxPu7BdU6xZWfswxNPxZXw6
 kN50jEbFBAUT+Ujf7R62Rlz9c3VU1cX/SHF0Ja00pw/+LuB9jXz3Qsy/aZH5J9t+P+pXtmtREuf
 +JuoAbHC4refoW478YsKdsQaVOj7HnxWQmfDq/eGjWyOhQ4C9MWSSgbOumxI3+x/NVtipPKuPdN
 cyvAN1V5+k6zKHbdX8q0QOhkhcIZFm5gM9MvA7Ys97D7ZLUfvjdOrijnTCXoWNvYUWMOUrfp1fI
 tV8HLQ4EuOZVEhPOZQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXxkq0/88eN6ga
 EFXjUJSjlaypZxtGKMqCiN+pNHL4USiCPOTTlwzSMAhEQ1WHFhWcCwVFPHyTH8HzLAf338nxUgR
 njNweUjOzF38oA2U8oWq/tUGhmVoOF0=
X-Proofpoint-ORIG-GUID: Mt7hFF7CcV-2g9Z4PPatD_rKSQ-56OdW
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20acd6 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r9XEfhbdKvMGazF8QXkA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: Mt7hFF7CcV-2g9Z4PPatD_rKSQ-56OdW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150011



On 12/14/2026 7:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 15 potential
> issues to consider:

Sashiko made a lot of comments on this series. I will go through all 
comments and send a new version to fix valid comments.

> - [High] coresight: ctcu: ctcu_byte_cntr_stop() calls wake_up() under
>    perf raw_spinlock

This comment is valid. I reproduced the issue with perf test:
root@qemuarm64:/lib/modules# ./perf record -e cs_etm/@tmc_etr0/ -a -o 
/tmp/perf_mix.data -- sleep 6 &
root@qemuarm64:/lib/modules# [  348.182519] coresight tmc_etf0: timeout 
while waiting for TMC to be Ready
[  348.182587]
[  348.191102] =============================
[  348.195274] [ BUG: Invalid wait context ]
[  348.199517] 7.4.0-rc6-next-20261211-00010-ged306164d87c #852 Not tainted
[  348.206518] -----------------------------
[  348.210639] perf/5884 is trying to lock:
[  348.214672] ffff00080268a0c8 (&byte_cntr_data->wq){-...}-{3:3}, at: 
__wake_up+0x28/0x70
[  348.222901] other info that might help us debug this:
[  348.228089] context-{5:5}
[  348.230785] locks held by perf/5884: 3, on CPU#0:
[  348.235632]  #0: ffff008f6feb5a40 (&cpuctx_mutex){+.+.}-{4:4}, at: 
perf_event_ctx_lock_nested+0xb0/0x20c
[  348.245414]  #1: ffff00081fd271f0 (&event->child_mutex){+.+.}-{4:4}, 
at: perf_event_for_each_child+0x38/0x90
[  348.255514]  #2: ffff008f6feb59b0 (&cpuctx_lock){-...}-{2:2}, at: 
perf_ctx_lock+0x1c/0x58
[  348.263966] stack backtrace:
[  348.266931] CPU: 0 UID: 0 PID: 5884 Comm: perf Not tainted 
7.4.0-rc6-next-20261211-00010-ged306164d87c #852 PREEMPT(full)
[  348.278261] Hardware name: Qualcomm Technologies, Inc. Purwa IoT EVK (DT)
[  348.285237] Call trace:
[  348.287768]  show_stack+0x18/0x24 (C)
[  348.291574]  dump_stack_lvl+0x8c/0xcc
[  348.295356]  dump_stack+0x18/0x24
[  348.298816]  __lock_acquire+0x9d0/0x205c
[  348.302849]  lock_acquire+0x1b4/0x374
[  348.306614]  _raw_spin_lock_irqsave+0x60/0x88
[  348.311097]  __wake_up+0x28/0x70
[  348.314440]  ctcu_byte_cntr_stop+0xcc/0x10c [coresight_ctcu]
[  348.320256]  ctcu_disable+0x1c/0x3c [coresight_ctcu]
[  348.325359]  coresight_disable_helpers+0x60/0x88
[  348.330104]  coresight_disable_path_from_to.part.0+0x94/0x18c
[  348.336010]  coresight_disable_path+0x54/0x70
[  348.340487]  etm_event_stop+0x148/0x288
[  348.344431]  etm_event_del+0x14/0x20
[  348.348105]  event_sched_out+0x1dc/0x224
[  348.352135]  group_sched_out.part.0+0x44/0x124
[  348.356707]  __perf_event_disable.part.0+0xc4/0xf4
[  348.361631]  __perf_event_disable+0x1c/0x2c
[  348.365926]  event_function+0x90/0x140
[  348.369785]  remote_function+0x58/0x6c
[  348.373644]  generic_exec_single+0xcc/0x108
[  348.377950]  __smp_call_function_single+0x128/0x22c
[  348.382966]  smp_call_function_single+0x18/0x24
[  348.387628]  event_function_call+0x27c/0x288
[  348.392066]  _perf_event_disable+0x44/0x6c
[  348.396278]  perf_event_for_each_child+0x40/0x90
[  348.401028]  _perf_ioctl+0x1bc/0xcb4
[  348.404708]  perf_ioctl+0x54/0x80
[  348.408114]  __arm64_sys_ioctl+0xb0/0x108
[  348.412243]  invoke_syscall+0x54/0x108
[  348.416101]  el0_svc_common.constprop.0+0xc0/0xe0
[  348.420938]  do_el0_svc+0x1c/0x28
[  348.424345]  el0_svc+0x54/0x320
[  348.427587]  el0t_64_sync_handler+0xa0/0xe4
[  348.431903]  el0t_64_sync+0x198/0x19c

Thanks,
Jie

> - [Medium] coresight: ctcu: CATU fallback bypasses byte-cntr check and
>    breaks switching
> - [Medium] coresight: ctcu: unchecked enable_irq_wake() causes
>    unbalanced wake disable
> - [Medium] coresight: ctcu: UAF of unrefcounted CTCU device during
>    ctcu_platform_remove()
> - [Medium] coresight: ctcu: perf ctcu_byte_cntr_stop() races with sysfs
>    byte-cntr start
> - [Medium] coresight: TOCTOU race hijacks generic ETR reads into
>    byte-cntr
> - [Medium] coresight: spurious wake_up() on every byte-cntr IRQ before
>    threshold
> - [Medium] coresight: full DMA sync under raw spinlock in
>    tmc_etr_switch_buf_node()
> - [Medium] coresight: ctcu_byte_cntr_init() drops -EPROBE_DEFER and DT
>    IRQ flags
> - [Medium] coresight: late irq_cnt reset drops new-buffer byte-cntr
>    interrupts
> - [Medium] coresight: tmc: tmc_read() converts negative byte-cntr errors
>    into EOF
> - [Medium] coresight: ctcu: unlocked read_lock drop and pos update race
>    on concurrent read
> - [Medium] coresight: tmc: per-read global spinlock and topology walk in
>    ETR sysfs reads
> - [Low] coresight: ctcu: mix of goto and scoped_guard in
>    tmc_read_prepare_byte_cntr()
> - [Low] coresight: ctcu: ctcu_program_register() writes MMIO with
>    __raw_writel()
> --
> 
> commit e583981996b6260acd4a76ca3697aebf7abf8aea
> Author: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> coresight: ctcu: enable byte-cntr for TMC ETR devices
> 
> This commit adds byte-cntr support to the CoreSight CTCU driver and hooks
> it into TMC ETR sysfs reads so trace data can be streamed out while the ETR
> continues tracing.  It also adds per-port irq_enabled sysfs attributes to
> control the feature.
> 
>> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
>> new file mode 100644
>> index 0000000000000..b89849a0cd901
>> --- /dev/null
>> +++ b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
>> @@ -0,0 +1,499 @@
> 
> [ ... ]
> 
>> +static irqreturn_t byte_cntr_handler(int irq, void *data)
>> +{
>> +	struct ctcu_byte_cntr *byte_cntr_data = data;
>> +
>> +	atomic_inc(&byte_cntr_data->irq_cnt);
>> +	wake_up(&byte_cntr_data->wq);
>> +
>> +	return IRQ_HANDLED;
>> +}
> 
> [Severity: Medium]
> Should byte_cntr_handler() only call wake_up() once irq_cnt reaches
> MAX_IRQ_CNT - 1?
> 
> The only waiter on byte_cntr_data->wq is tmc_byte_cntr_get_data(), which
> sleeps until irq_cnt >= MAX_IRQ_CNT - 1 or !byte_cntr_data->enable.
> Waking it unconditionally on every 5% interrupt causes 18 spurious wakeups
> and context switches per ETR buffer, adding CPU contention during
> high-rate tracing.  Using atomic_inc_return() and only waking when the
> threshold is reached avoids this, since ctcu_byte_cntr_stop() and
> ctcu_platform_remove() issue their own wakeups when clearing enable.
> 
> [ ... ]
> 
>> +static struct ctcu_byte_cntr *ctcu_get_byte_cntr(struct coresight_device *ctcu,
>> +						 struct coresight_device *etr)
>> +{
>> +	struct ctcu_byte_cntr *byte_cntr_data;
>> +	struct ctcu_drvdata *drvdata;
>> +	int port;
>> +
>> +	/* The ETR may not be connected to a CTCU device */
>> +	if (!ctcu)
>> +		return NULL;
>> +
>> +	drvdata = dev_get_drvdata(ctcu->dev.parent);
>> +	port = coresight_get_in_port(etr, ctcu);
>> +	if (port < 0 || port >= ETR_MAX_NUM)
>> +		return NULL;
>> +
>> +	byte_cntr_data = &drvdata->byte_cntr_data[port];
>> +	/* The port is not initialized by ctcu_byte_cntr_init() */
>> +	if (!byte_cntr_data->ctcu_drvdata)
>> +		return NULL;
>> +
>> +	return byte_cntr_data;
>> +}
> 
> [Severity: Medium]
> Can ctcu_get_byte_cntr() and its callers use-after-free the CTCU device
> and ctcu_drvdata if a CTCU platform device is removed concurrently?
> 
> tmc_etr_get_ctcu_device() returns a raw coresight_device pointer without
> holding coresight_mutex or taking a device reference.  Although
> tmc_etr_get_byte_cntr_ops() pins the module, that is a no-op when built-in
> and does not prevent dynamic platform device removal (such as a DT overlay
> removal or removing one of multiple CTCU devices):
> 
> CPU0                              CPU1
> tmc_read_prepare_byte_cntr()
>    ctcu_get_byte_cntr()
>                                    ctcu_platform_remove()
>                                      wait_for_completion(&session_done)
>                                        /* already completed */
>                                      ctcu_byte_cntr_put_ops()
>                                      ctcu_remove() -> coresight_unregister()
>                                      /* devres frees ctcu_drvdata */
>    raw_spin_lock_irqsave(
>      &byte_cntr_data->spin_lock)   <-- use-after-free
> 
> The same race applies to generic reads entering tmc_byte_cntr_get_data(),
> which never reinit session_done.
> 
> [ ... ]
> 
>> +		if (byte_cntr_data->enable) {
>> +			byte_cntr_data->buf_node =
>> +				tmc_etr_switch_buf_node(etr_drvdata);
> 
> [Severity: Medium]
> Does calling tmc_etr_switch_buf_node() on every buffer fill and timeout
> keep local interrupts and the ETR disabled across full DMA cache
> invalidation?
> 
> tmc_etr_switch_buf_node() holds raw_spin_lock_irqsave(&drvdata->spinlock)
> across __tmc_etr_disable_hw() before re-enabling the ETR on the next
> buffer.  __tmc_etr_disable_hw() runs tmc_etr_sync_sysfs_buf(), which for
> SG buffers scans data_pages->daddrs[] and runs dma_sync_single_for_cpu()
> on every page of the multi-MB buffer.  Since the switched-out buffer is
> owned exclusively by the reader, sampling RRP/RWP/STS under the raw
> spinlock and running the DMA cache sync after re-enabling the ETR and
> dropping the lock would avoid millisecond-scale IRQ-off spikes and trace
> capture drops.
> 
>> +			if (!byte_cntr_data->buf_node) {
>> +				/*
>> +				 * The sink has stopped, let the generic read
>> +				 * handle the last etr_buf.
>> +				 */
>> +				if (coresight_get_mode(etr_drvdata->csdev) != CS_MODE_SYSFS)
>> +					return 0;
>> +
>> +				dev_err(dev, "Switch buffer failed for the byte-cntr\n");
>> +				return -ENOMEM;
>> +			}
>> +
>> +			/*
>> +			 * Get the interrupt count of the switched out etr_buf
>> +			 * and reset it for the next etr_buf.
>> +			 */
>> +			if (atomic_xchg(irq_cnt, 0) >= MAX_IRQ_CNT)
>> +				dev_warn(dev, "Data overwrite happened\n");
> 
> [Severity: Medium]
> Can resetting irq_cnt after tmc_etr_switch_buf_node() returns drop
> interrupts belonging to the newly active ETR buffer?
> 
> tmc_etr_switch_buf_node() restarts ETR capture into the new buffer via
> __tmc_etr_enable_hw() and releases drvdata->spinlock before returning:
> 
> CPU0                              CPU1 (<hardirq>)
> tmc_etr_switch_buf_node()
>    __tmc_etr_enable_hw()
>    raw_spin_unlock_irqrestore()
>                                    byte_cntr_handler()
>                                      atomic_inc(&irq_cnt) /* 19 -> 20 */
> atomic_xchg(irq_cnt, 0)           <-- drops new-buffer IRQ count
> 
> Any interrupt from the new buffer before atomic_xchg() pushes irq_cnt to
> MAX_IRQ_CNT (causing a spurious overwrite warning) and gets discarded,
> delaying the next buffer switch past capacity.
> 
> [ ... ]
> 
>> +	if (READ_ONCE(etr_drvdata->reading))
>> +		return -EBUSY;
>> +
>> +	raw_spin_lock_irqsave(&byte_cntr_data->spin_lock, flags);
> 
> [ ... ]
> 
>> +	reinit_completion(&byte_cntr_data->session_done);
>> +	byte_cntr_data->reading = true;
>> +	raw_spin_unlock_irqrestore(&byte_cntr_data->spin_lock, flags);
>> +
>> +	/* Setup an available etr_buf_list for byte-cntr */
>> +	ret = tmc_create_etr_buf_list(etr_drvdata, 2);
> 
> [Severity: Medium]
> Can a concurrent generic open race with tmc_read_prepare_byte_cntr() and
> have its reads hijacked into byte-cntr mode?
> 
> byte_cntr_data->reading is published before tmc_create_etr_buf_list()
> populates drvdata->etr_buf_list under drvdata->spinlock, so a generic
> opener that already fell through from read_prepare() can slip in while
> etr_buf_list is still empty:
> 
> CPU0 (byte-cntr open)             CPU1 (generic open)
>                                    tmc_read_prepare_etr()
>                                      read_prepare() -> -EINVAL
> tmc_read_prepare_byte_cntr()
>    READ_ONCE(etr_drvdata->reading)
>    byte_cntr_data->reading = true
>    tmc_create_etr_buf_list()
>      /* sleeping allocations */
>                                      lock(&drvdata->spinlock)
>                                      __tmc_etr_disable_hw()
>                                      drvdata->reading = true
>                                      unlock(&drvdata->spinlock)
>                                    tmc_read() -> tmc_etr_get_sysfs_trace()
>                                      tmc_byte_cntr_get_data() <-- hijacked
> 
> Because tmc_etr_get_sysfs_trace() does not check READ_ONCE(drvdata->reading)
> like tmc_read_unprepare_etr() does, CPU1 enters tmc_byte_cntr_get_data()
> with an empty etr_buf_list, blocks until timeout, and fails with -ENOMEM.
> The same window exists in tmc_read_unprepare_byte_cntr() between
> tmc_clean_etr_buf_list() and clearing byte_cntr_data->reading.
> 
> Additionally, when CPU0 later resumes in tmc_create_etr_buf_list() and
> gets -EBUSY, the err_reading path only stops byte-cntr on -EINVAL, leaving
> byte_cntr_data->enable stuck true if the trace path is disabled while the
> generic read holds the sink.
> 
>> +	if (ret)
>> +		goto err_reading;
>> +
>> +	/*
>> +	 * The byte-cntr register is configured and the interrupts are counted
>> +	 * since the path was enabled, so irq_cnt is not reset here.
>> +	 */
>> +	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock)
>> +		byte_cntr_data->buf_node = NULL;
> 
> [Severity: Low]
> This isn't a bug, but tmc_read_prepare_byte_cntr() mixes manual
> raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore() and goto error
> unwinding with scoped_guard() for the same spin_lock.  Per the Cleanup API
> conventions, a new function should use one style consistently.
> 
>> +	/* enable_irq_wake() may sleep on slow-bus irqchips, call it unlocked */
>> +	enable_irq_wake(byte_cntr_data->irq);
> 
> [Severity: Medium]
> What happens on close if enable_irq_wake() fails here?
> 
> When irq_set_irq_wake() fails (for example, -ENXIO on an irqchip without
> IRQCHIP_SKIP_SET_WAKE or irq_set_wake), it resets desc->wake_depth back to
> 0.  tmc_read_unprepare_byte_cntr() then calls disable_irq_wake()
> unconditionally, which triggers WARN(1, "Unbalanced IRQ %d wake disable")
> in irq_set_irq_wake().
> 
> [ ... ]
> 
>> +	/*
>> +	 * The etr_bufs of the reserved mode share one memory region, and the
>> +	 * CATU is only programmed with the etr_buf of the CATU mode when the
>> +	 * path is enabled, so they can't be switched by byte-cntr.
>> +	 */
>> +	if (etr_drvdata->etr_mode == ETR_MODE_RESRV ||
>> +	    etr_drvdata->etr_mode == ETR_MODE_CATU)
>> +		return;
> 
> [Severity: Medium]
> Can byte-cntr still be started when the ETR ends up using an ETR_MODE_CATU
> buffer?
> 
> drvdata->etr_mode defaults to ETR_MODE_AUTO, and tmc_alloc_etr_buf() falls
> back to ETR_MODE_CATU when flat and ETR_SG allocations are unavailable and
> a CATU is attached (or an existing CATU sysfs_buf may be reused).  Unlike
> ETR_MODE_RESRV, neither tmc_etr_check_live_buf() nor
> tmc_create_etr_buf_list() rejects ETR_MODE_CATU, so
> tmc_read_prepare_byte_cntr() succeeds instead of falling back to generic
> read.
> 
> When userspace later reads, tmc_etr_switch_buf_node() explicitly rejects
> ETR_MODE_CATU and returns NULL, causing tmc_byte_cntr_get_data() to fail
> with -ENOMEM instead of reading the trace.
> 
> [ ... ]
> 
>> +void ctcu_byte_cntr_stop(struct coresight_device *csdev, struct coresight_path *path)
>> +{
>> +	struct coresight_device *sink = coresight_get_sink(path);
>> +	struct ctcu_byte_cntr *byte_cntr_data;
>> +
>> +	if (coresight_get_mode(sink) == CS_MODE_SYSFS)
>> +		return;
>> +
>> +	byte_cntr_data = ctcu_get_byte_cntr(csdev, sink);
>> +	if (!byte_cntr_data)
>> +		return;
>> +
>> +	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
>> +		/*
>> +		 * Configure the byte-cntr register to disable IRQ before the
>> +		 * path is released, the CTCU is still powered.
>> +		 */
>> +		if (byte_cntr_data->enable)
>> +			ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata, 0,
>> +					       byte_cntr_data->irq_ctrl_offset);
>> +		byte_cntr_data->enable = false;
>> +	}
> 
> [Severity: Medium]
> Can perf teardown in ctcu_byte_cntr_stop() race with sysfs path enablement
> and silently disable byte-cntr for the new sysfs session?
> 
> Perf does not hold coresight_mutex and disables the sink before calling
> ctcu_disable(), whereas sysfs enables helpers before enabling the sink:
> 
> CPU0 (perf stop)                  CPU1 (sysfs enable)
> coresight_disable_sink()
>    /* mode = CS_MODE_DISABLED */
>                                    ctcu_enable() -> ctcu_byte_cntr_start()
>                                      /* sees CS_MODE_DISABLED */
>                                      ctcu_cfg_byte_cntr_reg(..., >0)
>                                      byte_cntr_data->enable = true
>                                    tmc_enable_etr_sink_sysfs()
>                                      /* allocates DMA buffer */
> ctcu_disable()
>    ctcu_byte_cntr_stop()
>      /* still CS_MODE_DISABLED */
>      ctcu_cfg_byte_cntr_reg(..., 0)
>      byte_cntr_data->enable = false  <-- disables new sysfs byte-cntr
>                                      /* mode = CS_MODE_SYSFS */
> 
> The newly enabled sysfs trace then runs with IRQCTRL zeroed and
> byte_cntr_data->enable cleared, so reads fall back to generic read.
> 
>> +	/* Wake up the blocked reader, which exits the byte-cntr reading */
>> +	wake_up(&byte_cntr_data->wq);
>> +}
> 
> [Severity: High]
> Can ctcu_byte_cntr_stop() acquire a sleeping spinlock_t inside raw
> spinlock context during perf ETM teardown?
> 
> On perf event stop or task context switch, event_sched_out() holds
> raw_spinlock_t ctx->lock and calls etm_event_del() -> etm_event_stop() ->
> coresight_disable_path() -> ctcu_disable() -> ctcu_byte_cntr_stop().
> Because the sink mode is not CS_MODE_SYSFS, this unconditionally calls
> wake_up(&byte_cntr_data->wq) -> __wake_up_common_lock(), which takes
> spinlock_t wq_head->lock even when byte_cntr_data->enable was false.
> 
> This triggers a lockdep invalid wait context splat under
> CONFIG_PROVE_RAW_LOCK_NESTING and sleeps in atomic context on
> CONFIG_PREEMPT_RT.  Only waking the waitqueue when byte_cntr_data->enable
> was actually true (or skipping ctcu_byte_cntr_stop() on perf paths) would
> avoid this.
> 
> [ ... ]
> 
>> +		irq_num = of_irq_get(nd, i);
>> +		if (irq_num <= 0) {
>> +			dev_err(dev, "Failed to get IRQ from DT for port%d\n", i);
>> +			continue;
>> +		}
>> +
>> +		ret = devm_request_irq(dev, irq_num, byte_cntr_handler,
>> +				       IRQF_TRIGGER_RISING,
>> +				       dev_name(dev), byte_cntr_data);
> 
> [Severity: Medium]
> Should ctcu_byte_cntr_init() propagate -EPROBE_DEFER from of_irq_get()
> instead of swallowing it?
> 
> When the interrupt controller domain is not registered yet, of_irq_get()
> returns -EPROBE_DEFER; continuing here permanently drops byte-cntr support
> for that port instead of deferring probe.
> 
> In addition, interrupts is optional in the CTCU DT binding (and omitted by
> most existing Qualcomm dtsi files), so logging dev_err() when an IRQ is
> absent produces boot-time error spam.  Finally, passing IRQF_TRIGGER_RISING
> to devm_request_irq() overrides the trigger type configured in DT instead
> of passing 0 to preserve it.
> 
>> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
>> index d3aea32f822b0..0a3849e57c67f 100644
>> --- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
>> +++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
> 
> [ ... ]
> 
>> +void ctcu_program_register(struct ctcu_drvdata *drvdata, u32 val, u32 offset)
>> +{
>> +	guard(raw_spinlock_irqsave)(&drvdata->spin_lock);
>> +	CS_UNLOCK(drvdata->base);
>> +	ctcu_writel(drvdata, val, offset);
>> +	CS_LOCK(drvdata->base);
>> +}
> 
> [Severity: Low]
> Does ctcu_program_register() write a byte-swapped value to the IRQCTRL
> register on big-endian kernels?
> 
> CS_UNLOCK() and CS_LOCK() use writel_relaxed(), whereas ctcu_writel()
> expands to native-endian __raw_writel(), which performs no cpu_to_le32()
> conversion under CONFIG_CPU_BIG_ENDIAN.  Switching ctcu_writel() and
> ctcu_readl() to writel_relaxed() and readl_relaxed() matches the rest of
> drivers/hwtracing/coresight/.
> 
>> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
>> index 0e98709063863..e71c6ae1e5a9c 100644
>> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
>> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
> 
> [ ... ]
> 
>> +ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
>> +				loff_t pos, size_t len, char **bufpp)
>> +{
>> +	ssize_t ret;
>> +	const struct tmc_sysfs_ops *byte_cntr_ops = tmc_etr_get_byte_cntr_ops();
>> +
>> +	if (byte_cntr_ops) {
>> +		ret = byte_cntr_ops->get_trace_data(drvdata, pos, len, bufpp);
>> +		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
> 
> [Severity: Medium]
> Does calling tmc_etr_get_byte_cntr_ops() and get_trace_data()
> unconditionally here add a global spinlock, atomic module refcounting, and
> two topology walks to every 4 KB ETR read()?
> 
> tmc_sg_table_get_data() caps each SG or CATU read() to PAGE_SIZE, so
> reading a 64 MB buffer hits byte_cntr_sysfs_ops_lock, try_module_get() /
> module_put(), coresight_find_output_type(), and coresight_get_in_port()
> 16,384 times.  Unlike tmc_read_unprepare_etr(), this does not even skip
> generic reads when READ_ONCE(drvdata->reading) is true, and active
> byte-cntr sessions already pin the CTCU module for the whole open file
> lifetime.
> 
>> +		/*
>> +		 * -EINVAL means byte-cntr has no active read session. 0 means
>> +		 * byte-cntr has no more data because the sink has stopped, the
>> +		 * last etr_buf is read by the generic read. Anything else is
>> +		 * the result of the byte-cntr session.
>> +		 */
>> +		if (ret != -EINVAL && ret != 0)
>> +			return ret;
>> +	}
> 
> [Severity: Medium]
> Are the negative error codes returned here (-ERESTARTSYS, -EINTR, -ENOMEM,
> -ENODEV) silently turned into EOF by tmc_read()?
> 
> tmc_read() discards all negative returns from tmc_get_sysfs_trace():
> 
> drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
> 	...
> 	actual = tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
> 	if (actual <= 0)
> 		return 0;
> 	...
> }
> 
> Any signal arriving during wait_event_interruptible_timeout() (including
> SA_RESTART signals like SIGCHLD or SIGWINCH) causes read() to return 0
> instead of restarting or returning -EINTR, silently truncating an active
> trace capture.  Updating tmc_read() to propagate negative values also
> requires tmc_etr_read_sysfs_buf() and tmc_etb_get_sysfs_trace() to return
> 0 rather than a negative delta when pos >= len.
> 
> [ ... ]
> 
>> +bool tmc_etr_update_buf_node_pos(struct tmc_drvdata *drvdata, ssize_t size)
>> +{
>> +	struct etr_buf_node *nd, *next;
>> +
>> +	if (drvdata->config_type != TMC_CONFIG_TYPE_ETR)
>> +		return false;
>> +
>> +	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
>> +		if (nd && nd->reading) {
>> +			nd->pos += size;
>> +			return true;
>> +		}
>> +	}
>> +
>> +	return false;
>> +}
> 
> [Severity: Medium]
> Can concurrent read() calls on the same open /dev/tmc_etr* fd race on
> etr_buf_list, nd->reading, and nd->pos after tmc_byte_cntr_get_data()
> drops read_lock?
> 
> tmc_open() uses nonseekable_open(), so VFS does not serialize concurrent
> read() calls on the fd.  tmc_byte_cntr_get_data() drops read_lock before
> returning bufp to tmc_read(), leaving copy_to_user() and
> tmc_etr_update_buf_node_pos() completely unlocked:
> 
> CPU0 (read #1)                    CPU1 (read #2)
> tmc_byte_cntr_get_data()
>    /* returns bufp in node0 */
>    /* drops read_lock */
> copy_to_user(..., bufp, ...)
>    /* sleeps on page fault */
>                                    tmc_byte_cntr_get_data()
>                                      /* finishes node0, actual == 0 */
>                                      node0->reading = false
>                                      tmc_etr_switch_buf_node()
>                                        /* hands node0 back to ETR DMA */
>    /* still copying from node0 */  <-- DMA overwrites buffer during copy
> tmc_etr_update_buf_node_pos()
>    /* advances node1->pos */       <-- wrong-node pos update
> 
> In addition, if two concurrent readers both add their lengths to the same
> node0->pos, it can overshoot sysfs_buf->len so the next
> tmc_etr_read_sysfs_buf() returns a negative delta (such as -22 == -EINVAL)
> that collides with the -EINVAL fallback sentinel in
> tmc_etr_get_sysfs_trace() and falls through to read the live unsynced DMA
> buffer.
> 

