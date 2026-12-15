Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341461;
	b=b87vGY4EbpchqM7URw1PGGpeVO8TRKxuEpgOtnMsAL2UQuFRtdWhGsW4NBKlakryxDmp
	 Y46Vc020I5/ErF2NyjMB1OedvpieEGYraU17Y/O0pDMP+zy/vnkDdk7AuF5i/JzcWMhZ3
	 a0DIAgKgA1lICP6a2BpGgw4/Ky/7V424PE0rZTl5ixFYlG1p89jaWiXHsq6I1KiS+Q4Dc
	 94OirGwrFvOnQsZjgtBan2NWD2gqTtPjedvDGsP9T5r4/RCWNVgtdWKDnBnF2psZJKjzk
	 zFyWhXzgRUKnblTOiv3J5MpVURmDkbf9FoynOfymqXDIlfsfWPDdzsXIAiaB9CAKqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
	b=pvx8uDd0edobk6qfBgd+lTVAgqQzDf7Vp518fLiDuQi9siWanoWBGy2/UC77zchFFzXG
	 om/+I/J1ZU5h2UjXV61jmWmq2YsZEKcFSxDcSRYLkf3Km3zvYyGzRe7ReogeGsKm3lc1G
	 4K4XoHbcmLbMhM6ITseIJ9VjmIpxLrLdHNVVVz1HyXpWu1wrP38j7Yn3+e8vYh5XEmPAh
	 ToYi74JJuA7eGMhsLiAdjpSEbZtCsiDdiZmNBJKMZ/3k0ExMjk+r43bG7tMZzkdkkc6A0
	 Vu2RRIdY0+/BSSJEPZx4tj3geyhlBMkQ3NI5IRBoucqcrsk6vE203xVBNxNK4AMUhRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwoCX8Yy;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B0D606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwoCX8Yy
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso481204e87.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 05:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341459; x=1797946259; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
        b=YwoCX8YyMOfp4xvlCUPOYhHA+pUiydw4dzTTdflA6FXl+Yy4sO94pXHydjws0uhqwS
         CeRHhrhvxeGxf+BxM7loPfTyujwSuuFp/aS7W2TSR7pWxxb74ckHaL4JfQkccy9eZglz
         mLSneef0FxjmdSWKt1N/Q7b6uqfIaKygpwBCpRN3xNn41fLFTc8R10eQRr9A9zH79S97
         9qaxozTlyt3jjneuRIfsBUm0DmU7mC7reH41ggqxtFggjlq+c/aSlQGtsbo33xft0Oto
         YjoYqKmNJ3DleL0rzax5Xde0k5zS0nlx9mWhXKZEhspty4tF9kSYhGzlAMbsdgbHRGHK
         O0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341459; x=1797946259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
        b=WxpuaShck1INdupKFHm9hGboOMb+63VO7/A/Tt3lEuBPPdi25aVuYd6U9cQpyy96OM
         FqqtmtO9oI15Se8nACyMLqAZ0s5FotEjzjnnxEND4FAeVz3oICkaMV/aJTFNRCY7InqT
         cNdTeHGCfqdlmPJhxLxgT/gQZxgiImDVBeM7SlS12rKWDkAA6Iz7QYCiWNI81Bj6TnDz
         dHqdcWvz9A9L9g49wDcFIZ0Kj1SMWusxPkgcIvTTKE+FNXMu81rLxSHBmjwBV0WpFB48
         DntnFbWv0PHR8qw+8q5MXyIIdA0XjLuMVT28Nu3n8ZJv2a+GgfzuwYJJKkegc44cbK0o
         +UjQ==
X-Gm-Message-State: AB4q+uHvMsQjzgfdRfYtVCIBMiMkW8elsut3mJd79TicC1/Otpvdu9vq
	ELOeg52QZTFrVjfL86K4j21Mj9Xvp+YXQsjj0sTBAXZKjhbGulG5WrgNah31HLAJ
X-Gm-Gg: AZFdTZdEH7eHjPA3a/FoRGIjFO1r76knX12uvwsOZ5imgWgSh2ZVa5x1FHV4o54iAdL
	yHmr6D2syC9HIUCkiqlbfQg4y+u8eMdMPdErdGZXE1iT2qSla5KX1t5ZhUg/8OwuHnmeerHU7Xy
	QlO2saqDkphgL5HKRsNYJR3cqULSu0sI3UWeujoXTgsINGehNAcglxEVDn9SOz5mKMzAuv8XLJ6
	Ar689hPkS/yThEyJCN6Pa94PI03hnynj73lk5nIN+5fE6v7l/+a6l//moOlUvRG01eyTbxNEHom
	JhvksMl3Pn3sXz8Mw70zpf2LQXEfODmJZpPjw2cBPkqAL4UOb6pHflgNrFENGQ16/ktuELCeuGh
	4QcM42E+KQMucD1d4yfz80uc127Xd6DwwJ0yEeLiqWRhZ0PFDyiAyyU2Z/srItNxv92/FP9Fvxv
	QZQq8UVse5gQ5Rwn9zJCNh/UUj9mPubMcprdr+18Scsgl/3eUkhGTDYZ722XqN2jVA+ZeTYj38M
	I3XvHSV81X24uCKyCgBuRIy67R0X0+o4Bf9gnb+6cyds8IG0MwsHleLk5KPNYe2M9RR/+XLmna8
	LAYVG/h44201gpRMADxkTEc0zKR7p6VzYCOu/2BpndPQSsNYrTnfbLHu8uYGiZNM+zZ8AOIi4Mh
	N4R3vx/H0P+W4KS8q/pFdPg==
X-Received: by 2002:a05:6512:4024:b0:5c1:ad16:20fe with SMTP id 2adb3069b0e04-5c518979e6bmr2558682e87.46.1797341459072;
        Tue, 15 Dec 2026 05:30:59 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm464537e87.50.2026.12.15.05.30.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 05:30:58 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: probes: Reset BTYPE when simulating an instruction
Date: Tue, 15 Dec 2026 14:30:51 +0100
Message-ID: <20261215133053.12464-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-270444@kernel.org>
References: <20261215104727.74721-1-od.bjerke@gmail.com> <sashiko-outbox-270444@kernel.org>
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

On Tue, 15 Dec 2026 11:00:44 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Should update_pc() be marked __always_inline or __kprobes?
>
> Plain inline does not force inlining, so under -Os or instrumentation the
> compiler can emit an out-of-line copy into probeable .text.
[...]

Not new: the handlers already called instruction_pointer_set(), which
update_pc() still does, and simulate_ret() calls get_x_reg(). Both are
plain static inline, so marking update_pc() alone wouldn't close it.
If they need __always_inline, that's a separate change.

> [Severity: Low]
> Can unconditionally clearing PSR_BTYPE_MASK here turn a probed simulated
> instruction on a guarded page into a synthetic BTI landing pad?
[...]

Yes, BRK is compatible with any BTYPE (on hardware, a BR to a guarded
BRK traps). That isn't new, though: a stepped instruction runs in the
XOL slot, which isn't guarded, and simulate_nop() has cleared BTYPE via
arm64_skip_faulting_instruction() since commit ac4ad5c09b34 ("arm64:
insn: Simulate nop instruction for better uprobe performance"). This
patch makes the other handlers match.

> [Severity: Low]
> Should simulate_br_blr() set PSTATE.BTYPE instead of clearing it when
> system_supports_bti() is true?
[...]
> Because simulate_br_blr() already decodes xn and distinguishes BLR from BR,
> it could set PSR_BTYPE_C for BLR (matching setup_return() in signal.c),
> PSR_BTYPE_JC for BR x16/x17, and PSR_BTYPE_J for other BR registers.

Not as suggested: a BR in an unguarded page sets PSR_BTYPE_JC whatever
the register, so PSR_BTYPE_J would make an indirect tail call from code
built without BTI into a BTI library get SIGILL. Nor does this patch
drop a check: the stale BTYPE is normally 0b00, as the BR is reached in
sequence.

Thanks,
Odin
