Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209955;
	b=Ul3SdHhtngsusjFYhQmkGFJ6KCCND/3Uv2Aro0fNg6bWijoUKxI7At8MVQ0399ZB5Vz0
	 eE+r0iZpSLTBLNo95Z3mOdjL4Qei9Z87niPWYMsW2KUjNTTJk9ovNsAZIt3+x2V7prq8o
	 IQA6gjG6OofI5hiNByN0xo5/7T4QOa/iGv6W7EpyNRHQKFDgHdbtycZteJSPFAZ2q2LuT
	 +u+F+rLsPDzvzvzkWN8cfe9mJCmrfJc+6BKbRwksrmYvoSj/Fr5NendqFqUpcD/G4jqg2
	 NICNL/P7ofY6XDBsbSdr17UaxVlmVoLJD4U07XZwsLrIqTmyzmtiB0QnCpLHRWgU99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
	b=VSdn2PUSPP/Gp0M/sJmH8RLAzR+CW980fDlZvm8eYVn6v2Uq2alnnlItGwgtsRz8HQgJ
	 iXvp8BkmdDZEmBKzpN1lWiU5PhwWqM1N61nu04rUh3g0Zke4N97hfjxOnmgndHdDLqRZQ
	 CptVunjAlSW+D0P/czlZdrCYquyhMC1k4Z3WJ9bJ9xAPR6t+OwvFQ0RGZXaDuJezVhp8l
	 WfpfWyTpFjqS0iZ8AJ6vVp2CIZEigZvpJGi2VlQ3rnP9VFzY3n86d8/fP85cOkyQ8F3CT
	 QK+pHdDOsLKyzdpUszHVS6QXOzst0NlSPJGewad0Qyn1KspA6uD+obEreF0eZyGlGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=y8kXI2Ns;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA19606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=y8kXI2Ns
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so28780425e9.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209953; x=1798814753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
        b=y8kXI2NsP5UF1/OAeYuv94Uf523icTjkoiSl/HWD+PdsaJLDES+U9pWU+qx6OXgcNC
         J9jHlSB+1y6FVRjHwcKJ8Ct3UuMdZgj9mdVAQQbBAkX/539IIsxLfYis2S+qAk1OwzI4
         4svyv2Cz/ysK95HbZ8MXvLykmRegBQv/+vEv5mWFEZ8+p/H23YEz32ypvslm7EWY5SoU
         tD92btzqwUJ6MtIFPqyjZo9aqxZPqf4olgK9qQnnUgLJ+eVOGWmcWw7FqaBB2RpoMHQm
         DR58gRLCcZcqhp7WmNJ8/4FX2P7nNco9musXohz26ZboqrKDlXXtCkKgE45UihIYOotT
         bjPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209953; x=1798814753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
        b=dh5KphcB4cVyZ7UrqRu9NBggiBPtOFsnjM3XSd1J6dspxStnK//p36CMSrimlyXoAG
         ZDR3BdvpyScsOmyBE/KYtj3aMPfnI0TmocKRS6xh9Kb+DB/YzuCP7DvEFXKcgvUW0WG7
         OZmt0nzlhQjqkL0UvViMgiPHPTanJqokJ5alB1GwPkRRb3Mdnj8Mlc4P9GkOY13P73yk
         nCObyGBc1nFtO6KRfnvrPMQDBRs1XGoxq3Iw3a4C/UCeC3x0iSLo4v7Z7frdS60NnQ/+
         xh0NMf6gRvQx+0LXwqqH6ypSCJH/dAPa/luSRFBj1t8uu3TdXfCyfScKoJiyQWRKV0Np
         ezgg==
X-Gm-Message-State: AB4q+uFMxCobLH1M7ZYTReDWaFN2twxssqZ0llQN7LkjwXffA7XrU8cB
	bEmlLX+KB75TXA6wZTnYLEKsyod28iC22y2EnusyyowHPQ1dPcJoPzro6IcBd6aXcgCnU2uxJxg
	Aj42en15lFkQ=
X-Gm-Gg: AZFdTZccwlUDxDATPHFIsp6Rm54qz7nfnMbqjqhhpLbce7OmRKn01ky0gjrRxcewxdP
	EeliQyKi0hwnx8OXKQ2DERC/4pEGq7GMHWUXAuUWwHfn4i0T8mCGLzESa/35C19EeJYb7uz4H1N
	hzB8mTulqXFFY8A9Wx6UZ19JlVfLcmc5ojIe7aVMBk5WlDpPlosPAWzY8wTF+eTXecQB/dgHYx2
	wRfPwaawKBUtAPtbzkPY0PT34XDAaXR6mP4YnXVXcjQDVd+aEKdp5FjN14jg7wOovj7Z0U5tRA4
	dS3wy6rjU9l79Qd616WavcdVd2F0rKXU63MHzFeAE9MSG1kSQv4pSgHKPfyYgfq9z12fGOXglm5
	gTCPW0ZfSrjsf7Y/Gk1PylTnhGcgJxZJ6+ymvgwatakA25x05h99vAo5SsU+gOPII9UiiMjaUgq
	kuZwPs7tMj1mmFs23XRPS3hSzpCuyQiM+a71TqQ2slfPP0Y1/Yol2TOc70sY269GEGVYT9SIsck
	jms2gx/QK6Yna+InBX9JxrP5f+/28XKbZfdz/j1uWueG8arn+/6wPYELn/Ml2KftT4bTIz4+fsL
	Y68X/m8AAaa7PsPo+TPR0eC+qEoPnX8XHkzJHkF5ARyIPyqKPMRUKrkPhGP0UwuWSZJbwCJE191
	eOtmD5k2ADqRbf48HFMNl9ah3PGdzUC15IF7i4bIZSJfwbp8uDulGApnNUS+zD/gGlpHyrFNwfn
	05y+Qc7hlmKotzRpQRHQ+Pxjz9GPo9bRaDd/EEIru5NkVN7V3I7+NgUCkTNqU=
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr207086275e9.23.1798209953117;
        Fri, 25 Dec 2026 06:45:53 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm43109144f8f.44.2026.12.25.06.45.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:52 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: Test sizes and loops that depend on the packet length
Date: Fri, 25 Dec 2026 15:45:50 +0100
Message-ID: <20261225144551.26621-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288279@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-15-sebastian@sebastiandrazsky.com> <sashiko-outbox-288279@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Do no_perfmon_no_const, no_perfmon_const, and mem_sum_no_perfmon below
> need __prepare_priv when CONFIG_NF_CONNTRACK=m?

With the kfuncs in a module the whole file fails, not only these three:
RUN() drops CAP_SYS_ADMIN for all of its subtests. __prepare_priv alone did
not help. In v2 the two kfuncs are __weak, and the file runs with
RUN_TESTS(). I tested that with a kfunc of bpf_testmod in their place, not
with CONFIG_NF_CONNTRACK=m itself.

> Should the __failure_unpriv expectations on mem_sum_no_perfmon and
> no_perfmon_no_const be guarded by #ifdef SPEC_V1?

Yes. v2 has them only with SPEC_V1.

> Should the tests that exceed MAX_PKT_PTR_OFF on LoongArch be listed in
> DENYLIST.loongarch instead of failing unconditionally in test_progs?

They should not fail there, but there is no DENYLIST.loongarch, and a
denylist does not say why. v2 has a tag for them in bpf_misc.h that skips
them on LoongArch.

I have not run them on LoongArch. On x86 with the limit of LoongArch, 28 of
the new subtests failed: 23 in verifier_pkt_loop.c, blocks_then_bytes and
test_another_pointer in verifier_pkt_args.c, and offset_limit,
offset_limit_swapped and far_end in verifier_pkt_len.c. walk, walk_step and
options passed. With v2 nothing fails on that kernel.
