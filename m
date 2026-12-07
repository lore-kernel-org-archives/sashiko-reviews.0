Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650504;
	b=AlGnB4LWDfrBhLHx+vskMxF+ooIkis7VkvuQBONvwxCyjAPqip2KY36CzQbCT6C7uFnJ
	 oArQcgtGefG5Kr2NSuIjHbPgAD5LCkTrAZKiMi3qCVpTtMO3eLJM9t0drJpEv41kJ8Eji
	 KRfFQgqmKpV9WnLTICK8SJP+zzZucMSlABi0QKdrTT/Bffg8iy8pSZt8CKr9/l0aieMdb
	 /i8ePaWMLB0frozTx6RuQAJMGuA4WLqDpMRlvjynXH6uVzZ7wLYCiZDFkFy60omcH5hT+
	 l30EMQdQI6HO57nzK2UMAnDc+2fTbtcoe3BvFktbiT/rWk+hmxlc4dSMC1xbfQtb6Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSpTKKLMz/9/a7tObBskb76YEpArNixWrJQ51XgU+6o=;
	b=dyWPrsBLPNHznXr2vMlRUyN8hRyNEUrBR/lds14GIsWj4a/FM3LkCmg4Qj8emz+NtY+L
	 jtQQYnPsJ66DB8zXbNBg30Fewv69166205t/swNdbp1NrMNmc4ZSn0Hj+TjcZPtCy8fo/
	 QyrQKeKzbvenGN0HDrNquaqy7/jgMeOD1noGqRbnLJaKhgJr+E55PmB7+tdWbSlgv2t4t
	 0L3ZrDins9Z52y9Irs4lXcQV0Ru0iF4d7h6T5+4paD7gSXeOK1KEUmodCrYqJwFim1Oiy
	 1OV6O/bVaPn3xO6FpTcZhmKoXUDCwCKVuLyvaYhOkXhrvaNvTeHzQSLGRgBkn/z94bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rw6Nzd9K;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DF5606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 13:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rw6Nzd9K
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02ee04378so29967205ad.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 05:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650503; x=1797255303; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSpTKKLMz/9/a7tObBskb76YEpArNixWrJQ51XgU+6o=;
        b=Rw6Nzd9KSsJQ1RqeJqUqf4f2YqvhvoR8vhfuhbRC8be5Cq015v0hknBiXqkXqhLEdx
         nrnk3RCBUWoH3VmW6xGqW1r/Gm3B9zZEDHF85UJ7IfZIXTFsSl+SgVZhY07YGyNOhOoe
         3I+I8bsFgDFshMxg2pQaRMxzuOYyupIHrcxrdIWK/sbE99Dbp+Jn3BTiApf3FVSntj9v
         TNc1DEyq1yzH2wNPpc+OmrzuWRr+5kH0jiXl3pHaVe/UDPUGiIyMJdBvOsWMobDe0pum
         a5zGnlzY6gFLqWkDW48L9pXcllViIYM/vDHcHUlygAzAghfMKgbG5E9e25iarTh5A4+s
         raWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650503; x=1797255303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSpTKKLMz/9/a7tObBskb76YEpArNixWrJQ51XgU+6o=;
        b=daJ7oCagZW2F4oj978gztcoXOnLgyZVNSlNh0EN31KeyIUVOzZX7+WJslgSyvITs4+
         TgVo2AZjvrMGkLUuNHTus7l/LlWBMLLynpUmd2YGclD8Jwd4Y8K17C4gcbk/GBK8KhK1
         xW7OVGj5vSEJyCBCgUQQAAOltQkQl3RwU+XpowEBT1ModnKz+K+4OcndFVSUR/YdJCqE
         6ncNRirdL7ZuwaBTKgwTt482OINDlGjD4L3kfV9REEhRmBXsFQmbVg32UpFyOvaBjT0u
         JnW3kJuy6agRkpC2ML/jenbxTED4VbG+zY07Ggi2FvWazYlcahAFKpdwWTrJ21KwncfO
         904g==
X-Forwarded-Encrypted: i=1; AL+hErEy0goMMApVA9IVs5IgcEloX38/PTob9prgXVeWF1XSd7ccNc7aJzOio3U2el7Semy/QK7WZBjvfnL9cRN0OiM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTy4vCBi46vrnm5dof/6o4WP6xA4CS6qojj0tDqk0rDfHOGX0q
	Fo9KaWdjl6KIflvT7zeEpUDiUULHqIS7THJ2LTZDlB01JyIiSpWDoDri0+C9YJBfYZw=
X-Gm-Gg: AZFdTZdbViUBTot2CZZJZ07gT7lTGujfFN6dTInLsjGB1KVvEdDvkguNxVVoVJk5vkp
	ZTNrGOYHNbvvGGYjFpwjNDmh0HDdso1ksHTkdI4xLmOJRfmXjcv3iTMXoydEbbAZl6ifs23ek9h
	KOLio4kHISOtYRRFSjkEqSPy4/1/kq+cSEULT7ZC76uTZHKrCPMvKORBIMHTUt/e5u/x+Nm9ndz
	yX8RykQwEQiKjWz+xPp9+6vDRE9mCIgv9pnpTeCxOlq+3Eb5ySbLYwfrwdkzi6bk9P3FS5SOja8
	jecVo+V/Zyyh51ObeJ/ijgYtg04mQrpVjBwwJt0tVOKUX/EMN4b5bkXlWcCxYhCfiCBn7DciKUO
	2EF+rij5FOUfMcNaawSwSgimGxbLCJZm1zUPgd2yA9+jfITKEUYFWmUV6RjqmhqhFrM3J9JSuef
	TSxjw+3iEWowLayDcyuUyC4mQv39R/yhWkVBZlxhVHAnVLK+AR4MrGjsBW7MVrwfrEmGq//+JeO
	hQ1aCjiRu/3iVG8RTSRh59cZKKc3/sdHlviMksvCKEgL5gSk6h89ELyxxRZEw0f8Ri6DmUXtCiH
	I64pjwt/X+I6uKeEok9OwObMKGOZ/hNjM7Twxs4=
X-Received: by 2002:a17:903:b8b:b0:2ed:fd82:e905 with SMTP id d9443c01a7336-2f1ba16eb86mr107951575ad.31.1796650503203;
        Mon, 07 Dec 2026 05:35:03 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm51307335ad.30.2026.12.07.05.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:35:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: sashiko-bot@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	jerrysteve1101@gmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5 RESEND] drm/bridge: analogix_dp: use devm_phy_optional_get() for the DP PHY
Date: Mon,  7 Dec 2026 21:34:58 +0800
Message-ID: <20261207133458.440966-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-252168@kernel.org>
References: <sashiko-outbox-252168@kernel.org>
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

Hi Sashiko,

thanks for the review.

> Is this comment and the commit message accurate in stating that only
> RK3399 uses the built-in PHY and that the other supported Rockchip
> variants describe a separate PHY?

It is. Note that commit 2ebbeea89df4 ("drm/rockchip: analogix_dp: Add
support for RK3568") only adds driver-side support (the chip data and
the optional avdd-0v9/avdd-1v8 supplies); it does not add the RK3568
eDP node to DT. The DT node comes with the eDP PHY series:

https://lore.kernel.org/linux-rockchip/20261114083339.600986-4-damon.ding@rock-chips.com/

and it describes the separate Naneng eDP PHY:

	edp: edp@fe0c0000 {
		...
		phys = <&edp_phy>;
		phy-names = "dp";
		...
	};

So RK3568 is not another variant using a built-in PHY: it uses the
separate PHY exactly like RK3288, RK3576 and RK3588. RK3399 therefore
remains the only supported Rockchip variant whose eDP node has no
separate PHY, and the comment and commit message stay correct.

Thanks,
Jun
