Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590304;
	b=mdwehOLFThukK2qa+tkIO9U5Oh05oib7xwvPlyogYn8v7M3RPHk9sJHh3V3uUtNUOAtg
	 JTcn2zP5/9rAl829a7AU3TQBn56syr9GNbGlA2Cw9Yfif+gabQxjVKlevllCN1y1+efcu
	 0mGLnRDOJUnRYv2H8LBs6XvlBXrKCTs2XAIzQap0gpDToDYkpASv/3GtWdbGlTiGCUePx
	 Tc9JpCqcj/OjUV6ErHUa4Ladgetfe7rgRJPRPXx6b+8GwtfIS6Ts+A0jnQv84byGHa9wa
	 +BPoRLLdXmf1xPD3HhKYDx8874HiuCmCwr+7PAXSrLdCYL3pwi1dXx3mr0UwWyZDt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
	b=s2uK8an4ddY8lQLfLlhATajXWoR4na4U6OBJpFH7q0VV1vSqItxKli10FTgK7KDQv6BA
	 eZyAWGBZ6jKc31Czqiybicv5kZNYfGD+QwaWLRmi/YWTJcKBBhQki43t7YH7Qstyf3TmU
	 wimf/48zc5wzkf/mehCDi+AlrhBpPEAFu+daECReXhudqHxn9yWkXHsDVpNsps9M+DD/d
	 MdK4barwfYB1tl8MqgJEsu0eF9ie7jGPnnrL8ag1nPXmPQxlKDJ+MrmkUeM58j2xWzeSu
	 ruP2GGbyn8B/zgkv6kTpCyLuIss5kqvCEVXEJlAss1Wv+lE87vVbxPKz5VAHlCcDjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YLbYUQiD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674EA606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 10:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YLbYUQiD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15320225e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797590302; x=1798195102; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
        b=YLbYUQiDqtqSS4500ar7QnPTc3o7ldLTIZKxdWQrPo3/viz9JldH7nx3esnr0/hHXM
         ViI4pmAnXh54ZXOK754cYYWeW/bgxCUjlZ8+s+P+KGkq3waK0Jwsjk5E2DxG1lTpcMPr
         qjjisb8+qcoF3a3yYk8vhwkmLo6eO1X1WlRTskwSfRdqOUDHZmF3x3W+vwA3xD5oUSk3
         z/WLhPf7Ei6plhE3A/S1zxAskgTrSpXAUm4tTHZTe0EujO9OPe+phOKPIhF1V6CxXFfN
         3EnRibfVALQODMlmghKgftuPWs1KtawfFu4v1bh120C19h7NlnoV6daeal4gi0wiCg8e
         afFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590302; x=1798195102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
        b=EVTxz2oZZ1N/MqJX1AqJb2Uk/y2nnCeBqQHLpJvFFcaHEcUyfRzUYYWYib/vUDf3zO
         YGA1PShaeRHsn/3O3Kz3e8eOzuOr5sZQwMYl24UOFtl9dP8KWfOv34m8HO9QQI9RDkcS
         g7Cj05FvU99P5J1w8lenH27wP8DVLOsYzBHAr0q/ED/eeqU5vd3r3TA1NmdVGnsRSUI2
         WOQCAJekUnJNhnCrC9eLuwcVHF1mb8+RX0H6sL141KLEIKbL/lrJ9E+khjnyMASKZNJG
         v+npj6ddgOTdQe7C7VEjMHKJaXngI/Vz4GVIGz6Kj4zAUi72MTSOK2ArjiGdt3Pi+tau
         /QOw==
X-Gm-Message-State: AB4q+uEaqmiWiabRGjulJmWRBc8/YaiKy+9/JH7nkTtQb0AHxEBZ3Q/j
	pyJZk0hasht8Q9UVnAgqmKyFKi7o5jgWsbQMbjRdCe7p5hDAhUQAFLgKsdheKuWyd1UINNpwxVC
	9z3eG
X-Gm-Gg: AZFdTZcZx8S3ygGWTE4E/mLwhH8EeyYs2PkqzA5XngoiPHXEvBBP1OZdBGd9kgFs/x3
	lGBNKi1w1vlPVivW65WYZ0l4kpubFZKex7Fv9isuh/861VmmeGrY2P9qjm5O+umRq1EXp7GYC5R
	eAlxy3bR1b+oWe8EvhL1ILszlhogQPwXQ5KrTiljXZHLSsA1nnD+YXmIc7phzCRxqQsJERQXrJ+
	OmfoWuxAYValGTHANY043R0WD0ykaw7Xit0t6oiuELa1nRPZ0/ly12NKFazV26XLFi8QweiPaLs
	WUiLazYi78+OcglDBCfujfvti4fj6g6YHBYL3d5U2UCsiJkS8c2R8udnAT0K/q2KThDxBcVKSfC
	vY8GcmiE+n7A4N3GlBwgE0QWF3Mh6KGwh9H91l7FIJUD2fkC8vjcABwC0m9p+THuy3fl/DK+iN4
	mjdrpqMdDP8Jgp0/HiQAaJV4NTc7M7WGARO3t2r9OoXJs5x/TlIRdcvJoeiSIzZ4v3H7vf1/LSV
	lkAnyfbj2EIsd/8iVMG7vd4qI6Sqja+OYZeVMN5uNbh8vSktND7gEEFHigQtpGO+HjxxluUQkYi
	oWTQyG02eHS8rRhUl2IxSA4LY3oTsoXB9U8eUwbK6mEoKyRGM0dhJM+5iG6CDP4ot6kxhDPmo4b
	oS8xr8xYaySzhiinz2TQffkaumgjoqwW7z2zjQyRtpCSlXfUBrSE=
X-Received: by 2002:a05:6000:2c05:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4ec2001b1cdmr8902909f8f.39.1797590301575;
        Fri, 18 Dec 2026 02:38:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd? ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm20500105f8f.4.2026.12.18.02.38.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:38:21 -0800 (PST)
Message-ID: <1adfb9ee-25d7-40dd-8adc-8aa35714e8f8@linaro.org>
Date: Fri, 18 Dec 2026 11:38:20 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8650: move Gunyah related nodes
 to sm8650-gunyah.dtsi
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-3-4ea2d74eea09@linaro.org>
 <sashiko-outbox-277334@kernel.org>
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
In-Reply-To: <sashiko-outbox-277334@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 11:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: sm8650.dtsi uses LPASS macros from missing
>    binding headers
> - [Medium] arm64: dts: qcom: sm8650.dtsi leaves dangling video_mem
>    phandle in iris
> --
> 
> commit 2e6a13b7d0f33f64ff23d24e424f01b8de15e727
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650: move Gunyah related nodes to sm8650-gunyah.dtsi
> 
> This commit moves the Gunyah-specific reserved memory, remoteproc, SMP2P,
> IPA, GPU zap shader, and q6prm LPASS clock definitions out of sm8650.dtsi
> into sm8650-gunyah.dtsi, and switches the LPASS macros and lpass_tlmm in
> sm8650.dtsi to direct hardware clocks and power domains.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
>> new file mode 100644
>> index 0000000000000..d002b745da582
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
> 
> [ ... ]
> 
>> +&iris {
>> +	memory-region = <&video_mem>;
>> +};
> 
> [Severity: Medium]
> Should memory-region = <&video_mem> also be removed from the iris node in
> sm8650.dtsi?
> 
> With video_mem moved to sm8650-gunyah.dtsi, the leftover reference in
> sm8650.dtsi breaks dtc compilation for any non-Gunyah board that does not
> define a video_mem label (sm8650-valve-deckard.dts only compiles because it
> happens to define one), and makes this &iris override redundant.

Not an issue

> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> index ad4d2d3cf482d..4f89e77c70af1 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> 
> [ ... ]
> 
>>   		lpass_wsa2macro: codec@6aa0000 {
>>   			compatible = "qcom,sm8650-lpass-wsa-macro", "qcom,sm8550-lpass-wsa-macro";
>>   			reg = <0 0x06aa0000 0 0x1000>;
>> -			clocks = <&q6prmcc LPASS_CLK_ID_WSA2_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> -				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> -				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +
>> +			clocks = <&lpass_audiocc LPASS_AUDIO_CC_WSA2_MCLK_CLK>,
>> +				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK>,
>>   				 <&lpass_vamacro>;
>>   			clock-names = "mclk",
>>   				      "macro",
>> -				      "dcodec",
>>   				      "fsgen";
>>   
>> +			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
>> +					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
>> +			power-domain-names = "macro",
>> +					     "dcodec";
>>   			#clock-cells = <0>;
>>   			clock-output-names = "wsa2-mclk";
>>   			#sound-dai-cells = <1>;
>> +			status = "disabled";
>>   		};
> 
> [Severity: High]
> Are the dt-bindings headers defining these LPASS clock and GDSC IDs missing
> from the tree?
> 
> Neither include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h nor
> include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h exists in the tree
> (included by commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock
> controllers nodes").
> 
> As a result, building any sm8650-*.dtb fails on these LPASS macro and
> lpass_tlmm references until the prerequisite binding header patches are
> merged.
> 

It's a dependency listed in the cover letter

