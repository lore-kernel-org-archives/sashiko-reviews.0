Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209147;
	b=WnDL8tvzereZ2RiHLPYcaVvTqcm1+++dfK1I3IH+lLAlNEepXWSlewht+TtqRbvKty8L
	 Kql86CDkah8qdaaJjCi2Ng/d9WQlGlWIPhY8TrPtUrS3bW4ijOTFTzMz3mZShaNLrVskh
	 LFFNpLzC2YiIsuCtp1zZaprfG693ZF/K/fs0dAnjEBpL49H1zaXm7wkMeGNqHLuXDb3NC
	 D+msZ9sd3blu9eF+CSWNmVvEm/8rtw41/xYIpaiZ4N5ly09dKv/I7wnzCrgr4yeh5+k1J
	 FVY/5qX0+ftfpvQ6eBoqWD1Btm5ONymmhy73Ngk0MTr0govEcjKxQGiER2Lo6sRUF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
	b=DjrBQsTm21cCaQsjGEHwTN+tSv79SAcrPpOiQrxhu1Kw/JeovtoCEsiRtCi2hvOGwHV/
	 eOgOVWlBYBVXm2PY/sMTDZwAQoVBtX4SwrDcCpn8bYNTptAJN03oyXCnG8vqnjkS/gjdN
	 f8iM93qQFz+qepZObAQdlWEZEkcggxDI2J6ikUhwpWPjqNdozAPuWbF2jizF8HaRpx4WO
	 JeA+GU+rV6XB7jBmpwoEwWsG8IfQ4EFo63Z95rQBVBTwLW4aZm/aRB/GJ1CC4h7GpFEok
	 OkSQYbAW93R++MNODx0ukWn2AH/x1OtlPEIj1NQdGh1nscunnAb8ets2K3n6drZoLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KbmVDzf7;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A6C606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 10:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KbmVDzf7
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adf222704dso13566211fa.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 02:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209146; x=1796813946; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=KbmVDzf7rj37WmYwkH4Qq6jL191cS71Q776Qp0BeUnSYh/pLlgKRKu8E2xowAH60zB
         DDCRfrFe9xiuH9AxrbbLqj8jAEC8Rrhql+jXToQ9wryGmRqN/xMjTBFmwcj5Do7eM2x7
         2nCGb5ZQDF45Pa4+EbTl+NvYcwt/yd6wIxj5Ti6z3WvwmVPxxZDkjfmQoNgdo42DhiAH
         mUa9nhUh0/TtP/E00wqJrtewd6QdZ5RAXw7G6VcrV7Y4mkYCGF6aaixYjuL8yzO3Aq8A
         RoCL+/YpW5YI388ta5Y+knpHxR2FohnpJi+HmskRakgSAcVUdQj26JrAGBLLxpZDWiQB
         BaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209146; x=1796813946;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=ywTdNmsJBDOl38etmzGiOmSkDgK1oZgl5xmwFK3Od0sCV9Zky62G4ly2pZyjHRxnT/
         iYwkY9lOZ+NMlRNxweUmw1IYv8gChfA0QiFE032xMKSAVILPgJ47bM4BRGYQvE7YplUW
         u+857Kp5BRnTMnkFpg5Lwq79StnlliheksflyMoAznStwAI5psUEdVmbIMYkdsvbz6Hg
         7yBs5gbRGdTrh8typHk1vmIWi4/ec1mfF1tJqX90zDXXziNLUijQs7nnnCwRfQ3LZ0ax
         8KkRE78dk91e+k7T+QDJXDQm/dLOQ/VEBiZP8WFIMOZUF/8W03pdFUp4cltgXUGJGUIk
         FFoQ==
X-Gm-Message-State: APuU4Z9Vb/ykLj1XhpbQCgdaVdMtFwVEZVDLazzG7IYsfjG4E0RiDWC7
	xCtVHxh+QLr2IS8o0nWgp3B3QIKrCPLMmNNeJyJIajLbPF66u0ogMg+aa1GgbDSrWZBv8VKM+fK
	vszA83cA=
X-Gm-Gg: AZFdTZf2FiU7OTO629hsT2RepNlCLagEQjD83UMQYNHFPxSwFdeM+fRrGlx5hvbR/Ie
	BMgA1MVeAXAX/YVCimWoTQhDZvUhv01dc6PaUQsHtktp1QLog9aRR8G6jcgx1WpaNCDgkMeOrJz
	pQluQ0nRrQXcgjwGNMQkqZJJOGS2pFyPaQsQSe58QkR4vYz7QsuZkF5iHNGn7ulfsayVRXnztOd
	+WAMux1dNgkHiEjlur0aVeaWWsyprDgAwqPtGTv7dX7fSLdcjyCxG2Snf6XOMrEKXS+8wBAaki0
	NpoGCAsH+aAGtA91+/vWkW5bVCO9X38rv8+9hwcSbcgb6vQS0wfuh81PSqor3WURb8KdSGVPUfh
	kbUIMXLIWTHxFEuXcf3mSdE/ru4EnzVTm5HdQi08Iq52YeGJrKC9at6CLQa1MgE1NLVOSBWkFk9
	RdtQyZwHG+bhQk5P9bYjaNCngOpMme8SHd/brOc9MAvk3vsYcZDFuOtcshxbppUA/FDbbFjlkKo
	LtEAb3INYh0GNfTxIiiVxhwiXV4jvIcViyL3BrmUohskPJtqtgm3AFfh0F1bpLvj7BqLvOg4nZD
	OIGaY38jbyTLJfhRdK9VEsUHU42bNA1QQWHIdnqkdLrZcI9cR56WQxwPPWiwIYboXUh3yVAeSpg
	3xYoidw==
X-Received: by 2002:a2e:965a:0:b0:3af:c9e3:4cd7 with SMTP id 38308e7fff4ca-3afc9e34f53mr30928591fa.2.1796209145476;
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805215ccsm94406451fa.21.2026.12.02.02.59.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Message-ID: <7c929a2c-a094-427b-b845-a7fd7c51bbb9@linaro.org>
Date: Wed, 2 Dec 2026 12:59:04 +0200
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 10/23] media: qcom: camss: vfe: Add support for VFE 980
To: sashiko-reviews@lists.linux.dev,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
 <sashiko-outbox-245405@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <sashiko-outbox-245405@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 12:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] media: qcom: camss: camss-vfe-980.c duplicates camss-vfe-1080.c
> --
> 
> commit e20213dde33031da1100287d82f158904f28c1da
> Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> media: qcom: camss: vfe: Add support for VFE 980
> 
> This commit adds VFE 980 hardware operations and attaches the VFE
> resources for the SM8750 SoC.
> 
>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> new file mode 100644
>> index 0000000000000..47f6c18190acf
>> --- /dev/null
>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> @@ -0,0 +1,213 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * camss-vfe-980.c
>> + *
>> + * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 980
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +#include <linux/interrupt.h>
>> +#include <linux/io.h>
>> +#include <linux/iopoll.h>
>> +
>> +#include "camss.h"
>> +#include "camss-vfe.h"
>> +
>> +/* VFE-980 Bus Register Base Addresses */
>> +#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x200 : 0x800)
> 
> [Severity: Low]
> Could VFE 980 share drivers/media/platform/qcom/camss/camss-vfe-1080.c
> instead of duplicating it into a new file?
> 
> Every register offset, client index macro, and callback in camss-vfe-980.c
> is identical to camss-vfe-1080.c except for the BUS_REG_BASE addresses
> (0x200 / 0x800 here vs 0x800 / 0x1000 in camss-vfe-1080.c).  Parameterizing
> BUS_REG_BASE on vfe->camss->res->version, the same way camss-vfe-gen3.c
> shares a single implementation across VFE generations, would avoid
> maintaining two copies of the same code.
> 

If so, then this new file shall be removed.

-- 
Best wishes,
Vladimir
