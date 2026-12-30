Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628558;
	b=l35H535/PpCcsEigyRZ+avZA3Q59TBEESVZ9BDngr/2DgvDRg1f1EdJ7NDpuQrV8zUjt
	 I63xZC7d1zjJeeVStHxDFx8xcdoRem4ga7gVo2WpSNAVnRnJktupo/3oOu++IjVuyP/UA
	 v7SFgEKu4jUPKpNYM7CtHYO/h/iU0C5r+Q9ic2shr/jEKWPVaj5AonVVvjp2l7eiYMV0L
	 2n9gst4VkOYV3FeCXkh6lamq7eaXzDehAl3fzQlF5Sm8TWgI4yVBOtsIlqv5u/IREHy4O
	 vNa4fkfI4sUje0jpgKZbFF/NqQEqoOBra6iu4Vfjk7iGs7LXlz9e7rAUHZRyqOgYzjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
	b=qzPmmw4XeERkO9SLie/8LMKDyCI9qCfvMRlOCwtYg9974HCIB4uyCc5IRsSUPRS3zZLU
	 daK2wMXEsD9JNH86JUtVHXV/4eIGMToIgd9TdmppBg5pIK2VhzmIk7y5E4Gp+WGMkt6cz
	 K3aMHI6spSICFbVhGfUTrVa5jH7y0QB3h7Ib+DqdJnOx3+6sNVH44m6SgrHN9GE+J9s9K
	 TLSLapus+Hv/unrHh4U7z0MSuHbQgVA9X64V08ulUuOgHAHKEeSMBuq9eIvju9rATGDoU
	 rKlIKVLU11PE6KXd168ntrkEGBON/nmkKx3/h0ltJReW8Q5edpRMDrmmSv/rDBQYScw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NWGo/KLD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB145606A682
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB145606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWGo/KLD
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so4701990b3a.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 03:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628557; cv=none;
        d=google.com; s=arc-20260327;
        b=XylpdZiaLKhF4yctAVTB4pLdAeKB5TMBxAHczohJQvR4HUTrHWgBztYZ5ue9Xglf3b
         e8tlEQKRZltPGYc7mhkoXXEc9XESaPezdNosvbGU4ZTk0B/KyO9rYkGlEup8xHOjMG08
         7kjXgIwy6UZg8M3PuDKMAwRk7+LhPMRwkYcMujIF9hqff2gIWnBUrQlHJPLCYLm6+0d8
         S3L4Ap5QwgJ7jQsBoitZiZpXsxZ5b2onpmPOWkm9R76OnSQF3ZyKJifbeDHgPngSYQGV
         VHe1/21m9Pa9GVeufXg0cW4yb7sNSa8FHwetpJGBqW9rNLN6hDiPI9gYtoZ/eruOiQxq
         /t+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=JNFYOQVPElDl7/UpJARnlGan1lK+gCHyvmvajJVMiPLUU+YJDQUCyCCWsxOr4mNA5v
         6ARUYayKFQV8s3yIV/E5l9mg4fTn8MBx/9lioRNEohbdUuF2GtOjaWGaxULZkUnMJfJ5
         faUpar12nOrxRnxwvKcpnFwtre180cBv+VtcTiS0sE7XL5/jrsH8MFpZHPIQNoQM0Mf0
         3yRu1ydTAIHWX5yi9Tp1kjueNOeY0rcK0WxZKnVO06tY1YyLp2ScD5fU5SnXk5bLsFxm
         ugr65rpS9mKSbVfa7fJeBxlx0dAhiG/nVwYJm1g1cQUMhSFjbOw0HPYNSqnK1NthkhQY
         leVA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628557; x=1799233357; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=NWGo/KLDN3plvWcd5RdjrXQD1vYbdHxLN+yQJo7R5A9KKssOhGzaAs3MSiXln8ZpyI
         vlwxOQ2UadmPJlUyQBghloaQxUIOwx05QeWoQrx590nlTFQ4CiH+FlyLLp7jJXhWbobe
         +43eHQGHS+mFwQSq+Wk0vNRlDhrpsLWbBtsP9jT15P+B/PnlCgXh/vnboJYtJuE7LDeN
         NCbY+7I9o24tWfAeTtRsYQPvp3AkNH2+6vjBr5fK9YJmnHbu+SnQhhXKC8dWKdKO3zZB
         XtcFb8UtUPVHm/xMVbWAd58q4a6Nx7pE+fUzA6wbmzrGfkk//BaE1JqecLdVbZv1Pakz
         ClKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628557; x=1799233357;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=Dbw+JxD9Ms0InnNLxyrggFKibG8wKheIIyfvTtcwM0RDXLqka6T8OionqGzBHKW/9m
         cY4WXJSzCniYBb7Bz/S3RyokpU+TBo7sjEWR50B5o5zg8fhkkzxBU0Wxho7wVfWqCLGZ
         dRjHl1fIDB2WNufAx/6kd/aXLTsh7yHSqu0Xru9XVNRdFlSBwANOus4hY1KhBC4dn9Jg
         d4BsRtMlcq25QKUTRxn4EPoqGBoLaK/G+OOi7xq4b9aFHcUnDsuUKWf6uRh7fC/LWPI5
         9HaqG7NdLW4nYX5cBam1FjjxpN5XcrbsXIiBbhhD2i1LmoSTUpGAloD7d4D40pcKsX2n
         NCaA==
X-Gm-Message-State: AB4q+uGROKehQnaY75SVWuYidnokmmiFoVNooNQVcRQz9i6PQH8sPhCK
	pcseTWwEvDWIVhYsad3wiBS7qbD1KB8aDCPi4Ne740xkwQtLMnI9JB0ucgfvbC7qWBfqn8BJtx0
	qfn86lCTUeHtHL+c54B2qYLkJdym5V5ceumE1
X-Gm-Gg: AZFdTZeXdKtTniT4q0ZbXTGEI76NmZ6iUvVPgD9c0DLJBuxEevYchXTM43DdmWnw0ul
	GCGZqa0GJLV37McUxycrV1uU2DkPOi8Vt4/wF6RX7whbqRN/YVD9ShEHR84qwTRTlUof2AYW/W3
	kGB1664epxjKG+nFvZgOSylE+1srd6CfgExbBcvuh0FD4ZDLVKp6yzLLGkOD8eetn3M4DYENYMw
	hb+2ZkT+0SGeUG3G+gc1uR4wueHHdN2/2GaoDlnIHDEE0K1LHqGLhbkYMTaSai6/K1YwAWWPw6U
	ClxMRRpf1tH6+y8d0uzOV2eDO+ti1uee2OqQu6cJLLlkughbp8fYnw78lB32YwxsLwsTwrT9bFs
	k6bT+JlBie6G20ousv7l8cAbzZhvYycUKaoY19+jJ4oOZad7NvIucSdpUh4TT1namnxDjvE2zgd
	XADVY4iHU6y8agf/1UnQMnOhBnPiVMiD03+aJW1ufyi7qj22aObMfd1c1e2wdp1yHH6PI3/g==
X-Received: by 2002:a05:6a00:c810:b0:8f2:e863:899e with SMTP id
 d2e1a72fcca58-8f2e8638c7emr1959090b3a.12.1798628556934; Wed, 30 Dec 2026
 03:02:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-2-phucduc.bui@gmail.com> <sashiko-outbox-292665@kernel.org>
In-Reply-To: <sashiko-outbox-292665@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:02:24 +0700
X-Gm-Features: Aa3M54phU9pv_xX9yFcyZaC5XgXysFylEXyr4ekIm-XYpNeEL8YXtrVSpJt2ASw
Message-ID: <CAABR9nFKXv9-Xb_6d1O0OVFmjBdk-VPsebt485+1oyLGJt=gQw@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency
 from Sige5
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Commit "ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode" later
> in this series fixes es8328_set_sysclk(), so ordering it before this DTS
> patch would preserve bisectability and avoid merging or backporting this
> change without the codec fix.
>

Thanks for catching this! I'll reorder the patches in v2 to apply the
es8328 codec fix before this DTS change to preserve bisectability.
