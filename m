Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288910;
	b=UI+l98UVJ65lE8bfpcHt0+y4nparpLAHdFesiMausHzfhz1fdOqx31Cuv5sjlJSHWcgN
	 8WnmvXIT8NyHhbzMI3aqJDfcj8V0Myq76Pp854UgZZQtQ0u5fA70Khu+mSePRc2jQ9izu
	 tmC+LvAf57Z8Lj50SLPw8QHmzlbNDQEYKMTghyKypv4C/z3qnXQ2tFMyw6GF1TNZ1/os3
	 74M7c91GDMoh5SOe4FhkVvuNw61Fp0biafN4cEhXLX1uMnIqS0ZNKaYsdIltm93pyQv9c
	 JNeukt9KrIMJHIwdnuntv0GV/BpcXzNKI5ZREpRvWSz1H0tMPho1/DQ8m7dtJ/MiB8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
	b=xpHxHPPVjwMc+J5GzxRriEUxEo6s8pEx0X+4r8aJ9DBsMlQCdsWnzqx1BkfdHo4rjkAP
	 9kqIIj7hqUXOWLmbEgC5aJUesiGcJqtSu7jFvCfvbJ7KbtIfYDKgoMR0hyYwNtaav2VAQ
	 3rtfWcWgxrWdKiSvomVy4zvd6eWdsvAE6M85JHU3j/1uLyWhAWzE9Ntu/IG//w2y//UcI
	 kD+tiQu646WjwBBn6+KrGdyimqwTtG1tsqTOXwmPIuJKyjt6cWF5vght0PpwK3F7mAHMx
	 VCGMoUC5Wf427iJn4IdKZulFAD5uBPqo9I3d1mQHar/2aqbt63KEa8CIYIXhxcYeVpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6HNQiYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400D5606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 22:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6HNQiYs
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4a76f63b243so540111fac.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:55:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288909; cv=none;
        d=google.com; s=arc-20260327;
        b=EHw0keymZkJ7jqF7tBvi6VNWlGLoeLlPxCGp+0yXfoSpUxnxHfdIKWcQAO2S9mHzox
         3E6aL53aTXdAMhtJ8gjULKYIfDeLGHi6gdTrVZgux6vQxwycEzzPAiloc5HWTT80jZNr
         GHQqQqkS5tvRs3cE7AT/KCTF6w94bcM2Df1F+2WdGhw9JH3Ygtvjc68bCt9t/WnXVT7t
         EtZuYAlx2lte0p9n08FF6Ui/fzs3eYJKSHCnsUJr9qjyVcelovW7PcKcwU1aTKax2VEk
         tVLtgH9h49wd0gdtCA6h4MxuaELwTFVNLofZ4DcBfu5qitPtRwYgmf696EErTgsn9Xb5
         AWJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        fh=/qU+yrYvr4MDoF1NVWDDCongjaKy85ReHk7GnUSfThw=;
        b=D8j6Ps+8P6lBC/f+5n9pvbfc0btUHtj0bwTqI/2oNobmBR1BjFuH05tnqrVzuBnlpU
         NRvmsg/CpII6UBHPgPIMCXm6P7N2QXnYjBKIIO/qQ2noAbCc3uyuuWiuwONaV5940a+X
         QPjtnyjijsNajVWZcaqUg+8rCiwh4cvMX7/WE6EE/Q74WIDbjjJAi0r/KCNd4t59dS6c
         SdTFGKcFwECAJHV1+gaL4eF4THpGJ49/1NcVGqXDelzz1j+xoZcbIL1A0cyM586vlmTb
         paaYM3ru+oxBpkj8g4ABOAnZkuXPby2O6OcVEI2A3xDTi/4N3XyJCV9x1jzC04tiO5KJ
         bwpw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288909; x=1797893709; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        b=N6HNQiYsa9u9XXFOSBeL6SAHy08MV0U/dOCcIQb7o4ux60sdM9IIG5csWyCDZOuaWl
         kgrzAa/ybPge65cktXGVKrWYmuT6MNrJ/zg2bgX2x1IpmMGW9LlqOGp6uY64xa3FOooo
         8KpOx3h3jH7DHqFpKKJ3Ct29Y/OGoBxCU+YdHnv0OwaNa8BWsJKMEpcYOKwugvtoXUei
         ct1qXxI6XOJqTOyC/ujjfQ+BxFV23nJmblN2GftnGr6Pi2MiRN+qzkd8jVRG16PERtLh
         +Ebdqwk6hHVt4hcFOhw1DnbGeoqcIVk1BVZuHpSGPDuBJOFHQkhsisbYgfOR3/I0Vr/I
         ZBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288909; x=1797893709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPiw5Up7C216U4tU2Mo1WE/FzmXnfWyksvLhJwwuSNQ=;
        b=jxhsY10/UBLj8Apo37KoDzQI06t4J3GXi1XFLG7tUGK5ab5SlrhfBkdSELFK2dO/ds
         G1ii01E5i36HUIs9lO6zAG+ofMMm7vBcO2dGw5zUyiZQU90ceh3aYsUDMSLKLH1Tf6IW
         2pWArcGBeWmLrOE5DxJaAc5gxP0d3CO/maqVM2t2P60sWGG2Ivw5Ar+Ume1UyZk2tDsR
         n8/cEpXW44dfSTF9BmnAoo1qQRIHli3y/EUQA9qMQP5jZJkcI038m1WxVjXblWIaGvlt
         CZc8ZQLpfPgVtbHcPB62EAfj6U5Y0eAvQjbjfVvw3zxTrtaLAMRpyE0rRUMEz6j1zRT9
         Ohwg==
X-Gm-Message-State: APuU4Z+o2nZ+UEYWOHbjz/yS61RpZ15pg7DSMu21sl1G1sX6akYOEEw1
	HdP4u4trwUm5teyjerNTl9QWWvK9JWScKvqe7qMNcxPSiz3envWo2x3/qSP6SlePbe8ZSZxsfxb
	S+YtYKH4/8bhY/xXW9KYBNrO2iDHtpJhIty2UkqLI8vYkObghRfEPDDhq
X-Gm-Gg: AZFdTZdtBnhX71ZWNsNMVvEt5rAXnyaKASV366x9WdsGVQFKWOdTzCumUTligNGDMEI
	RDb0iPE9WL5GrmYzzONQzAzE6nCwlcO2I4YGIFIw6w4e6AZYbxLvzx5iKXP5+EctH99BoZUfm0M
	Yi3Gvt8yYtSXseQVL9wIzTRNtgeVXYmr/seBRcoP3JyKFyiNy8rsqL/JXkzT5RxfuptfC+yzplQ
	exX3j0GUV87GHqqtoEYEJj2WMBYuQntlY1HlE6TP3EbX/gkVOG3qkF1nr2DWT+HO9HNlwASzeYU
	xpqjkQ7UlkrZtjcPoTU9JCK/EepdUEQpvO0MTVrQDBM/0MBk0l4XpL4cYUxzggGt3y412PcKIZQ
	jgURW6dXOUCgWiRsJJIqOtubjknwdaaM35EGijHtkiIpmOlABi1VxbEnmEUXhYWYUapZJkbX/Wz
	yVf+kYlh5u88oeNym45cFvADIKJoo=
X-Received: by 2002:a05:6870:d8ce:b0:4f3:4d1f:367b with SMTP id
 586e51a60fabf-506568b00b1mr335993fac.17.1797288908769; Mon, 14 Dec 2026
 14:55:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com> <20261212022755.747945-2-jmoroni@google.com>
 <sashiko-outbox-266218@kernel.org>
In-Reply-To: <sashiko-outbox-266218@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:54:57 -0500
X-Gm-Features: Aa3M54q3Ya6NPvuNylvKVq-S2pYmuqJs8nngMtOimAeSB0NSIHUB2wrJmKNhzI0
Message-ID: <CAHYDg1QdTjMwayCb04jxvdorBte791epDNVE=SNKVCWvhqS-1Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 1/3] idpf: reset the device before removing the
 RDMA aux devices
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Does deferring idpf_vc_core_deinit() leave the PTP clock registered and
> idpf_ptp_do_aux_work() running throughout the reset and indefinitely if
> idpf_check_reset_complete() times out?

Ack. I will call idpf_ptp_release() before triggering the reset in v3
(where it previously ran inside idpf_vc_core_deinit()). It clears
adapter->ptp so the subsequent call in idpf_vc_core_deinit() is a no-op.

> [Severity: Medium]
> Can delivering IIDC_RDMA_EVENT_AFTER_RESET under
> device_lock(&cdev_info->adev->dev) in idpf_idc_issue_reset_event() cause a
> 30-second stall when irdma is unbound or unloaded during a reset?

This is intentional. To hit this, irdma has to be manually unloaded or
unbound during the reset window after WARN_RESET. In that case, we'd
rather let the destroy wait out the timeout instead of waking early and
risking DMA-after-free. I'll note this in the v3 commit msg.

We want to keep using the IIDC_RDMA_EVENT_* mechanism rather than adding
a completion to cdev_info just for this case. The event interface is
already shared with ice (which reuses cdev_info across resets and will
be fixed the same way), keeps the fix simple, and requires device_lock()
to keep adev->dev.driver valid.

The other two concurrent unbind cases (no vport bound, unbind before
WARN_RESET) are pre-existing and not made worse by this series.

> [Severity: Low]
> Can a concurrent irdma bind miss this one-shot IIDC_RDMA_EVENT_WARN_REMOVE
> event and stall idpf_remove() for 30 seconds?

This requires modprobe/sysfs bind of irdma to land in the narrow window
between WARN_REMOVE and idpf_deinit_task() during idpf_remove() _and_ a
CQP destroy command to fail during immediate teardown. Even then, missing
the event only adds a bounded 30s wait... the destroy then fails the same
way it would have without the wait. I don't feel this justifies adding
persistent removal state to cdev_info for an iwl-net fix.

Thanks,
Jake
