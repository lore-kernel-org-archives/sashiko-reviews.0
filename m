Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677370;
	b=vsfWGzwnaB4SK/Knch+Ym56bM4fnR2b3SysT7fHGOtZZXfObh7kWnxmGW14mTA1d8Q0M
	 eyjFOxaIWHlFEpQhKFHsPGhaEQ+JRSHLydIL1DGt5XYeD2d00Wf3CeqMh2NKRdkA95GrQ
	 FYq2w8its/D1z+u0saS/G9Ioz28wHf6+/7o1zcKH9k+0PV0U5Afo+iyCcAFMAq+l+9ejR
	 lNqcnAkpvFD4scjZf0vgFzbEL0IWKjVGTTof9yyOKN6ZGu1G45sIaSw3Eps0XhmzI0cn8
	 68JVfmyVjnCP+FoKHS5w+Cp0McpSd4xUxCAYnk2jz3rOKQ5v+QAc6iFrhf+96HhA0zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
	b=jxnwLwrRZ0bmshjsS8hE84XvrMwMCrXy9codBMy3YnkXn3pF5tMV3HmFPkt4aVaQGBV/
	 GegPB7mVPYOzBJ9XlxEsAk5SLfUtAcN0GLGAUCk0ruXwo/rfTNR9UOm+mnT9+dLIMf8+D
	 H3+BCFlzY2b6FTdmh9isuAe4CWwAS4/UvTKrcUU5AcksAQ+WVBhJ9FdMp9ZErVzo+zey/
	 BlGX5S7YK3bcXSJgah8pLaTghm2NjNz0oa3it79s7lUtfJ3poT1RmyKvAvLGgC7PDGWlH
	 EU5jMp2j9XIKfqWbAK3KyMt7+tz/D8dxd9QbNjf9ppv5GYui/uBQlmVTIuXUE+xkLKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0bxu2vA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA7606A333
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0bxu2vA
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso25379b3a.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 13:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677370; cv=none;
        d=google.com; s=arc-20260327;
        b=I0zWlX0IRgBQCpi+YEXyZyv2QyPiSLVFcIqrndFJGqua2BV0QDkk0V8owTvNbMiyfc
         FCJzMXBf+pIQj72bmhddupcyFU9bcASPizn4SkMSTTgkpc9//H4UKZLv4s492bAYpGex
         VyaR7uzu+r+UewxeRtI3Kqglxs658Wwyk5bER98L9fUfOfsxtpPxwxFBdtVoBKoL7ipX
         duv+jYZJ9EF68BTYzMOUQf7Ia0qO1NnZb6LdS18ZZt9tA6ZqHlRkmhCflkHi2vdfICvF
         YO8g93jOULzxkR3KHLWNX0jkArgM9xnc1PjOsVI7gMU/5CmKx02NAPc+dlgJ0njJtD9e
         eL8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=FzFg4TKDfiXGyClrx6quqjWr9UIDVKjD4z4EBC/g9kEarCAq8YSKKbG3ZdPWdKJ6/Q
         og9zClVANpXZT3u+vOu96JgUX4wuWeRQ2+pFuN2xMnYJVRllcxIoMBy2Sjcwbm1EH/n3
         LHenxUDZyUlOdS1bAvWghI2V1We7n823RJrDi6zhBnZhmO7h5sye+M7tQML4hU8W+VUC
         Pqk/f0ZFfe256kP9E4JT9b3QYMFLdZZ2OtWBORi/JC6kHsKRy/qbC/VCZ12EHNuCLsch
         CZHo5y2KkfHVJVD6kn2f7+GEImoixtvhEmFKfIsoewrlMs43bUOEUBdRxdsXwzLO3I08
         pWog==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677370; x=1797282170; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        b=F0bxu2vAlDkGpQETgba5nO1ZI38/FqvVuMLr6pyLnthzzqbgd3vxxVqijDJfWOzf3q
         tsRMBlWi153RV0q1u6ctVfGG65PELIcHLGugUjZakg6J0ETtnpj9i47SjS6eBezYUc7p
         ccduQuHJEk8RAkg1KMfZ7CnNuKJc4kddAxvyzoL6XC0Xsco0GRqLiL/pWVwZL/IttJYH
         4kew3kbxP7nuajNZATkYmMcpmF+CZ2D7XY/bIpJscfUgfvfI84IGas+dL4bGmkn/V3iO
         +jFXnwJR6HfwxRTdwSa5z1QvdfE2HCiARydOSfhEzDuE5Ov+4ZXDtuXANOcTQYQ9vTPN
         diqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677370; x=1797282170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        b=QuXWmh7TPTC+G7UInpTKRnrOwqhBiEkxSNFXBaiwN4fV3zB2J7UepsBiR86s+besEt
         RGCB4ZnQlFhJdm0XgjlxPAzw5iiMZDRaS3vxTB17PH5w1vxjNB9yc2847X8iuZithw6q
         6PAMS6IWHDtDHPNZy2Xiy6rLDfaWH8rwpagv4My9O5yIy8XYXDnprLvMoM6QCDLeo5HA
         o64jwV+hdgsWOGMytC/RtdlBJQOwHLY3MKpxPkv/DNZIoBt+BX0Zrid/pW6rGZodLOa7
         u1udSbk3fy9imE7tCtV3TO02WtYePQNbaXiJItLhkQk3/s7FeKRGnK9sNzEYGGs4/lQJ
         M+pA==
X-Gm-Message-State: AB4q+uGmmYjWRUDDy1BhQOcblWH9lU22/hTVdFP36Ox6rv5kFoUaWLPs
	tp3xzncXU4sbJc2dtotejo2ZToarwOj/OjUfPEneBQGSylHfiOgfjb+kD4XbO4GJGg28Elvb3/t
	pWmlzDVj/34S9CPJmGiRPPFWOLSIChXYQ6rR5
X-Gm-Gg: AZFdTZcfsvsxiCq98h71b/Iwh75Ka/laV50LVgyYEC1EshCUlObL94mLbdkaKHdG9De
	sV99DJNBRipIE2V82oT1gCDrfn5mA/oqR/NU3+4JaklH0akFzhdpG4HnICDelyIKBcmjHgg8/GD
	Kcvh24IJRMRd3vvlKcuS7qKcb9tVvl1ctYwbLA1zoOigz9KJThxb1DfIvOm/v6s0stbZXZnR8gF
	MLvOvS0lQUzhPRHCqP2fVDxqUsu7Wdf5hpl+8KPby6PeLttbR7kuA794tfOmwQ94kx/cEgDpY7R
	IABNOChWTAPxCQCndc7F37AHryG6w+ktqbm1qMRZ8T6jc8Z7CxRmz15sqLAL7QrOx9ZgJEj5YiE
	sI43JQ04XQGVqvwJeCCiJW9JHCTEhlD4K35orNt+wKVou72ZNxnJJWfOdSPhjbndoj+HIiR2fgG
	/Wsejx4GT5zdKqG3R3G6tKIzPRENqYcssio8W2tzsHNvlUTGoFSO2ahzaaGysLfbPYXrwvuhuGM
	sy9K/QzkZ0=
X-Received: by 2002:a17:90b:2552:b0:3ab:2737:3392 with SMTP id
 98e67ed59e1d1-3b5e06dd899mr10899257a91.53.1796677369495; Mon, 07 Dec 2026
 13:02:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-3-phucduc.bui@gmail.com> <sashiko-outbox-254010@kernel.org>
In-Reply-To: <sashiko-outbox-254010@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:02:36 +0700
X-Gm-Features: Aa3M54qlWTEXdwbCDPjrmW3PnMNbJ2EuVYeIhyK5Jgs-JxpmeA7oy3CGuX4IAkA
Message-ID: <CAABR9nFj-+HjFHO9VwX=qMYGuPko=tNoAt+q2bk=eARivGmCOQ@mail.gmail.com>
Subject: Re: [PATCH 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> The manual fsl_micfil_runtime_resume() call and err_pm_get_sync label were
> introduced by commit 367365051b06 ("ASoC: fsl_micfil: Add
> fsl_micfil_use_verid function").  Should this instead be:
>
>   Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
>

You're right. I'll correct the Fixes tag in v2.
