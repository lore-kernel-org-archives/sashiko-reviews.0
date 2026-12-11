Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978313;
	b=1/D85ZXe0uAafAU6FQZHkxR99ja0bPi8OCsXARDR1GJ7BiRciVa1RZlq3SR8nJLSiozf
	 QQZEQToa3pOeRuzug8im6XCggQaoEuDWafbfQ91a7DSdL+7ZM+39kFgLNd5mkV3a/ora9
	 mHDhZEMeMiMf5hG55y8MVQU4mSIQsbJJJKKDCrSRfYHhTrGvKRQdHsNyHgy4oDPIrCwiI
	 Xs8Too/tNqpp/2AfSvhoU6k1qYmqusqk9Op39FBk5Go6tYaIBrZxcZzeTh5R5ETuawPnV
	 gBljRTnOSkSai0zPBtwxKgiT/14BCnAOJAuUj6LJpHQBRSKZJ5YlkvvSW89roP/JaJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
	b=5ps4Y+RHBzdUkPeX+bGu1ghnLTHD5wzN0CSRRYcKUZDsuc2ZJ077ccMSsmhH+LK4Lfaw
	 9kuN7cpm381Ss5fR/DaKOIdP0Pyp4rHBCrUTNK0HLwOSwNktkIxVrXmEeczoxpodY5/+A
	 jKfVi7BSTwoYUvnXNFijjaPaVc0KXbaLG1yCjUWNkiz6JwZ5XcV2p9nhaHPP1+b3bMeRe
	 zs03L4+VJo5jpynBK9D9yvf4SPcl30jyadKHrEx+CDznC9d2zDxIxld9j3g8VA9ynIwbT
	 XhCrrJyC+JjiJTg8pf76xGCTpFNnonSOo9wZaiFIdxTucocetz96O7LXVyCZEFrtIaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQm4TpBK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A240A606A6AB
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A240A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQm4TpBK
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so434208b6e.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 00:38:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978311; cv=none;
        d=google.com; s=arc-20260327;
        b=i066E+fVtdKlmhilwK71kTXl+JFReQeaWwAGxjk5ooetPrhgWrBrvv2/1uDR7vw14k
         1bINf2Zj0D0ILlBFbUhBCYD9a2tPPu3Bn1+bS1ubOSgmL9fpNuJvl6+Sn3+2Qou32tnn
         b3o1MKEpZ1dcRe6bKLDQ/UfI1ks5F4Ag2XgZDr9ycpc79xHKjTviFJe5YIK0RnM/uugV
         OlaKqysrAQMBsZd737qBSrNXerThaw/wpaPSvqomByiyBLqfCKkRgUE5mcB1x7yxT3uq
         A+Dss8UXWlLJqafPfDEU9GHrgxCZGZnAcVzpf7a+Tvsiv5etkxiU/N5l80punh8vHqNc
         eChg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        fh=tZ6OFNwQEvouZ4PKvV/CW/zaPbXBPhubx9+Q6zI+GDQ=;
        b=WSKyioVpwnMui+wvB3WJCbbFbgpVwcOBY2fXUcuRYIyIs2nTmmiqQlymBjU976JgQq
         0dzp95eNyMZk7ddNDULGtB4ldi5y/wyZ8lb4ygp/iownJk/++CbxMgyvwzDa5FCOtIsN
         FnR4x5dEpAz2U5RwAT7OWpAFCB4DeONrPzxsMEh+Fjokmv131R0mRZVUcDredC8KFZcP
         LVA2HvgRwHh/bxPt7pIagvFD3G651bZFu8prLG0hC0XwrhaETGS1y1LMT8LYMysb7Ks3
         E2uoVOiiLV6mzhLEuPNEyNxKGWShfxAQz5lIAmpcykc/c2zqL9Red++eEXwVyOQv/4qc
         0L3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978311; x=1797583111; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=TQm4TpBKYhm/yiQbLWKq99aPNg9wP/FKP5WKDBCByU/x/JJG90Cff2TigzjXq9xOYG
         lxWIfCgoET5sUbvl8O+V+aQmlI9+tRsn971ZM1LMyzw7bqxWpyKpj+Xxvy8RmehzxAQ+
         uAYAOZbZiRNzvg1/KmVUiLKVSW16GWaiYLT4+7AoOK/QwdGvhmEazQT06fpIKUHvWc0e
         5zGFlJOIj4Vpon/8qVtl3Ibtg1i6FJ9WAzL26vkaqWu+A81OooqY9nrpyRt0gCqLHBT/
         F9hYi+IYm6OC1OsrsrMbl/JhKU+L2n4jlVq/QUqXfpk76ARlqxquVd/sLLk8gSOoZxpY
         IHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978311; x=1797583111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=pC5YT7XDlzLo76soX0eE6oxroylJAZPdy+Y0Dmn3NqY0QA3z8MErjaVU1Y7XD6wjYJ
         UfgRwzfgfz4aX53FVxrImLes87Sbmqu+F7k3wCD4lUwTY9pRe+z1LHjZa1LmsOqeprd5
         LTIdURio/5A7L5S2cKBcMAneXRbiOtulwqTYEYCEBi+ziGQ+Lp5coSQ4G6iX55t8j03b
         sXXtTBGMDVA5x7mKXKAmoekfPi4pcmGiBtS1UVu/HUE7ZVvsCJy4DzvKWSmMVLvqzZIO
         ymzmgdknOBjv10Z60OOW8pN7PNLRNtYaeV9HRPjOtG5tPpzo8bkGWrA37eln8FwO32RE
         U64w==
X-Forwarded-Encrypted: i=1; AL+hErGRL8yEs6bHEY3HcYGuYpifEBOcFZTY78CNqyYOx1PUYK9R0Zor/cdc2gnZBBE32Q4TM6C5Xb3SrBV+jjjAHxo=@lists.linux.dev
X-Gm-Message-State: APuU4Z/RwnQHFtWm87pXmpkZt2pJ0/Mx2iMAxdKQ5Bq/2/KOs8J5j4Ci
	4yOvaopVxaGXZziEWMKhLQrLlpes76dYFpOoCb0wYr84LGuMtgACkDn1iTIWrwbnFPHtO5iPH1X
	TkgaENQ2/pF42CawwaMy20R77HTq2ZRo=
X-Gm-Gg: AZFdTZeWwaTAUF0NdBw0SLIqwT7KqPodwpu3Kbsdux+A1lRIVdDi8be3aKkEmDSPKUm
	HYAdsGZE+HWewVocZrZ0r1CsSHp+vM/9QgrW6DEoppNTho42qK1oXoc5cC6dilttl3RMnPStLop
	Y9n0TGTTw23g/i1+mRj9O630LvgrFc44oXbGslLoo5pQVq4dTvLU6To1ElOKCm9iAzI1nCz4aBb
	IqsSTW0ShyrAdVxMTo6kfny7G0dQDgO9nnv6KGb9Uu/IQ3Nl9XCQHZ/F5hRQEbbUh/4PlI9d/rt
	HayIMwxou6HIj/CMx1hFLZvMNQFziMVqlipKnNako+iaGxwlaHZax0f7W9mwGjOQTSwG3Q50Um0
	4y75uQPtUpM5PgNctX55h8Jaf4z+oNSeitu2u3qLdu3623o5HCRmIBgCjstflZTU5D0d5v8G4HI
	ZLRAtFU9+fmPA2JMUbGG3vXEr8FBOe
X-Received: by 2002:a05:6808:244e:b0:574:93c0:5ae7 with SMTP id
 5614622812f47-57fc6294617mr2267611b6e.12.1796978311450; Fri, 11 Dec 2026
 00:38:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org> <179687823067.2.17019287329055344427.b4-reply@b4>
 <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
In-Reply-To: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 19:38:20 +1100
X-Gm-Features: Aa3M54qRAwFXuwGwxyWlT_4tRyPzEJZ8DUqpeMJkRSvbA2223P_4kIaCEVUleGM
Message-ID: <CANOyQmEkp4eHFVmx_d_ErSWfsET-rQhjEkE+cjxpai9hwW3PrQ@mail.gmail.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB reservations
To: Omar Sandoval <osandov@osandov.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Ackerley Tng <ackerleytng@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Zhao Li <enderaoelyther@gmail.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
	sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev, 
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Omar,

On Fri, Dec 11, 2026 at 5:02=E2=80=AFPM Omar Sandoval <osandov@osandov.com>=
 wrote:

> The bar for drgn's contrib directory is "it is relevant to drgn" and "it
> has a short comment describing what it is, plus the mandatory
> copyright/license stuff". So the considerations about how widely
> applicable a script is aren't necessary there.

Thanks. Then maybe later I will send it to the drgn's contrib.

Thanks,
Aveline
