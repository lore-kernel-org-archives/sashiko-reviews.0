Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633206;
	b=JTB047isIbiTlQw/Pi3Jt+aKhTb7o3sA4wTPj5MNkdqRDGxUZxLA8zjhDn/1N61710Dy
	 F4HOmtJ36aDj0Il0xt9uCFX8yHVJYuoY2XOGbreugUswOY2YSM3p2Zyq2tXxkH4/sZt1d
	 nie2JQQnZQJTX8Vu/bl5vzrAnUEOM0E/bcUBW+sNTaMcJqDsd27Z+/Z6EUzWIaiGFHTeO
	 R8zpvgR3EXAk5fBN82a87cZki/xB4/8It4lLsSq1dpZOz8YZ0UJTN6CymlpUlaaK1kMlN
	 wufCmP8IRGGwThwbE6l6b7aYKyZ6ar4Y8ZD4ofFn+a4nHPogtnRS0dzd5t8AIQYU5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
	b=oQo87v8uqEEQ4t7RFcJwqZKB8L5YMufqmWJEwMy2iiTTd/bwB0AMzIDCea4HyU8w7udw
	 DKKy5kdOh0oafp07KWa1j4TahF1JQ2EeS4A0D3Prdj2h//LijyBewVTIE1mqN8nhanXID
	 l8Y9IBXUlwEe5kOZS6mqOnLUTlntV9B4uV/g3buDw63kM1k9kxFv7ipEFhXIx55RgEnmL
	 WkuvXq3RFlAX/EoHb6i2S7j/xXa3IxptrWZiIWH9PhSMZS2Zu95RYJMQkTquKq8m1SWeB
	 DjqsBHdMRDajG7XGDzomiUVGnc39YIu4m8NdR5W8U3UmOaYVyPhfn+1qbmKYoD0g6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWkKvg5Q;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED5F606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWkKvg5Q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so21393525e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633205; x=1797238005; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=YWkKvg5QQ6frwexg7KESjlgm5TBGBLV9qn6WZao2UuBRWPFKBjzk5JTQUuM9b47I9D
         SWwZP1/RGfHYe4vbHUvNP1kAgk2dtN+K1qWIpwopYf97FqUGDax5s6LtoyQFvmQ2O4yD
         KHQq+MySbTpXhpw/Ed5yBwCCrUcCnVrwaB/mOMT54XB40A4PcH+D3dhlsKDYFQp3jmyu
         z/kegnyDZbZyO3NgxL2gPVqRP/6wPyKHth+wP7DQQORej8RRWDRRIvKTllvLF2sDOB2h
         ZA7WVV0buvkpFq0HhzcafLt5483SZmnQHKafhCDDW+yyajjwelxVi1yLIuk/MDW+gl4x
         I6Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633205; x=1797238005;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=nslZNW4+gr24pcPEjj/Q+6ZQqIM7wQixhsIQ0ZXuYnZu1+Vychg37ndQb/lX90uoUB
         MsujLAyHcnic3UnrnVkPHjBLSDJNhp7fJDBUKnyE7rKojW5CpdEO7PzMDRkhntzQ7U0U
         zChAgMCJuHDcP7XHW3Rvs9ZpwrAYL8pOJBmB3amMPj5nSzY4fl5G8ZTjRF7Ds3Sfjibg
         VLw6H6pyGHi1bf7C9ilUPj6c97NbuMQIFOVP3QGNZkUqmtRmIqdfntJrdbSxDY5pmmWx
         3eDRCyRRd4gNkJLecbCRR1dAWqzXBdxflI3YtH5ya7GR5hYl9Lo7Vz4rAR9LaDlY5KNx
         0Gkw==
X-Gm-Message-State: APuU4Z+swVMcuD7ta4HZ738tOfCWmSa0dz/YpIduYi4XZ/KqKOlPz/NA
	kkBQWrrJ/KJCEVvLxJ/I9D9VGflt7UWDTjDap46l5gmhMtZifYrD7R0+2BB/RknVEGGBeGWv63D
	EjFCXPwM=
X-Gm-Gg: AZFdTZfNNswa+n9i06SHnFeUzQf2eRH9e79TJ0K5q4v42iiaQ53p3oTyynGeCHikT5y
	JRcjrg7AnEuegcTHUUABGnRq4ITj/TaaPZvfWzOnX+YdUnnmqgI5Kqze2VX5iPVVAN0etRRov9D
	TbDnXlTa74xOYC7qVcCZyaHE75lXy24nHQLtpun6/QTrB63g8KJZ13K4oM4xQ6lZ082GnaN5Zj6
	WB8UkuP42XD/3mTrKPdf5qR2FXpJS640WzpV+TbSRYWExH/lg9XLplQcUjF/bOeccJA0IaS1yjX
	KiY3Smge+fmTCXn0gBeeaqVX94xNGhiJGRi7kX3JKQ1iGCq3jwN3/xaCed25eHR/6RWUHPQ+kEm
	EQ2BjvIqCQw44zEOd7ZXEbsbM1Qx0tlNcV7xPxN+AGU+nt+uZMIguEPTG5OTlTP6LzU8sd8lWlp
	kHQbLCiHdNvzEbc9peW8+qXmBEA1Azg5Ter2TfXqDlU12WnGgrYiGFuU0fGerpj2rG3gSwVEBOg
	FnBFu0TA52OrPfMjd8OwV7pbFQt52X6StAL79SUEglHyewcpdRRAzWdesA66Ux0zr45ZTZBHD0m
	OUrXa2zbUtmDnia5l9DAwAp+O75OLcAT55JQmSIG+dr16mMzJer/2+rNF8QduK4mhOAyZ6+ePSC
	ViNEB
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr186378865e9.5.1796633204690;
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm124391895e9.3.2026.12.07.00.46.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Message-ID: <441a371e-9ed6-4684-b9a8-5fa13a6d622d@linaro.org>
Date: Mon, 7 Dec 2026 09:46:43 +0100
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
Subject: Re: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
 <sashiko-outbox-250264@kernel.org>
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
In-Reply-To: <sashiko-outbox-250264@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: qcom: lpass: duplicate MI2S DAI ID switch in
>    is_lpm_mi2s_port()
> --
> 
> commit 7c76ec9c8122717240b213ce7bf7296a867709a0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
> 
> This commit adds an lpm_type field to struct lpaif_mi2s_desc, stores it per
> MI2S port in struct lpass_data during probe, and adds the is_lpm_mi2s_port()
> helper.
> 
>> diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
>> index 70d64bf3f0737..71f1274dfa892 100644
>> --- a/sound/soc/qcom/lpass.h
>> +++ b/sound/soc/qcom/lpass.h
> 
> [ ... ]
> 
>> @@ -261,6 +269,19 @@ struct lpass_data {
>>   	struct lpass_sstream_ctl *sstream_ctl;
>>   };
>>   
>> +static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
>> +{
>> +	unsigned int port_id;
>> +
>> +	switch (dai_id) {
>> +	case MI2S_PRIMARY ... MI2S_QUINARY:
>> +	case MI2S_SENARY ... MI2S_SEPTENARY:
>> +		port_id = mi2s_port_id(dai_id);
>> +		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
>> +	}
>> +	return false;
>> +}
> 
> [Severity: Low]
> Can is_lpm_mi2s_port() reuse is_mi2s_port_id(dai_id) instead of duplicating
> the MI2S DAI ID switch cases?
> 
> sound/soc/qcom/lpass.h already defines is_mi2s_port_id(int dai_id) with the
> same MI2S_PRIMARY..MI2S_QUINARY and MI2S_SENARY..MI2S_SEPTENARY ranges, so
> calling it avoids keeping two copies of those ranges in sync.  Taking int
> dai_id would also match is_mi2s_port_id() and mi2s_port_id().
> 

It will make the code harder to read and maintain
