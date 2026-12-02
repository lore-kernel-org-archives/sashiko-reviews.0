Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181179;
	b=dcOob4T8xQXuOeJHYJ+KXks5YyxJ9babjAtQopX98ooTty8NW+ocsBSX0fFiuyLMRnvL
	 kPeh5vcoLoK9erbWQ0LSMM5UaSzsfD626oguUj+FSk1YXb1h8Ul5QgVsaxVqbHL3lY1UU
	 37B0vf9VFFPQyJRJcujvB3Fsk0nN3HqO0FUREtP6RTEDDz5RynbL0Is9XKYqxI8mCgLcB
	 DpfS3XjDUw/q/VoAYiJQnnnJ078JUUb0LRpDahVikeSBTQTE0dQERmp35R9uZ6eA1I4Kq
	 nJMTT0wh+ZPpu8HSI2gn71WBfdra8NGbHUEhZaVUBXyQ40glXegam/WFbEdAbMGGO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181179;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=n4vQK13raKJVk6zbobEJEutgtNHj9IQKC8m7r7c8gd4=;
	b=OoQ2CfxBB1uPbK3S0Cixf4pMFuu4KXubcYdOZhfrFAfdv711DcNAU39c10PRzoeSvndY
	 9o3ub2SJbEUEVQrQQbqTugZ6RrgM4dkziTB2Q1JBPTGztGLJyWC28ssPB8Jc/wwFlj++K
	 KqXIwGtBoeczTb64nm7tCIcub/UV4N3RCV8/sjWBWdmGpXDYATRqghVJw6PyT/UYf0mKS
	 nAWWZw/tlyzCf50Tjq8m1xPeirogWEx/zvcPZZoSMIJPytHkERS8GJvhMeUSYwIl/VaFv
	 kIPavv3r+UEHTCrOlvTVs/Sewj4rGrVlw/mnluu8CPdkamgmqi8O9gui3BcmJWOD4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=inKEPaIr;
	arc=none smtp.remote-ip=160.236.52.242
Received: from mail-m16023652242.xmail.ntesmail.com (mail-m16023652242.xmail.ntesmail.com [160.236.52.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7F9606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 03:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=inKEPaIr
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c2cdda8
	for <sashiko-reviews@lists.linux.dev>; Wed, 2 Dec 2026 11:12:47 +0800 (GMT+08:00)
Message-ID: <e582688b-8e05-4b77-adbd-4da2cb8f3695@rock-chips.com>
Date: Wed, 2 Dec 2026 11:12:47 +0800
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
From: Damon Ding <damon.ding@rock-chips.com>
To: sashiko-reviews@lists.linux.dev
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
 <20261130115152.1797928-2-damon.ding@rock-chips.com>
 <sashiko-outbox-241003@kernel.org>
 <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Language: en-US
In-Reply-To: <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa234bd8c9003a8kunm1708c2bab54df3
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHh4eVktOH0JDHR5PHU5MT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=inKEPaIrySySg1FDHl3/f6fezQPFAI8pov7Yg3ln57z73KV3Y8YDpH2sWibtIlaO/q2/zd4LUdyy8rk5Dq8ys59Q2a16dz1JYSsCe6g/H1rfL6/3Cd3FsUktUl1Rgmu7aGJc1TK92b7BWOKPr9QjLyl+rA58bhmCof8hNk1ZNLk=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=n4vQK13raKJVk6zbobEJEutgtNHj9IQKC8m7r7c8gd4=;
	h=date:mime-version:subject:message-id:from;

On 12/2/2026 11:01 AM, Damon Ding wrote:
> On 11/30/2026 7:59 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/bridge: missing Fixes trailer for DRM_OF_DISPLAY_MODE_BRIDGE
>>    Kconfig fix
>> -- 
>>
>> commit 20f3aa93e75cba6636f19349ca39a796365e22bc
>> Author: Damon Ding <damon.ding@rock-chips.com>
>>
>>> drm/bridge: Select VIDEOMODE_HELPERS for DRM_OF_DISPLAY_MODE_BRIDGE
>>>
>>> The of-display-mode-bridge driver calls of_get_drm_display_mode(),
>>> which is provided when VIDEOMODE_HELPERS is selected.  So far the
>>> dependency has been satisfied by the users selecting
>>> VIDEOMODE_HELPERS themselves (e.g. the Exynos and i.MX DRM drivers),
>>> which breaks as soon as a user does not, resulting in undefined
>>> references to of_get_drm_display_mode() at link time.
>>>
>>> Select VIDEOMODE_HELPERS from DRM_OF_DISPLAY_MODE_BRIDGE, so that the
>>> dependency is always satisfied.
>>>
>>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> [Severity: Low]
>> Since DRM_OF_DISPLAY_MODE_BRIDGE was introduced without selecting
>> VIDEOMODE_HELPERS in ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver
>> out of imx directory for multi-platform use"), should this commit include
>> a Fixes: tag:
>>
>>    Fixes: ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver out of 
>> imx directory for multi-platform use")
>>
> 
> Hmm, I don't think the Fixes tag is needed: ba2db93cf3d5 is part of this
> series.
> 

A typo: it should be 20f3aa93e75c instead of ba2db93cf3d5. ;-)

I mean this patch is a prerequisite of this series, so the issue only
exists within the series itself.
