Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633151;
	b=TW0ppP9t/wZuT+Js1dypZQhYIl6g5b9zmw/wXr4YKYjLZYxImR6nu5kXgkineBp3ifmw
	 ez28BLI+wUIfNhyyacymeDVadxgdQa6yvHC5wpuoTxq6q93bi/h/IyLpCay74XgZhYF4G
	 CN5bWMNDYj5Rsb9a9J23TBnXf6REMTSJ6weUD4mi8TmY0DT+oKod/acgD9Kfz1mv6U8Ho
	 ctQ3xMijtG7dPkEzTp5e5iv1jnLeNOJhzMRFw7MLbo1Fke4s5fuj9gkXBggKJ25/uuF4p
	 Js8bcySeTj9KWN5iCRYTU2A27i0Y1GBo68iaKctywVkIZ287QDiGkwkCqfmf5hD5WJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
	b=3vaqRiSjd/MRkIqeUK7iNlwd0PMyWOZssE/P5Gj1dn2dvXQFdyNES/NGUKQhEe6nRXzi
	 95hyhtNBJl/19TLD2qMBfqOKhfjVgN+VnfBpbqmozU1kVE0tTGUuF9eWhNzHCznjT4Ddc
	 K1csDlZAPq0Vf1uKxjsf3rNR56bk0wmI+5UtaYF5Z9EjJbvZNi4UpfyuO4FzRd1ZIEWox
	 vKtl57FiJKBCLXRlOd6Bj58UFS2boiXjc99UJkhZ0NcDLIMQKHY+luZlVVwVVKI3Sjlze
	 PhzGYcADtIyXD1HRqBaVZLK7YrIlr/4RRDfpXJ+UCkwyvGCRkpzzr6Z8Uc49Bp5MT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xp6sVizL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53092606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53092606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xp6sVizL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2579979f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633150; x=1797237950; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=xp6sVizL5T37f4wyjOkVKgfUSq+3TCaYSjpPUoePdLyLGI4XRMbSkDjmLCRrFe6ve7
         DbiCVpFnu+bZKfm15M5Cbs2xszjvlzM1HS1+vUdoEh5G33Q41+3bYA4kMB+2/g7WfajG
         D6Evem7z1UtSAx2rcNkE4ooyefueL3JUOo8ZcccX9x4hBFDU2We4TghR/+hDIG05jfNK
         U9UYWw5+dz39/2ZEQNPK7pN+9sU9KOnuFl9HGHEx90yzyhcf7MwUcqhXIzW70Uh+NFyh
         0M6mgHFbOdjamv+tnd3or2Uttx5cC+5i5xpmOlN8BBj8jCnPKlu3s4xH9E+hHhNUa2xK
         n9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633150; x=1797237950;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=UMt86MwIpleTu4lcr6ES10ckNwr8lgGCUzYEPs0m6RM+4y5YKvOd1bTkQj/gE6IL23
         gsvWeeiqsTowIEuQ6b6O+r2lesISJg9MDrG5lGR/RwIqgP9WrvwEdaxU+9DGmxD9v+If
         +gYjUzJo5Qj0pSj/4889+rhRWeeBQHyBFld74vu56fqQxng2XYu3DRkSTi1d/Vh1XcUy
         taJ3YGA3Ly3+M85TitNpBT85A2s74OK01BmXEl3iDdw6bqcEoFjypwNV/S9HkmbOX096
         OXyDvlpC8OiVReRU2UjDHe9VNqK5d243HgW6CLGb8OgrTYJdZpHfYP2e8nkQSr8wRI70
         Y0kQ==
X-Gm-Message-State: APuU4Z/YO7MuocqPZ4UUealCfVPbHDFyUZvMbMNyfoNenE2gtSC9pU6V
	bxRZ7m9lun0fLMzAinKAVb0Sunff+16N3oNJe5acwLH4l9VIYMC7CCfT8c5PXc/hczX+kIcaFdA
	COdLnNgE=
X-Gm-Gg: AZFdTZcBXUEeU/FSjFLwCX7f7aa+UWzPzFabDpqpaFeAwQkPn7Aa1JgddfI54j5vKmn
	nkiOqkm29ntrWfS1ZWOQU6QJ3gfvt+NCyZulqGGlSD7fJ4Kue8/32Wvcr7uTgBk9/JV57+WaSxb
	h43BhyKABjj3ADZCeX3EaMI5oK907dDaVlEVuMqRbgeomRmxhLfRbU2IvTkYlM9SmZXWF5mi6h4
	TGeCE97XfPRa/jCzIWfSa3tkpVHcjwxS/7Txg0oAwnlaOVJb+8JjOSrA8rN+l5g4BxdHS9zMHaP
	Dt7zozdVR+REQQ0WdbhfQJLwvcEJyLBePXs51nRzTyD7oV1PPyHdiLb94fj5KyvNC+wN7YD9S03
	xH5ixGjnO8oxWljUOzY5hOG1RArx2Dh4xftohNse8BtLcyIXnJTvXWIUcN7pWgOzvmSn6KDxnX8
	pARcp6qZilCsvgqMTCSe2p96tXt2mgrnWdKaVU19shDZNUdrRs3tuFtJRduFEyPYW7xHGmwMwHp
	AxbHuRREvjXS0I1nbxWSvQRQRiuyyH9lH90W0Lma1H5LizJmUx3lRpjZ/SwId4skJ2bb9I5ReoV
	z4uw8xI2t3im/mrNdfySshCGS9bD6tdHi5vOOyC9wBFEaMKu8rOYq3y7gXqcOxAHJpk/+dpo8BB
	PloLdgR1qT65uQcbBfkpTt7fULoA=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr186072945e9.34.1796633149527;
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm262574075e9.3.2026.12.07.00.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Message-ID: <48c8a9bc-3fbf-415b-8187-cc94a515c448@linaro.org>
Date: Mon, 7 Dec 2026 09:45:48 +0100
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
Subject: Re: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
 <sashiko-outbox-250218@kernel.org>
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
In-Reply-To: <sashiko-outbox-250218@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 17:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: unchecked clk_prepare_enable() in
>    lpass_cdc_dma_daiops_startup()
> --
> 
> commit ff90ba0facc4134cb0b60ca59d61de202064760a
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
> 
> This commit adds WSA RX and TX codec DMA DAI cases to the LPASS codec DMA
> driver, wiring up their DMA control handles, interface mappings, and
> codec_mem1 clock handling.
> 
>> diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
>> index 2dc8c75c4bf08..d7f85a4f9d999 100644
>> --- a/sound/soc/qcom/lpass-cdc-dma.c
>> +++ b/sound/soc/qcom/lpass-cdc-dma.c
> 
> [ ... ]
> 
>> @@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
>>   		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
>>   		clk_prepare_enable(drvdata->va_mem0);
>>   		break;
>> +	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
>> +	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
>> +		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
>> +		clk_prepare_enable(drvdata->codec_mem1);
>> +		break;
>>   	default:
>>   		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
>>   		break;
> 
> [Severity: Medium]
> Should the return values of clk_set_rate() and clk_prepare_enable() on
> drvdata->codec_mem1 be checked and propagated here?
> 
> Because lpass_cdc_dma_daiops_startup() always returns 0,
> snd_soc_dai_startup() marks the DAI as started even if enabling the
> clock fails.  On close or open-path unwind,
> lpass_cdc_dma_daiops_shutdown() still calls clk_disable_unprepare().
> 
> That unmatched disable triggers clock refcount underflow warnings or
> prematurely gates drvdata->codec_mem1 while another WSA stream is
> active.
> 

This is global issue, this will be fixed in a separate patchset.
