Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181298;
	b=PT3d0J5tRvXTpwPaYJBAnWc84WBwl84NTjss6w10XJKlAzrv0t3G85gFAMfhfqWUKpzS
	 DKjZK+sikRNH3CSAw4c4TcIpHAJJeDsZExq01W7G5eYKkl8qJ9Z8fizNGDtJY5x4LGcLT
	 R9Fl+EnKJjIfVFlk7ny6jjPEAlF3AZD4RtYlEemxX+kisL8zdfYrFDVZlNwUQXUBQLe9+
	 +WKplbYjXv1FncxdjCDYdI5oXC4zi8rnOr5/YPasUvGMublAZmSKn8r55z7C9KyrTGUc6
	 R8oye3cGpIG3LFB3md8L4Lg/VsHbROSWFbpjG/TtZUL3JEqjAShCJmSKMLjVDm41V6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181298;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zhPksHL8dUZ1MQaluq+vrWtQ/viEZdJBbyt/AU6Xsj8=;
	b=zlf4P4gJO+eZzK645BR0RTQONV6ufGwQ92GpvuaoLnxfgjKwLAFHjxiqQ52Rz0xCxyTu
	 uSkNrjJbyjXKyTLkGkaRt3q50D2wgq8fKH1xQyKIE3qSEJMu5tw1zCAQfhTCPJkcjrl6k
	 8Qt38KeHRZS7ppUqOtOyVf7UbNZjvAFixouVZQ1un/DfDgJBmu1ThQHEiq4jvmJg2gnSk
	 07hASeHUBi7gQnJcJLy0cllOUISfEAP14uISjt4qtmFiZMaH1XqhJIf2nO9JeOgmasW2j
	 8pJY7pWZmiMwBF+uP4cY671bFuecNtcVzoOPrta+ukUU23vsFg7z/6hM5ktAlMjYm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=GlOG6mYk;
	arc=none smtp.remote-ip=160.236.53.72
Received: from mail-m1602365372.xmail.ntesmail.com (mail-m1602365372.xmail.ntesmail.com [160.236.53.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEE1606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 03:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=GlOG6mYk
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c2ce0a6;
	Wed, 2 Dec 2026 11:14:46 +0800 (GMT+08:00)
Message-ID: <65a8a4e2-060e-47df-91a0-215ca9b82815@rock-chips.com>
Date: Wed, 2 Dec 2026 11:14:46 +0800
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
Cc: dri-devel@lists.freedesktop.org
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
 <20261130115152.1797928-2-damon.ding@rock-chips.com>
 <sashiko-outbox-241003@kernel.org>
 <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Language: en-US
In-Reply-To: <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa234bf5d3d03a8kunm47f4f117b55281
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkpNVh1MT09OGh1IGkNCGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=GlOG6mYkhpc2z7MmIcG19YWG/jORaZA+dJpf9wArgITlAXqHi9yjxxhgaSlYsf23UZcjSLRSWjFlyEuXh3gDmvmUe1PjfdW3eTYoy/CvmwzsS3U3EYI0hJmwTOFhw1JSLoDZyrdDpvnyJH1Oixc9UpZg126udg4M3KvyyTRgzRY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=zhPksHL8dUZ1MQaluq+vrWtQ/viEZdJBbyt/AU6Xsj8=;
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

> Best regards,
> Damon
> 
> 
> 

