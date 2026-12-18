Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617651;
	b=kmUaoFiE+xa8Fr+OwrJXThyTELAdT+iWglKQdVTHpg81bdM/GGLQxSgmerfL9BV0kp+f
	 Rteg4V2Yo1FWQ48OJvbN7Y7tbq0kane5R2o1h8j/TP5APQ/QMiZ6AATb+XyNQedJ8sMAg
	 boskh4yqoceRdTa5tcrvKkyEXidL1vQ2JMcg6iKajZ3OAEyvMKI0r6LV2DSHFVHg8sz3f
	 hAubEFAfx+rz4le+oZiYRlVrFYpcJUU+EAnQFuM3banfcln2f3UJvPkB7VnWUB+Z+d/2W
	 FOM2jvl4WbOHb/gg4d84yqG7ZFZ3s+5eZeevKtXFcezTZNcVgaFpjx+fDZ25r8RKeuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
	b=R+9ZLhFucHlG9+SiYniZE9k4WwsRQWYfF/7XZCT0q7mwqoYjLnzfKOJT+rOy95dgQz2r
	 L1aAva9B7nWHjjcHS8pGdduoOyngfkepNmBNdXnSJoZhVSm0FgVyArZMmliAdpgIepbS+
	 jYrc0tUQcccADm1odae0IQWAC3frKJFsskuU5+uO+2j/WyqkhveREUqcvcLVg/VXFKk3F
	 XArC3fdJTAMURBRgJd06zeYvcBePzchUWtHM5Q+ufM0Ih0oMfszStNeLsxnYO3oxAtG49
	 VHCdkqDzbVem1YBeW6LDKyQ1N7LZdzItAky9R7oA9MuCb+RwiVOXvwcPB8jyIB23krw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cUbqxvoY;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67037606A332
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67037606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cUbqxvoY
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so1179431a91.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797617651; x=1798222451; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
        b=cUbqxvoYPGpkSJTUcHrg3uPs5g0PK7Pth52DwRnBoRdwjWs1e4uPro8Cni8hHr5qg3
         LrlxCHALu4bvoDMX8X5iT3zP46Ti1fFR7h9pchhqUBDEDZkHk/CS3iBmAV/OqNm+fs4/
         bqyQ0Atko5Q10/icyMNrHGG2GnHwji47WBS9+scFCqaSLp92HtYDQTxkBSBcWCuR4W8g
         bd0RQADcrnWQhs4LrMPsOX+TgEbj3YkLCluULdaP9QQy0uQyVSS021HTSaHa+/C5Nh95
         rHhweqi+yg/rwpCXTbry7OiesxI1DbDt5zf6LYvCwBmKFZSpV6UrvOW0v5IYW+qUuKNK
         GsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617651; x=1798222451;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EtpTMYmnhgZZlAhzn/OOkuia8hj10VCnJiyJX5MlM1w=;
        b=j+7ikY3Evf3yrOnWTEjmuKnPLHPv7JHAX8WRG6JPHQVsaNlZbmvQzAB2/zMNdyoTRW
         8A0POUiiD8wCw7sJ0C2PXr6HcJXOcxkoA0hOR0sV31CBtgEdsw69Ua/MAS8y1UqjgBP3
         y3rj6WzfQv2/GKlao2vbGBpCDmSY2f3f+GCPR7BOuVGP7g7+RS+zQ0a+LZ71jBju5ONC
         H7BDHNJu0yh3gGUeyViyWFUEDIg7828CTviQ9LqxRm8MvsPzAL6M7UkObpRNgJCl6Lr0
         F3Hc8wtX6X2WUe0beV7DJXgJYeMO2YIePARebuS+yw1LDBQ+qQkrhnxZMY66r21n/qRS
         wg+g==
X-Gm-Message-State: AB4q+uHkW7ItDRv/zEPq2TXej8hYl+2/wvJhis7TIhD1JTuQ6k7yWwxV
	utnlItpFvOdCAL7p0ePpQQ3uB1+jXUjHG7KZygV3o8S30wyiowIIhM/sTFWFVuop5EX2GvMWGms
	cA8W9
X-Gm-Gg: AZFdTZe/0obPhXOwSvk0bt9xbo68Etjbcx8psdazZAGPt5RnGJzxVV/xK1ky5E8bSa7
	XaQoRkmuXCB+s539SX3XjsV4rRXuypu1nNn/NxIXGAfE0/AlF579kdsSceCGS+rgQfYNGeUvpg8
	RYYXlta0/npFaghhTDgVV1pbxEMoG7jfeJAtHP/1DbV4HXK+SPJHp7OvtX8/c7SPHnJvt8wVUDw
	oui1XSBXNc538Ap9BgIjGgzFa5zcp9fHZwRiKhMteWL+i6kdj4eluJCSDHN4B5wGsZFOBXS1cTM
	RB44aSQYoTXQjSXmjWGfaQHpUjoVp7JCaI++mw4Grm+KSwn/nZKPUe+iWyFcfg5mhrLGCoM7via
	oenozX1uTup89wACXgen8Q3+qY2Cjz5j/7q/jlnw4xmY/r2EYIJbf+hPDUBk+wNp+dLf505tlYU
	kz2HUmWn03aTlgXf67vX2ab43X9e/whLnRWrADjWtwpK7p4l5NmH4wPxno6GWglUfkHrGNXrWXv
	5iyDLDeqangSXh/qsrKumVt2NvzgjbvUt/Yq5PrDZdf349jdRwOid21XvQk7Xua6p5BG15R/UNT
	MRO1ZYNFB9VmtS/ZCcm7BnlwYty6OxEl5RYiYzlA7lKn0Y8=
X-Received: by 2002:a17:90b:4c52:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b96fad0f3bmr5267690a91.4.1797617650646;
        Fri, 18 Dec 2026 10:14:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9a691f610sm612083a91.0.2026.12.18.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:14:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org,
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
Subject: Re: [PATCH v3] dmaengine: ti: k3-udma-v2: wait for channel teardown
 on suspend
In-Reply-To: <sashiko-outbox-278307@kernel.org>
References: <20261218-k3-udma-v2-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com>
 <sashiko-outbox-278307@kernel.org>
Date: Fri, 18 Dec 2026 10:14:08 -0800
Message-ID: <7h7bh6jw27.fsf@baylibre.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Can device_free_chan_resources() start a second, unwaited teardown if the
> channel refuses to stop during udma_synchronize()?
>
> udma_synchronize() calls uc->ud->reset_chan(uc, false), which unconditionally
> sets uc->state to UDMA_CHAN_IS_IDLE even if UDMA_CHAN_RT_CTL_EN remains set
> in hardware, and udma_reset_rings() clears uc->terminated_desc.
>
> When udma_free_chan_resources() then calls udma_terminate_all(),
> udma_is_chan_running(uc) is still true while uc->state is no longer
> UDMA_CHAN_IS_TERMINATING, so uc->ud->stop(uc) runs again.

reset_chan(uc, false) writes 0 to CHAN_RT_CTL, and udma_is_chan_running()
only checks the EN bit there, so the channel can only still look running
if the hardware ignored that write. udma_synchronize() already reports
that case ("refused to stop!"), and the channel is broken however suspend
handles it.

This is the same path every client takes with dmaengine_terminate_sync()
followed by releasing the channel, and the check added in this patch
doesn't change it, since the state is IDLE there. So I don't plan to
change anything for this one.

Kevin
