Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797031666;
	b=1/H2ajr7E5McwELPuUJaK+9xNylKT90fb8BbkxeoKR1JrgLJ1NcKJxtV/WYwkFqWLWdc
	 skKDRgjZtCHgGJAUNI/8jvUI+/omRvxLsSrowTnRNwaV50YNCtqNgAfWq/8YgzcMPNTjv
	 uNA0yBQkxTAlmm16V92bbfr35sm36yc2mGiRdH/5HeHcx9qSzkT7pNiIPezCBhfLgayWJ
	 h4okVnkn1zejOdMP3UL424f7wyN6OcczEPJVFGtpHLsZd69BpFYoQPJBhuZXwdh9ShWgz
	 /HPRLeNoa2rWy6MEa6uAZRtNSeGTdlU56+d+bFRr80dCA2E+RqA0RcYMQcSarBc5vcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
	b=d97Ed7MxYhTUoK+lQln9mRrbualHFC5374TXJ76BkZPov5qW+hXAHZuiKnuRD9hWlzle
	 kKMXLH4L+sG+LC+AQMIWYRKyhMW81t/+W0sAzVJZj0Bv7IGifk7MZLylT4CJeY8aqVfgm
	 aNJLtAIq0wD1QjWoTIrHPhBVM1bQVjpLEGJCSN5Z/4XPZDjEXozbfvVEN/mxaWnW9qaWF
	 j97GXF4emSe9Vug1cBNOx7sposRpJ+5prz0QBLrd67QmSkXqinJ9xc+CicPfHpKcsE+dQ
	 k8rYKiuEjaQlqsWHup8aMxVcR3strKsY8Gx+isnQBoCnErD/5GK2J80uqW+tB6kQeqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hx1L6yLs;
	arc=fail smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F4E606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 23:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hx1L6yLs
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c451c1efeso1053734eaf.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797031665; cv=none;
        d=google.com; s=arc-20260327;
        b=T4E9F2geH5Lph0WPzLfoEful25Jbq5ygpHIxmi7/YS3xvYZxlV7K9Ypyk4xewUhnz3
         qu29aTU3YsBWD2f4nYS7nsr8r/Q1clQB6ssYChGfs6swVgJZQ77h+6E46hl0GNPsSIka
         /y6gqyZt2jSr9VSHUfmtIdD/ST8vGkhGcHh1U0ywXuonR4YUmVrBGNtdbZJersfG4T9b
         jsgXuKd27ddp9eEu+97TVoq/7NkWNyxtrqob0PGBsotvHDMqhshDv/gF87/iRmqHEdbz
         nsN6SJS//aLvwR088liTMrJqxpmuzpXr3PDuI9GZFtoBzdbncXtlzsOpZjzXOsDDzh1q
         VW+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        fh=/qU+yrYvr4MDoF1NVWDDCongjaKy85ReHk7GnUSfThw=;
        b=jct0u5DT3Zrbl5cUULhcKyFBZJOe+xWvouPngGNgHS8YJlzf0HJvwoSMMOyE0iqf4u
         nEMmBvpcXyhrOHPKurUD6fg80O8MWrm9rlcQUR1u/VI2gYNHSnLo7DQuL3y+THo/BN8W
         5bTDICpEJRcdwL1rMybfrgb0pfW7ZE9KSVUgkgl/dd1y5UItOE+WWWKRrYYLN2bSCuKF
         ZDk+Unw0AgHVdj+4Spr44FcZWyAu1hLD3UyVXLm5uNQ8Ypuvw0TFUqHx53OyA9vQhzrj
         MVVqRhqicfYRHgICT8tTFPpGpK7v7rqPXvvQA13twCc2GybXhKjx2mnEL44selqiUb7e
         o95g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797031665; x=1797636465; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        b=Hx1L6yLs+HGnaN4bqmzc/zlpH6ZXyNdzirO2si86JSxIwlQpIrvbRdqjBGsOBWXHKn
         shQ7zsQv+yONtNauST21KmzWAMdO6+nv58GaZD9NhAfyrP6YwViZTIbg3NTEDgFjJipf
         XE8JK3zS06jcFeCLIpr2f8OWYO5sDJstF03A20sHD2acIdpt0Aj6jAGl8XJ2GaKLTZ9r
         q4gaGto22qp4UkWk50r15eUvVh50wo86hhawENePzIpZoK4em5mcJbl5kRhANwsEo675
         /XLM1lyvCH+IpMl6ffbEyAQ56xglxYGHiMtijm6snE4qg69jg7M4yIhnXlERWO2n/zwa
         Fk8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031665; x=1797636465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        b=VSpYZk31w/mFUau1wOIkD+j4fyBX7UH1qbk16XvIL1OH2d4pmiKsdLwc4eYkUjmtMU
         rj8owu03fG0bjotHnxaZJ1zMDiuI/dTp7gBaP4bbjwpgBMNGyUL2ss9fi689OVEvhsRm
         RoWQqUqnbx9gDMq0pvNFH9Mztdb5cGZMBSWxTN4P3D3cYEznhrrumsu7djIiSkDfwhKF
         pk7oIMS3SLLIi7j7hwoZjpcn9VOhxQoyBs7jyONBYT0t4TDM536fO3+WRv1FXny7A7VG
         IIdpTFe/apBX+aFPOkHOzFwYp5U3uqSfPUFzq1fv/mES/39rRB7/C5W0aWtm5KSoO7MO
         qZ9A==
X-Gm-Message-State: APuU4Z+FzSgw3uMmh+JGtsSpDQHN7ksEz5k1Axkdt9I/envWyzx7Wk2Z
	JQBwrqtBysJRuCcvO+KvpfmQdhoAE4J9il0NmDG5Jvwz9XZ3X+vBIrPxC5QV41pZSmtb8pTxZE8
	raU2vUHmBanlEBpCqN3yCRDPgiQ2ZZ6+MBkVbC0zBD10Y/I02VgKF5cTR7Mk=
X-Gm-Gg: AZFdTZdH1IK3eAEw/Oitr+GaOSB5oD4Iy3PMz8PNNrfUEHYM1wjqyN3xNJ8pZtvxqtt
	I8In0Ncrvv7VueSbz1FaO4toCssCkoQW638FXsMkccuBh9HjCN0QPU0LD9ycHF+Cx9PjP7YZpIL
	kEpw45s81Qz3oFKEw0viFcreppa/eWUGsn5trVfiptpNPExOPyjuyVUp8Ki+Xv05Ss1UNpwVjYu
	OD2TJ5ATkfTGvbUfHc9iZw4xmtEnWYmGTMKj3QqkJ+v/jdn9O79JTQMeE0dumqDRMTr9x0OtoNl
	kZAn2EhH2VBdZBy+nq2p520FzUWA49NrkneLABY9gCisVKJkDoucpbpC/DiDZ5XZAun/InWXM50
	nRxPGlioiZ0cwJMHf7nbpFC8rNYeuUpCXWamtBFdr07ImPPpoxmz/dS8x6K3WZpVPL+MNsS9Id5
	datt8tBwN9iqG1RsAdWPi5RJro+es=
X-Received: by 2002:a05:6820:4d02:b0:71b:797d:614 with SMTP id
 006d021491bc7-71c4cf8d162mr3345593eaf.77.1797031664612; Fri, 11 Dec 2026
 15:27:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-3-jmoroni@google.com>
 <sashiko-outbox-260021@kernel.org>
In-Reply-To: <sashiko-outbox-260021@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:27:33 -0500
X-Gm-Features: Aa3M54qYmX8bgjbrkXX20jU8oDEdgA_44Y4t_3POA1BiFENLBebyHpvQOG8hL4Y
Message-ID: <CAHYDg1TFq=TW_9w2SECn-YA-ueX2SgVA1Q24Nx89dmD8ioCNnA@mail.gmail.com>
Subject: Re: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
> 30-second deadlock on device_lock(&aux_dev->dev) if a CQP command times
> out during probe?

This is true but was an intentional choice. It requires a malfunctioning
device (a CQP command has to time out during probe), and only the
first destroy in the unwind path waits for the timeout. The memory is
then freed as it is today, so the series just adds the delay.

If we were to move hw_reset_wait=true to after idpf_idc_vport_dev_ctrl(),
then we expose a small window where a verb could occur and time out
before the flag was set, which is more of a fail open scenario.

I'll add a note in v2.

> [Severity: Medium]
> Is calling complete_all(&rf->reset_comp) in ig3rdma_core_remove() too late
> during idpf_remove() and idpf_shutdown()?

True! It is obscure...like above, it requires a malfunctioning device
(an earlier
reset that never completed, or a CQP timeout during teardown) when idpf is
unloaded, and the consequence is a bounded wait, but it is easy enough to fix
by adding a new "WARN_REMOVE" event, so I'll roll that into v2.

Thanks,
Jake
