Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180479;
	b=w/PFxJfQr7YvFdAVs4/w/Av65sqYfRnWWywrsPap1WlwMlMRyNMWAlGNd6ldjZkbvWen
	 ROfMfigUMA1+/iwI+jpyJJtSl+9DBJ2njdi2qazzaWpiROLVuAu6JMYKM0kHU+141Mrxg
	 Wyfl6ylocIg5Ziu2XbfsqNm2JXS4vQYLvhPEc16CvLxHqcmWL+EMFmWoFnV4djkrQzl5E
	 S7/LxkaB13LWKgmCo8vvxdQPcbN3fsjtoQchQML8f+EvywMLZGJcCL+gA1A8vUF65RUqp
	 ROnNI6pqTyw/IR0K+4TSa4eBqbSnUcx6DjqrOywCCmx7DrBhtyclWQmYUlYGh5VrP9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180479;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mD9rSbUCwXcKS9grYJxhexIQWLgrdDJpIJrHnkuDsv8=;
	b=IsPRbI0UtX6HsxajYeGJkWYjCKJ0c1Vv0dehfZG6nqhtyfTcaT0MtaXDWXzbc1b/TJCD
	 OVenU051rfPYwD6fSi81ZxZxodlfCnrEVlOynbWl2No+fm6WvqtEQR9Zucxz9smEXjkYg
	 bPGcauYav0W+1JcRzC++SU1y9amg/jCEBX8gr/RQMTb842SOujH/xCxke6LNo0zEMPs7k
	 z7GIodyN+8oi/yx6jJ9JHoHqQL2Hz/BYvwOrS9rag1yCTbVMf3zW7yIjvNqEqQhBYFApO
	 Osg8CgbBGbKySCI98a1DjIxZNI7fIw9XRYOAlCkfvidlxbnjU+qEXi6gtJ7naTuLU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="XahK7/IY";
	arc=none smtp.remote-ip=160.236.52.121
Received: from mail-m16023652121.xmail.ntesmail.com (mail-m16023652121.xmail.ntesmail.com [160.236.52.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F177606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 03:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F177606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=XahK7/IY
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c2401ed;
	Wed, 2 Dec 2026 11:01:06 +0800 (GMT+08:00)
Message-ID: <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Date: Wed, 2 Dec 2026 11:01:06 +0800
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
Subject: Re: [PATCH v8 01/20] drm/bridge: Select VIDEOMODE_HELPERS for
 DRM_OF_DISPLAY_MODE_BRIDGE
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
 <20261130115152.1797928-2-damon.ding@rock-chips.com>
 <sashiko-outbox-241003@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-241003@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa234b2d8ca03a8kunm77df2915b52b00
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGENPVk4eQkNLTUxOSUlDS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=XahK7/IYUJtI4pU0RbHI3E4kUOf5TRG7KCj06vHKlFwwXGphptONQkH9HWVkpU530bfYjD39J2JLqfzqJxYWoLWsAAQ0XMVk6ZN2mQq7S2flpYcU5/7JL1u1LXi9fxKCxovPDk4CDoPQu5GsYHiUzaMOQ12CmiuvMdH23lUQsdE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=mD9rSbUCwXcKS9grYJxhexIQWLgrdDJpIJrHnkuDsv8=;
	h=date:mime-version:subject:message-id:from;

On 11/30/2026 7:59 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/bridge: missing Fixes trailer for DRM_OF_DISPLAY_MODE_BRIDGE
>    Kconfig fix
> --
> 
> commit 20f3aa93e75cba6636f19349ca39a796365e22bc
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
>> drm/bridge: Select VIDEOMODE_HELPERS for DRM_OF_DISPLAY_MODE_BRIDGE
>>
>> The of-display-mode-bridge driver calls of_get_drm_display_mode(),
>> which is provided when VIDEOMODE_HELPERS is selected.  So far the
>> dependency has been satisfied by the users selecting
>> VIDEOMODE_HELPERS themselves (e.g. the Exynos and i.MX DRM drivers),
>> which breaks as soon as a user does not, resulting in undefined
>> references to of_get_drm_display_mode() at link time.
>>
>> Select VIDEOMODE_HELPERS from DRM_OF_DISPLAY_MODE_BRIDGE, so that the
>> dependency is always satisfied.
>>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> 
> [Severity: Low]
> Since DRM_OF_DISPLAY_MODE_BRIDGE was introduced without selecting
> VIDEOMODE_HELPERS in ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver
> out of imx directory for multi-platform use"), should this commit include
> a Fixes: tag:
> 
>    Fixes: ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver out of imx directory for multi-platform use")
> 

Hmm, I don't think the Fixes tag is needed: ba2db93cf3d5 is part of this
series.

Best regards,
Damon

