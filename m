Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633310;
	b=Frzvs2WuZ0k4lCBojHhjGSluv77gc1pAUIWT5xuLJdlm0ZLGQF3LeIQdBjjCaTpoBm9F
	 YxTHPFipIKGg+C27kOcttL9sHmw9aqlPPsdWwFVSuSZlROlpZI6d5c1CX1PHzsnqZ3F6A
	 Uenll+KwiwHDvlLjoS+VC3GyRAdFeh1sjnvpJ2x6NkPU/3apy51djabHXJ8Y0rzcRJFld
	 +h/lVMwrUrmBURypjadW8JK3lb8v7P0B9thMv2RLraoLnvYOMQe1ImfrUSgVGz0IvshQk
	 HYwaJAFRa3ghiwaIo4jwvqgtVAhkbxpJQvcd5wfNDmXK7IcP778aAvXKI2GoIizJmdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jTvSMe2WnMr+Wv8PAw58ZI5zcCqbXngUN8fXIi+Vhsk=;
	b=FtFNV0Newb6BFQK1LTmL5mXQ/7Uf/jGn75lrb9JXfXjrZqYB77yJhvqFSijKiXtKt5A7
	 9VdY3JMTn/M3wZVO1RV0nf5X+u59NF0bQ70bxcsxPdAyCOA8KjoPgBUqroLs5Zvm/bhsi
	 U/gURZT1aDAu1qScpw36iucWtIsB4P2xrnhiK8q0VY+jmunmxxQMXTuifxmMCA0+EBVhf
	 gCWG1+WSgxne3S6IYt1wXOgA7L69tlgxi2JfKvyfp2DzVyNA3EXKlC8FLiP1tfZDKH5Pa
	 j9usIc9qUkYkSy0JgFIg5kPaNLLMocja13SRAx+nXCouzPhzdzGm2IOpfH5P263dPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="CuL+/KZh";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB515606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB515606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CuL+/KZh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1760700f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633308; x=1797238108; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTvSMe2WnMr+Wv8PAw58ZI5zcCqbXngUN8fXIi+Vhsk=;
        b=CuL+/KZhcjqs2zMP7ehUn4nyo7v/oMHp+7Mvf+PNm3PvllFrnJMpbgfott63E4EWNM
         o7Li3MWpd2xPN5jSkdwzOCIafsvJ8/UiG0/Q/2WW8alvjHW0EX9/12Sbk8GqMvglT41B
         TDgnoY7/CPTwPd81rq/seuCV5I1U3xgVtnTlL0Dz4SXlDtkZPCPzA2ucwWTm6h9ij7Ul
         nREsUrR6S8Xxl4o0cJnlUk1A+MwoEv8FNyDZZzrUXmaiZAO5oPzk02bIrXvqvSQtBuYB
         wuOTgZoLlgeciGmD24k0rMe0DHD4HVZWh86a5CIqc33YBLj6uSP81RZCk9twr7tDrA9m
         JdPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633308; x=1797238108;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTvSMe2WnMr+Wv8PAw58ZI5zcCqbXngUN8fXIi+Vhsk=;
        b=BR/JlnLi2x0DbwD7fx0e7pF4c13NAoP2IRCARCKed4+0RQsLL1ul85HLJkpGoqN0Ij
         cP/hjcw45AZwX3VKr3txPWEVndaqabwdRvkmQ6dHDsXnWqhcbdNG7PXW4hcXUBdDjSzM
         PPt4lkebQNkxr0ff+0HHqo/9A+cBCYSxPtKOSDX1SoMuRfKLeFLb8USwpIlzIZzjV2zU
         qUWch8V2nmtzuwa5sYUG2lqTBaXljDwOwkCmW5sIsX5+71B+MLLcf1OLzOxOc9gxf2m3
         ufsRWmy+WEt9Xd4uf+c7CnwJidll93Z0XIp5UuVAnDk9Vpx0THpVp0kedYaY9yN11TfS
         4d5Q==
X-Gm-Message-State: AB4q+uGOTSWvUd5e69ijPg31Sfh/FExsnUzPZylNz80xGBn3QI2cXaxN
	XGpsfTyZjG8SHbIQ+zluxy872DMkSxy9Q8fSc1kmp/ibTJPZ+TIeFq/TLGaDh1dRffrt3IZWmOv
	nd/SUPwI=
X-Gm-Gg: AZFdTZeFlREoH8hUGhnTkLD063wjmbji1aYRL6W9hwJonVsEPoP/dLoTrq9poBvnIe+
	LWzIRQ38yGmFdX32aFT73i+vRwGpXK5k1ewGtSKuI8YG6EhRMgHqzpMRNVQbUWMZlHc1//2tFkB
	xCSU5KHU+4p5bjhqDydoh37hhQq7mNIC8dDq+A30EYKB1UUsfWZ+wEjMVmYsmks5JkNj5xMOW3B
	oCaW75SvnxQFVWK5Udb9ZAPSBunxaVkPes4J6MMXrmWnG9T2F9qtoQOfKSzHgxBLhiT2VCu8vRr
	jJIQTCs2aEpBMedmH5YmeolnrmIgITyLAjprdvAAX6lYHcGGbr/IYVQcuUAZ9NlVNjr58Go9cvE
	FCGoLABVzZcHvgVp4Fv1HnSTE8Sgy0z8AJsjI5hK/LSfvSYypnzovrZql8QPduiHCWp1s3fq3s+
	po/GC+l+qbZ2JELOpYjwGuNmdmBVEKK7PR2vb10wu2epKYhIQY/tdQ/ocIzr2TJ0gllyoym2jvk
	wdz4FXjZ8Yd2Xe3/uk+8CP//xtgqn0I5kZW/T7ueZ+oKBlxo/AWUsD8El51JZADL/wto5RMxsGC
	SkWWbYms6GwFm6XthCC+HBv0v4IWcUpoJA2G4aQfK0siKkO6mnpRU4uar2c5h6WsGVrrib5e3oa
	hsWlt8Q==
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr18636750f8f.7.1796633308109;
        Mon, 07 Dec 2026 00:48:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22279975f8f.15.2026.12.07.00.48.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:48:27 -0800 (PST)
Message-ID: <379aed9b-f6cc-4b66-ad54-257aaffccc09@linaro.org>
Date: Mon, 7 Dec 2026 09:48:26 +0100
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
Subject: Re: [PATCH v3 16/19] ASoC: qcom: lpass: enable the right codec_mem
 clock when usin LPM memory
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-16-8384ef0ac751@linaro.org>
 <sashiko-outbox-250318@kernel.org>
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
In-Reply-To: <sashiko-outbox-250318@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] ASoC: qcom: lpass: NULL from lpass_cdc_dma_mem_clk() leaves
>    LPM unclocked
> - [Medium] ASoC: qcom: lpass: u32 underflow in
>    lpass_platform_allocate_lpm()
> - [Medium] ASoC: qcom: lpass: CPU DAI ops read LPM offsets before
>    allocation
> - [Low] ASoC: qcom: lpass: duplicate CODEC_MEM_HZ_NORMAL macro in
>    lpass-cdc-dma.c
> --
> 
> commit 4b0fca2ecbda976a26705ce49717ef7e307a8203
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory
> 
> This commit adds lpass_cdc_dma_mem_clk() to select the codec_mem clock
> matching a DMA buffer's LPM offset, updates the codec DMA DAI ops to use
> it, and enables the LPM memory clock in the MI2S CPU DAI startup and
> shutdown paths for non-core LPAIF ports.
> 
>> diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
>> index d7f85a4f9d999..291c929360435 100644
>> --- a/sound/soc/qcom/lpass-cdc-dma.c
>> +++ b/sound/soc/qcom/lpass-cdc-dma.c
>> @@ -213,8 +215,9 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
>>   		break;
>>   	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
>>   	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
>> -		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
>> -		clk_prepare_enable(drvdata->codec_mem1);
>> +		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
>> +		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
>> +		clk_prepare_enable(mem_clk);
>>   		break;
> 
> [ ... ]
> 
>>   	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
>>   	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
>> -		clk_disable_unprepare(drvdata->codec_mem1);
>> +		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
>> +		clk_disable_unprepare(mem_clk);
>>   		break;
> 
> [Severity: Medium]
> Can lpass_cdc_dma_daiops_startup() and lpass_cpu_daiops_startup() read
> wsa_lpm_offset or mi2s_lpm_offset[] before lpass_platform_allocate_lpm()
> initializes them?
> 
> asoc_qcom_lpass_cpu_platform_probe() registers lpass_cpu_comp_driver before
> calling asoc_qcom_lpass_platform_register(), which is where
> lpass_platform_allocate_lpm() runs.  Because qcom_snd_parse_of() points
> link->platforms->of_node at the CPU node, a rebinding or concurrently
> probing machine driver can bind the card and expose PCM devices before the
> LPM offsets are assigned:
> 
> CPU0                                CPU1
> asoc_qcom_lpass_cpu_platform_probe()
>    devm_snd_soc_register_component()
>      snd_soc_card_rebind()
>        ... -> snd_card_register()
>                                      snd_pcm_open_substream()
>                                        lpass_cdc_dma_daiops_startup()
>                                          reads wsa_lpm_offset == 0
>                                          clk_prepare_enable(codec_mem0)
>    asoc_qcom_lpass_platform_register()
>      lpass_platform_allocate_lpm()
>        wsa_lpm_offset = 16384
>                                        ... -> lpass_cdc_dma_daiops_shutdown()
>                                          reads wsa_lpm_offset == 16384
>                                          clk_disable_unprepare(codec_mem1)
>                                          <-- wrong clock disabled
> 
> This leaks a prepare/enable reference on codec_mem0 and triggers CCF
> underflow warnings on codec_mem1 (or codec_mem2/codec_mem3 for MI2S ports).
> Allocating the LPM offsets before registering lpass_cpu_comp_driver would
> close this window.


This is a pre-existing issue, that needs to be fixed in a separate patchset.

> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index 8b005a87d4088..a68ca4d4d63c7 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
>> @@ -82,25 +82,57 @@ static int lpass_cpu_daiops_set_sysclk(struct snd_soc_dai *dai, int clk_id,
>>   	return ret;
>>   }
>>   
>> +/* LPM memory clock of the MI2S ports using a non-core LPAIF, NULL otherwise */
>> +static struct clk *lpass_cpu_mi2s_mem_clk(struct lpass_data *drvdata, unsigned int dai_id)
>> +{
>> +	unsigned int port_id = mi2s_port_id(dai_id);
>> +
>> +	if (!is_lpm_mi2s_port(drvdata, dai_id))
>> +		return NULL;
>> +
>> +	if (drvdata->mi2s_lpm[port_id] == LPASS_RXTX_CDC_LPM)
>> +		return lpass_cdc_dma_mem_clk(drvdata, drvdata->mi2s_lpm_offset[port_id]);
>> +
>> +	return drvdata->va_mem0;
>> +}
>> +
>>   static int lpass_cpu_daiops_startup(struct snd_pcm_substream *substream,
>>   		struct snd_soc_dai *dai)
>>   {
>>   	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
>>   	unsigned int port_id = mi2s_port_id(dai->driver->id);
>> +	struct clk *mem_clk = lpass_cpu_mi2s_mem_clk(drvdata, dai->driver->id);
>>   	int ret;
>>   
>> +	if (mem_clk) {
>> +		ret = clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
>> +		if (ret) {
>> +			dev_err(dai->dev, "error setting lpm mem clk rate: %d\n", ret);
>> +			return ret;
>> +		}
>> +		ret = clk_prepare_enable(mem_clk);
>> +		if (ret) {
>> +			dev_err(dai->dev, "error in enabling lpm mem clk: %d\n", ret);
>> +			return ret;
>> +		}
>> +	}
> 
> [Severity: Medium]
> Does lpass_cpu_daiops_startup() silently leave the LPM SRAM bank unclocked
> when lpass_cdc_dma_mem_clk() returns NULL?
> 
> of_lpass_cdc_dma_clks_parse() fetches codec_mem3 with
> devm_clk_get_optional(), and lpass_cdc_dma_mem_clk() returns NULL both when
> block 3 is assigned without codec_mem3 and for any offset >= 64 KiB.
> lpass_cpu_mi2s_mem_clk() conflates that NULL with non-LPM MI2S ports, so
> startup succeeds without enabling a clock; lpass_cdc_dma_daiops_startup()
> has the same issue because CCF helpers treat NULL as a no-op.
> 
> Subsequent CPU or DMA accesses to the unclocked LPM bank can fail silently
> or trigger a bus fault.  Returning an ERR_PTR for a missing LPM clock or
> validating that a backing clock exists in lpass_platform_allocate_lpm()
> would catch this cleanly.

This is a pre-existing issue, that needs to be fixed in a separate patchset.


> 
>> diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
>> index 3a37bf9926457..9e18606ef3b89 100644
>> --- a/sound/soc/qcom/lpass.h
>> +++ b/sound/soc/qcom/lpass.h
>> @@ -30,6 +30,8 @@
>>   #define LPASS_CDC_DMA_INTF_FOUR_CHANNEL		(0x0F)
>>   #define LPASS_CDC_DMA_INTF_SIX_CHANNEL		(0x3F)
>>   #define LPASS_CDC_DMA_INTF_EIGHT_CHANNEL	(0xFF)
>> +#define LPASS_CDC_DMA_LPM_MEM_BLK_SIZE (2 * 8 * 1024)
>> +#define LPASS_CODEC_MEM_HZ_NORMAL		153600000
> 
> [Severity: Low]
> This isn't a bug, but lpass-cdc-dma.c already includes lpass.h and still
> defines its own CODEC_MEM_HZ_NORMAL with the same 153600000 value.  Could
> lpass-cdc-dma.c drop the local macro and reuse LPASS_CODEC_MEM_HZ_NORMAL?

Good catch will do

> 
> [ ... ]
> 
>> @@ -292,6 +294,24 @@ static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai
>>   	return false;
>>   }
>>   
>> +static inline struct clk *lpass_cdc_dma_mem_clk(struct lpass_data *drvdata, u32 offset)
>> +{
>> +	unsigned int id = offset / LPASS_CDC_DMA_LPM_MEM_BLK_SIZE;
>> +
>> +	switch (id) {
>> +	case 0:
>> +		return drvdata->codec_mem0;
>> +	case 1:
>> +		return drvdata->codec_mem1;
>> +	case 2:
>> +		return drvdata->codec_mem2;
>> +	case 3:
>> +		return drvdata->codec_mem3;
>> +	default:
>> +		return NULL;
>> +	}
>> +}
> 
> [Severity: Medium]
> Can an undersized LPM region in DT cause u32 underflow in
> lpass_platform_allocate_lpm() and pass out-of-range offsets here?
> 
> sound/soc/qcom/lpass-platform.c:lpass_platform_allocate_lpm() {
> 	...
> 	if (drvdata->codec_dma_enable) {
> 		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
> 		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
> 		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
> 	...
> }
> 
> When the DT LPM region is smaller than the codec DMA allocations (for
> example, under 32 KiB for RXTX with WSA enabled), rxtx_cdc_dma_lpm_remain
> or va_cdc_dma_lpm_remain wraps around and bypasses the subsequent MI2S
> capacity checks.  That passes out-of-bounds physical addresses to memremap()
> and io_remap_pfn_range(), and feeds out-of-range offsets to
> lpass_cdc_dma_mem_clk().
> 
> Checking the remaining size before each codec DMA subtraction would prevent
> the underflow.
> 

Good catch will fix this

Neil
