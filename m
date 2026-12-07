Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633975;
	b=sA2FyZT3UpdQUiyh6QCIubFXvX2H22/qrRPgJjr2Pbj3trBc3kLi81c8IcGeTE1Hczbb
	 F759VkWGaUqojPE98o2HgXcbqJvGOSKkoNrkcfeMyTaznMJGrDxYc4kdSJ3a+KSFON/qd
	 55nkFPJOttct9B6k5NcPVC3MIRjjvuILt8e0h3FG5MSg3s1NwRk3Ixs4Jm63VEKCIQei7
	 3z0IKNvtmnoa5iCUbA2ffRG7y4F5KEGb1gSwcHib094FqmVqfQDMzclqITpoUU/+ZIf1b
	 Z0aiozdGHfaRVcwVQYOXq3K7ijQcLJqIFmSywBcQoJcoJhVLQ6xVcQqXaRUPQIc4TSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gNzGRiTieCoGcv6VsqCaxM+lvVldhgEr33limlVavkA=;
	b=2z17UN2V9xiNgo/8bZ2zX2aGVXNFVu5kmKy5rs19ZxgNcu44QfETe2qDvG4syn+1xkeu
	 YqAfN9OX4YV7xsnTt9Lvahj6vQvdVPTlPjEu6OkkTdfbjU+Zznf+UCW1DKVCKeheqJebI
	 zAT/YneC87q9a3zAHp431IBtZGVmFUh8MdJNbFutSHgWsAtcOJTd/lXHLu8Xxxoei5h7e
	 Xcbdt1HGNo9JKXrM6i73cEHj9SN1MLGd0bsyXTpsFJxUEFiJEZh5B/nXfBNds0sMjhvP6
	 lGmp/rdqAzZSor4rELizW15YyEeRJRvVrhy0bkAgglUMvk+K95yfGsqlC221Rw8syoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPnLRHBA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D202E606A33E
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D202E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPnLRHBA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2591454f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633973; x=1797238773; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNzGRiTieCoGcv6VsqCaxM+lvVldhgEr33limlVavkA=;
        b=PPnLRHBAt5GPqBxZ2F6unKNBG34k9mKM2Rp9M8bhSQFPbA+4g17FtayZT+Pkt1+ZOd
         RWCehzWMTluYa1aSfcfrjVR65Ua80TVApQidvXvpd03gu2bHVDjWq2edtrU7FkK8082O
         egap4mGSCVaA0RGRZ7SHMMXXjdX0qwAdoKQTuPzxNvMP/8uMZxqMpv00rgxP/R99+g18
         dIy9c0XG4KXJUBxQTxGd8CKb6XLGHXM+CVCE1+0UGT20s7J27yffm2UbmnDyiRBLckOK
         O4qQe4VjoLpHU+aRPbi4+3NFJzHwEWNm+ov/x+SdgTpCHBdttUHaIrJldAdA5U5rfrgI
         mSuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633973; x=1797238773;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNzGRiTieCoGcv6VsqCaxM+lvVldhgEr33limlVavkA=;
        b=1ZMRxN4o0ceEEbbMHwT4I1JGoKxxM6OY8qHPC8OakJPU1ANJGPVxavbbXvqSoUfz2J
         u5lARBe6JymbnumdqvOL+lrE6pbATb4FJkbea29pLJ3qkyA7tRCDrIjjULFetWR/GTlc
         hqPAyBDEVU5hNjP3aPYt/dLChPeJe/8NfwCNNQjO+pGkNXSoZTKNOjkpbGU9gU9eIQyI
         roYZjwAFPsbuyOQaxc715oKJHQA/u1eNZCMn93/lorFwZ5OiPJJfK1Esruu6zXFmycEC
         n5KNFKJ3NNv/ZTOuGisXK7MkNSDH3KtUII9J4zOKSt8oO786b6A626qInjaBaYGy6Pn/
         mw/Q==
X-Gm-Message-State: AB4q+uFjmtGmQ/CmYtNaTvnRkc15CaswlSjUvW20wJ2wjxo4TbkjR9sJ
	J+YMGw0j+yIxkl0P1guIKcpUGEACbVwkGittwCxGA3eYdmfSRMIvONvC+lE9AaezoWc/NLpQlvy
	uCwZt/pc=
X-Gm-Gg: AZFdTZeEf4QIfDyq/BRssPpY9R+6Ki4xh/FIC5OUpj0NQWdRelaAbUgbcKwbBEP3b9q
	S1y7unnOB1DgaEkTD03HMxse0HBRnGUnEiVYVR6deJYRIGYZieozVT/CNkq45AC2IqPC/GbwxH/
	1t5mygcxzOjRZQHPtHDO9kVgitkYoy6OuDx3N/E7euaz3THVK1F8XPYFSMlQkrBmqqITGpskEHf
	2FCMBmOUp+FaT5rLG8u2wpSgsUF8XVACJYbn4xoeQkJZD3sWE3P09DTkWULnumk3zDTzABOAqFr
	mhcXGqd89hj+AazEuUnx649SpMaLdOUGx8MjY1ct47V54EPeqJUBa1bVRLnjIYo5mv/UUMOUUec
	9Foi/VMObjnhqP0GCY+Nc882RZ22XpmIS5z4Zl6+NlIYCSam5ADa5EjRN+tqRuw/w3SoEyMRFHv
	PpJkuTFR1KLKR2OAtsGxji22xtKNZM/ZGpa/PSF65C52RQHoQcJbBArAOvfkf+XzJ+P55uFjxzx
	hdLEsjxWzjuJK+NkzdqakN6oZq6/uiJS++U6t1VBLo6DcNFnHBreLCZSfc1w5c1IsOKV5uN8JPa
	o9x64psFGINoNUt8XeWIRuvmJ2kUm8ZYbgqeUNg3BSpbvdI0Ya5Ri2BatcfPqLUfcVrMaSxt4uj
	x7JBH
X-Received: by 2002:adf:e012:0:10b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4d1e974d949mr14275689f8f.21.1796633973024;
        Mon, 07 Dec 2026 00:59:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm23253067f8f.35.2026.12.07.00.59.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:59:32 -0800 (PST)
Message-ID: <a2f6076e-e344-45a7-b9ba-5dcdff3eaa65@linaro.org>
Date: Mon, 7 Dec 2026 09:59:32 +0100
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
Subject: Re: [PATCH v3 15/19] ASoC: qcom: lpass: allocate LPM buffer memory to
 DAIs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-15-8384ef0ac751@linaro.org>
 <sashiko-outbox-250324@kernel.org>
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
In-Reply-To: <sashiko-outbox-250324@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:33, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] ASoC: qcom: lpass: invalid free_pages_exact() on memremap() LPM
>    MI2S buffer
> - [High] ASoC: qcom: lpass: sub-page LPM mmap truncation on 16K/64K page
>    kernels
> - [High] ASoC: qcom: lpass: ungated VA/RXTX LPAIF claims collide with
>    MI2S
> - [Medium] ASoC: qcom: lpass: integer underflow in
>    lpass_platform_allocate_lpm()
> - [Medium] ASoC: qcom: lpass: unchecked memremap() in LPM MI2S buffer
>    preallocation
> - [Medium] ASoC: qcom: lpass: unallocated LPM MI2S/VA ports alias LPM
>    offset 0
> --
> 
> commit 71c551f2b5aa91ab705a2ec65862eb114db212ae
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: allocate LPM buffer memory to DAIs
> 
> This commit dynamically allocates LPM buffer slices across Codec DMA and
> LPM-backed MI2S ports instead of using static offsets, and wires LPM MI2S
> streams to preallocate, copy, and mmap their DMA buffers in LPM memory.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index a83507c2cd557..8b005a87d4088 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
>> @@ -1169,6 +1169,8 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
>>   			data->codec_dma_enable = 1;
>>   			if (is_wsa_cdc_dma_port(id))
>>   				data->wsa_enable = 1;
>> +			else if (!is_rxtx_cdc_dma_port(id))
>> +				data->va_enable = 1;
>>   		} else if (is_mi2s_port_id(id)) {
>>   			unsigned int port_id = mi2s_port_id(id);
> 
> [Severity: High]
> Should va_enable also gate the VA LPAIF MMIO and IRQ setup, along with a
> matching rxtx_enable flag for the RXTX LPAIF?

Yes

> 
> Under drvdata->codec_dma_enable, asoc_qcom_lpass_cpu_platform_probe() still
> unconditionally calls devm_platform_ioremap_resource_byname() for both
> "lpass-rxtx-lpaif" and "lpass-va-lpaif", and
> asoc_qcom_lpass_platform_register() unconditionally requests
> "lpass-irq-rxtxif" and "lpass-irq-vaif" without IRQF_SHARED.
> 
> When a board enables Codec DMA on one LPAIF alongside an MI2S port on
> lpass-va-lpaif or lpass-rxtx-lpaif, lpass_cpu_init_lpaif() and
> lpass_platform_init_lpaif() request the same MMIO region and non-shared IRQ
> a second time, failing probe with -EBUSY.  Without rxtx_enable,
> lpass_platform_allocate_lpm() also unconditionally deducts 16 KiB of RXTX
> LPM even when only VA or WSA Codec DMA is enabled.
> 
> [ ... ]
> 
>> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
>> index 5f6fc6063f3a8..d8726e1c52e62 100644
>> --- a/sound/soc/qcom/lpass-platform.c
>> +++ b/sound/soc/qcom/lpass-platform.c
> 
> [ ... ]
> 
>> @@ -1038,9 +1070,10 @@ static int lpass_platform_pcmops_mmap(struct snd_soc_component *component,
>>   {
>>   	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
>>   	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
>> +	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
>>   	unsigned int dai_id = cpu_dai->driver->id;
>>   
>> -	if (is_cdc_dma_port(dai_id))
>> +	if (is_cdc_dma_port(dai_id) || is_lpm_mi2s_port(drvdata, dai_id))
>>   		return lpass_platform_cdc_dma_mmap(substream, vma);
>>   
>>   	return snd_pcm_lib_default_mmap(substream, vma);
> 
> [Severity: High]
> Does routing LPM MI2S streams to lpass_platform_cdc_dma_mmap() break mmap()
> and expose adjacent memory on 16 KiB or 64 KiB page kernels?
> 
> lpass_platform_prealloc_lpm_mi2s_buffer() places 8 KiB playback and capture
> buffers back-to-back at 0x2000 spacing, and lpass_platform_allocate_lpm()
> places VA-LPM MI2S buffers after a 12 KiB VA Codec DMA buffer.

No, VA memory will either be used for VA _or_ MI2S, never both.

> 
> Because lpass_platform_cdc_dma_mmap() shifts (runtime->dma_addr + offset)
> right by PAGE_SHIFT without checking PAGE_ALIGNED(runtime->dma_addr) or
> runtime->dma_bytes >= PAGE_SIZE, the sub-page offset is truncated on 16 KiB
> or 64 KiB page ARM64 kernels: mmap() on capture maps the playback buffer
> instead, and snd_pcm_mmap_data() rounds dma_bytes up to PAGE_SIZE, letting
> unprivileged audio userspace map adjacent LPM streams or MMIO space outside
> the LPM resource.
> 
> [ ... ]
> 
>> @@ -1289,6 +1322,41 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
>>   	return IRQ_HANDLED;
>>   }
>>   
>> +static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *component,
>> +						    struct snd_pcm *pcm, int dai_id)
>> +{
>> +	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
>> +	unsigned int port_id = mi2s_port_id(dai_id);
>> +	struct snd_pcm_substream *substream;
>> +	struct snd_dma_buffer *buf;
>> +	u32 addr;
>> +	int dir;
>> +
>> +	if (drvdata->mi2s_lpm[port_id] == LPASS_VA_CDC_LPM)
>> +		addr = drvdata->va_cdc_dma_lpm_buf;
>> +	else
>> +		addr = drvdata->rxtx_cdc_dma_lpm_buf;
>> +	addr += drvdata->mi2s_lpm_offset[port_id];
>> +
>> +	/* Playback and capture buffers are allocated one after the other */
>> +	for (dir = SNDRV_PCM_STREAM_PLAYBACK; dir <= SNDRV_PCM_STREAM_CAPTURE; dir++) {
>> +		substream = pcm->streams[dir].substream;
>> +		if (!substream)
>> +			continue;
>> +
>> +		buf = &substream->dma_buffer;
>> +		buf->dev.dev = pcm->card->dev;
>> +		buf->dev.type = SNDRV_DMA_TYPE_CONTINUOUS;
>> +		buf->private_data = NULL;
>> +		buf->bytes = lpass_platform_lpm_mi2s_hardware.buffer_bytes_max;
>> +		buf->addr = addr + dir * LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
>> +		buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes,
>> +							      MEMREMAP_WC);
> 
> [Severity: High]
> Will PCM teardown pass this memremap() address to free_pages_exact()?
> 
> lpass_component_driver has no .pcm_free callback to call memunmap() and
> clear buf->area.  On driver unbind or card registration rollback,
> snd_pcm_free() -> snd_pcm_lib_preallocate_free_for_all() -> do_free_pages()
> sees a non-NULL dmab->area with SNDRV_DMA_TYPE_CONTINUOUS, hits WARN_ON in
> decrease_allocated_size(), and calls snd_dma_continuous_free() ->
> free_pages_exact() on the ioremap_wc() pointer, corrupting the page
> allocator or crashing while leaking the mapping.

Pre-existing issue

> 
>> +	}
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can memremap() return NULL here and cause a NULL pointer dereference in
> lpass_platform_copy()?
> 
> lpass_platform_prealloc_lpm_mi2s_buffer() ignores a NULL return from
> memremap() and returns 0 with substream->dma_buffer.area left NULL.
> Because lpass_component_driver sets .copy = lpass_platform_copy,
> pcm_sanity_check() allows a NULL runtime->dma_area through to
> lpass_platform_copy(), which dereferences it on PCM read/write.  If capture
> memremap() fails after playback succeeds, the playback mapping also needs
> memunmap() and clearing to NULL before returning -ENOMEM.

Pre-existing issue

> 
> [ ... ]
> 
>> @@ -1460,6 +1531,66 @@ static const struct snd_soc_component_driver lpass_component_driver = {
>>   
>>   };
>>   
>> +static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
>> +{
>> +	u32 rxtx_cdc_dma_lpm_remain = drvdata->rxtx_cdc_dma_lpm_size;
>> +	u32 va_cdc_dma_lpm_remain = drvdata->va_cdc_dma_lpm_size;
>> +	u32 rxtx_cdc_dma_lpm_offset = 0;
>> +	u32 va_cdc_dma_lpm_offset = 0;
>> +	int port_id;
>> +
>> +	if (drvdata->codec_dma_enable) {
>> +		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
>> +		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
>> +		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
>> +
>> +		if (drvdata->va_enable) {
>> +			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
>> +			va_cdc_dma_lpm_offset += LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
>> +			va_cdc_dma_lpm_remain -= LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
>> +		}
>> +
>> +		if (drvdata->wsa_enable) {
>> +			drvdata->wsa_lpm_offset = rxtx_cdc_dma_lpm_offset;
>> +			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
>> +			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
>> +		}
>> +	}
> 
> [Severity: Medium]
> What happens if an LPM resource is smaller than the enabled codec DMA
> reservations?
> 
> Because rxtx_cdc_dma_lpm_remain and va_cdc_dma_lpm_remain are unsigned u32
> counters and are decremented without checking remaining capacity first, an
> undersized DT resource underflows near U32_MAX instead of returning
> -EINVAL.  That defeats the MI2S bounds checks below and hands out physical
> addresses past the end of the LPM SRAM resource.

This will never happen

> 
>> +
>> +	if (!drvdata->mi2s_lpm_enable)
>> +		return 0;
>> +
>> +	for (port_id = 0; port_id < LPASS_MAX_MI2S_PORTS; port_id++) {
>> +		if (!test_bit(port_id, &drvdata->lpaif_port_enable))
>> +			continue;
> 
> [Severity: Medium]
> Can an MI2S port without a DT child node end up aliasing LPM offset 0?
> 
> lpass_cpu_init_lpaif() initializes an entire multi-port LPAIF whenever any
> one of its ports is set in lpaif_port_enable,
> asoc_qcom_lpass_cpu_platform_probe() populates mi2s_lpaif[port_id] and
> mi2s_lpm[port_id] for all MI2S DAIs, and lpass_cpu_daiops_probe() only
> checks lpaif->drvdata.
> 
> Because lpass_platform_allocate_lpm() skips ports not in lpaif_port_enable,
> mi2s_lpm_offset[port_id] remains 0, so
> lpass_platform_prealloc_lpm_mi2s_buffer() maps that sibling port on top of
> the DAI allocated at offset 0.  The same aliasing happens if
> LPASS_CDC_DMA_VA_TX0 is linked with va_enable == 0 alongside an
> LPASS_VA_CDC_LPM MI2S port.
> 

To get any MI2S you need at least one MI2S subnode.
