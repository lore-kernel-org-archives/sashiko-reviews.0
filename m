Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633124;
	b=1UzUWpGNXrRRv6N8wjrA9QlHAaaq4oUI/IYubW+SOLpv2Ut7MaKrB6QlFzLtfkxN/GZx
	 NOMuoSq9egrP9VT769PzQE6sLHiLgjl5wyTZE4BX/0567nc5H0baOBPh8DJZ3+JALXv9+
	 e1LjiiAJ7GK/Rvzy9xfYGPw0IFk3O8IURiLaBeu52M8DzZSHPxGAqo0yS1c+7eX6lIqhl
	 UfFi+x/G0Tv1yNICHzJpsqAvybhU2FWYb3SJ+Dl894scNR/kPHh7Qj7iYsh9GVpzCaRiT
	 JNvv+M7bTacRJxs+ISiKbROMEtM6mxYPDndpYq0sgyTiszrujMXVhNtEgjOUXJCpmsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sFtx/ru0p6VjdqsqfGFT+XuHv3Hxp7/w5I08qo4KjRI=;
	b=Iwe6H6ib4oadjZU92HPI4JBWShrGqVEhYUgUCgV0vz6Fi+2n2NMEm2K9Jj0XpQ4KZML6
	 I0HUx5nKFkjl9XgmbCuwIw4/or4gQrfp/ql5IfJ9FSs69sxIuQMV+5SOrMlNRnhk2bjZd
	 fM6MekMK6HOnEj3o/Q3hSYyavQfQkruq/W4jdySXmPz5f0CE/7iIE991EQ2jr8+KyJzdZ
	 AVd3LajKOidsOgDgKqBgvJstBgjHBVL8SXlxX2UE8Qb1v7zhghHsHVIOl8Wkcg10ylcG4
	 d62Le2grqRqffB9eAw735yndDoCHC0z7MamVwLKSfXEHtReUQ36uCcK6hT/9Ly2+wgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t5slVFT7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E05E606A32F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E05E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t5slVFT7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2304607f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633122; x=1797237922; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFtx/ru0p6VjdqsqfGFT+XuHv3Hxp7/w5I08qo4KjRI=;
        b=t5slVFT7ijPOCm6+el5O0ieWx/RaNtibKHjzJUg9cWk2kMxJ5JnuCWtYbD2naBa215
         8Fp3voV16LwYv3uAKrmt7A5ZABqWQZk/4+uOrgtvEs/5lAmDsmaprLLxhxdoTLJiv0uq
         aIra8D9spA6d2hAeGFW7gNo9iVMZRmQdZIVVt34ArIubSLwB4E7ljguqw9JXHt5UQPPL
         2Kb7gJG2dSJCYQ9e6XD988Nyqp6vm0+Y2d3o6JdzbKHdesRa2qDOt75z9BENf4oRe0CO
         7HmOZro6k1HG9uX/P1H7srzhVmHEPoJNTkRp80dNl/y8IAPyUXISqoJNxZRy5rz3aqwe
         WiYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633122; x=1797237922;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFtx/ru0p6VjdqsqfGFT+XuHv3Hxp7/w5I08qo4KjRI=;
        b=E0V7Y9CcULPMEXOHEx+Wlcc08F5MTonnvOUSObbtL7DZuwVqpOkdZLg7jzW5Jvj/Hx
         t4SdFLJEepD66DZT24zZo5GfNGIRXnLnXnecLek+5OWFRu6ZR6xwp9CJzwqiKkx629WU
         hLCNaHCn5iZuXWYsS5uIH53OVWw2r3rAqCamumTABkg36Br0eKet6OnLWsFaO/bzfeyD
         lL/WWReTvOwrt/T5Q71M0dLA5ojuw0FEv4z60+Q7GHNLkVUQH2tmGf71hINe3kepdzCq
         jzOcTN8l2MeeBpaunkh8TJP86G1N0qfPls6Pk0TZ560YDpGlAb+PDvKcgbX3GjvKJPbJ
         dG1A==
X-Gm-Message-State: AB4q+uGcf9uiqk5vLQmTEFUT8rLEMclXZWDDdkjbooS2ep0NOnZtPsaG
	t6TkNG3fXOdHu59LJR7J2wzA/biwrQKsGMfAhdtFjTagRFjZclSaDzYGtDsMo1JzKZxTyX6Lbes
	x6mXBHps=
X-Gm-Gg: AZFdTZc+3nzMS2XfNk+UQnc7DDKHgFKGja8Fgv/fUjs8QIatN0IeLqBLWjj2INiCnrL
	+rvTl8vALPObFfLpB2nwl6HHPmyT1wWnxaP9aznVf7sJRqhL5n5YG94qJnHgwz4DS91565r3ad5
	drNlWljvikp18zUoRueDB9fL+AKoUrGFOxYSOmDKs2HTjO6+ntgmHGviCqb0DT02DcCpXPWQxq/
	+n3c1VC7fRm3E7Ql0aGy/FQe8loxi/1wES4rYhoIurua3mxr4A7l2AQ1qhkpoDwwRwonUW2G61w
	YllmW7anLkKyO8g6XcQ2gOG7NkRFBX7ivAG3uZpNPqXLrd3x4QCedY2jqaXeazhuQxlIs7DnXis
	DIqvsIIZBVrunFvLZQfah98d/YhAxarFebofQ5NfKvS3GbZ2JOjGpmfiwV6l4j+MUg88cofsYrE
	Y43cz61TaAsZmxprIge0OqUONNmsVbAYqoHi74GJ6GjPhhSl5HLj747w1UObF+9ySdnzNtzhvam
	IY0Z9ml1GFJPeS/GV+1QBUA9NpvhwGrlzY9nm5NNrR4lDVIo79NEQdJC+seaAE0tv2yBZzHhDCO
	cj7ekDUATcOYUaHuv997LmP9qQLZwyBU22FB/Kj7gK+/GhzeMCwYP39Xqi/0qBqzSqBAyEhBbvX
	r6FeN
X-Received: by 2002:a05:6000:4812:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4d4e5406c4fmr12694977f8f.19.1796633121328;
        Mon, 07 Dec 2026 00:45:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm24055748f8f.39.2026.12.07.00.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:45:20 -0800 (PST)
Message-ID: <15c38605-d152-42a4-a909-727591ff871c@linaro.org>
Date: Mon, 7 Dec 2026 09:45:20 +0100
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
Subject: Re: [PATCH v3 09/19] ASoC: qcom: lpass: add support for optional WSA
 interface
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-9-8384ef0ac751@linaro.org>
 <sashiko-outbox-250234@kernel.org>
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
In-Reply-To: <sashiko-outbox-250234@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 17:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ASoC: qcom: lpass: race between lpass_platform_wsaif_irq() and
>    close()
> - [Medium] ASoC: qcom: lpass: missing wsa_lpaif_map regcache sync on
>    suspend/resume
> - [Low] ASoC: qcom: lpass: missing regmap name in
>    lpass_wsa_regmap_config
> - [Low] ASoC: qcom: lpass: lpass_platform_wsa_hardware duplicates rxtx
>    struct
> --
> 
> commit be7127fbdf093a9c69f87b524efb6d872b0f934c
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: add support for optional WSA interface
> 
> This commit adds optional WSA LPAIF regmap, DMA control, IRQ, and PCM
> platform support for the Qualcomm LPASS codec DMA driver.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index 3089107442231..db7a0752edb2f 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -984,6 +1076,16 @@ static struct regmap_config lpass_va_regmap_config = {
>>   	.cache_type = REGCACHE_FLAT,
>>   };
>>   
>> +static struct regmap_config lpass_wsa_regmap_config = {
>> +	.reg_bits = 32,
>> +	.reg_stride = 4,
>> +	.val_bits = 32,
>> +	.writeable_reg = lpass_wsa_regmap_writeable,
>> +	.readable_reg = lpass_wsa_regmap_readable,
>> +	.volatile_reg = lpass_wsa_regmap_volatile,
>> +	.cache_type = REGCACHE_FLAT,
>> +};
> 
> [Severity: Low]
> Should lpass_wsa_regmap_config set .name (for example "lpass_wsa"), like
> lpass_cpu_regmap_config and lpass_hdmi_regmap_config do?
> 
> Because drvdata->wsa_lpaif_map is registered on the same platform device as
> the earlier unnamed drvdata->rxtx_lpaif_map, regmap_debugfs_init() collides
> on the bare device name and fails with -EEXIST, leaving the WSA regmap
> unexposed in debugfs when CONFIG_DEBUG_FS is enabled.

Good catch will add

> 
> [ ... ]
> 
>> @@ -1143,6 +1254,18 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   		if (IS_ERR(drvdata->va_lpaif_map))
>>   			return PTR_ERR(drvdata->va_lpaif_map);
>>   
>> +		if (drvdata->wsa_enable) {
>> +			lpass_wsa_regmap_config.max_register = LPAIF_CDC_WSA_WRDMAPER_REG(variant,
>> +						variant->wsa_wrdma_channels +
>> +						variant->wsa_wrdma_channel_start,
>> +						LPASS_CDC_DMA_WSA_TX0);
>> +
>> +			drvdata->wsa_lpaif_map = devm_regmap_init_mmio(dev, drvdata->wsa_lpaif,
>> +								       &lpass_wsa_regmap_config);
>> +			if (IS_ERR(drvdata->wsa_lpaif_map))
>> +				return PTR_ERR(drvdata->wsa_lpaif_map);
>> +		}
> 
> [Severity: Medium]
> Does drvdata->wsa_lpaif_map need to be handled in
> lpass_platform_pcmops_suspend() and lpass_platform_pcmops_resume() alongside
> lpaif_map and hdmiif_map?
> 
> lpass_wsa_regmap_config uses REGCACHE_FLAT and lpass_platform_wsa_hardware
> advertises SNDRV_PCM_INFO_RESUME, so resuming a suspended stream runs
> TRIGGER_RESUME without re-running prepare().  If the WSA LPAIF loses state
> across suspend, DMA base, buffer, and period registers are never restored.
> 
> For a stream left in PREPARED state across suspend, the unsynced flat cache
> can also return a stale cached dmactl->enable value and cause
> regmap_fields_write() to skip writing to hardware.

WSA is a CDC like VA and RXTX, today it's handled the same way.

> 
>> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
>> index 7dfcae4e6fdaa..902c13c6f2e66 100644
>> --- a/sound/soc/qcom/lpass-platform.c
>> +++ b/sound/soc/qcom/lpass-platform.c
>> @@ -97,6 +97,30 @@ static const struct snd_pcm_hardware lpass_platform_va_hardware = {
>>   	.fifo_size		=	0,
>>   };
>>   
>> +static const struct snd_pcm_hardware lpass_platform_wsa_hardware = {
>> +	.info			=	SNDRV_PCM_INFO_MMAP |
>> +					SNDRV_PCM_INFO_MMAP_VALID |
>> +					SNDRV_PCM_INFO_INTERLEAVED |
>> +					SNDRV_PCM_INFO_PAUSE |
>> +					SNDRV_PCM_INFO_RESUME,
>> +	.formats		=	SNDRV_PCM_FMTBIT_S16 |
>> +					SNDRV_PCM_FMTBIT_S24 |
>> +					SNDRV_PCM_FMTBIT_S32,
>> +	.rates			=	SNDRV_PCM_RATE_8000_192000,
>> +	.rate_min		=	8000,
>> +	.rate_max		=	192000,
>> +	.channels_min		=	1,
>> +	.channels_max		=	8,
>> +	.buffer_bytes_max	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE,
>> +	.period_bytes_max	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
>> +						LPASS_PLATFORM_PERIODS,
>> +	.period_bytes_min	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
>> +						LPASS_PLATFORM_PERIODS,
>> +	.periods_min		=	LPASS_PLATFORM_PERIODS,
>> +	.periods_max		=	LPASS_PLATFORM_PERIODS,
>> +	.fifo_size		=	0,
>> +};
> 
> [Severity: Low]
> Can WSA reuse lpass_platform_rxtx_hardware directly instead of duplicating
> it?  Every field in lpass_platform_wsa_hardware is identical to
> lpass_platform_rxtx_hardware, including the LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE
> buffer and period sizes.

No you made me use a specific WSA entry

> 
> [ ... ]
> 
>> @@ -1117,6 +1235,35 @@ static irqreturn_t lpass_platform_vaif_irq(int irq, void *data)
>>   	return IRQ_HANDLED;
>>   }
>>   
>> +static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
>> +{
>> +	struct lpass_data *drvdata = data;
>> +	const struct lpass_variant *v = drvdata->variant;
>> +	unsigned int irqs;
>> +	irqreturn_t rv;
>> +	int chan;
>> +
>> +	rv = regmap_read(drvdata->wsa_lpaif_map,
>> +			 LPAIF_WSA_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
>> +	if (rv) {
>> +		pr_err("error reading from wsa irqstat reg: %d\n", rv);
>> +		return IRQ_NONE;
>> +	}
>> +
>> +	/* Handle per channel interrupts */
>> +	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
>> +		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->wsa_substream[chan]) {
>> +			rv = lpass_dma_interrupt_handler(
>> +						drvdata->wsa_substream[chan],
>> +						drvdata, chan, irqs);
>> +			if (rv != IRQ_HANDLED)
>> +				return rv;
>> +		}
>> +	}
>> +
>> +	return IRQ_HANDLED;
>> +}
> 
> [Severity: High]
> Can lpass_platform_wsaif_irq() race with lpass_platform_pcmops_close() and
> cause a use-after-free of substream->runtime?
> 
> lpass_platform_pcmops_trigger(STOP) only masks the interrupt, and neither
> lpass_platform_pcmops_close() nor a .sync_stop callback calls
> synchronize_irq(drvdata->wsaif_irq) before snd_pcm_detach_substream() frees
> runtime:
> 
> CPU0                                    CPU1
> lpass_platform_wsaif_irq()              snd_pcm_release_substream()
>    load drvdata->wsa_substream[chan]       lpass_platform_pcmops_trigger(STOP)
>                                            lpass_platform_pcmops_close()
>                                              drvdata->wsa_substream[ch] = NULL
>                                            snd_pcm_detach_substream()
>                                              kfree(runtime)
>    lpass_dma_interrupt_handler(...)
>      snd_pcm_period_elapsed(substream)
>        ... dereference runtime           <-- use-after-free
> 
> In addition, drvdata->wsa_substream[chan] is read twice without locking or
> READ_ONCE(), so clearing it between the check and the call can pass NULL to
> lpass_dma_interrupt_handler() and trigger a NULL pointer dereference in
> hardirq context.
> 
> Calling synchronize_irq(drvdata->wsaif_irq) after clearing the slot in
> lpass_platform_pcmops_close() (or implementing .sync_stop) and loading the
> substream pointer once with READ_ONCE() would close both windows.
> 

This is a global driver issue which is also present for VA and RTXT, this needs
to be fixed in a separate patchset.

Neil


