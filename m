Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965766;
	b=3igvGvuv6I4aU+VmzjRkpMJmF42/H682aVQcp10d9Vw68K5LpDLvBHt80S4DGtdy6Dwk
	 7dKw5LU1uVPjQ3v20mdvHShWSxfxQD2kr/CMtdFzmiUm+uZeJ9KHZTP3CWd1sXfJNVAhS
	 ghi00x98U94KGntKPTbWT+g5htz7auPRfCp362G8/mbDFGbXUUf4rLd6HbAttQW5PRg/B
	 clUuKcFWRsRWEY5+c7rQr73r0SGFOWRtdBwWbeV97Wq8XLn1zxwH26vXanJbLL5KCJtrb
	 yAkmidn/9AQuWaFoA6LRMZE4mL0ZhUCjQNzaDRZ7ilIvCl06/qQ2SercMW2A4GWfvtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
	b=0C+k30n8xNk2MNYgdkHI9TSFfvp9Vb0/p7sLCdyWx/a97UC7pJDdO141pLS4uk7fZ2I7
	 xYUZXHXYmkhnDGo8rI4FSrTTswhZYsc0fT7TJ+6liU9/3eJzhS2hyHFC24IB1wgZHCr35
	 gsNpVrUVOK0e3jGqnKGU4Ra4fVdOjb/ndgh5kJ3oQ5Vd24NET5R6XJLQaSGCrKttKwkG/
	 oXuQpR0dFU2r8y9gfb2iBM870MjP/lkPBn1/lre19z68ZnHwAty57qzEZ3b/lqJIsLMXK
	 4Obcp5dQVOCIuSIs7pbdKFwKeZTBfQ+gaTNTtId7ebpTSz1QUIf7FaLLlNG0rJxp6Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyqyt+f6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E928606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E928606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyqyt+f6
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so129923b3a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:09:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796965765; cv=none;
        d=google.com; s=arc-20260327;
        b=VfhLiXmrkCmjf9X6Wqsk9AspPIVeR/EicSnY42HOraBSYYplDhS+yW0SKrxeKOzr0o
         KRdgRetICdb4UMblaJpLFopIQTHvZkcjkAgyVGFChAZMyq/Qrf49wGSzeD851zMPPoed
         YPHbkErH9Nl/h8I+D9TJKmGS08Wjj8d+nuxS8+iOl8UGHBBf+MWu2C5WA7J6XSrnc6P2
         ZdepGZa8FZZ/faY+VBhBytQ2HsB5CsOCm8hjstFKjp3NMG1bnehY8d6g26iiJgqn1lpt
         mWM+Q3jeVKZn6kdWwTPkN8sRMW2EzmGNNAA25PH8g1S/TNOKd37S5BPHnwRe7gZrUGWC
         C6Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=GtHRqL6278ak5ER6/lbdpgvv5zpqbrrEltI6jAnv+Lnlcm2LF7Wn/RD2Zl2InWXevk
         DZbrDMispVT37QKmvtL4qv4zQXn0mD3dySRLJv1sJI/OEBfynUdFO7pwFxdiwXOOMvXz
         sdjy150ekRUyn5LPF9L7f5gU+WtcZvkm2gNjnr4jb3JS96oiKdHXzgWTZ/IObFCiECgy
         25U7AuyEy/rYrP9tRLRj14lbR3bb4Yqjtfk6XvQbFtXaNhg7Ehe6bWSw7ILbnscJDMmR
         HyqTqdoGB9wLRQqqVx9lKYsVzejD18YD3CqfV+fPArAtTAfAj18hucaUNxvzZlS4SS3x
         90/w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965765; x=1797570565; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        b=Hyqyt+f6tHIiE/7xMMEQS0M/na1Qu7Ifw0D7xHvfLx6fPqRZXrpPb/JyfR3BFdXumG
         RR3GSrHBpIgZ91ZsvRhi5VnTUisBM3mjHdAo4ynimIKuvZuqQ8A7IQS8vpAQo8B3tofh
         Wh2T0FK9J02Ubl7vGhuIiFQpmlxPerrbIufauiFGPH6pahSe2dpCWyyma9rh92KGwqsa
         lFEOB+3RlxJOsocUw6Ic7diuk8Sqo2332j4pb0fpqnFgjFXOy7mI+2rK+hBgw14cGd3V
         KyYsxVUF3gEaFtklLyb8bb5oEjJ30UWco4U3F+QMUewkawhALb97ghhzO1k7Gv393luj
         D+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965765; x=1797570565;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        b=zAy8V0hLWawl4gbKUMp9fDhIZIcTcJdsfEvxykETrLFj6utrQU4BDTnjTNLmyCLv8S
         DcjZnLTrLRYMybGGu0GA51hVo2dBNXcRFNqp+GchB6XzUVqxkwKhZaHvWhPI2QBL6dz3
         ye+ol+RtUSwOWy4KEjt+XZdugPuLnuTlRwDM6E2oTYwGgQw/dGs61DTn/yDZOuyyfAjp
         W4Hmh/jw6K5L6IIRC+Zupk+DRaXCluN8L/S6qzO+hiOc6yXM3NKnaBndcbIYG+zgYeTU
         ZzSGktSD56dFFfTwzlvHbd1gsd5xR/QWwO0O4eRCul7CdKKr2FIMCm0jXu5T1PWm6XP0
         iUNg==
X-Gm-Message-State: AB4q+uEvAdvKU7fI8PnjH5q8OSsN/I7iJJIlb888BMs6rBMEFTjybZ/X
	pChm5ls5yThYBm3LrXH7xM/Nm2cdwBr5fwpE+Bk+4WlpKYMbzvg2qRpOtrkABZbDDYR6dkrcKXn
	wATuYv0mbvu5BYvYkZIOe3zpGyaEOLoOt+g==
X-Gm-Gg: AZFdTZe+LGIkj8sNXSQMCnKRBOZIlOeSRHlYv1ODQE3sMeQeveZbD2RKec9vsLHwJkB
	n1wER5NxHqPPx2S/xNqVFNBYClG9OmteZxg+3ndypChyHZhZJ1Nf/B8Q9z8si1w1OCHXfS+FTSb
	OEP/dqq1LFkjKj75e+Hhft0SFe0kfd8zeW2KiuM5Vj5Epu4mI/KaoaT2HrWXRrGhI5879L7yKT7
	1vQjJZDjGUCfYfuRcuEi6VXxiBvTwLeCbBxsoM3MKitwXZeiVwQrSZ7ER3DQdOkG72/TdXs4ULR
	mNEBUTuJL0baH3EO0tHoWw/6U5/qwLe6wE9y1OLJoFEt7yDE75QNvJX97x9TbTje4bvxVFXnoZR
	zivB911Pkqe5f9i08wt2eJTDvs61owGHmwx0Spgi/L47/Ipx+Crj9LC0W/o8l8GBgvHaJNYAHBt
	TvGSMTYZ9MkDhPIOJ98/0tkCtE5+sUBll6gq+pxNzOb5MUpIF4qg==
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id
 98e67ed59e1d1-3b8ba801df0mr1167277a91.25.1796965765262; Thu, 10 Dec 2026
 21:09:25 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-6-phucduc.bui@gmail.com>
 <sashiko-outbox-258864@kernel.org>
In-Reply-To: <sashiko-outbox-258864@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:09:13 +0700
X-Gm-Features: Aa3M54r06LCD15c7KfHqI7KTH8zf46uLC-HddfpfF9a2XA_uj29J9ShLP961nP8
Message-ID: <CAABR9nGiJQsYH2MfJJmhFf0nQDo6st4EWDM1j=iS2x3aiqZQ9g@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] ASoC: fsl_micfil: runtime suspend action registered after
>   shared IRQs
> --

Agreed.
IRQs are generally requested after runtime PM has been enabled.
I will update the code accordingly.
