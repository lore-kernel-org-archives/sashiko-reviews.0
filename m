Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458887;
	b=iilCtZlFswSSqbt4DxxErr7QQaJI5aHwQX3WCJXOBcfwjUEDFxaXtblutpGJqOI/0IHs
	 aLZWvxJIJCcuPDizjzJ3BLAyIwPcE64nCLh4n5Wdw9/hJWQ18IBDHJRKh/87c2vh3IWaF
	 ew8gEXC+S7OnqOQPruObsuzEnnWtrVTJKx0O0fdzHzZzL1jbDf46qq7oNiobRvRrUPzc9
	 jr4wq2tUiznd9jEaUcW5ggpr6VaoiMKdkpOUbliCFco5cQZSL+PNItihUtOEAVIY2THJS
	 wrr9XMhRfKZTmqpngPUApK7HfICPKcd9299ZOuvuVfa+q2H2ijGB0xq8Eycpf4ZF9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
	b=4UN9QlRZlDoasgQNAoLNvAGlLvZyR7aGcPuF7A6j87qTB76K6vtkKDPhNT5GNsg3dfHK
	 T9izOZPXYSdQrcM1Z6y7gTsaHqnfDpl3ovYZiHDC5CzOmpQ4Xf1LxSNANk2WnfkNZU8CQ
	 /THCHv/z18TQGBqvz/Lt3POzrQZrkEC4z5U/e4djZ7q98rXHB+pV183OSCY+iM3JRkSDE
	 vIgX1UGBaUMd0NHMBOFUGHdpCDcg1q2hsL3F5l4phjMhyG6R63mj//o3UNECv70vACm92
	 LvZi6HMC0X4QfMTvM/cNowpQCt3WQ9mNbN49WgkMwYPbCYv/QBZBHgx4gbycudgpIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njK3OVLn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CFC606A336
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CFC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njK3OVLn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso2713123eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458886; x=1797063686; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
        b=njK3OVLn9DIzSI+MumXu76rhN9FUy5rN0DD1/PwF/sDRJO0+YKbgD+6xOp4hCKW+8D
         RDKcw2UHQtluefeoINSQpFEcjGrEyJxDYfxGByr50Sbe3Dxvt0thAnEoMScpylgjdabS
         JLe9YkfzxfXo/tyZq3m0ABOtm/VPGH64l4ShULancs4O+ebXpcbYnr4bsiEQFA9fnDrN
         lyka2uK+NmBErM1j55ppRE8bGwdGY3eCwOnIejkepEn4RwhogRV7vpIxCEE83xosaeUW
         sPihFxBNv1LxOSOGdQpgEWn3h1qyfihws5SERBNG2AVhA2pB5955Wsik3Mdl+/VP/L3F
         rwVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458886; x=1797063686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
        b=H77+83vxXrLJ9lbGn1SHybP/fERaDp6kAn2v7s9aF8mxDlfFV0ZnP51Df0+cYgbbow
         Kg8i1rrYsjbR11zW5PHhC81fpCYZ0HhD6nq3evGS1maPXF3dHdy0RFaQupjApeHwqR3l
         jBZDgJ0Nqa7f24l5TqKABYotOCw+SfuXk+S0y96owe8GgG2S4WanpAbfQCakZJoaHk4j
         AFT0/s7Vz3cC9ismijnl9vLww5xES2ej8AsRK+7GEhWOaK2yWUxW6usj0sRecbR3G+pX
         ROe854R+dRntqWCre8iy40sEtLAjeGV8vG7m+pn655WL+JmUhZHtSuj1iQ/MBecdvARk
         qrBA==
X-Gm-Message-State: APuU4Z8Zmczv6wFzObxYkL153+hfXzDbeNoEBW4q9fg5zzTf0mLy0psl
	/ol0c5o9YkZM/XeZJSfWwzblHhHkSrvzT9H7O4lbjCMfEKXVeI8FBPW7XJOALJ1x
X-Gm-Gg: AZFdTZcv5uPRDTmTAu3+8L5YWBwkskoH33CkS6jWZZHLeqN0HtWF8jnRy3L25qBv67M
	4mG/IlJWECVytFjrYgNkbScEXdGoxlzD2LhcSthNNYok6h1leJkkoHn6KMjHnl9MwOJks82UdKD
	Q00Gvs7+RYmTaObBTtkJPcdZSikmJ75fB4f9oMe2GgC/M8/xp4xaLc4WGf8LGRPIE7SivXgESc6
	FOqelHzeCWaqfz2qeKRHfXdM1L5X/X6xncrssC1nXCzU/agK1VBAnnVfjp1Kb77pYbKJqNW8ij1
	/dLY2FQKo9/jKQz77m+76+Byny0742jjt6NRMa7amjdkE17OjrMue41r6YdfOQS1YVng0CPIUyB
	Cu6RVjP+6ERs5miLtyASPmjLt4VzByxiQDVzRmyajf3d80bMvVZmaQaJIJYrWMtn9YYKkvTU0b7
	9zvQQQQQbkgTsuUeKjAKTB6PXFh7ahJsdKx6NS2CCWxXCS33x+FwbDfTR97BYONSQVMkM6NtZop
	E0tDT5C2JUZfB+CfWkNW3an+QuEisI3/zL8zfy0vkUAgbX7EwH5EJ6qMyMHIIJQXnlNmij9OHlF
	zjIAsqhRO9KF/Tuiqqk89jHasWKId4W71ZgLUzCwf1C7W5YxEQtt+RGkb5TLzotii94=
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id 5a478bee46e88-3875216043dmr3654265eec.8.1796458886207;
        Sat, 05 Dec 2026 00:21:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm15864955eec.24.2026.12.05.00.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:25 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Matthew Brost <matthew.brost@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Honglei Huang <honghuan@amd.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] drm/gpusvm: reject device pages not owned by the caller
Date: Sat,  5 Dec 2026 00:21:23 -0800
Message-Id: <20261205082123.2597400-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251184@kernel.org>
References: <20261205064202.2527445-1-praneethb2002@gmail.com> <sashiko-outbox-251184@kernel.org>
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

On Sat, 05 Dec 2026 07:03:31 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can returning -EOPNOTSUPP here livelock Xe GPU page fault handling on
> foreign device coherent pages?

Yes. __xe_svm_handle_pagefault() retries -EOPNOTSUPP, -EFAULT and -EPERM
without a bound when devmem_only is not set, and
drm_gpusvm_range_evict() leaves a present device coherent page where it
is. So v2 returns -EINVAL for a foreign page, which ends the fault. The
userptr path returns it to the caller as before.

> Should this include:
>
>   Fixes: 99624bdff867 ("drm/gpusvm: Add support for GPU Shared Virtual Memory")

Yes, that commit already read zone_device_data as a zdd without an
owner check. Added in v2.

For the DRM SVM folks: is failing the mapping what you want here, or
should foreign device coherent pages be mapped like system memory? And
if failing is right, is -EINVAL the code you prefer?
