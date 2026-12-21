Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845465;
	b=a5lPRfMCG0s7SNi6XU0nBF5+5o71ql/4MpXX0InAlqlV6Im2KkfQrhe/mfp/4PGmB1uk
	 m8+AQrHrJ4bbn4/3rCLoz/KqeUPs9tD30F+pm8IhRPbTxTbCdndcJqHUBuSjZEvMs1Sso
	 ZKH8/NwImhlPTT6+pve4Rrl7zzcT6fdZK7IEmeb+Dividx5GQRNuJkj4vSvotvcH+HzhV
	 CzBV473g/TZWNQHRN7uW6oonhJJamo95SE+ExeiFZvIbyCRlpQD1U+VO/SiqaVGDvtDzO
	 lgg/+siL5MdF4WHRU0pamGRJy/bQcBOMFwRnmFAmKs6ev8fRRwWa2bF9yPjgpQdxwpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
	b=xC7VKP5MKYBUJjlZSVS3pK100knEpqG3filho5BQTbIlWYAfpYnK3XiuRI0cj1TjfTmh
	 fkyh2XGjwHz/uurcpMr6cWyiaTV8XXg3+TJ3NVdcdNLuJvEkfKjSa7aNdHG4CNuK/b9LU
	 okffEbvzOtD21gjcjWzi8zrpJMF6IN9ZGSEjFNB1zCuSmqm+TtDTHA7kPFJ71+Q7m0gsh
	 af/zoSE71nqCFSP29Cb/EjKpBT9fUwtRkbK+gYeZugFXb6hy46wWQB+pMd3NUn2ahSFDZ
	 sWsnH+FV5dHTFN1F3onioA5mEK71rwsO4YIqckdp90LukVnWW6DeVvHKXlUf4Fd5Rvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2tUD97A;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8583606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8583606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2tUD97A
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso2193294a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 01:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845464; x=1798450264; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=s2tUD97AlmW2yY/rk2avBdNUiCdxMz4GnPha8y/kAzWQTBcXqfPlBCR9UmgmH5OGvH
         mcC3nFmaxQxcynpjIBUupGBNLXs+yND9ObZUWmODBdZxeQBG39K2fnKXaEb0scSj90Sa
         5ybVNnI2t2cRKTautFTPEWy4ctIvZmeKOmvtoqSM8kXHGBh4WYcnM2EZjVVOKDSxBSer
         EbpH+vH9e5HIrNVmE50nbY7PczjgqXlbGaeb1GLmqQ3g6fUsxVyItd/jxnt2Qt3b8Zms
         /VmVLnyhg3oyIyXx5SDEGKVf9KojgAqokXJqsZaCKWnNxw6nkcNKhsgtbKQD1NFWPPco
         A40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845464; x=1798450264;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=DFuLKSHEgxR4em0DsUfovmg0I4rrEWfExagijl7ZxUXC7FKnpCnJIiEyTW9voZ661J
         JWPSa5d9yjNq5UZS+VCy+hntkOls3K9iz/vDN68WqNWn9Gg/5B5+FInThybYT6BWBM4X
         u2V5gOMr2KeygqLlkQOikTjn9/b77clJVRHwpuOonnUpdmZwmthal1ad+k3syHrbnIgT
         ncJ6UaIWG1cAF2Z/jzJHfgkBMvHi1zLkDGKXK1lQ7wQZ6uLOCBIeYH0KBYgkdoaeVlqM
         wdbw8OqLh9TAZFxIpFHkb/tny+iok9QiCXhNJpZLqYuF4C/soT9sYPcQxqJPk7aFXjAi
         NbMQ==
X-Forwarded-Encrypted: i=1; AL+hErGwpUeubpkaBQ/VupQuiI0HybC1rt4GF+GQCXoU0H7qCV0gpxVQgeDHD0r6cA173bQ3F+l50amEvSCXH34uuIU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGzyaFYPTt36+P0Bg4GYPe+DjanG4vadf70Xp6NWi0vt7y/AXO1
	Olmx9GPUlqn1bpmKFd6KL19HfEe5UtAa09udIgyi5vdh+7Hed0v1qvdf
X-Gm-Gg: AZFdTZdxu53Y71wmf7I/NQoz1Y566GqzUDuvlrapVr/dP8K+80QAB0zg4fvbEGb/d0h
	v6sv2dEcT6qe9Cy/4QcCu/8pW5VPPfzcZJyvBKxWG/AzqoHf8T/wxpytB0NWL7PidmGAV/wvV+F
	lIF5Nqp6+T4jnVNaJ6zJh8rY4D7SBFo9/hUUNUi87H3DFgWKefRinSJW6qq4NOs3L1SC2eN3zcy
	OuxlcDg7ZsW/989lvTns51J/athGsv18vRAeg3h1WJ0WoAu7t2o8fod8Lkie+sHuAaFbSh61/no
	hEFkJRs7fjzH6haLGgCouZi61zsQZeBdUtE6ddQaVwlEEoGxHhX2e2/xc5dX4oPgJsm+cKwwtKP
	HUsstqQqiC4HIYkRq9dOET1PE0S/dxtde1MP6liCLbbKnOxXNRH8SnUfSx7tduZb+pKfhiZYhMq
	I9Wu/DA/SAecOFqCXYW2iB6Rwm7jw7bfv2i8x9QiYdWU7u1z4VD2+2A95n+YInblnHYlUU+ofdq
	1MOF71SapJzge4Y+bOatYVh91TuG7F2J2MqD8DCbZ04+4ptNtnlDXF21F8Q0/Xmh6tPIbPKeBwB
	c2aOKBYNNg4JzqUZrRX35274T5c6WGV+Wd4Z3b+5+gD+MFOodgixcfSKVGy+H9UKV8XrJ8ZCAob
	Y9EY6GjPNuSDRmDaSYdy+3cNfWFcpmLiK4qN69M/KFq7oJvLYq/1FQWgCETmyOQRKNtluRviU8T
	6Wh+/f7GQ=
X-Received: by 2002:a05:6a00:94c3:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f24613da71mr5261826b3a.50.1797845463688;
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm5115642b3a.21.2026.12.21.01.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 20:29:37 +1100
Message-Id: <179784537748.700216.6077791876406439182.b4-reply@b4>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
 <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Barry,

On Mon, 21 Dec 2026 17:00:44 +0800 Barry Song wrote:

> I'm not sure we need all three Fixes tags, given that they were all
> part of the original MGLRU series. Would the first one alone be
> sufficient?

Ridong suggested those on v2. They all landed in v6.1-rc1 anyway, so
fine with me here.

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks!

Thanks,
Aveline Noir
