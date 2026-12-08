Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747330;
	b=qYIsnuk4QM44qN6JTU0AWA4CYe//mlbeJH1bgLQhAzCsKgAHKBkXtfWW5M4X504QVVF4
	 +PSTOUKYRD5cHwNymgc3SQ/nMCqgbYc6oCZeQ3PRbVIxZvQa+byAGurCePGyYDaWMgUk+
	 Djl3fmRlrtCtZO9YsAFxItAi9eAfRbXa3YGnuGf5AMjoKKNV45PWjGeKe7RVPvicduZ9S
	 RgFy0P/gBudBlGi63Bo3QG69BVHvIj/kUXG/6Wwqx/BAqJqQaOY64YTsAMmA9xAulPxih
	 LiQbNe3be8jkQGJJD8O8hyR+kfl4L3diUgOKjbcLLQtBqaEtGBucqZKmhJRWNuGBc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FkL+O/DKaKNISlORThAd4kga+YxrELHhc717qQ2DiH4=;
	b=J34/TxYdNJy49NuG9NzUOEHGXaWaIQtGx7L2fVxYDnalIZdOUgeDWZ1oDyy20qVgUwjw
	 0jYef4KUYIDaK6t8LiDhB6Iquh59nEP636J47gmS1X5SRW5qMOmU/HAurGU8pHEtgnZfb
	 NwJG6UxgYEpyp4m1B6lMLHFdT52y7/ReD/ES1KJCUUHhidoiReskKv2vZiEBE/fkWGCK7
	 xkabQrHoFKgnHqjl/BWY8sD7w75PmEF9dE57sjUrQchOyUzs3vTOB4yore0WD2BGoMuNT
	 vA9ezACsLcjXbck+w3KF9O3LKBL8oAhoTgaT8j4t6aj5v7xQP2MlZpjysqHUB6QL7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVDuwQF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8840606A330
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8840606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVDuwQF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso27323665e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747328; x=1797352128; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkL+O/DKaKNISlORThAd4kga+YxrELHhc717qQ2DiH4=;
        b=LMVDuwQFqvAQOQpW3g/Ke9uJIUsElrJZD4MkUxN5KL0f46GSZA9KfDoscTGvwVECcC
         Yu/7Z28bDEHLx9+X6XN8FyPjkQ9NjzUYQVOvewEphxXdmQjy9FD/XacNIlnsdSQ2HHa1
         EatJIwYB5jjfpkVjWXljMEsrQBURng/EHz7nBYvDVEnMAGfsJrqhFUn+FHvP/q7AW0W5
         yt9pn8dC4iG8RMKKzcofZFjr1PEggiWUmGGt+KVyq5+Wc/A6UxpgyP/6E2OGVaPqxiax
         UwuOUiMtXSwXQdNv5lzlrCUNjkNbgw10XjiCkE2RMLUPZ+5NKguEYNNbPy4/YvIvKU1R
         nRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747328; x=1797352128;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkL+O/DKaKNISlORThAd4kga+YxrELHhc717qQ2DiH4=;
        b=Wf9z3GJuVPGUzF59B1Mli7HARSw7BCgJh6/NDee3BofWs/YPOK+DaZIGQ/HErXVgAt
         dlLKxj+HRK80Ky36h36dUFiE0GDNh4cAkcCEyPHcPbYiA0dnUVzXFWv3H0eXHWYvj/g8
         0Ty/NM8+6BwsBOn+ofURM+XxTcdol6GFC57o5GlgUkqt9DgMQqOWLymOBGKJnx6KQb1+
         0cb5+llo3InfIKcFkre/velc+MBbrPbYBijs/S1xN1acW6QaTsZ4GyVhOUdin+GJB1PN
         Se5M9oL6kgGXNHMEzwZFVTYCMlzT2vSo5IMOpSFLMdzQv+E3Ikb9GmtkC2hllUCGXpmx
         aD2w==
X-Gm-Message-State: APuU4Z+fBH9A0xx63TAZHMibZBriduzivlASN0qXkqJ29UShfOp+0VdN
	Pg5EO0IsrC0jqYmX7TJ7TZC8AZHbwHxir5fIAvUzTB3Qe0JrnMqJYAbWRh2G6d3XCFTpu9tOuQ/
	DLi6W
X-Gm-Gg: AZFdTZc9cc59e/oPiikKo67Ojsx8TGxuBi1zqyUCaVgGW203D/kZLGaDciKugjKxyws
	erccCzDJODW+Rn4I8HcClx1L947RU2ckIcnFM15hLKJbxCuLw9Nn5IBRWYXEWHenGLa1zuubgJs
	JVIxO9Cb/9YpItfJimGkyQ4oOkDgYFDNr+Q/WGnxeyadvsf5UKUckKOxMo/7j07qC/qAKyxlGk4
	zUZyfFU5zkYYT0AX52SPY1r0ag0jBvkOdexUjQCWXuf90dbPta+tPHQmQqGCME0JsFPBMrCe7SS
	idy0zSTyfCEQHAAu950WGIbyV9MNJoPQRVTDfyY65L3MSmvOLgV2YWsjcFAZ3+aR4mObTTTjyjW
	1AU4Ot6TyJ6UVAKc9HdN9aUK0J/q32ZoYCfzqBdk5tcne8YbDsmg2sg83FvCOuTXwsLdpYDCuh/
	r6cZLWZvWpdIdHnuivfoS1P8GRWRPdz1qU/P4wG0oSoaePn183R/+TA0EOVFDD0K4N940et50Hc
	WRDEO5ElNa99woHDzbC1qUdmjwVBuLDMhzO99ZA5rO2rvrUuLgfhfmW/UL2F5j7DjnR9sH87ajH
	wGMxKeS6Cdaz33R2ReGCm6kJmmFfmyU6X3E3A+oUiRfupGvLRrwGbfIrYnbCG/NxesQ3zN5otMJ
	NV83+olAKwQHTzp5HIehnRt5USS+t
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr285513985e9.26.1796747327813;
        Tue, 08 Dec 2026 08:28:47 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf5325sm56702595e9.1.2026.12.08.08.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:47 -0800 (PST)
Message-ID: <dbf0980c-4c48-4aba-b1be-ff95a581ce60@linaro.org>
Date: Tue, 8 Dec 2026 17:28:47 +0100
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
Subject: Re: [PATCH v5 08/11] drm/meson: publish pending plane updates with
 the flip event
To: sashiko-reviews@lists.linux.dev,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254912@kernel.org>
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
In-Reply-To: <sashiko-outbox-254912@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 20:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/meson: meson_atomic_commit() wedges flips after flip_done
>    timeout
> - [Medium] drm/meson: missing synchronize_irq() in CRTC disable races
>    with vblank IRQ
> --
> 
> commit ab08e43a57b16669e1d78ae3e195127df508dd0b
> Author: Guillaume La Roque <glaroque@baylibre.com>
> 
> drm/meson: publish pending plane updates with the flip event
> 
> This patch moves flip event queuing from atomic_begin into atomic_flush
> under event_lock, delivers it after programming OSD and VD1 in the
> vblank IRQ, and waits for flip completion before reusing the register
> cache or cleaning up old framebuffers.
> 
>> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
>> index 70acb034b8125..b92fed015c396 100644
>> --- a/drivers/gpu/drm/meson/meson_crtc.c
>> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> 
> [ ... ]
> 
>> @@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>>   	spin_lock_irqsave(&priv->drm->event_lock, flags);
>>   	priv->viu.osd[0].enabled = false;
>>   	priv->viu.osd[0].commit = false;
>> -	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	priv->viu.vd1_enabled = false;
>>   	priv->viu.vd1_commit = false;
>> +	meson_crtc_send_pending_event(crtc);
>> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	if (crtc->state->event && !crtc->state->active) {
>>   		spin_lock_irq(&crtc->dev->event_lock);
>> @@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>>   	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>>   			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>>   			    priv->io_base + _REG(VPP_MISC));
>> +	meson_crtc_send_pending_event(crtc);
>>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	if (crtc->state->event && !crtc->state->active) {
> 
> [ ... ]
> 
>> @@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
>>   		if (meson_crtc->enable_vd1)
>>   			meson_crtc->enable_vd1(priv);
>>   
>> -		priv->viu.vd1_commit = false;
>>   	}
>> +	priv->viu.vd1_commit = false;
>>   
>> -	if (meson_crtc->vsync_disabled)
>> +	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
>> +	/* Complete only the event associated with the updates just applied. */
>> +	if (!vsync_disabled) {
>> +		event = meson_crtc->event;
>> +		meson_crtc->event = NULL;
>> +	}
>> +
>> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>> +
>> +	if (vsync_disabled)
>>   		return;
>>   
>>   	drm_crtc_handle_vblank(priv->crtc);
>>   
>>   	spin_lock_irqsave(&priv->drm->event_lock, flags);
>> -	if (meson_crtc->event) {
>> -		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
>> +	if (event) {
>> +		drm_crtc_send_vblank_event(priv->crtc, event);
>>   		drm_crtc_vblank_put(priv->crtc);
>> -		meson_crtc->event = NULL;
>>   	}
>>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   }
> 
> [Severity: Medium]
> Can an in-flight vblank IRQ race with CRTC disable and deliver the old
> flip event out of order after the disable event?
> 
> When a previous flip times out in drm_atomic_helper_wait_for_dependencies(),
> meson_crtc->event is still pending when CRTC disable runs.  Neither
> meson_g12a_crtc_atomic_disable() nor meson_crtc_atomic_disable() calls
> synchronize_irq(priv->vsync_irq) after drm_crtc_vblank_off():
> 
> CPU0 (CRTC disable)               CPU1 (<hardirq>)
>                                    meson_crtc_irq()
>                                      spin_lock(&event_lock)
>                                      event = meson_crtc->event
>                                      meson_crtc->event = NULL
>                                      spin_unlock(&event_lock)
> drm_crtc_vblank_off()
> spin_lock(&event_lock)
> meson_crtc_send_pending_event()
>    /* meson_crtc->event is NULL */
> spin_unlock(&event_lock)
> drm_crtc_send_vblank_event(
>      crtc->state->event)
>                                      drm_crtc_handle_vblank()
>                                      spin_lock(&event_lock)
>                                      drm_crtc_send_vblank_event(event)
>                                        <-- old flip event sent late
>                                      drm_crtc_vblank_put()
>                                      spin_unlock(&event_lock)
> 
> When AFBC is active (vsync_forced is true), meson_crtc_disable_vblank()
> also leaves vsync_disabled false and the IRQ enabled, so an IRQ can still
> detach meson_crtc->event even after drm_crtc_vblank_off().
> 
> In addition, meson_crtc_irq() checks vsync_disabled only after programming
> OSD1/AFBCD and VD1, so an in-flight IRQ can re-enable them after
> drm_crtc_vblank_off() with nothing disabling them on G12A DPMS-off.
> 
> Calling synchronize_irq(priv->vsync_irq) after stopping vblank interrupts
> on disable (including when vsync_forced is set) would close these races.
> 
>> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
>> index 9a766993c2014..0f1552cd1875a 100644
>> --- a/drivers/gpu/drm/meson/meson_drv.c
>> +++ b/drivers/gpu/drm/meson/meson_drv.c
> 
> [ ... ]
> 
>> @@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
>>   	return ERR_PTR(ret);
>>   }
>>   
>> +static int meson_atomic_commit(struct drm_device *dev,
>> +			       struct drm_atomic_commit *state, bool nonblock)
>> +{
>> +	struct drm_crtc_state *old, *new;
>> +	struct drm_crtc *crtc;
>> +	int i, ret;
>> +
>> +	/* A running CRTC has one register cache and one pending event. */
>> +	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
>> +		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
>> +		    !old->commit || completion_done(&old->commit->flip_done))
>> +			continue;
>> +
>> +		if (nonblock)
>> +			return -EBUSY;
>> +
>> +		/* Input fences can delay programming the previous flip. */
>> +		ret = wait_for_completion_interruptible(&old->commit->hw_done);
>> +		if (ret)
>> +			return ret;
>> +
>> +		ret = drm_crtc_commit_wait(old->commit);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	return drm_atomic_helper_commit(dev, state, nonblock);
>> +}
> 
> [Severity: Medium]
> Can meson_atomic_commit() permanently wedge non-modeset commits after a
> single flip_done timeout?
> 
> After a timeout in drm_atomic_helper_wait_for_flip_done(),
> drm_atomic_helper_commit_cleanup_done() removes the timed-out commit from
> crtc->commit_list, but crtc->state->commit still points to it with
> flip_done unsignaled.
> 
> Because meson_atomic_commit() checks old->commit before state swap and
> aborts on failure, every later nonblocking flip returns -EBUSY forever,
> and every blocking flip sleeps uninterruptibly for 10*HZ in
> drm_crtc_commit_wait() and fails with -ETIMEDOUT until a full modeset.
> 
> In normal operation, this also duplicates drm_atomic_helper_commit():
> stall_checks() already returns -EBUSY for overlapping nonblocking commits,
> and drm_atomic_helper_wait_for_dependencies() waits for old->commit before
> meson_atomic_commit_tail() runs (logging and continuing on timeout).
> 
> Even without a timeout, calling drm_crtc_commit_wait() here holds modeset
> locks across an uninterruptible wait and stalls input-fence pipelining.
> Using drm_atomic_helper_commit directly (and draining any stale
> meson_crtc->event in meson_crtc_atomic_flush()) avoids both problems.
> 

Send a followup fix to mitigate those.

Neil
