Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751904;
	b=aMG9HG1d4G84Mer5MCOtvHnBTkcEoa5Iha8Ip8kpjrwPED0JpibXeEQN77H1oH5hhSMz
	 hFa/ZIoXAF32L9Sm6b4gr8gVG+BaWWk2aiAZ3pLkckQABJwO9BZkxxWJa4flwnPhfdBnu
	 KkpGjom0YTRA3v6VU8MiuNf1nIZWGUnRCPuvN8XLgffrJ/Y7jAj1owGFFK87i7nlyojZS
	 xtE1uO/9b2fX+UCDO6xgaTxWAU0iXy5MoohBq/WeUl5Ro9kavimY6cCRDJ6srGRqzpHQ0
	 L2BgwAaKr8IcwMgQSWagPkBSPa7+0c1LHknlLnDC/rYbi6H84FTE/J49dB6ZjRuWJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
	b=dCzf2IwpWRVKQAmZVj0Z/bmqnTCJ09XX3g0U+yopcdYlhnnHBLTBSZmxa39zZlG5SGvf
	 /LV2lM2Hz/MSbdafv4RLht0yNvhxYGpV9dhunlyV637QThhtbNLgSEZg2WXCwTIWIMbuP
	 QJz1NULKZQyex1vvBnYhgALKwkuYgXE+NOGtykTrN/A8t7tzg8wcUFFFsRUF/Vo3srWe2
	 YK7LkUC/bTaClGNJH3PacHfVcg08IYbeSt05EvLWU7bfYU/fqbzTonVaA8JzLVr5rUGl0
	 1nbD9iowS671Oq8evqs7HDmzk1SfvJBhXRkBSYLcNyJiLeP1G7cwPjyYE7M047aWlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XpqWm0eD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2754606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 17:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2754606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XpqWm0eD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so51791f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 09:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796751901; x=1797356701; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
        b=XpqWm0eDrhfie3PW6BRjNdz9f5W6II1Ka19cJIKIx8hfGSGl1rk9xaJbfrgS/5ZSiX
         xtMN+m4w0HOX7+Msijk5EZQoHc0rjqJybp9Dvau5zZomwIOZlGRg2rembouaWLpOOqzH
         hGt1h0oRaKtO8ntq7xx0qcSTCrjxCjD4j79EvBagBY2tzurvMhCrhsVf5Uf6577jcjCx
         gx8XeB8ofYibSJj0pkmMYlRfcSjxB+eEmQ6HZxitW8n/UBvs8Cz/Xo1THJ0gclAT55Ub
         x/GH305SfmzjhtwliDSGh5iObZ7dl1shPXpsiNkEefJL4PPRth8eb/UpgFn6UJ8qTI+9
         4UmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751901; x=1797356701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
        b=QPtewrqTsr82HnT+T7EngW6pWqRqFO+bnw7MzJkD4VRxZ5g6dqQRYC+Pvla8al/DCX
         uYGwu4S2mJ9/DchyCtElq1MjuRatwilORintCQawbuZt9p2ujvxy+8IXFuiXORzRuqF5
         /7UCrrGabC9K74e0eb5UrlfcSfRpNSLh+YU7tH90tJCqH9MZgE2Q7UjwkLmnQvOgvwSA
         QzoANOHZ76E9TcloZXHGbZn5ptlloXqixBXJ3T2P0JTwT+hiRklxcz2RY7eGr/75332M
         YeFepbaxG+8Bi1hyeOwlPFd+1D5HwnbGRKtFlVm0iuoPEtPNVk4v3YU9KnxBwyh6wnYv
         9nWQ==
X-Forwarded-Encrypted: i=1; AL+hErHub1ieoUOyBm+1cxw1WPoX0bH3dw8uPZIrJxUUDiquzHzO0nRb6CJ8/Y3tMK6mVM5cFP2ClEZh5WxCGvH2Lkc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd2w/V0bOYxzcnS1Sb484j0MRL+HVxSdWcjne4s/ZrtbLtRwXi
	Y3bhiaIv5vSlrMUE6SDKuPOS/nhsnQ9dvrHUD07UsHA41dgh9gpbtITUuJyEHXsjjb9JeL3TWjg
	CLOd9
X-Gm-Gg: AZFdTZda5CRkVrFOyuhhoQjfZGlhzIwLM5XNvT+cgxhBL/FrzMwfY0s98PKKGbt4ruW
	R9pXkr2lNAG6l5CQYpKXiZyBhZyVelnGnR2CMDGzR4rdqpWDJcmQeQtt/KJBkRlkrkY7X3X5oIz
	CQCQ9qQgDl6gPUoNaXrXa6nhVL/kfV5XmUTVCxuH3OOUgKvMvFZod3O3G34nmTylwACUtc+oN7o
	rEA41zAAQt47KXHI9k+HBovPePrczH8LerzmBxFO+lmfT/C1FeU+PAdwrduaYpJ1G1uDHDAPMxU
	7PUjaLYSQnYIWdWbJSJ6L2pkwxcBAhSHh4eQ4/qThjNJrpCmO/eV4bswL30a+qlWzZZAr5uc/kb
	/aokEZ9E2WoH9+7pSYC9jTQnxW8MVum15IO0vLsVjMm2lalhlVdJwUqNDtyaOCutStbd19vgYi6
	Zx7oPdTTHGVPAfv2A8yRB6AHxGAeewkHPB5F9B/Muyq1MDORsHEjNsktfczHi6f0o/baFgLunTu
	APdg6uhc3oPVsWyG68joHIblv48lXgBv13I7ujuimWkaXHF2qGAdM3Ml74O1gkKKLq+l2r81GHR
	wz8numDRi4M4F5A2ru9ol3yYWgnFOa2Rzs/wto4S2kULSOsojyanJPjO3qSf5bWiSeEsDykOYtb
	fB+camw==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e04940b60cmr137705f8f.25.1796751901428;
        Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm506549f8f.7.2026.12.08.09.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Message-ID: <c048b835-83d5-44db-be18-16910caf7c1c@baylibre.com>
Date: Tue, 8 Dec 2026 18:45:00 +0100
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
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: Neil Armstrong <neil.armstrong@linaro.org>,
 sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
 <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Le 08/12/2026 à 17:28, neil.armstrong@linaro.org a écrit :
> On 12/7/26 18:32, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
>>    driver fix
>> -- 
>>
>> commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
>> Author: Guillaume La Roque <glaroque@baylibre.com>
>>
>> drm/meson: honor framebuffer offsets for the primary plane
>>
>> This commit adds framebuffer offset handling and alignment checks for 
>> the
>> Meson primary plane, validates AFBC buffer bounds before registering the
>> framebuffer, and programs the superblock-aligned height on G12A.
>>
>>> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c 
>>> b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>> index 88808e972cc15..4468de3a94604 100644
>>> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>>
>> [ ... ]
>>
>>> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
>>> -                   struct drm_framebuffer *fb,
>>> -                   struct drm_file *file,
>>> -                   const struct drm_format_info *info,
>>> -                   const struct drm_mode_fb_cmd2 *mode_cmd,
>>> -                   const struct drm_framebuffer_funcs *funcs)
>>> +int drm_gem_fb_prepare(struct drm_device *dev, struct 
>>> drm_framebuffer *fb,
>>> +               struct drm_file *file, const struct drm_format_info 
>>> *info,
>>> +               const struct drm_mode_fb_cmd2 *mode_cmd)
>>
>> [ ... ]
>>
>>> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
>>
>> [Severity: Low]
>> Should the DRM core helper changes be split into a separate prerequisite
>> commit?
>>
>> This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 
>> ("drm: Add
>> support for Amlogic Meson Graphic Controller"), yet it exports the new
>> drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() 
>> preconditions
>> without mentioning either in the changelog.
>>
>> Bundling a new exported DRM core API into a driver fix reduces core 
>> review
>> visibility and complicates stable backports.
>>
>> Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally 
>> rather
>> than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
>> drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that 
>> offset check,
>> keeping the drm/meson fix self-contained.
>>
>
> Send a followup patchset introducing a common helper.

i already work on a new patchset to fix last sashiko review

Guillaume

>
> Neil


