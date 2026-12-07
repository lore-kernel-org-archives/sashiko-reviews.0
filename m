Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631212;
	b=zJ3eB7M8AmtekfWbBs5U/QyTjX4Vdgy7zQ7HQwbaxDUyvWGHe11Pvv3NFFhpyTXo3nsz
	 pTOatDCzUoWgKismDBClarlybvbtHqmfrXi1blMDumbwKhEMe0icHIUyJso4XQLEkoVEJ
	 T0gT5bncNAJcSKw6qwjlWCi91AOTA1MJwcpSBOPGkjrdBBucAiYlxlMRuCQ9vzrYI8Ma4
	 h0axbouuJ/khUIZbSlWGbRevI3pUC6dfj5Jj2ndkxASljvWkkmjYH35tncfaT9kxUTm8J
	 6+++MdXFX0jAIdQQXfPPlyZuWFZzr39l9bYdRBiv3QXYMPTPbSAAU1HKKFxoAXZ2mmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Transfer-Encoding:
	 MIME-Version:Content-Type;
	bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
	b=kn5bhh19TsoH8aSitIKUvmros0MHkc7Wc0Kx12FaD+8gw7DtbUoo6QX9HZftgCyplDpk
	 YGRcFZgC5wbQeriM4dLpMnOiEe1R6lD7fMu5FLOc5t1siokIotwp+gKl9HEud+DN7+5AD
	 32IHEsreCmiiyy3XJpOXl+blldqdLjudmgbiQUOxLfpFgwbUqYyeuvN6iDRmet8oHbfYo
	 rd7Krxmtb1jpxfA3YpTkZQ7SqICb55XofZovA+Gz7DZzKC0ecOQHsXNjmQCEHNg+/eJGh
	 bo0ojMoCKQzbsTR4m4yq06GDaQpojBmxZ2TMENrbhwoVbOAYQk36xBWVp14XaUnmlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMMNtmmJ;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3538F606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3538F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMMNtmmJ
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so26363381fa.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631210; x=1797236010; darn=lists.linux.dev;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=UMMNtmmJBbBlGtWX4orqvjnypF2//43c6XJEdDPLOopWHfy7OVg6Ox/2YCUJkxnqeW
         qxYvjN2KK9Ta32kp7fSEJq5sa4GqZo+U85jZD4ufkNx6PoPG8Neu3QzfJN7TtFG1GN+G
         szlX8ld8fPygaiNg+xdVl7MSGO4NwJfEHv3KoewCHiFuVFu2X379CmugPK4Q7RWs1991
         s4Oi/TqKpdgbGeiQuMOnBdB0O1O6YJfvbk79LnONBSWVKM15CHuMYttOcU+z5CePDvNe
         h0ZYDYFTC78F7iQqQ8N3715KewMgkpcg6HqfQHW86xs4Qu3NJCaypyHXfGQFvZLbzDAz
         kjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631210; x=1797236010;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=kbpa3RVpll1pJcGdbelpyXOfhY3feDAQKdY3c27ilY8KA8TjAajghe8jMBN9ojTtbT
         lIVLfR2avADoMcUwOSBzZV20Tizkl1MJW7n7bmIpNPRHNAlGrYl8CpKu7ZPAmNuXK4CH
         2bU6XG09ZD/qcsZAZLhn594GMvNckI8lTuaqOrB8GpOAt2zBcmALbVzUVQbaw24eipQU
         txzTDkObzYNhVn7XqqGzW1ubfrHeo12EdQvO5ytNiAHiNqyl1MHr/IupebL8wt+3lWMo
         Fi5DgQCGHZyrkgvGtURqcp5Cof1i7ihLN2PQ95w74VAGAxbc8fdXD+yZ5nllgqFc8UMK
         P2oQ==
X-Gm-Message-State: AB4q+uGiKExheVPB2G32d3SFQXLjrf7ZSh3ibGFQgGe5h7mthW4f79h/
	nEtuGjLxxN7hwiSTNBNwm1quQ+IDD2fKGxMMmWAKeuSn8wzyD6E5UFBJdic380HkuVSR+Q==
X-Gm-Gg: AZFdTZcavYxP8b4cHZCuuOrq9OmlOzWxRdfNTPe9DU2TOg6V1IKNpr/SoNYHwt5ktum
	wIxlyYAP776ooy0GwP1D7PRvUVdbtw7R2LuEdz+5WC5FOjpgb9ToyfmefiwkDdLc624nlaihh/Q
	7j1JzFqSsORFY+2dk7UYrZu+d0RXz4bqqhBZbT2a8bsZoRG09f0ACk4L0Qy5kMCj07uhZlkyNXs
	K2N5n5a5Y+f2aSbJSTp6+uCqlnzHZZX7Gxq9nP8as3aKbZbGH3pmT6gy+ZAramHgK7DLuHnMz/G
	zQOh/pYwi75rbJW7MKm/7cF2iwWFXDivfXJQssdkaD631hB4XrKGb3+2QYOEM4gpqe8Fyk7ZZam
	AbvRtyDEHDVrcLjd53uLdHvJ1uAcd3+inA91P0X/RB7s5r3GGAF9d7XRkOJXAym6I/Smgq8TYD/
	iUjC62P4beTCN0XS3t2bOwLrnbu3DlazW5PZRscle2k0wNjsVQMe/4Hgl11J0Y6DofusFEqUDdY
	hW43oktoO6RgzZj0aICoEOLawLXDH1dwuXfDqGx9dfMiinGepUjQcfiXRnBRphDsmQamk5722qW
	gVpfzraEa5E/pfzN+zTArWTESKEZtcmzA79YCe+WM1enRRdf3i1UhSU=
X-Received: by 2002:a05:6512:3e09:b0:5b6:1a7c:59dc with SMTP id 2adb3069b0e04-5c3861d34e5mr2393010e87.54.1796631210330;
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a77737sm2745825e87.46.2026.12.07.00.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject:
 Re: [PATCH v9 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND controller
In-Reply-To: <sashiko-outbox-252486@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
 <sashiko-outbox-252486@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117930.8.2852002563278913198@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for reviewing the binding. I made the register bank and banked
data aperture mandatory in v10. The binding now describes the shared
flash block when configured for NAND. The Almond+ has one instance of
the block and one NAND device, and the block's registers, clock,
interrupt and shared reset are described together.

I agree that the same resources should have one owner if a board uses
multiple interfaces. The flash type is selected at the block level.
I do not have a verified board configuration that uses multiple
interfaces or enough information to define how they would share the
registers. If a parent node is preferable for the NAND configuration
too, I would appreciate guidance on the representation you expect.

The vendor implementation uses SSP DMA queue 5 for NAND transfers.
I have not verified the DMA controller binding and specifiers for
both directions, so I have left those properties for when that
interface can be described and validated.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/

