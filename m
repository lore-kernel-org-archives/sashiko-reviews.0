Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500941;
	b=4YqBOrbzff9735kwQs7pCwbIDHjJBGuidlmSHYudbw59PhTY1PlNJygEUr8PEy1Ep4lw
	 Emp9+dA4n1xRAeskfdyHhhayhFLZasU9SXowLOKE/Yh2etrawHRtG95lgW7j05Ru11ton
	 n3E29XGrDmfpFZwsMK+VXUU9I6GnraMRapQyQNur8LsqntvCC9473+pimpqp4P8MUOCGG
	 dj5qlQuvtLKSWbRDWaNtRMjW8cABPWa4041rpVBwQBibmeBw23gU3iODdxJtVZr5K9ftN
	 LyIug/jMD176SRYl4UTd8+ALnpv/7XZuaPRQ9qdXt+L9mFv1AFdYp392WVOhpdExPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
	b=gQQ1abJQ+igVxZ0oK/OvlP6hU69IZIV2hffXNg3TJodNRJ6IzNzlSuKufcf3STQhdO4C
	 qS0kfIXVm9AMP/i4/DZG4fl+4TvGsBLk63YHdNXkTCc470hbS0W+/ma2bvkqvJ3xEN9gO
	 4oOUpwUeqPPTeHJ/i4O+ayCPX30anQhlB928QZ2SDBck8jh4TCtAoGhMdkwbifdKPxFiY
	 C666XO2ybtZjEvREnJ9QdyDrl+6rBICgzrt9WuBy/8Lwo+VBSaRAfGVsZ79D+xFiXCFNc
	 1lMebeVdZRgWVH8waViruJRvkpEPp4grU1Skfn/HHUbCNIZMmIIgYj5g3xTp5IhJ/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BYJkuMEu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C7F606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C7F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BYJkuMEu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd999df950so4254755e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500939; x=1798105739; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
        b=BYJkuMEuwp8awE95rVUS49BhhyHibI8HTYHXOXKzbtnL7a28/En7IwiiWs5XCkB12z
         w5xDNC3cl3zJHC9osfNF8yAj5WFIGtnn/7hfoViGthOcCNSEeNwkDs5A6t4FCpIBd7s8
         WkcykSXum9GWPCSbUkMvl+h1A321eWS4gesRRpOZIjM7/A5j51IHfJYM9Q64VYXLPR1P
         QKpoicUVgukRZfz2E67zF8JqC8J2ZU5YDAHIwe3q5wLxJoNUVnb09C2iKxoMc3qRoh2h
         N1kfPH1hy/K8FssT9HFXGmsAXtvwVRDLaFbrqx09dbsay3s5lVISlArsDc0F5J5N9adS
         Yv/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500939; x=1798105739;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
        b=qxyZM9ke/PPBMFfMUD3bBN2uCXhbvya+QQD6fo1Gd4mftl7o/ITDxa28tQ5Hou2/Y+
         4d9GFTPye3e0ywT8Vtfir7RMDxxfRGe8xPxGpjIYvSvAiiQ7reo0bsLjauZFjH8HlSBh
         QQktPvpVXw7SObXbAN+/9SXX8/1kD4u83aS8nRv+4ooexsBbcIlWWhdXXyn6YBQiQRHI
         6SMLCw2uDzWRUuAWBR1fu5MhaFg9bCEXqXEeJSO/kD14gw3O+FDkmjJEGK+qdHCzyw3l
         09MZJSQgHVb/C0FSNv96BeMHPSrxCCq7P6rDgbvO3bpo2ogkiz9drQyXqrmgsOrHC5Px
         OzVA==
X-Gm-Message-State: AB4q+uFdabJMIhFe6FB0f3klB0M2+N+jy25BUKevYfZWxr/q4eMhxm2x
	i5TkspOYnpb8+Yn2b9R0YIF0rHQQ7zHHj0ctWTHwaYHTt/GIp+QqHdwYKaNcVkF8ga6Hcfe7DeY
	IG2Im
X-Gm-Gg: AZFdTZdscaPsmY8T/rw9RUrtMIAyqoMuarukB6Mm0lOXNKIsLPlt1df82fjfyA8gi3y
	KByBJNxQR0iBG/6MunwzfvoMVTrLgLLMNcx5FHVT6a24NJycuQskT6s9n9ZfkX7IZgaa6z/EZk0
	YlnZlhdiH1GYlCuOZvtEBzkRMGI6xFo03sj6JnrIQirDP1AZqC9cETwQr4+GBAIjUA/f6nfpHbR
	qDnxToHaZGqxAYmTIJG2tsl5FQZUsapSxWLf33+fCjPvIu69BWE35HATrntvtdBWSP0/rmkCVHT
	YDax2cY1udtnvLjV9T5X9cF3Lht9NfvYj/Y6HXNxnaORv0xcpcuE66ui/UMfNNKfGOjRhTcZosF
	kR0NVRP42Ve5fNrG6Ah7avauXjj9dZ93c93sE+ZZcSjcky7w2KQgVzscRGG39f8hj4KgityhZ/v
	g/J9Fbe5WOMwQiAwLSzB6lhZaaIv/gCx3Ga8uYy+STSNkSLri+MNp71fw/jF9wnkXDRCCAbNU/L
	xHI4rpuwz5PZ/4AqX7PCW5CiWYnPDXaJrOdWO9WY2JOnLESNTP8RkLw7G7qfQTXsfBSIcvxTR2T
	xmWth74nmsXA0mJsJvjckE1hRxWuHdTvUfh4WSy4DDaX8DWAStmoa1BpWIUtahtDb2xMGKsGiOK
	+ztWl2qGbAUATWSChX0s0pD4OkG529A==
X-Received: by 2002:a05:600c:5247:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bd9e0ec4bamr22286395e9.32.1797500939082;
        Thu, 17 Dec 2026 01:48:59 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm230480085e9.7.2026.12.17.01.48.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:58 -0800 (PST)
Message-ID: <74a44ee4-428e-4316-88a9-78d3b3d3890e@linaro.org>
Date: Thu, 17 Dec 2026 10:48:58 +0100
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
Subject: Re: [PATCH v2 05/15] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-5-e7923adc2ccc@linaro.org>
 <sashiko-outbox-274895@kernel.org>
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
In-Reply-To: <sashiko-outbox-274895@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:33, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ASoC: qcom: common: omit qcom,lpass-cpu-apq8016 in lpass-cpu
>    match table
> - [Low] ASoC: qcom: duplicate lpass-cpu detection with hardcoded DT
>    compatible table
> --
> 
> commit 441042a11fcdcc681d89fbdf7ce1f567dad6924c
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: fix the lpass-cpu links handling
> 
> This commit adds qcom_snd_is_lpass_cpu_dai_link() to match the CPU DAI
> node compatible against known lpass-cpu compatibles, and uses it in
> sc8280xp_add_be_ops() to attach the lpass-cpu callbacks before the DSP
> backend condition.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index aafe12981cced..5d1cfb195dd0a 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
> 
> [ ... ]
> 
>> @@ -366,6 +367,26 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
>>   }
>>   EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
>>   
>> +/*
>> + * Match the lpass-cpu cpu dai node compatible instead of looking up the
>> + * lpass-cpu component, which can be unregistered at any time, to keep
>> + * the result stable for the card lifetime.
>> + */
>> +static const struct of_device_id qcom_snd_lpass_cpu_of_match[] __maybe_unused = {
>> +	{ .compatible = "qcom,lpass-cpu" },
>> +	{ .compatible = "qcom,apq8016-lpass-cpu" },
>> +	{ .compatible = "qcom,sc7180-lpass-cpu" },
>> +	{ .compatible = "qcom,sc7280-lpass-cpu" },
>> +	{ .compatible = "qcom,sm8650-lpass-cpu" },
>> +	{}
>> +};
> 
> [Severity: Low]
> Should qcom_snd_lpass_cpu_of_match[] also include "qcom,lpass-cpu-apq8016"?
> 
> lpass-apq8016.c still binds on that deprecated compatible in
> apq8016_lpass_cpu_device_id[] and probes through
> asoc_qcom_lpass_cpu_platform_probe().  Omitting it makes
> qcom_snd_is_lpass_cpu_dai_link() return false on legacy APQ8016 DTBs,
> disagreeing with qcom_snd_is_lpass_cpu_link().

It's deprecated and has it's own audio card that doesn't use soundwire,
so let's leave it alone.

> 
> [ ... ]
> 
>> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
>> index 2fdde4d2da37f..5287c0d57c2d8 100644
>> --- a/sound/soc/qcom/sc8280xp.c
>> +++ b/sound/soc/qcom/sc8280xp.c
>> @@ -676,6 +676,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
>>   	int i;
>>   
>>   	for_each_card_prelinks(card, i, link) {
>> +		/*
>> +		 * lpass-cpu links are plain CPU <-> codec links like the
>> +		 * Shikra QAIF ones, but their cpu dai ids overlap with the
>> +		 * DSP ones.
>> +		 */
>> +		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
>> +			link->init = sc8280xp_lpass_snd_init;
>> +			link->exit = sc8280xp_lpass_snd_exit;
>> +			link->ops = &sc8280xp_lpass_ops;
>> +			continue;
>> +		}
> 
> [Severity: Low]
> Is a second exported helper with a hardcoded compatible table needed here,
> when commit "ASoC: qcom: identify lpass-cpu links by their cpu dai
> component" already introduced qcom_snd_is_lpass_cpu_link()?

qcom_snd_is_lpass_cpu_link doesn't check the compatible but a driver name

> 
> Maintaining a separate compatible list in common.c means any omitted or
> future lpass-cpu compatible silently falls through to the DSP callbacks
> with overlapping DAI IDs.  In sc8280xp.c, sc8280xp_lpass_ops and
> sc8280xp_be_ops only differ in .hw_params, and ASoC only invokes
> be_hw_params_fixup for DPCM backends (link->no_pcm == 1).
> 
> Could sc8280xp_snd_init(), sc8280xp_snd_exit(), and
> sc8280xp_snd_hw_params() dispatch via qcom_snd_is_lpass_cpu_link(rtd)
> instead, avoiding the compatible table and the new exported symbol?
> 

No at the probe time the driver name may not be available, as reported on v1
