Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501024;
	b=p4t21JuB7bArll5NTHkIKsRD7voqQfKswnzncPhd3jzLX8Lc1tVjJZVsDOkrdfQUMGJh
	 XIdG2ahVbvYDmQRTuf/HKTj+wNByeW+61oGI0/xlfPqWcIbm73K4wp6orDEfe10uNcTaD
	 6waxEQA8EsKvoA1WoQmmNjXZRnB3SS4N8kpgTDkVhSr0o6qqXpEYzRmjjADYsb7AT0QFT
	 irGDCf1/QsaGNW0M3M+MYL1IFFV2iiQhTmWgSXLeBFu5qANThaf33eBJGEMR36yTWFlgm
	 2YRx5pF7ZxQubTWKFwgpnohys4sr1Ha522ee0wg5HtkHkd02EjkcAlypJl+x9VCQj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
	b=Q06SGVCnepTpzcn0IkKVquq0fG9KoIASrs9vyw8LFGHX9k3Kv3k+Npx2qDklZHDt+opt
	 6hGga9zcOHBChoDPYOzQ8aqEt1rNJIG+BsFca5J+5H+uF4stvSUM09t3hr7qhMQwhqfgl
	 6H36hIYQyfOf+06mt5fh4Rg+s0pVivE378/Z/nOCeZpUfyDpyN4n+ShWaNqU38sGr3aux
	 artpcd9+68MorqMa7RgfzVlC2ZsUnHdFiOjDo636SROWFPAwglAKG/rQDPsUIks/IlkfY
	 ym+Rl4DTprOC/naeP+IqwFRdmRYCc9NVf5E/aAeS4ut5erHFx4d6MIBzOIin8OiEo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XFV5nRhp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4B8606A331
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4B8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XFV5nRhp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2991915e9.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501022; x=1798105822; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=XFV5nRhplS9Ynm5bWgS6TK3aXXqV6Y9i8X+d/BjT6BK2tt3s1sw0/omW2NOaMS4ska
         hhOFqESjD/J1fPABWJHUiRXceepqR0vlDWVEHOmf/frtiipAvzHHNnYxU185ouzIzLFa
         8FaC3x760P7x8O2xdIsftXRZTSR0O4XxWqcDfOlHimXzgMwNJ5m8EHwzP5EuGNTl1wPD
         hy8/jPEILllxvVNZktRkVKyzkkwKCQOgu8IZ55vpUBcOCEobw1MW9xABMiKXuAAsApf0
         W+n2f8ltc5BUtIcHUsJmYEGyx7SvT8BuHvbuatEyjD/ZaMhNyyGFimBczC5dqiXg2CX7
         QKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501022; x=1798105822;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=BtyWhRwJcU5xdtjmLXpaUmSxvm63C68/G3R61OmaT4VAVU7n/yVCfWGPWGOMmKyqEs
         y8hqBDC0qTpLX7vCPbOBrHZnVxlqwWTp4OvX90Y86PNiLDyXsAAtItjhcpnArU0jKhxE
         5u5668fDO6tgI9QqTHlvpnruygrAMmPczPlU86d8ACnlK60M9fT/spJdpAF0mkJTAKWt
         Y2hsbSHAJqD8Bj31tCPg10L20UT0fH75xelI1f8tSLRiQq7aGjQt3VDflwnvVLx5lOaw
         hkAPexi/hXJ742IT0FKJm80EBWlXKPkn4IKaJ0QDMegM1ZI6DKROB2jtsTiL8/DxJS6R
         GU7w==
X-Gm-Message-State: AB4q+uHBz0H8U8v4lxHTvfxceEl7iym5xR+IzzOT6r+NoFSaCQhtWNAz
	lq9fli8W6SftJUv/QSVu7Gy5umx7ulFSCr/VDudTsu8V9oWLJm06hGn5IWqVTfcBpTOM3BD0Dv5
	s3D0O
X-Gm-Gg: AZFdTZcPl+csVKP0Npbn2j+U3h6ipPIjo0aXamm2Md7oPmS2htsDoRzxY0sXZdfxh9I
	k66VTa/QdmCzGPqv+l7LNZaVJi+96qD3pC7/it/CtLE6DrdilgqeUkbdVItAiIg3pbZenNTdn+R
	k5LD4Aeg5LXZC/hLiSO/K5QnKglDYgyWu37J0fAG2sd0ffkpGDejv5peW8plyr2BmzEVq2P2geg
	XCA4sX+mCbfSeeTY0KbS+Pw78KbbM9LKuKvhkM19ZFx6TJ77uSTErQYrHpf7unD31R5aXHWk4Rz
	SwizMfWrf8pkVGjO3w9yGWRztKX1+1xeE9r3Wmn3rDGzlKHJZO3/xGxCmtz+3DpKgssD24vrRPK
	xFM6Uv6okBDFYxBw+mknN9jx9oEQVU2L1aPTlJqUMLgh4szqxRahsRFMXcr2e6SUXGTTE45h0h+
	in1/gWhuHWuzHKu6MsvprPdsQtHjW6au5p1pCH59ZQcvXAQpJUHfT41R+/sgpHsMT82isV41dZP
	mX24V4W4Dt8dJ1rEiLguCnd4KVbAFLo+0i8M22lBx0tMErAbFLZWPlRqkFilEyFN0vL2ULhgYCi
	cvQ81aitPuphuheAVyB5yhA1Al/oO63qlDlJkOMLiQ70uA5rybcsWceLRvSi5GG/Vc9YV5niKtZ
	PTh7y9FvTdID6vN72yn/0nCNFcZyUB5fLz2V7/SUGzfN2NA/RxLI=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr22402205e9.26.1797501022004;
        Thu, 17 Dec 2026 01:50:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm188715165e9.5.2026.12.17.01.50.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:21 -0800 (PST)
Message-ID: <a0b096f1-255a-46b1-880d-36596b0f6070@linaro.org>
Date: Thu, 17 Dec 2026 10:50:21 +0100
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
Subject: Re: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
 <sashiko-outbox-274896@kernel.org>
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
In-Reply-To: <sashiko-outbox-274896@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: lpass: missing probe guard for unenabled CDC DMA
>    DAIs
> --
> 
> commit 1396e6037c09538ce159794be3455ef3b987e605
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
> 
> This commit adds an rxtx_enable flag and only maps registers, requests
> interrupts, allocates dmactl fields, and reserves LPM buffers for the RXTX
> and VA LPAIFs when one of their DAIs is described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index a68ca4d4d63c7..a49ffdbca0b9a 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   	of_lpass_cpu_parse_dai_data(dev, drvdata);
>>   
>>   	if (drvdata->codec_dma_enable) {
>> -		drvdata->rxtx_lpaif =
>> +		if (drvdata->rxtx_enable) {
>> +			drvdata->rxtx_lpaif =
>>   				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
>> -		if (IS_ERR(drvdata->rxtx_lpaif))
>> -			return PTR_ERR(drvdata->rxtx_lpaif);
>> +			if (IS_ERR(drvdata->rxtx_lpaif))
>> +				return PTR_ERR(drvdata->rxtx_lpaif);
>> +		}
>>   
>> -		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> -		if (IS_ERR(drvdata->va_lpaif))
>> -			return PTR_ERR(drvdata->va_lpaif);
>> +		if (drvdata->va_enable) {
>> +			drvdata->va_lpaif =
>> +				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> +			if (IS_ERR(drvdata->va_lpaif))
>> +				return PTR_ERR(drvdata->va_lpaif);
>> +		}
> 
> [Severity: Medium]
> Does asoc_qcom_lpass_cdc_dma_dai_ops need a .probe callback to reject
> unenabled RXTX, VA, and WSA DAIs?
> 
> asoc_qcom_lpass_cpu_platform_probe() still registers every codec DMA DAI in
> variant->dai_driver, even when rxtx_enable or va_enable is unset and its
> regmap, dmactl fields, and LPM offset are left uninitialized.  Unlike MI2S
> with lpass_cpu_daiops_probe(), CDC DMA has no probe or open guard.
> 
> If a machine driver references a codec DMA DAI omitted from the lpass DT
> child nodes, lpass_platform_prealloc_cdc_dma_buffer() runs memremap() at
> LPM offset 0 (aliasing another LPM user or physical address 0), and PCM
> open succeeds with NULL regmap and dmactl pointers.
> 
> At this commit, lpass_cdc_dma_daiops_hw_params() fails with -EINVAL.  After
> commit "ASoC: qcom: lpass-platform: restore the codec DMA registers on
> resume", the hw_params error path calls lpass_platform_pcmops_hw_free() and
> hits a NULL pointer dereference on dmactl->enable.
> 
> Adding a .probe callback to asoc_qcom_lpass_cdc_dma_dai_ops that checks
> rxtx_enable, va_enable, and wsa_enable would reject unenabled DAIs cleanly.
> 

No, the configuration in DT is supposed to be correct
