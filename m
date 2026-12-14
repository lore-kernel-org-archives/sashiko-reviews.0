Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282964;
	b=fYGdlAywbCqiImVpPI6ZVYVRjwkj++3hE78nl+GQv7TEiRF8/hlRg3GaRYKKKaTypJHE
	 dtd20JhePldVHOMg6MGNzLUYdVNTRB5GaAElgXYLIRth4h/RqWhEWaz5UjYYWFNGR89lA
	 JCVktS5wQCClufWZcqFEdjJsk6thU54e9ErxjaTQxRKxpJP2bJTn+MkF8QUe6q7r7pzvl
	 nFKoRVF6xhv3my/VyV0TuLMBJ25BSGwvI0+zr8IX1aeX5x7I3BnTUJ/meWdJbQLMJc/zh
	 J6o1mWrm7W8AI7mbU3xsr660B1sOFcyhPjVqlQBTCuKmgAev5bzB00gdQkbhV0z50DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
	b=YRcrq6rI92jq9x32Xds5j2rkXOT5PuoOWfqzpTI66T9eFFbUwUMrrnFLUgGuSbifLssL
	 dtkq8sVPiWK/XrR4nJD0bFAcebEmg1Hvo1YmmCBvLDRMcIC3iPg4dTzBkCw0W/mDWOM6d
	 rf9xuUqWPBT4wOFJJHM5qPvJsUsL3iMb8J30pXmEOmLqXOg4YDFCCuHsnShkTIrrLyGc4
	 COpsOc/g9QNgizo387kotuBxsQW+RLUxMuPml51AdLrb7wmMq39MfFldE4/SEjUekgkE+
	 7KLMaut1BPm9vdvPB55yswHYhKJpvpbGC7aaoyj7WAPOx2Hb7f+YJciJmiC8K6O/TFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPd8H8DP;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7865606A322
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7865606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPd8H8DP
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso18604f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282962; x=1797887762; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
        b=gPd8H8DPgUZDt7xpVOiZUirndxKyKe1mrHX4XDQNVZXhc82/OEjvcfvCLAkFeDfvR0
         g18s1Tkt+WIdUwNxHVMhpTL6fx/F2WjIO535mgNw9B8AsBZMErwjAEkGejfg7Gf7p/Wp
         3dqvmRb65d8Cj5iEvgjS4YXoniP2h+lFN4j0Nhx/AZ8VVbFXyt11kAYsJ10y4Sx4MyPw
         EEeJj8LLmU9JdNV/KKPLaQa05NB6+gfT8P6l3If43ngx1Xk5slA/VK4pvOc6T4DXuP6p
         KoEYZiEzGxzRCQcU+s+HhduUfy3G1cp58fgqWKhaH3LZ8qWmiMXy1/xxMWf04NhsvFxh
         6d2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282962; x=1797887762;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
        b=t+zLUHiDMVw6Bk3XJZ37EgOemwuJaFVmAAjpvfiPjmq6qsWSQ+pWo0i4J1nMNUzv5A
         JnPK/aEXotsPiMp+nXRVevyVmW00j28uqFSHrNUuNU5mROo8B5at+dQ6nE74cpyrf/9M
         QiVRlIhLpdM2cQyr5mFVdC8RqDWN+4ALffzhrm6nQ0IXA2K/U+Wl7vJE9jdwqWeqDNND
         gD4RgBWqyVn/5C9XPCRUP6pO2aSm+659R5+Pj8b5muGQ+Vn8CHbLM446unq7zFHPVWLY
         jaFDI/01C9mffGOy+tgKxKHa9E0so93dBRrgYhn7V8LR/PjTLSUZgCg8+uNDGSnh1vG5
         IRng==
X-Forwarded-Encrypted: i=1; AL+hErEDYWau4LKA2yk40Tr3u5Vd+CO1rinso8UBGtQQIwr9eHjFpO2rdyDXeS75sPtUcz4P6Zl2nhdzyvh6PPnLp4g=@lists.linux.dev
X-Gm-Message-State: AB4q+uEr/G25s+AMsUXTiLeb1k/3tLYg3Qqe2/OajVkxTP48rQ5pmkb1
	fQABUjQiOm+EPn7iw262D2HzmoHK7XXoGvkhivcXc0WeNX6FAVW01795ZR7TsiA=
X-Gm-Gg: AZFdTZf+kpVNj1GFT7/U8TqJnh4B5rAy6rWOgsYiAySRS9gYwgYFpSCM7pZl7KkgxB8
	1h3ni1XqxcxDhKOWBGFiqZn9BRqeLJLv/kkH4R9SnCKsqHwSO/hTBg2ajLGsa2vgVS91AaaDt2m
	tCXmN51xWD+V04vFjMM1ZPMq1MGXY/QsqKrkgea6IwdkbDxZwDI6an1XcBd+AgJiLlbigL49WSQ
	4gX9be0QVfjsUsOhAbdd78JWsCINWyDqWTkf/aOiFB+YPWcDPhWagyAl1fM9a4LJA/sRjeZA59D
	QNK1DdrPM61+CEPqDoZHcUlKC9Ld8SyDCNcGwryiRJVee95Su2/XbPAhLDR7hxacv+/QSOn4rvP
	9x5fnE/3H+DYmBmDv5RPH+J7hFsR+QN8RewyMf5tVjeCVgkn1yfI0+M2xFvjQJOZ9bRuTB/v9Dq
	srCrAhpb+SPkwiZRJ9E47MAbXqomuS9LLLBNjwFRqp+4V4qhZ0F0rddLFv1CUoO5XNcEY5Gvcgx
	LMZhddvawjqPnJ2TFshbfMFnqIrzczmC4UsxgJLzGPoBjhk6tfylHY+6a9G3JttWtBaw82LHJnX
	J8pRklOqPIrPpWvFfUydiKQApMOgHaiqLg2NGOXCNzoi3T1Lp1DkDC4GPY4lh1PPVKDdow==
X-Received: by 2002:a05:6000:1a86:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e4e51b23c5mr14062135f8f.29.1797282961897;
        Mon, 14 Dec 2026 13:16:01 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea1e9sm435956f8f.21.2026.12.14.13.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:16:01 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628 video interface bridge
Date: Mon, 14 Dec 2026 22:15:56 +0100
Message-ID: <20261214211556.148770-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269283@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-2-gianfranco.mariotti94@gmail.com> <sashiko-outbox-269283@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 06:44:40PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does 8-lane GVI on port@1 conflict with Channel A (TX0..TX4) and port@2?
>
> port@1 is described as the 5 pairs of Channel A, so 5..8 GVI lanes spill
> into Channel B (TX5..TX9).  Since dependencies does not forbid port@2 when
> port@1 uses more than 4 data lanes, the schema accepts a device tree that
> assigns 8 lanes on port@1 and 4 on port@2, double-allocating Channel B.
>
> In addition, video-interfaces.yaml uses 0-based data-lanes indices when no
> dedicated clock lane is present, so enforcing minimum: 1 imposes 1-based
> numbering on clockless GVI without documenting the mapping to TX0..TX9.

8-lane GVI indeed uses both TX channels, so port@2 cannot be used when
port@1 has more than 4 lanes. I'll add that constraint and clarify the
lane numbering in v3.

> [Severity: Medium]
> Can a device tree attach a MIPI DSI panel or downstream DSI bridge when
> additionalProperties: false forbids DSI child nodes and subnodes?
>
> mipi_dsi_host_register() enumerates DSI peripherals from child nodes with
> reg under host->dev->of_node.  Without referencing dsi-controller.yaml (with
> unevaluatedProperties: false) or defining DSI host subnodes, any DT
> attaching a DSI panel or bridge fails dtbs_check.
>
> Exposing both DSI0 (port@1) and DSI1 (port@2) on one flat bridge node also
> cannot disambiguate which host a panel@0 child or
> of_find_mipi_dsi_host_by_node() lookup targets.
>
> Adding dsi-controller.yaml at the root later would also conflict with its
> ^dsi(@.*)?$ nodename pattern against bridge@50 and bridge@51, so defining
> separate DSI host subnodes up front avoids a future DT ABI break.

That's a fair point on DSI child nodes when there are two DSI hosts
(DSI0 and DSI1). Before changing the binding structure for v3 (e.g.
adding dsi subnodes vs. dropping DSI from the port descriptions until
DSI support is actually added), I'll wait to see what the DT maintainers
prefer.

Best regards,
Gianfranco
