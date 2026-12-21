Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846331;
	b=29s22YVjCbsBoW4VCckj1aEOSn8hxMN3vQLCbLxy70E7A2r7CaOli8nv+cE8CcNAdSpC
	 PAtmqYik83mkTA+2PpEP9GxdLAe/Q9eilv/22uv2RLbS74rViFbyyU+K3teduQu08MBw1
	 uPXKG+i803w/1ihPzlqrzzW4IrKDeGLg6W6EGNMTbtnX+iJd5CzLCNO4ZrvCu2y09IVbH
	 sS6Afw2UyydunqZt8KuYIheVX2GqU0FyvsA3OGRhM2o/uKLRKNyQCC+zIWBwwwdiFrlDo
	 NdlE8WR1i0/OlKEyRxsawDH5vXgh2i3azzuJBBMhrNA7X/s8+CQIJEutNWuBDwEgeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
	b=yeuaoNxrjlG/Pdc8CQbvWY2384AS0L/j6jf6dZcntHa55N+FU5mA7SxQXevCAjSa4Y2f
	 6lh8k7KL7WkbivvaG+mwbKR/MKdsToDz/oSXDo12Pxyhou0MxJZzbkU2Dx1hrF4nE35Xt
	 Yy6MEakVrkE5aIl4+U9QRB9dgWhpQccdXJmHhH6XY6wsPmaOdBd7/y6yI6Ib81PlSDt1D
	 6NOm7VcydDJZzZXcCvXXjWV7aZ8HpzXxXcfQuqZjVT7rqpkcdMxi0eeUdUk5t0kh8i4UM
	 5vKEviXJpOgwAGilnk5/uxe7MaPZy3blP3zLrZy+xsDKVFY+NaiSTyyi+XCYY4ukAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhkgXb6X;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3BD606A334
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 09:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhkgXb6X
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f743644693so3343425ad.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 01:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846330; x=1798451130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=AhkgXb6XOm7LJBhZRrKAAex3xhsy6kRaNU69q84Xl34/JH2jkuHD4IqUluj7bFxJea
         Nc6dT/vlqiPL1EMuD+sDkjowRNn4eRRjTHI3r21ft8gXgdgbEUz5bMuUpcO2YuBBxD7Z
         f71aVbVAFDoA5BSbaXwhHXc6BbdxUXSX42skKqIgLzgUOWS6eLjcOAUJa4z7VbjKgliD
         ngBwTjIvbg/tjBy1RFqQIwqhb2EfW1OSKsTxHl5bE9HYHQ/+DJSWzP8O81E29huFyBsW
         1c+ic+HWnd182FQGcjp0llwPXLsHMNVUMll5Qg3T00V9PvRW6Q0FgXJCImt4W5CL88DO
         acsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846330; x=1798451130;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=bwcVED5EbdWfa1IpcpROpPMLA8JxI3O8npfeK30i/2cHGHncw4ENC9+x4MNdn4Djvz
         pmZ7ibaoujrklUN4SLZ+hKXa9mqpP5k4dhQD82kpFvbBQAoMaWG442TWtw8fbxd0TJsZ
         hvJLAQnJHua5WZZYqDweluYk8LuWPL4N69vag+uQTNeDppjhgWf6B0QlHkS5kYWPAi+y
         pKxbVutFTrpTIQsIFQ1y9eXdA9YuT8jBgs6l85qoPEQYWzk2yKDJMzUnC08JtRfuTLc1
         LztTGC/4GuZb8AzWUwBfmXew8zLVCZwr2r71yMalvu/8clEeuZSkyLveUO+Ryw4ZXnDz
         mh1Q==
X-Forwarded-Encrypted: i=1; AL+hErF8c0crwCN0H4TDf5qo7WvCqEvqU9nh4sFNxF0BK/Qr/5JX8gPdwD82trRvBTyGAlT/2MWZ9qoe5CMXIDZoOfk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtdl0z2EfaRSW3Ug+iyYwhTOm5v+wa6HOORrLj+Kjzs/snNZeV
	mAoGJIJJ9pLeHe4BKYamUwiqSqSWU+6DG2GVculEhKijoGPWMoyp2vHL
X-Gm-Gg: AZFdTZeWBr7O5f+vqWRrDJuEvr4O1pv3aEPeUE42Ga8ZTmkslBfhp27Ejgq2L2+2V9P
	hwtBwQyBdf6TrHP8KBwOtrr+clX9fOp/JtP424BNUcg6J3++fO7dYo06PdooqM64CbpjAv/DT5h
	an8BJjQq37GwmDaF9dtyiTkN9VoKqIdbMmTCDUqnylwfivZO7CjztCbT2yzkoV2Q4o0Ds7BBZAS
	smY+ycw+zDtPWExA/WsCTEJYTNwh5RWADuzbCb7MKll5BKkn8VqN3SZBsQxC/ZZISLnHwXmoJiI
	1uEigUpNUC30AcTHP+aSagunYqz8b1+Z1sdkFEmCv1gVYLKmRBXPeart++vUcCdneDLCdLcAEyT
	0ztxD2okfPaqAKZwgJu9QNkKkkqOYw/DO12cLEztO31m0CcqK4PyExLhpK7+t2xg8od+rZ256s9
	XoDn/Tdci4JfIzTWKq6pcRAUKSEYA+yF87ZRCN7RTNF752OE58FKEw7DfI+cR8J1KmYZxaK/0hv
	ryyUneCEijIFtGlBcz/4G5nD3Lvfx7iHAgM9CL4oE2KLHoGE98eD1ishAAq/0u4aZ7XilqT7XV9
	8cKOs7rZbnaGyMnYQtZF2Hz822lQ//NFFPsDUu1/fObeznCJy+l5AxlgJYpXa4DSOPLDn6y3AmG
	2yK3NV6U=
X-Received: by 2002:a17:902:f548:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f58cccd57emr58401465ad.43.1797846329858;
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm41914865ad.22.2026.12.21.01.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bgeffon@google.com,
	damon@lists.linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	heftig@archlinux.org,
	kasong@tencent.com,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@kernel.org,
	mhocko@suse.com,
	oleksandr@natalenko.name,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	rppt@kernel.org,
	ryncsn@gmail.com,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	sj@kernel.org,
	steven@liquorix.net,
	suleiman@google.com,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
Date: Mon, 21 Dec 2026 17:45:04 +0800
Message-ID: <20261221094511.51383-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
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

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
