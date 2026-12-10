Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919323;
	b=k1ibByY+VuAbraszEQyY1fOHA4iZ4A99gUK4nbL5puI7xqnD7PjkT/xbZ98AUSbXWSFA
	 afuWMB1ZVSToHmEDBZSNxvfwovJQ2O7JEN4NrszYDlxxz6hl1gbHq61/9GZg6VaDO6aPC
	 uhD/vOSjSV4yGk9xT05QRHqgvc6v5zv+JF6jj3+Rsta501hwk0EsyxIPhqFs7/4BIn2ZB
	 Qs2dcN2IGMv8cdqHiNFkxnHIyo1v4AFT68JkLRa3hxzP+x0DO/tSOurYaBgaewtAI03t2
	 e0x0GZb0SqSL5Gn0T/mleEebwHFn5bF15VK7tScZII7BNFkpxqyiRMb5P7mDq9y6t0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
	b=ZrDyZ3kMqNWO6GTKnYjFdZQCGSC8yjlm0oa5ftbaea7zY1+xmSdnCti9iy0Yhbn9ky4r
	 uTISBR65oEf03Cy+meutw89yUd0Hmy+pG0KOBL9fm59wX9Qc6UnMvske2LGXD9d4eYPoM
	 DJO9HFiHa7I+dkLVIy+A94dityLYIfOORMtObTprrZlIUWbTl1gWm47+JTakzOnUIvALL
	 r80kCvMZH5oKi0//neoqlD97gJofT+ZjL7/e5fkC/LGmCk61reElAOKbzHeTuC2KGaEtW
	 u+hRJnaIed215EYAwt9w1dlGD1VcZYORNU8g8Gxt0iJYx+SktcpaJwI4TY2dhXWCgTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DwbzhmFH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648E8606A327
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DwbzhmFH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so19453825e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919321; x=1797524121; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=DwbzhmFHYRtkLCzu40e3duovidVB2QiXRiL0RE7sHSZPQ10qhCPMJLdFy4nuhZrCpt
         YBMXAX643y6y/lnasGAF/h9rHy6Ga9/n2Px6KDHQfvl4xENf39WEXB8vpeyOXbu1gZy3
         +p/xeGF0b+b/OTU45I/ykvWU6TPFFEoaM7DETEvcMBQgZR9h4erTgimkwmT0zWDzQAAM
         KhnE3Q0aXDaWt5Frq2+6Hp3dOFMddPctiWe6K1QFG0AM7gum8NWVKQ3jyIwEAvxPWCCk
         CAF0tEdCc4ryz7xs86h8QZ5R+CXxx5FIBdksJTpKmbSl9EzdKhjoedSrW0Q/Xv8oog8R
         k2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919321; x=1797524121;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=R/c4FS8+PbwWp6PNtLd2ycJiZ+CkWvN/mC4ej7tu0pXGfv0OBX840jhDndLiJqY09+
         YwsOU7PAuMKItE/Xyr2LnN4azFSBUDjnk5y8yVreiIxr1AHPV2uReBeXQik7WTRjrpY9
         Deuk7G5zBxIfm4du6CmECwTsef1NEm8aJ9sz+hv2wfpLY2le4f5KJtRCzQMqndmSE8wz
         Do2Ve45U11NdHqqkx6hLFBTWL/XsoguX12glRxuxaOkDSNYyH5/YSojy2mw0Z3UOV4CT
         5MSIXasVMZowZ6gjybtSeIsxU+wBycOGJV7rF6weXmaeF+TfEWDLpzM2hd3lzzTx4WKn
         JFmw==
X-Gm-Message-State: APuU4Z/cwN2dn/LlMMA1qczftDCQkjNNKnUjeupuQb+L77EXtAuQ2SF1
	CvelW0cIZgaQBv8CZazkFrCze1smW3LgtgjDoo56fDRP39ZoZIggWHeZJYJgVEfczFeeHCZjK9I
	pwbSw
X-Gm-Gg: AZFdTZfqzHi1cfY3t9AmhbQ+5s2h+qe1U5R4U1s53tepUrlV+EuM+G8QXR6Ry9uvnex
	pLAH1J+FoEU8csmYz4onVhOJGbPeJeuoYLgKUdW9vpjCrSFwJBTGDPXRWQueWFpY0BsUIc0CGbE
	nhtzRkxhABtyhdR1nuhlOOmmDGM1BEmbzPUMCdQ+iyTl9tm5p6KYHsdCsVA5iaa74nm9u4Gpnwn
	x44bBcecFlw1aLCXHxG3hXfneg0y9JIMgYypTKCW3PSgecw5PqtCMnajN4fZMxUeYgf60Y6D8ts
	RKOY9kIQoRBDteB6PAtB+HWo+9tZxCvB3AxrzfojljJEvPYfNNoS/uKIBunb3qPjF03XLcOWbGe
	pWLGe6mFcR2LLYhI9cgkaNMNd5B9mzwqB9kY09Y0xaLOMWO9H+JJechN4dWqaWDg1Zq3j6YBQA/
	MdhzcsMeWGq7P6fTp2PqdwRPbwOhn6Ya/lPcBrKUOJOQyec/h7OUHpArEtJUtWHyqf55dPjcF/H
	pg6N1BR3re6x96kPawG9nzan+l3OEyKMVxTWFEWTyybpn91CtLddMcLu7auLlBvoR4vM1f/pnjg
	ijlATTKTNFQZMXxXRYrYb+7TVNoM+E46etnx5wMN0kjEljJOKaPp5RDP/N3G5WysG19TEJgHcV9
	+ldORiIgnCQ==
X-Received: by 2002:a05:600c:83c7:b0:4bc:1ec2:10a3 with SMTP id 5b1f17b1804b1-4bc1ec21176mr34753085e9.14.1796919320568;
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a905444sm41058595e9.0.2026.12.10.08.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Message-ID: <90f3977a-e7c5-47d4-ae2b-83dd3f169f58@linaro.org>
Date: Thu, 10 Dec 2026 17:15:19 +0100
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
Subject: Re: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on exit
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
 <sashiko-outbox-261385@kernel.org>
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
In-Reply-To: <sashiko-outbox-261385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: qcom_snd_wcd_jack_cleanup() calls undefined helper
> --
> 
> commit 28278701ae8d0e5e74a20ff8237e6ae2d4766a5f
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
> 
> This commit adds qcom_snd_wcd_jack_cleanup() to detach the WCD headset
> jack and reset jack_setup, and calls it from sc8280xp_snd_exit() for
> links using WCD jack setup.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index 9116297429ec3..5a4c4dd1cb1cc 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
>> @@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   }
>>   EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
>>
>> +void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
>> +{
>> +	if (qcom_snd_is_wcd_jack_link(rtd))
>> +		qcom_snd_headset_jack_cleanup(rtd);
>> +
>> +	*jack_setup = false;
>> +}
>> +EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
> 
> [Severity: High]
> Is qcom_snd_is_wcd_jack_link() defined anywhere?
> 
> It is neither declared nor defined in the tree, which breaks the build
> whenever CONFIG_SND_SOC_QCOM_COMMON is enabled.  The link matching logic
> is still open-coded in qcom_snd_wcd_jack_setup() and can be factored out
> into a shared helper.
> 

Exact, a change is missing in the previous patch.

Will fix

Neil
