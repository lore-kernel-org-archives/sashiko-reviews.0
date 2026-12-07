Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633714;
	b=JgPX/rMAgan9o6iTZxPf78czxTAR+s0dbDXuKLf7EcW7evc2IgSjWKXMShdxsqYpBHel
	 xpRMZeheyMEpn4GfpJwEAUQa+x1P/gBMCqOsoAcWjQlgXbbPjixrS3vafAOsMoucvmy+/
	 kfhkKVHiA26WfWlOjf3JbYStmtB+/HQNmW7au982OmEWbCWZ8OjVdpt32mKpZ3cJ0NFhs
	 KHOwvc1XgKqW7fFvlhGjM4gRwh4uLdSgCJeaQ7FkGdpC7zlNpb33ngGU3enfKgqUV731N
	 NO87+Co1ALbZGiD9je3r4OG/kXirncOfTfTEiVRYnFj8xS0TX8pYutPFnmii+HU2+gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
	b=rxE0RjtAaTPYvboNLvzxbTybKWe3PFCNYUNsia09Nui2XDxUGbztOGxgHeDx67ZVF2hq
	 Dg21byBogskfy8HaJYG+uEtwrkZX5KodvDOUPtF2zwcG+FjVMsWKBOEZPwjmE+7p5hkOl
	 NhdZZFlFINuAkCRy5mAXCx82uI8T6/2YSoH9zR/l3P90V+uUXGfbpaU1fkBGuB4vciWLL
	 cGg2Sxi7IJ2MAefJSWqK+pLpP2G3FYszjhWZsgWzdvLgXtVXR0RFspoTaHITKJqj2Dx34
	 VzjZHUPMq9PVU2+sqqr26eCjaSqi+fNvrxNiU8vi0hK0JoS0zBMvsa7Wrb1u0EnKcAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jxi7+33c;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1470F606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1470F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jxi7+33c
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2466818f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633712; x=1797238512; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
        b=Jxi7+33cooKSh+E0yXKu/xs4K2etTdJGbuBML6yZia1D5jSok81/bDgeKwCljQ4BH2
         6Zyv8gOtEw7LUzFXzE7cB8TNzHhR1UrM8km1xgx/b3jPNaiQ739ZL8vIz1lE+rU2HyGK
         1m69X3N2/H28iF2Py6hAqiY2gEsOQ1es3088QrhZ7LUCioJzIcx+cpnFsgFOktFa+Ibj
         IXugVuIski1Kcriqo8HPZM+wkibyZ0F9N+1TK7HiRPaSWw2bN208KlNLEPjsX1ujNj3V
         SVLu95wgcT6B+m0QUcJheTgQoOtlVLhZP2lyskv8Z4XGu/5ryEmvqxzVzxltyk0ekhtV
         KKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633712; x=1797238512;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
        b=GiuKHkHvy9Gsvmn51Tc0SS5wroVVffbr02KaxfLz76cc+QJ0v2IQVa/6tMp6cGgCry
         2hga444cmkP7C/SKdbh0tSQCaKaJiBsOpSYueJV3PSICYwgQPo/rMRmRX7y0dYMG+Jy3
         x3w7d4eFhm7LrzAdLCvFhOg5N8VLcPaT/T3t+6X1dZsdb3oA+rezSJ3N0Y5ILdbUezbF
         li1NSz7D6FLRP0nnjh3eIMxyelFeoMJxLmbhtZuPa6jhSZLe8/W5Lrx1LH2ecR+7cR2U
         rF4apQ5MgFocXJzNfsWutZc1ni5Q0T7tqWl4K/n3fnxmEoDmg5aF9SZcV+gBPW+5uanF
         T2XA==
X-Gm-Message-State: AB4q+uEfYPdqEye8dIZ5hAvbq6ZdQoF8pIrzFVHxZcOsqoSquhNUvjHM
	YjXt/XvAaiy7dliplljyZNySHMey5/vsMk7/F+gCDQ5268JtvmX+LhNZ53Ssr0XyjdOafUpdWZg
	jO4MImVs=
X-Gm-Gg: AZFdTZe4b7ca6etIdclUysnd7Tew1xTt7d43S+UlCsij9SyesTyPWmPzs/77aGct5pk
	DVG5GxbFgwmO4r3ieDN0be+aW6Zd8lZ5G1zku86L0DkQ0fhTrrmmkJBooUtH7tVz5FhhWhO4Z35
	EU39em8I5lZpXhD1eQ5TnK1rw8asUzOeeLHxHhmXHPoN6p0cCXzxOWGEFo1TP2OjbomgePxouNR
	o0zcEhxbsc7lrELsDkkyKmacXCBIQK64etUo+f/kGiPnOEV9i3qeSkrlRaQYQYqOWvTvB3MH8A7
	yQfKZPzrGpP9vNamJb0cNmmkdz0EC0QYoNLjT8kR/EVwUtBujrdXxG8lxcQOCXc+FoWk2HnSc+x
	Bifmf2mtwqCVxRMAXdu6QP1dBZDEsPhDeZi6oKgA+a5q8AZQZHsT8PGtoF+YZTvJ6K7Xei3w6GU
	GZlIBa3jhQ7sP7BsOQzVFEdkZ5o6kjZ7YNPw2V/YBfhWcmaQnN+cQDPstw4M6QcCH7fQYUL7a8n
	ouqkV3dQyYf0YZY9+yhgMd+x6DejGZWa5tJJGSS1np+GVV8fuJTBy7wrrUULBOcbzVj7rl1zZ8u
	ANObrqXZQ3t75DehRI7GoteR5QaWf5QeI94ymwrduxoaNVX/OypgMHLOo2Yv/AXFO2lyJiRbWHC
	ExTPde2+RPOnuN00fdc4mwFLuZYY=
X-Received: by 2002:a05:6000:288e:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4d1e263e8f0mr20456860f8f.4.1796633712285;
        Mon, 07 Dec 2026 00:55:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm22630267f8f.43.2026.12.07.00.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:55:11 -0800 (PST)
Message-ID: <3424ccbb-6d8f-47b0-b1a8-1919dbcf0c37@linaro.org>
Date: Mon, 7 Dec 2026 09:55:11 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 19/19] ASoC: qcom: sc8280xp: allow using the sc8280xp
 card with lpass-cpu
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-19-8384ef0ac751@linaro.org>
 <sashiko-outbox-250356@kernel.org>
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
In-Reply-To: <sashiko-outbox-250356@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ASoC: qcom: sc8280xp: unreachable DSP bypass branch in
>    sc8280xp_add_be_ops()
> - [High] ASoC: qcom: common: qcom_snd_wcd_jack_setup() breaks Shikra
>    QAIF WCD jack
> - [Medium] ASoC: qcom: sc8280xp: missing WCD jack cleanup on DSP Bypass
>    link exit
> --
> 
> commit dace9fcff95da852db0ba7dfceee710b6ccfd008
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu
> 
> This commit adds LPASS CPU DAI init and ops callbacks to the sc8280xp
> machine driver for non-DPCM DSP bypass links, and extends
> qcom_snd_wcd_jack_setup() to attach the WCD headset jack on LPASS TX
> codec DMA DAIs.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index 77845d43c2194..4b7cda8070b30 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
> 
> [ ... ]
> 
>> @@ -420,26 +421,36 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   	if (rval)
>>   		return rval;
>>   
>> -	switch (cpu_dai->id) {
>> -	case LPI_MI2S_RX_0:
>> -	case TX_CODEC_DMA_TX_0:
>> -	case TX_CODEC_DMA_TX_1:
>> -	case TX_CODEC_DMA_TX_2:
>> -	case TX_CODEC_DMA_TX_3:
>> -	case VA_CODEC_DMA_TX_1:
>> -		for_each_rtd_codec_dais(rtd, i, codec_dai) {
>> -			rval = snd_soc_component_set_jack(codec_dai->component,
>> -							  jack, NULL);
>> -			if (rval != 0 && rval != -ENOTSUPP) {
>> -				dev_warn(card->dev, "Failed to set jack: %d\n", rval);
>> -				return rval;
>> -			}
>> +	if (qcom_snd_is_dsp_bypass_link(rtd)) {
>> +		switch (cpu_dai->id) {
>> +		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
>> +			break;
>> +		default:
>> +			return 0;
>> +		}
>> +	} else {
>> +		switch (cpu_dai->id) {
>> +		case LPI_MI2S_RX_0:
>> +		case TX_CODEC_DMA_TX_0:
>> +		case TX_CODEC_DMA_TX_1:
>> +		case TX_CODEC_DMA_TX_2:
>> +		case TX_CODEC_DMA_TX_3:
>> +		case VA_CODEC_DMA_TX_1:
>> +			break;
>> +		default:
>> +			return 0;
>>   		}
>> +	}
>>   
>> -		break;
>> -	default:
>> -		break;
>> +	for_each_rtd_codec_dais(rtd, i, codec_dai) {
>> +		rval = snd_soc_component_set_jack(codec_dai->component,
>> +						  jack, NULL);
>> +		if (rval != 0 && rval != -ENOTSUPP) {
>> +			dev_warn(card->dev, "Failed to set jack: %d\n", rval);
>> +			return rval;
>> +		}
>>   	}
>> +
>>   	return 0;
>>   }
> 
> [Severity: High]
> Does splitting on qcom_snd_is_dsp_bypass_link() regress WCD headset jack
> setup on Shikra QAIF cards?
> 
> qcom_snd_is_dsp_bypass_link() returns true whenever neither no_pcm nor
> dynamic is set.  Shikra cards (qcom,shikra-cqm-sndcard and
> qcom,shikra-cqs-sndcard) also use plain CPU-to-codec links with no
> platform node, so both flags are zero, yet qaif-shikra.c uses Q6DSP DAI
> IDs including VA_CODEC_DMA_TX_1 from commit 6d2524f0d360 ("ASoC: qcom:
> sc8280xp: add backend handling for Shikra sound cards").  With this
> change, VA_CODEC_DMA_TX_1 takes the bypass branch, misses
> LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3, and returns without calling
> snd_soc_component_set_jack(), leaving the headset jack detached.

Yes I missed the Shrika changeset and I need to fix it.

> 
>> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
>> index f655b3ae1d5bf..89f14d4350059 100644
>> --- a/sound/soc/qcom/sc8280xp.c
>> +++ b/sound/soc/qcom/sc8280xp.c
> 
> [ ... ]
> 
>> @@ -570,6 +654,10 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
>>   			link->exit = sc8280xp_snd_exit;
>>   			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
>>   			link->ops = &sc8280xp_be_ops;
>> +		} else if (!link->dynamic) {
>> +			/* DSP Bypass link, neither a DPCM frontend nor a backend */
>> +			link->init = sc8280xp_lpass_snd_init;
>> +			link->ops = &sc8280xp_lpass_ops;
>>   		}
>>   	}
>>   }
> 
> [Severity: High]
> Is this new else if (!link->dynamic) branch unreachable dead code?
> 
> The preceding condition in sc8280xp_add_be_ops() already matches every
> link where !link->dynamic is true:
> 
> sound/soc/qcom/sc8280xp.c:sc8280xp_add_be_ops() {
> 	...
> 		if (link->no_pcm == 1 || !link->dynamic) {
> 			link->init = sc8280xp_snd_init;
> 			link->exit = sc8280xp_snd_exit;
> 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
> 			link->ops = &sc8280xp_be_ops;
> 		} else if (!link->dynamic) {
> 	...
> }
> 
> Because sc8280xp_lpass_snd_init() and sc8280xp_lpass_ops are never
> attached, lpass-cpu links keep using sc8280xp_snd_init() and
> sc8280xp_be_ops.  Due to overlapping DAI IDs, LPASS_CDC_DMA_TX0..TX3
> collide with PRIMARY_MI2S_RX ... QUATERNARY_MI2S_TX in
> sc8280xp_snd_hw_params() and fail hw_params with -ENOTSUPP when
> mi2s_mclk_enable or mi2s_bclk_enable is set (lpass-cdc-dma DAIs have no
> set_sysclk), while LPASS_CDC_DMA_WSA_RX0..1 skip the speaker volume
> limits and LPASS_DP_RX skips DP jack setup.
> 
> Simply dropping || !link->dynamic from the first if would regress Shikra
> QAIF cards from commit 6d2524f0d360 ("ASoC: qcom: sc8280xp: add backend
> handling for Shikra sound cards"), which also have !no_pcm && !dynamic
> links using Q6DSP DAI IDs, so lpass-cpu links need to be distinguished
> from qaif-cpu links explicitly.
> 
> [Severity: Medium]
> Can omitting link->exit for DSP bypass links cause a use-after-free on
> data->jack.jack after card unbind and rebind?
> 
> sc8280xp_snd_data is devm-allocated on the card platform device, so
> data->jack and data->jack_setup survive snd_soc_card_unbind() and
> snd_soc_card_rebind() (for example on component unregister/re-register or
> bind rollback).  During unbind, snd_card_free() frees data->jack.jack
> through snd_jack_dev_free(), while data->jack_setup stays true because no
> link->exit callback resets it (and sc8280xp_snd_exit() only clears it for
> SC8280XP_JACK_SETUP_CODEC).
> 
> When the card rebinds, sc8280xp_lpass_snd_init() ->
> qcom_snd_wcd_jack_setup() -> qcom_snd_headset_jack_init() skips
> recreating data->jack.jack because data->jack_setup is still true, and
> re-attaches the dangling &data->jack to the WCD codec.  The next headset
> jack event in snd_soc_jack_report() -> snd_jack_report() then
> dereferences the freed struct snd_jack.
> 

Yes I missed the Shrika changeset and I need to fix it.
