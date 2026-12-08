Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747315;
	b=hhZf+zJ0KjJBEH+G551f/70krx6Ps9vGJ4BFh/g1g7iE3BWs5vW72byFQofRHHKRN44Y
	 e9/KP6N3Sl4kk7xO4m+++CCSrXFE+mZxwjWHBJCYSS2oPyNiV8KkIFBYppyNjjyG3FCRu
	 75BYhtjmmN1TV6L9j2pJ431HOyHYG3XZcFqbYEzSgkq5raVowjMGId4DstNqDMUnwp26e
	 agjxaz5y0oit0dGe9TVOLJgkgQSl2SQs/NT0K6R6NLN0w0xUbGnFoDvx+f8QoV6hRkjnv
	 f8UpB9sakZ1oHVOuneoan6gm3l0eNefM/vEekeRbrzrm8YnvpCUOvZRHvysT7pwJQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
	b=T4pGL2m902Fnko+5jIyNLeo4IXgS+zBwXTFNhsDezjopJeJIID6Vo7tcwhNWNuTac/Bt
	 gxS1QgetIYpf9ZYq6OyiF9RJdYnqQnbG1RaxOaYhHrzgZNWRpRqxPdLtj/XY0HF1EHweX
	 NtmYcAqPC/aVsVc2iWRmNNHJmmy5bXv26eD2a+wJjUVZt7ejGobKbYtHdx6XWUUiv2F75
	 7f8MN4Azvk43OtOVF5WddMPhV2x7mGG41MxeKXkrA5ujhXtbTKuKSOudi2vuc88k+BJA7
	 7afa7VR1aQcKITJ9SE97nHQ2NV0ps25yr+jdlF0TU7SmFcShogj6MANicvkXpMifnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="booTke/t";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6287606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6287606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=booTke/t
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6799995e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747313; x=1797352113; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
        b=booTke/t97MvTvkMZTOK4lFbp8Uo/2o8gL3oBaGWE/HKD/9jIOgDqKnqjZeGrqx/Yh
         7h0nvmJOyq/VQOvqOxMGiv7e2SN+uuk6kaAGKvSKaPrsTdFTFUXHrXUFZZwbEELQ5lPF
         4zdniDoeKrlXV03wM6ApZ7+BNSdfsUDo4by4juN31Leyi/bSjQ8Y+dRQrKvrNZTbje9O
         8gekH8sGVK/eV/e8ByM3bmAvKuEKEW78vmodtiOvvLjyoJmVWoum/75JeUnLK2kf6jbA
         vHFeS6tUznfQ0/hdp+OMLD8xionRLPpwhPOpjT2Gh0Y+oDTp7tPGv4UsyueBbFbg4FJm
         /Qtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747313; x=1797352113;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
        b=Xcn+Qkjaxbkn79wfkXb3jnQXjnKoIauO2IWDCchwGdm+drhc+d6JAD3u469cnxwTD6
         JMu0WbVzL7D3Qg/NSX9IRFVxBebW9/h/RerB9mOB5yWYWkBjB/lTdoHDY6ucWBMBSJB0
         QXIvGRa4OA5TLv9dZ8R7wgDGxIin9JQS1hwr77L4Wxu7wdDesvf1TyPU6kGz1J9krEjg
         pLBJeH+cEAMGvDeGMp3fL5M7OYV5xAaZUr/j0/tbuf//YvrkE5grXKc84E1qrvdHHw4f
         GPzit1bAOrmVgLMBdcOwwPxiX3ncEqBFKWWSh1tuyw0UYuTx88qcPgQCUEHmGKLqLgt6
         UhnA==
X-Gm-Message-State: APuU4Z+FTW1mI+ZTDUOelp+AFaCUUfd+Vl63VDo5NS5wfx/Dxt99f0Dw
	CYor4UVN+k3Uy3w3ARfesO2uo79fqW1c9fbTeS2801whWLVkDDOX8OtXYFbIpdjq2oTP1tQV81O
	UK2Bw
X-Gm-Gg: AZFdTZdLiqFdKxHg2XIJTzd2Er4rbB10dTpHU4NMqjkUWChZkdYQoigEo86hD1D6qsm
	DI1UDnFIzBP7Za44P8AOcWqSteYaE3sQMWwIthXvG72hDEgBRs2H9k9PTeibqsPKZ5ZZEGfNJHV
	N8MSJo0HdJtBAyIWFCq26slI339mvDiP8Ijc9OGS4AMgk4QyWT1T9QLMUWDk6j6c3NZtDSC48bv
	26/TZmtkGBFGc+WWEd16WqDHO0oxESMTaMSWchxFboaDqxzADXyppUcfV2sqBHTKhy0xqnWYk0X
	rypX/D6AfrAiRGg1MuZKrnX+a6IZ5Oy/7OYc99DBQlM9gClqT3aGxN3iLfby13a37j7QflA8C4B
	yBM6HyKP6V9hhqWjND4pVbZOnyhxdVpkuMK2aAijtnQSsQH98iU+7I68YPsAj7tvA0oVJiC0CLi
	eKcAvTHygW0gHvNbcJHrZtJg5MHqpCZ+b3gDDmw1U2fcNgA6vfU0FPzIB3PONGyDC9wjrC77K5d
	pZ29BV4pYopnAkOZSH2tCZjdTHbUkTFD8YRW8hiIAv8+kbJVTFjkh1I/PPbd67DQXO24KEqczZV
	Z+/Abmz57TIxBXz4YtK3p/y6Yy9jHav9IAcYrOPVBAqKek1/lKNKh7++95R7nRNmiMmI7A03hGZ
	OymkNjVI=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr280886315e9.11.1796747312806;
        Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc08e0c76esm61381985e9.2.2026.12.08.08.28.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Message-ID: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Date: Tue, 8 Dec 2026 17:28:31 +0100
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
From: neil.armstrong@linaro.org
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: sashiko-reviews@lists.linux.dev,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-254617@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 18:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
>    driver fix
> --
> 
> commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
> Author: Guillaume La Roque <glaroque@baylibre.com>
> 
> drm/meson: honor framebuffer offsets for the primary plane
> 
> This commit adds framebuffer offset handling and alignment checks for the
> Meson primary plane, validates AFBC buffer bounds before registering the
> framebuffer, and programs the superblock-aligned height on G12A.
> 
>> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> index 88808e972cc15..4468de3a94604 100644
>> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
> 
> [ ... ]
> 
>> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
>> -			       struct drm_framebuffer *fb,
>> -			       struct drm_file *file,
>> -			       const struct drm_format_info *info,
>> -			       const struct drm_mode_fb_cmd2 *mode_cmd,
>> -			       const struct drm_framebuffer_funcs *funcs)
>> +int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *fb,
>> +		       struct drm_file *file, const struct drm_format_info *info,
>> +		       const struct drm_mode_fb_cmd2 *mode_cmd)
> 
> [ ... ]
> 
>> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
> 
> [Severity: Low]
> Should the DRM core helper changes be split into a separate prerequisite
> commit?
> 
> This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 ("drm: Add
> support for Amlogic Meson Graphic Controller"), yet it exports the new
> drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() preconditions
> without mentioning either in the changelog.
> 
> Bundling a new exported DRM core API into a driver fix reduces core review
> visibility and complicates stable backports.
> 
> Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally rather
> than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
> drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that offset check,
> keeping the drm/meson fix self-contained.
> 

Send a followup patchset introducing a common helper.

Neil
