Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216842;
	b=L2bagA37sHjUSPBOLQWfoUdcgN5246evCnpqP86JJObvupFCG/Ma5CcsuU4lbGnotf2o
	 5eR3Xyn169D4gmTxN7Kc2RFLGulGryOM+bUFCfJzZcsvtkXi3qbUQy2+tYrOQewy0WuCW
	 gNn8asyTHjT6POqo1uuNdeRjoaDHtLjmjXCmOX++iZ78Ol16PVCauvHCg4M2IcG6lE+iz
	 gTfbgUjKV5NageFzDt2kkDha/TQYeeT3JeShUMVQlagdvLat5RS2Tbzq3sAfZj7/GrOD3
	 dx7on+gR60jx1rqlegrLHw4R6sbYJFuFMBW3FtSk9QEOozmnIquzMb/2BXF4Ug7aJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
	b=sstSTm++vwoo3ZSvQoqmWnGI0AqqTXxV+0wf1O5EPARAQPYzi4NfXY1sBS+d78aiwPP0
	 6K1XPe0mrgoVfhMk4sVljXkir5BI93dUg24WPOjXc07HLjVOscNG2YStuAib4X1C3qbtB
	 ZrAXg49jORKk+fnhEHxJ3dKbIaAWgGu24U+CF90Baq1Ue0J1FI2dybmP/71ElPGwHtQKr
	 t6yF5lOWtxc8ILcIQ3JBLkS+sWe6FJYPWtisN7DLgW4aIc4SwPza+SwVKBMANbhLbCdfU
	 Na7S8/pYHr3v5sbp2poAteJzzsXjPmFs6c/OE3AvCCFAKFXkfhE2yowv0IOD6TBX8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhE+nwzs;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1B1606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 13:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhE+nwzs
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso33635635ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 05:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216841; x=1796821641; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=XhE+nwzsq/0ijE50xeelMTGFlChgl9xJpJ8fI6YcF21HIkVm/NNtu0uzH4btPvGNpA
         Z5nfCILJLpP74RJu9kwd/vyg1+0TKlcVBEKs4QsmQ4o7mxxs4z+h58FPdLT23kVDkH2Q
         heOSCBD4yT+BTLHcB0P92KlkC1QizpYKlWprBq5pcBZjU63g+GWB5B36EN7PUJdiyjAf
         WxA+AIhzpX5IJijyLOdBrKYhLeflhmutRnGS3x5gxS0jTdKR5jQq805Yto8GGF5lUGBk
         wuFKWW3kGpB8toi8MtECEymsnGTo+RBkjDLx6buPHJApYHeAbOL7x9NPiNvSYA3LNS+J
         /cTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216841; x=1796821641;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=E9HkqI50ZPMoMw+RoBw+d3PWLQBJK/vgmV0yeZji5YIQoIpp3IOOFAHvErG4d30UkT
         NSfxQ4ZExkCilulAGkkuE/7g9KMGCSBmH2RbQwa54R0BnLvrJ2v0Q6RohFmzMuBe9b7j
         78soZpcbAO2rkh0adpWtI0PQnUqVP0iC/4mpyqb7yCvGqBArb4E1fm83ReWVZyMQ4Tk3
         EGkhaUlYF+ZqYvs8oj28C3F7E6dQ9Mpy8lgsqPT4fCoJohTUJ6cu4vkjie8FmSsd7pi6
         xmoT50/pfdMM++gKGmuZrh8rbU4R9xHG34g6snNkF4PYPlaHfpdLalugEvlUvlartR/u
         Z1gg==
X-Gm-Message-State: APuU4Z8sYsm2aDo/5/NabOZRJIYpFlCFMW3gUIXqxXIEakbA8yW6u6IA
	S/OIj5+vQuI/3dBMCwuUUNg9SjlN983oJaDaa7+1nFJWuCeeldKoN/Ke/eWkehI6OPAV7rLN
X-Gm-Gg: AZFdTZeetFmxEfBf76gD+R2XVHhrML/WyfrA+9B7BYyOyPZhP8+1qq//AWdnHV+dqac
	T0qDJnREfTElgyIJzvEqdcbPrtp/PzIonGBU9xd9N8/AShRu8mc5naBE5qfHmd1uRNfac4tEclY
	lgdtucCSfnH9W5R9xwhm+zgjjtw3ffdSbE7tGWerKSLJvgImZIsnvpwWFMTXMcnHqEOWUdpD5fG
	sh9AlifECLHgeZR0IZXKkhjXw1ft5hrSIIoSvRdYzVHG71oYg/tbPTph5K4vfbHm3CW/wZhks4q
	z05GMqh8U+mZeNvYsgM+ow/cBCH/IA4WH3QcPDbyMkAH3Y9b9AIHYfsQ2gx2te+N5jSQU0pXttf
	onnC8nyXVjaGFfNFPxaxZSDVdyLwGCg9ngJJLFIDCdmKvAZ4L3y6JHcFOfGb1pALE/iqd7s8w/y
	Zx/pYQZxdfHogBEYgkTA676VmJQzUmoWoJiZ08yuMbKI23gkuL2rqpKRbQducr4JyBJrC2Nr4NU
	l3PwK1Mg+fThr7OZmi4AI+OEb/o901iBOUnAoseJKiVGtgLv1PCaRTu6E1XU7AAqo6UAVUOB66l
	upfKF9suQGblV43xkgHhLuyN7oWBTRl7AhSg
X-Received: by 2002:a17:903:2984:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f03f1ea587mr410109805ad.55.1796216841227;
        Wed, 02 Dec 2026 05:07:21 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm203363875ad.57.2026.12.02.05.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:20 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:16 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Message-ID: <6fff3e7d-fa23-46ca-a537-3c696212a731@gmail.com>
In-Reply-To: <sashiko-outbox-239590@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
 <sashiko-outbox-239590@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

On Sun, 29 Nov 2026 12:36:55 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but clocks and clock-names are normally listed before
> interrupts and interrupt-names in the properties, required, and examples
> sections to match the canonical property order across DT bindings.

Won't fix: there is no such canonical order. Most in-tree DTS nodes and
bindings list interrupts before clocks, and scripts/dtc/dt-check-style
passes on this binding.

Cody
