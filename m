Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633778;
	b=nwxl1Kaepvg4+osHkmOV3859uHmqA8eXy/4wXHOyLjXdkpQ5/YH/8gcMMDOTDkuyal/2
	 du0mgDwaTUk1H4DtNVn/tgkrZENYAFMQuVZJHcH9ILwFGk8pSm9B7hnLlK8cx+vbRsy9M
	 gL4s38aMFdWByiDFy4KLW5WLR814od8YD7Svph0eqOwEyx2Y9IEgjUwmR7VxfpvhH2fzX
	 ADevTNOf9tLr2tTw1JK1GdDOHVooBOoXn5bbo2IJiHWyBWOCZ5AABj1DxvOqDDzeTg6/U
	 GUI1NXde8OsRBgfTojZTC7sxNbw/73LatxM91blBA5Kpaw28iF68qLZzBBz9K6mTZAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
	b=1t0TC8JmBlnKSpLW/MBm9bHP2M3gLeO6cN2vw+Pu/ua/4KIpSB2UZmftrfgs8kNrFx6I
	 pM0reETyJ4KMueYmLYL8w8tr6cqwPU8/LWWoq/pkBBWTyqhCUHHlc7SS916tJjZOmNtNQ
	 FwV9+h6hTo7ehVsknJvlCby4uLF/wpklYACqdsatAXA+NE/wl/qYR/yANZqVI97uqyov1
	 E39Dug+E3A5N2vASUK4ubsFVEPzrh6ehA4TbXKzHkTGWqmuc9Dl0+KsitnSZqsjJJ8VW3
	 rsVJWNbOQNT48XNSnhPcvvjzfXGY+5AZgdqtkocqdZDJdBn/iH61EZ3Q2b4C6mAhRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uRrmaqc7;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E148606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uRrmaqc7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2453017f8f.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633776; x=1797238576; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=uRrmaqc7+KPm2wgwOFTuix+L8mNVrV18HmRkFZegg52EZnigQ/w61D6nZiCi4KoBmp
         5N0/+SwmBLC6m8VZHUn1HNUkcMxoMzTYH8u7hbzydBYBYbsK7rPHnRhjufCNsAfDN5ky
         boGW06I9T5wwl5fPs7MbrNosLRiiE+bz040ExPWGpcSrV7II1kaeOd51jBmvgV0CbY78
         LWJppZAQWkk5+qGxO8xyrpvWbuDSlKfygdyS+amaFPBubI65fcR9qURjhltcsVb0KsjH
         yGPngBp0Y+ow6Gy9gyGN2Rear/vbX2IITx/up9mYPdT7gw/VZJZlWU9bvt+8meUHHe8n
         woOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633776; x=1797238576;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=StiN0TnU2FKyqCsxvaayo4DsoXThh4CB+MNX1qKnwCfs7/CCrZy9FMXafuGvoB0zJV
         ppZrgohuCRnKNbnBUs1bEJ/NHX72lBGxOaXf1FQUwumCU82f1HNr1wx23FY/cU4lrcak
         J21IiNUmNjvKd0Qy4lm17qhoytM+H3hZXPp0m2cY6zfT20qVYndBMVjok4Lqlik4HAr7
         DSOv0Eo28Ro2YVHm/CSWAQj5pkdmOf1kiJrsUchMqux1tcecgJvGFOCpEkSNDXjQHQEr
         aozvNN77Z/IKoGCjKwBLPgxx+OwGK0XEZBBNbm43EeRbFVIREtUcL6RWlkY3HJ+xtFNa
         MvpQ==
X-Gm-Message-State: AB4q+uEAW43svQV46POB7k+rdclyKKPU7WN5v+BApv/h41DkCBuKWf4p
	dBZf6gsRF1U3R9BwxiVkHSBfn2DCgjdxPhRED10cgJz5S0WHwi7eW28LCTYM3bdXIsLFmpb41wt
	Wn+zGpU8=
X-Gm-Gg: AZFdTZcLKTGxcHmJ7mUPS0l8XnwVXrq6il+cNJXUwuDh6EMDP9zz6zWUhMYyGmsqWZ6
	x8lK7Msn47VL7RV5Rz5Xbj4EEO2u/OqJXQuamLPGa4qnBTShW4gm6B00HlC7vFrNg+NvDPSmJZY
	TBERupHhNq1a9WG2cFoL07N3fpQJuJYay3mCVTkIhRx2UWQrcDfDxjYKt30FpRNx7H6HRHVXrXb
	ZYGvK0bsx+jOPXc+nHCcb2OX2OXcTsiHnxNLOq4/Vi1td5Tn19H8ZaXKpZYeND/Xo5MMRNDkI/N
	brPPS0rNoZX41DUwy2OOlrhWGdMTdZhF9sVbhKN4Uw2Y/5KJCF7ap7dbNW4fJ+EJ4b6PcJ5h72k
	B8v/Zyzf7fxqdsER/YzPvgbeUdADYvYhr5jeDjdyCHieKjexxTYhCbAR2EtiOLnxtOmDrcjfKns
	1POq6KxCLLD4gBWnMWTtILP02lHrX8ghG4OzRygfjvq+N9Ar7IolNprrDP9HUKtD3KIYwAHiLdr
	SBn456rDPlW5aERbm04HnrlX3ctRrfQdC/I/LI7gpjB/ZpGU8bwr6yNjT4MpDhACbCKf+L+VG6C
	sdTWKkFwDkq2UpLiJqm7VTXwOp2qPW+0VU20KBG+/g0GmIqlCLvj3yxMQ6k03QM9BQ4vot0HqVc
	bPhyH
X-Received: by 2002:a05:6000:384:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4d1ead4fa89mr18450692f8f.35.1796633775879;
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm23548079f8f.51.2026.12.07.00.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Message-ID: <240fd06f-8b27-41b4-a0b9-10f78a5c8700@linaro.org>
Date: Mon, 7 Dec 2026 09:56:15 +0100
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
Subject: Re: [PATCH v3 13/19] ASoC: qcom: lpass: support mapping I2S ports to
 multiple LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
 <sashiko-outbox-250270@kernel.org>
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
In-Reply-To: <sashiko-outbox-250270@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: lpass: unconditional RXTX/VA mapping conflicts with
>    MI2S LPAIFs
> --
> 
> commit 1fdcb9a0baa93e845c8500569ac8ec46f6dbb9c0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
> 
> This commit adds an optional mi2s_desc layout table to struct lpass_variant
> so MI2S ports can be mapped across multiple LPAIF instances, probing only
> the LPAIFs that have a port described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index b4620fc99e264..902ad65545108 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1340,11 +1369,25 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   		drvdata->va_cdc_dma_lpm_buf = res->start;
>>   	}
>>   
>> -	drvdata->num_lpaif = 1;
>> +	if (variant->mi2s_desc) {
>> +		if (variant->num_mi2s_desc > LPASS_MAX_LPAIF)
>> +			return -EINVAL;
>> +
>> +		drvdata->num_lpaif = variant->num_mi2s_desc;
>>   
>> -	ret = lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
>> -	if (ret)
>> -		return ret;
>> +		for (i = 0; i < variant->num_mi2s_desc; i++) {
>> +			ret = lpass_cpu_init_lpaif(pdev, i,
>> +						   variant->mi2s_desc[i].reg_name);
>> +			if (ret)
>> +				return ret;
>> +		}
>> +	} else {
> 
> [Severity: High]
> Can lpass_cpu_init_lpaif() fail with -EBUSY when DT combines a Codec DMA
> port on one LPAIF with an MI2S port on another?

This is the whole point, for every LPAIF it's either MI2S _or_ VA/WCD/WSA,
they share the same pins so they are physically exclusive.

> 
> In of_lpass_cpu_parse_dai_data(), any RXTX, VA, or WSA Codec DMA child node
> sets codec_dma_enable, while only WSA has its own enable flag (wsa_enable).
> Earlier in asoc_qcom_lpass_cpu_platform_probe(), codec_dma_enable claims
> both lpass-rxtx-lpaif and lpass-va-lpaif unconditionally.
> 
> If a board uses Codec DMA on one LPAIF (such as RXTX or WSA) alongside an
> MI2S port on lpass-va-lpaif (or lpass-rxtx-lpaif), lpass_cpu_init_lpaif()
> requests the same MMIO region a second time and fails probe with -EBUSY.
> 
> asoc_qcom_lpass_platform_register() hits the same -EBUSY conflict on IRQ
> registration, because the codec_dma_enable block unconditionally requests
> both lpass-irq-rxtxif and lpass-irq-vaif without IRQF_SHARED after
> lpass_platform_init_lpaif() has requested the MI2S LPAIF IRQ.
> 
> Gating RXTX and VA LPAIF MMIO, regmap, IRQ, and dmactl initialization on
> per-interface enable flags like wsa_enable would avoid both conflicts.
> 

