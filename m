Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681587;
	b=X4lUPv3AS40QFs4XECC5QENKGYROA723CUn48MrKEHfxtkVpQzpMw7BNkLWRlenjArY0
	 1HuyyTpHd95+A/H8afA15bdqovh9aQF+/vEdnhlqx1Ceag1as3/Lb5iDjjMgtBEu78wy0
	 YydrMyitfgMievaWrQDm0p+oR+h00BqQHUQfI5Q0qKZXMHKbWIosYv/tRrnZ0Rwk91qkO
	 2FkNGFa2QbFOMD7/Q2hPMqcvOO5V3QrOqcoHQNmCEtLMdwrVP/FeFeg6vBX58icxuvHPd
	 vPZvH57eWtz2F/kYFMtXAIvXtXDLHl4ByRkRUycG2IhNB/ecE6R89eD3/Z3mryvgsTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
	b=gafz0nPQbjqbvZj5B64cW9PL7MAjhQFyFlRi17JFK4Yg4QIBkKPjj/YwWtyyb/DhDW4m
	 dqhH+TgMFuauvHL9wEx3K8r8OvLBo6vj2uXlMchpGYT/WTakv+bzB5LFK/TvsCkFz6lZe
	 pXLrAv9vhW2EWJ0QVpZQWJ6zvWddY+O2joTDKOYamQP2X6YZIlbpXZzZ9C9Jz+mrMmzAG
	 ua1T0YnwGBEVt4I0xsU6E0C1oonsUA+/uRjTnD5bKR9h3TTaeTzJCnRn1Ztz4AFqMdvzd
	 pZ+WyYAwT7nNepPlqsqgdfr+5BUNwVeZQzA9zU74E2Xzw4NdC3hXuHFMnss34VscPCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB43606A686
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB43606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVoIe4077439
	for <sashiko-reviews@lists.linux.dev>; Mon, 7 Dec 2026 14:13:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=t8wXqYYCDcH
	VTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=; b=GH47OoMoth+o9imKuBvRvo8LiDo
	+s5iby9ddhilKzYbVLtBcpkrWmxSUgBUBnUJM5E5fRrR2mqkznxur0DyhrwixkEf
	crwcD8a+cvpXHkWgMsfxcAvBzbLHRcUyLdCVks7v7ygiWuOOa7rTt2aPxlhVn3JO
	QtdU1iTD4peBRwSaY5ZNijW8hlAe/yHnP619ggufAMltT2aM6Hn+McVqRchjsig+
	glGq7eIbai8lLt8rl2PP4dUS5zDTnyZeSyBJ7BkxSfuAYHcaxpZnQHAg4kcoAfjZ
	3lZXC+sco7mByzHkK5loRfDCVbLtq9D73CPLO7SdxLeeQ+uq2B31CZ2/F3Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd44nhshq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so128355b3a.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681585; cv=none;
        d=google.com; s=arc-20260327;
        b=kob3WnqakN6WFGKmDhjPSKyVC8db7RNOQ4J8ajoxGlv72/SkiepAc7wxBnyOUkq2+9
         R0Tk++zNVmEgWLr1hc3no4BdioiKG9Ea+D/73gb0V/11Xt6UWhugQwKU5qq09/tJVwhj
         sEqjPTkUv0rOBOM0GFv1YiWOhHQAiZF7f8f+rbhi/RJk/iYstdM7KGh4bpkHOU7w60Z+
         ddHvBz30CU9jTTaeSqxodyi8XVAJv8Joextfy3nnDiIZn7hkwNJoHjdD+vdClpXhvzsf
         yIq8HTbrvQqgzkYEc5c0HMo6tEJNDb8/+N8Kk0FgGKDyYQkUyRdckpXrS8OmpzoTMzdX
         2Ciw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        fh=hVpOB/H+Wo6OlonK1GGSrvbmkRe5Zng6w+TlY8mnbsQ=;
        b=b+Fhgu0aQz1voXWgQD1NfCwalgrakrNbdJJxfASKZB+JA9bUGhitxoqMGph9r+6O7z
         1dnw33B9j1O/CO15uvPAzH9zCT/BBv+i1sECxFbSXZ0xdTBWRLCLT0M2Ly62x2mcyVp+
         fpIQOnffl0RaLE+VyEaVwji0a9eJh4H8LXC9Ygeaa4kQZx+aZFxOADxMa12dN/P78ELY
         1U+ev3kSXrlnCG/IAIZqoRjgVOkWf3EHP+z4/bwS0TREyRUZ1i0a5KrhYSWzqWYH/82K
         1ovgLN9a5tye96Rsfq8r4pv3kF29MJKptwjq61LOp1ALukJlzIKjlfYY6yxKUdxrL9BN
         F8mA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681585; x=1797286385;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        b=iUZKOTQlv/53Vud/lvRjJDtQ5un83zqksg6uwIY7F9Z0pU5pcTetKOJtgOX4KFJmzh
         KO3GsCvQcShbiIG1EO/YleWny/FCtaWN1a1CJ5UgnXBMoSIoUTiwJbhG8S4WaqyueQwD
         lI5i5+t0pMaq1dL863wD/8Qr3GnwATmSq9bTxtT3nFebjn0ooqAz2JWT1SxYE8xK/POM
         v4aIToOA6KQnOGLafRbBd46I7b/5Xn1VkANN1hrW/yfLqdtHr5y7UkkXoRzLtVBgAf0T
         9oW+IXTNJwtXjNX/QY8sUKKbkETDiXpr7t7Q6H2kzCPBMFEqrTg3H/9ujOiVObBypjiX
         75Yg==
X-Gm-Message-State: APuU4Z8BzhcpVF3ZXFfHNPE417+zeYWfOrR25figjVcRLS8IHtfA4N0j
	V5lkOOiAeFLn/tpmdNnSv0WxP9p28dTr0CJu6csOeq0PJjYGZ3RbWWV9ew4vicKnYQNzwBsQJFt
	MmYJqtTK+sF3Jd0hJT7S/Ic5Gjr2Q+p1ynwiSB4ZGBMeASb+czXxcdQya0zEmR2wcoEgEHEYqWB
	rBUE0/E4FmRSh2fOj/C/9KKHSmnZ6YzDskniCaRhHqOgUgRISclK8=
X-Gm-Gg: AZFdTZcxKkoPh2yu7yfvUGMslchn5aFKdhHLymUoVE6vCbDP0w8VU3S8u0Rk2+aXqsS
	25Kg04UuEGEKPQMCa/dVgThc/CyTo4aLgJmudQHYxhuvF4PtchPTnmi+XfMrFRLePkZFutlaHBM
	bnZ2LpE35QhbSzTGRX/ZGv38rzM3nkd1SK2/8PUI5ana5mf6QPfRo1QJ2wU1zgkR+zhykTYnJ6K
	1s//tHB6zRW9k1qT+mNYT5KepIoJapMkjCO1SPp7xZEZTsZ/4I=
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8de2dd004e9mr10755778b3a.39.1796681584957;
        Mon, 07 Dec 2026 14:13:04 -0800 (PST)
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8de2dd004e9mr10755753b3a.39.1796681584453; Mon, 07 Dec 2026
 14:13:04 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <sashiko-outbox-234240@kernel.org>
In-Reply-To: <sashiko-outbox-234240@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:12:52 -0800
X-Gm-Features: Aa3M54ry1x8atUJQlTXfNppHfh1QbIVh2pnKqaHczfdFn2hN8KIK7DzFuSBjK9w
Message-ID: <CADh2yMwB8XMWA9eEPHC5azH715uYVrs755ZrM5t4=44r8sehNw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: yLPabeiLg5wRK3jvVD1ZLCtnEYrsTR8s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX0gHfRCACpCBX
 WJNdD2zZucC+g03fAq3Cr7yrcpKw1WkXPxUaG88FA1znI2yTq0xs3bENXQNNK2dXyvw5oux6sgI
 NLmu+tVsG+pGJdOvKg6LLhZ1zwYINw7je1K1iyfSMQvJ+w9ZjuJFcvluCwXPWhIK9DVsfMPSvfU
 H+AZW7rQs/Y2szOawBSpLo4tkiRwaGMQC7NKMIhQ+8ueYg5j2oaN38QC2pjcq0SRA0C+ywMGkTD
 pgQj40F1Ijs0J1pSJTB3/K3c+x/kyxsVi62NC+XZvxo9Mtsz7kyjFukTbck+GTyhhSmYV9sZY97
 FakS3nBWipu8afB9BD+kHURnjQFGpCQJziaw5gmet8wtXcKKmeNfuks7p9q/qsLctQs8stET6YK
 z4qBLtB87L/c9JST3CZC92PB5id+U/ACE97dyd2Pfz0gfbOhk2vHxozFgA71hfPkMwhEqjXCnWX
 IwGNQfA06KVCybAjeuA==
X-Proofpoint-ORIG-GUID: yLPabeiLg5wRK3jvVD1ZLCtnEYrsTR8s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX4y2Sscjvxxoc
 14DiSvfR3FsQQTtE9FzADl1S1qZl0flD4fHcdXB9vk13jirC8iAtyV5lSDRkTkEC8l8MaNN/Zhn
 HFwmevcRhzJVeiuXEOpi5vG2mcr92wE=
X-Authority-Analysis: v=2.4 cv=WJzqzXsR c=1 sm=1 tr=0 ts=6b172f71 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=vqANru5fHli3wIeMlGMA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
> Can a packet carrying a METADATA_PSP dst bypass sk_validate_xmit_skb() if
> it is requeued onto q->gso_skb after initial validation?
>
> If psp_dev_unregister() runs while the skb is parked in q->gso_skb (or
> skb->sk gains its own encryption offload), the subsequent
> sch_direct_xmit() call skips validate_xmit_skb_list() and hands the skb
> directly to ndo_start_xmit(), where the driver (such as
> mlx5e_psp_set_state()) retrieves pas via psp_skb_get_assoc_rcu() and reads
> a destroyed hardware encryption key ID from pas->drv_data.

I agree that this looks possible. It isn't specific to socket-less PSP though.
The packets of PSP and kTLS sockets take this path, too. This series doesn't
try to address it.

Also, I was unable to reproduce this on mlx5 (what I am testing with), and I
think it's impossible there. mlx5 unregisters the PSP device in
mlx5e_nic_disable(), after mlx5e_close_locked() has stopped TX queues, and
dev_deactivate(true) resets the qdisc and purges q->gso_skb.

I have not tried to repro with other drivers.

-Todd
