Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590795;
	b=TywcLdH6SBmXpGqNUqtAf84GMJ8Fyi7gdbb07Dyr68ZLcgn/aPqggijE5eyzqAlv3Ho2
	 CAmTf9gCEO5/RSwXyXDsOD/yH6YKXcxQDSQzKRqGIuPcHuETklmfa0zhayhe1U2lZNCSQ
	 Qwm/flfonXf2+NAL77hUI9vJTrjvChNYueRgkYQw78Fgn/Lo9NQWKRkHJEicZLCrABTwn
	 IonUJuAwpxglMq6CxjFlUMATLMOFZwpP6Ctj+iKDIOZycECaGGhZc/GrUyiv1V9JfY3/O
	 w2rOoeH7cXJ1ZVRyYJGx5nvZAwAOUQJJ6nalodyDHzp7ZlcqC4wzLGaBb1WfKubElaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnUxA7D35UXsV3bGn7/xQlubt3sQBDEYHwv7kPY/5T4=;
	b=YC8bJZ3I4UnpqivnK76cnyACxn8WJrZXQ4bSRY/Z/Kuff33NjJUf6l8YELYDnyDp+0aD
	 09WLdtEtRRsGFpKo/25Y+VI9DXa7xejwzkNgDN8aSm4DB83URkcPi2jgO75ZAN9dvM8oh
	 QnfY+tJjCvfLsUXtBdlnGqnVz/Oy1VYOHuIVxCGTkMvICZSeVbs4htDXwjO5Hf+ZJcoQc
	 bL0wVtv8i/draEiyZP/pnh5TjcHXGRmBq5J3tuFPst1zPvnSixtG6kSJkh3MNWLdOcqKM
	 1Q2wJOzs/5cxO0BrljbfWHUWyEOQipTdnZYO5T3ymM+cXJdJrPuh8VTtjjJfm7W8ZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qcRjcaiu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15658606A337
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 10:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15658606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qcRjcaiu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso17146455e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797590793; x=1798195593; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lnUxA7D35UXsV3bGn7/xQlubt3sQBDEYHwv7kPY/5T4=;
        b=qcRjcaiu5WaEEeiPLpTAfGDCH7k5oFqEaFGkk2caTn/aSGH/gTBu9VHDE/M4kGmS/K
         I6jo5S2/fy+EqMWHkUEBqfVrIGIc8ORxKD7dgBb7AOr2qFr+Za+U7YYj2nIEpw2crI5y
         kp8chJdA+yfu14kcADplLf1q3bVLhKa7Gvv4te1GpRE/JcdYCMRZWj9oz+P+gC65sEi1
         V+wUpVNM2wOy08sYs7dNY4XjfGzStuYOD49fgalBW4JikwIs7sN0THl87RNBGkQ3N6yj
         WiIlZZ3V8BLaULAJVW6Scgo526ZZQ3Ix0LsEbZ/oMkLWBTs01ITorcg1aGsgfZvnRDSb
         nqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590793; x=1798195593;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnUxA7D35UXsV3bGn7/xQlubt3sQBDEYHwv7kPY/5T4=;
        b=SLyrECSIXDmOv45BBj3/XSjzkOTIGuODEKHj6Pa98CnApAZGxGQsgpkoqyNvDVdAaq
         nRK5eEqbKdYGhipzu/7J4z+zS4kXMWbbEoFsoTYzLMHCRy0XL56lkIpSoCJ0qdm6dJFT
         ++X92OC/ukssIX/81IeWV1IBYPZx1M/pZx9WDsd3PKax42P+G/5I5fv1B0uUvFndm7hK
         m9F+ZHb1oy7Vwx7MXJHcKrWxVzjhj7tJVVMgBOs7wTxcIWG9Jk0VlGM+k/1vVP2ygB+A
         leGwjj8YwjE5hA14paLAVmCDPQW2ENrwB36CMqxHX2LVzqDOM9x/+7w0UXTTSiPIJe3t
         e0Gw==
X-Gm-Message-State: AB4q+uETsqLOLGoarx0rH5rIJ+Tros9y/ZAgBoJFuklmf/IMtT+nZLEN
	iwlknq5vqyMH8I9ooceYy7ox+Z2fA4KeHLP8C93QorA9+yOPFQsx91wvNRZxB0EM/DYubc3GlFA
	CmX57
X-Gm-Gg: AZFdTZexbp/WeYQJdiPHgy+WGaz/vAH0rbMkrM5xLIDOC+LbsZTgtkV7y2/ug4Aipb1
	MTLDAS/JXQ9iwA32MVq/d9WpBSBGq3dFj99mlqbugq6JvGfIpKz65Qhzoh9x7LKJaoaw1+vpAbs
	aGmrUcSMtLyR6/PhGU2xVecF4W7MhVpwVmKH5EQtdSBsD2+wViOlERJYHfX4Pmwav0yDGiAHwTp
	FWX5b+mndoOx4CkMtlXNSuDbZSngD3rt/FVJyvqVePPym0UilW1NHRJNzVk9DC/W77xjRxV/NGn
	wE+VOVqGiJWTBuUL4jbkl7CpWrxqQ3NBPP8GoeH2d1fBu6NnK1k8UUOoBhUUb3dwXAwDTiBXtuQ
	/EMp9CbttB04K2fl2iS7PqEX7mpt99r+fUSaB0lTrWXGjHAi1UN4tIDncZe8ewrV6ekCPtE4OA4
	ndf2vvFOoLsg9HwoQQt6A9dazdWnr49idZFbKmMja1DXe/LXjB3PlsPPSmNg4IaOGs3yBnkPgfD
	mUJjMYwMkZpbmd/bWXRG7beLiEL1LWSoO/pmZDROmd/BmgQZWjuzJTqxQ6Ew/jxV6Ta+Jrhlo3l
	M252xt4alo6X3T8s1L4YdT0tvaYqlrtH9wWbJFz+WLmkC/w2bJsAMdXqWrk2VJkiY+YVehtes4n
	eVLDvYVVHhoPW2KaT0UoqqNqxzwhy88sn1kTxkPLEB7iJ1f3oS1E=
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr26066745e9.25.1797590793318;
        Fri, 18 Dec 2026 02:46:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd? ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm245155445e9.4.2026.12.18.02.46.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:46:32 -0800 (PST)
Message-ID: <b8089073-f86a-4e19-956f-ed680105385a@linaro.org>
Date: Fri, 18 Dec 2026 11:46:32 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8650: add the LPASS audio & clock
 controllers nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-1-4ea2d74eea09@linaro.org>
 <sashiko-outbox-277343@kernel.org>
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
In-Reply-To: <sashiko-outbox-277343@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 11:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] arm64: dts: qcom: sm8650: missing LPASS clock headers break DTB
>    build
> - [Medium] arm64: dts: qcom: sm8650: undocumented LPASS clock controller
>    compatibles
> - [Medium] arm64: dts: qcom: sm8650: lpass_cpu iommus count exceeds
>    binding maxItems
> - [Medium] arm64: dts: qcom: sm8650: lpass-va-cdc-dma-lpm 0x3000 fails
>    MI2S_QUINARY
> - [Low] arm64: dts: qcom: sm8650: non-generic node name audio@7b87000
> --
> 
> commit 275076b293d347d99d192466d2dbe808d618ac3f
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers nodes
> 
> This commit adds the LPASS audio clock controller nodes and the main
> LPASS audio controller node to sm8650.dtsi, marked as reserved because
> they are normally handled by the ADSP.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> index b886d850dda07..316c942de7859 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> @@ -4,6 +4,8 @@
>>    */
>>   
>>   #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
>> +#include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
>> +#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
>>   #include <dt-bindings/clock/qcom,rpmh.h>
> 
> [Severity: High]
> Do dt-bindings/clock/qcom,lpasscorecc-sm8650.h and
> dt-bindings/clock/qcom,lpassaudiocc-sm8650.h exist in the tree yet?
> 
> Neither header is present under include/dt-bindings/clock/, and the
> LPASS clock and GDSC IDs referenced by the new nodes are undefined, so
> make dtbs fails for all SM8650 board DTBs under CONFIG_ARCH_QCOM.  The
> clock binding headers need to land before this dtsi change.

Dependency listed in the cover letter

> 
> [ ... ]
> 
>> @@ -4820,6 +4822,24 @@ swr0: soundwire@6b10000 {
>>   			status = "disabled";
>>   		};
>>   
>> +		lpass_audiocc: clock-controller@6bc0000 {
>> +			reg = <0 0x06bc0000 0 0x38000>;
>> +			compatible = "qcom,sm8650-lpassaudiocc";
> 
> [Severity: Medium]
> Are qcom,sm8650-lpassaudiocc, qcom,sm8650-lpassaoncc,
> qcom,sm8650-lpasscorecc, and qcom,sm8650-lpasshm documented in a DT
> binding schema or matched by a clock driver yet?
> 
> None of these four compatibles appear under
> Documentation/devicetree/bindings/clock/ or drivers/clk/qcom/, so
> make dtbs_check fails on all four nodes and any board enabling them
> cannot bind the clock and power-domain providers needed by lpass_cpu.

Dependency listed in the cover letter

> 
> [ ... ]
> 
>> +		lpass_cpu: audio@7b87000 {
> 
> [Severity: Low]
> Should this node be named audio-controller@7b87000 instead of
> audio@7b87000 to follow the generic DT node naming convention?
> 
>> +			compatible = "qcom,sm8650-lpass-cpu";
>> +
>> +			reg = <0 0x07b87000 0 0x68000>,
>> +			      <0 0x07d00000 0 0x2b000>,
>> +			      <0 0x06c80000 0 0x10000>,
>> +			      <0 0x06b40000 0 0x2b000>,
>> +			      <0 0x06d00000 0 0x2b000>,
>> +			      <0 0x06d40000 0 0x3000>,
>> +			      <0 0x06b80000 0 0x2b000>,
>> +			      <0 0x06a40000 0 0x2b000>;
>> +			reg-names = "lpass-hdmiif",
>> +				    "lpass-lpaif",
>> +				    "lpass-rxtx-cdc-dma-lpm",
>> +				    "lpass-rxtx-lpaif",
>> +				    "lpass-va-lpaif",
>> +				    "lpass-va-cdc-dma-lpm",
>> +				    "lpass-wsa-lpaif",
>> +				    "lpass-aud-lpaif";
> 
> [Severity: Medium]
> Is 0x3000 large enough for lpass-va-cdc-dma-lpm when MI2S_QUINARY is
> enabled?
> 
> In sound/soc/qcom/lpass-sm8650.c, sm8650_lpaif_mi2s_desc maps MI2S_QUINARY
> to LPASS_VA_CDC_LPM.  lpass_platform_allocate_lpm() requires
> LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2 (0x4000) bytes and returns -EINVAL
> otherwise, failing probe on any SM8650 board that enables MI2S_QUINARY.
> 
> Since lpass_vamacro starts at 0x06d44000, either this region should be
> 0x4000 if hardware exposes 16 KiB or the driver allocation check needs
> to be updated for 12 KiB.

Will check

> 
> [ ... ]
> 
>> +			iommus = <&apps_smmu 0x1100 0>,
>> +				 <&apps_smmu 0x1101 0>,
>> +				 <&apps_smmu 0x1102 0>,
>> +				 <&apps_smmu 0x1105 0>;
> 
> [Severity: Medium]
> Can lpass_cpu list four iommus entries under the current binding?
> 
> Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml caps iommus
> at maxItems: 3, so make dtbs_check fails for all SM8650 DTBs.  Either
> the binding needs to allow four entries for qcom,sm8650-lpass-cpu or
> the extra entry should be removed.
> 

Dependency listed in the cover letter
