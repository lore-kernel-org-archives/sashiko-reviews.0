Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699882;
	b=2DT6+kJVR7uF/WAcZT1g0oVJRA1++DlrH0gTetBxksvZ8StDDvQ5ftpAbYmGR0zsaRur
	 GXx2+oRZ+Egz6fTeJGNzEgLzp5E37WqCjXMDYsCr2CwOq9qLcjavFLajTAoBb01Lwc2BV
	 6qhzSImSEej+6ONSLxI/RwLfAZHGkYeLJzPvJ+9tIX9TTtBvxwMN2tayECBmN1vc+9qRR
	 A8/ynWRy0ubBaJL1j27eSv4CJMRARgXtSITS5ZX6R1gW2zITimSs8en2LE42isVGVJ7/z
	 2x+bVmzKUDjZg0LMNZomLhR2g1Y/IZ4/2I0nh7CPtuYmyGBgc1sn6RFGt6VTYVK+uYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
	b=YLErlvigkOOSiMTfyu45kBEvAdrCSN3DMyxz541QJvbYYpNLogkfcL516h/nct4lgOUy
	 JDjEg2otoThYzLY+X4QxMtrydvg1mAf/PdkzMCCRNh5nnATzg5SDH7nZ6WhVePR2SVPtz
	 ZNKq7PBtR+snUll4GqgAhxw0JwCwEEfHba6ULd6IGcBmV5jSzbeYTfH/LhD69rLB9kghY
	 nIlspcppQLg0WImZKNVQDAil9tp/qE9VKYkezSotaFQyLQUv2p0L/UA4VDdv6a76FRPGD
	 tOzOHf6FBTBFWQGV7bjwOFoyOHEhV/50aLzMjT7E7ZfvtNgUgZDW/vh6qC1u6uXTjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Dq0ziBUG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FC6606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Dq0ziBUG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so30979715e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699881; x=1797304681; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
        b=Dq0ziBUGQ+UMxTLi+GoK1ZRW/hD33ovSOxLyCHZMRd15lWRlCmjHzQBz+ZyBQa9AR/
         hyBLUoOq5KfGJWbzKI56zPlqk7/2fAuwSXql9vsxdc5wiGy+coo8Srwxa32RjxjKcmN7
         ah+lTu474GIJ++u4iJmjACh3C0s+SihqH61EQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699881; x=1797304681;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
        b=0WV+luYiK/aghRAenUipzKmwYEqvPPbtv8MyhdCFXM9fUMxZxL/fU/dcTsXmSH5c5n
         rlgz1Dx9et7KT2eK6Ck8LohSbYkVA7DClhMlvqYBvOmFwyThqw6uUQg7yu09KCbvXzRx
         4CXM0eTwYZe25MLJ3AJOtlaZya0F/pPFspY6IS+W9fz8krPb9xMMLKxCTq3OwtJvj8/0
         N+O7qWXcqz28eD2g7GD/7/8jJ8Kzbe0o+y4kokhFFH/h0xDPI3Ex6NptthS+o6dmcvOj
         FXA/SzMkSic4qPX4IwFC2vzAZ6usWRh+76SSMPKes7dC5th4+7YmuGYARVsTeP7ZvM0o
         mUMw==
X-Gm-Message-State: APuU4Z++iEyBFhE+LSYlupavixYeAVG4U+8dYa9xS+q7YrGKY3Z8M3Tp
	1vc59nmmcEk7JQKA8NplO7FCkkkIVrYx2mEhRfYX+1QdTdrJZHLoLYRX4oSPUJWgvP5yFIZ/TJP
	tqkvF3/CKmPG278Q=
X-Gm-Gg: AZFdTZeu7lA4PSDpOdjUJraLG1z26pNQfk2LGTggfQbIL1CiRu7lRPLFJsN3XAknNVG
	F5SfdmiFFtk3DCe6UnkoFg4Onxql00HTPbOiY2nMhS/ZicNF9joOXrsOfbWHOM0sOtaJwRfvzqe
	ysyHL7kcTGBFn2y+NPC2KwoHrBfBocGifP84RuJVabGVDnc/R4n7Byz59ZxuceLT/1icazYkcVr
	netU1bDAHez8Ufs4yvunXewzC/F49cxdzn0r53y/XuVipQiQra/JIxbhEZpID3tsbJbp1ZQRzat
	dQtTOLxheEkos/4ar1mWprEBghlr6HTFFuNaJ3mV6JHfKZs+OKZ2A3koXWSp9i1jRCbzel8jYsx
	h0+HO6ZYumk8RjE8Tr16P8q0Id1MO3rZsktm+DcEQDmBfB3enVPlPogoXzmzrRPOXO5aXE1/LV2
	Jr+P6rRbPidhMJkp+YpwhpSIa3yGGy1uVpCat1gcnOOMlpZxMjk5A8V5ouKn6TTOXB+KGxGBQyU
	WHi81tBc/LQxOCK+nouxceks+BbVR6siW6jm2WuSrNtITLejPOu+pTxJXuXR43bOMp4YE3nIgqS
	ECSLOigq/nCbF+SPZh7hwQSKtSr6nZgKE85ngMS9I2gVrUu2dqzmp6BB6QM2jCY/mWPFOqM7THZ
	dlY3ro9AFJ+dTC7m2Q5D3UXwu26/qbQtNuRqv63GMRa6uDGUJ+DIha4tdzR0gAXlc92zj4j0FwO
	f7I3Q2vz7aPqt7/z1loYa/UQq6fTmYe75/snQbFgj2gkYV7KZ3yJOxuAp5/OXh
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr261842265e9.15.1796699881090;
        Mon, 07 Dec 2026 19:18:01 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm38947315e9.9.2026.12.07.19.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:18:00 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:57 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 3/4] scsi: sd: Fix WRITE SAME(10) count truncation and
	defer capacity growth
In-Reply-To: <sashiko-outbox-253135@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<edd3dae0547bdb67dceae680c9bcbca11ec95e6a.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253135@kernel.org>
Message-ID: <axd25ddyDWXYVS_g@chrisdown.name>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Can zeroing_mode_store() commit a stale lim snapshot if
>sd_disable_write_same() runs before the queue finishes freezing?

Now that's a lot of reports about the same thing!

This is the race from the report on patch 1 again. Reading the limits again
in this store wouldn't help provisioning_mode_store() or the block layer's
own stores, which have the same problem without this series.
