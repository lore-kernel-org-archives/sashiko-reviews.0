Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971207;
	b=f05XiEDLiNmyh2ryCkplH2rL0Hfz3kbKI6ftvbvAVF6jWSqWxE96eBo2C6JhrQ89YNcn
	 DOUAEfEvBLLaCT54C81+JqYQ3nm6mvcsfyEGPOZWj+V4+Z1mF2VXsJFTY1Pvzyivvx2Ro
	 P3JjPhgyoT1WE6Aljmk+PlEyzOmPvL/RWiOrMEtQJdyXKqIyao6mbEazvemK7w+iSLV2D
	 JNMBHFu+t8QJuow2RLOEuG46GA2Fm8rXo2Sr042iMkQQKQTDUl/2j4jl/JUk6wJ5bC7Fq
	 aelNvF67q+tGumUpHs9pAzXIuo+JlU4K854/rljlnmTylS6rN4uEZCFT2QXyLvrudcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
	b=iMhnkOMkp4nG4PmhDFZ8d6ig8DE+5Xl+D2AS0DwEVmuWqRrraCKv/6inHTMo2my6XOb9
	 adz0SFRfe+dxOcLaR92xiIHj9XYdJpafkZyL6dpbFWagDorwy4tr/LEmJrbKDAh3KXX8b
	 0XccP/O9v04pH2uteFe2zYkY3I2ufjNt2vNNuT1yuDU/kWxkiBxQt2JIn1tUHEqKmcsDS
	 uUKXcETZVhG+WGWCTvT0/i1pE8yehD+qBPunklRs8MZRqtdpBzj5zCMS0hPyqcgGvl6Nh
	 x5CtkLtIdeTFyGU3ahkHNmmSgO1V5oI8Cm3ZQOoYqH0mdzYIx/ASBd5lgbFWi9QRk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NrwQJZzX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA746606A682
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA746606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NrwQJZzX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56ac34384bso207625266b.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971205; x=1798576005; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=NrwQJZzXlqNjr9eppawB+ZKWgeao97DO3QuGSeUN+nnqW8Lu5+cDLGKV+xBLZVV8h3
         eSYMird8+vTOALGCzP/h3/YVqC1bspwoEaTQTNHJvE7uvxe2hRPaWBLFvQg2Gw043San
         FxdyV4ERzxG5ZlasKPH74yeA9YRiceJbxgBhLdfT+KFpIDvZw/XO46flxPIVdP2KK8Il
         Ms+2FezcTTTvKZHNC6spHRXyhjP6cRKyb7+k+xdsxkqzRITfxwUgcFSrNJDF2Fzy/VBy
         XwlVQ17MKvRY6893l1qpM+oEDy0tR8PEO3CDzZQ5OQqJZ+RPXSp+pETCbEvT2Ltyoi2Z
         Y4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971205; x=1798576005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=AB7YUVmz2UmAQaRtdzP5DxgeF4lhSkh8NF+5yUCCwQoKJTEIZtZXP2SeFRs/iRxi5o
         zJFVTN4gg4ui1QSL/di6FEIoHCDB1roxjKBjoX5h75vv2PP+Bks5F7WQfmfGqom3Hgq7
         rcG5/kRBOFiALzCJF3tGFfMuk7h7yZucEwSrleUI/gKyNXyZKgTz7jcTtr2G1eY+0rfK
         7NAezQte/nVrB9Ik+O3PeHSGTrrxWw9D3bghrGOYpDx0dAiLCrl485ZhK3kDaiyeE9Ey
         t5rnQo1QbmQIYwT27qN22aeaNB2vgeXZwdZ61KcUPmT/FNnQYiZdAtpYYa5Dk++6RUTd
         oIzA==
X-Forwarded-Encrypted: i=1; AL+hErHDmj64VeIPZCyz7peVEF7ErtFppETDY2+m0rF1K0IHYaZQyfF1BiOpNDRIqxVlyQdxI76nUUkBP/8f871Dhv8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH90qOr3RgonABiDMlFiE5M7iKUofSRd5VcvDz9uuOevCExSLT1
	oGz1V4nYhCxtdkq6q8iLhfI2UkKKoc32/xSX/oFs0NA/7Dt5W18tqqFtQrVkxcNdZg==
X-Gm-Gg: AZFdTZfDDydep5aGwaKZvnjHaHHoKKS/seOg0ywrm+Mil9nrv23w7XclgexRGfMuu5/
	BHK1+dyw83q5zyFyvYeGN9DlX5P+LmAKvvIsL0JhtdWcKH782Qlp4FImrcHPayPuw7eqD1UYJIG
	K0+MImEswtOwA+agSU8ecogq9xBnYmbkdDpICk7dUQinuD4ZMhERLVHt1uSA+RIPR4AHyBRrb5O
	4TCCnn47vf9XVG0SjfV6iEhcVH29OB180GT02cyd6ywHrywJ/oco3qbV2dZY005KloMOu8W9WpB
	FZ6CAkRFOWt0eq8OACn3wVYG+9GP8CX6EDE+y2P6uBZ6h6tX6wDOaXZbszMsKwJ6MdprKgH3fgW
	MqET7K0NgHutEsQLT82+vq9vy1E/RuJN057iio2wD59mn4R3bCa41boDwxBFgxHVVkpA9bvwJ8L
	obN9Easn7uuzvxeUc/raiadaocYRrhcyT3hzDOMbdccF24Eg/4gnM4AgH5qTOdw0mVb/0vnW5pJ
	jc7gjwK7+4Ou8Hv6GpOAICWee3dSBNT3KSAm+fBheKi6ZFx3iEMSLnwPjtJUz1gHYncrdmmMBj5
	HuPFKUudx2rrEmlVvjpLM8/vjITUw6N2FUZ1/+AEtrCkvQ1N0fkIHxJRmxH8KSqZkMuJ+mQhLAO
	a1Aka0ns4UwC+O/0r6266k94gC3hAQmG0pDWDvwUoJ0QuXrJqfNQtRbqVglazCcv7aYz3Kcn1u3
	ZdTaMRRO4q/hQJRNhujxTCS2EvMpUlrqPb+7fGdqk1kTsEXOEDRksPDhbGc7WkbuddXMPcoaCYc
	XpaPNVP6AEIkkPOL77fWtbWMGdIKU8yUhuU0vZgQ+MwuRBdrkUhs49wIdxAhJQBdTrEOqie98Zz
	ffIp1zZIVkecE/3eAdnkYZclLo5CWPs=
X-Received: by 2002:a17:907:9407:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c59ea4ce15fmr223392866b.0.1797971205108;
        Tue, 22 Dec 2026 12:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm271165966b.83.2026.12.22.12.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Tue, 22 Dec 2026 21:26:41 +0100
Message-ID: <20261222202642.2284585-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

On Sat, 19 Dec 2026 21:16:58 +0100, Julius Bairaktaris wrote:
> Patch 3 records which sub channels opened and falls back to one queue
> otherwise. Patch 1 makes the channel count, the NAPIs added for it and
> the XDP program references held for it agree wherever the count is
> lowered, which the fallback relies on.

Please drop this series. Erni's "Hyper-V: VMBus and netvsc hot-remove
fixes" v2 changes the same functions, and it deletes the sub channel
NAPIs and falls back to one queue when no sub channel opened:
https://lore.kernel.org/all/20261222125904.95118-1-ernis@linux.microsoft.com/

The hang that is left when only some sub channels open is in my reply to
its 6/9.

Julius
