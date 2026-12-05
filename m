Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464120;
	b=SrEnSXQU2z/AGY6m5CbiqyFTJ3BJLUKq3huqJjFHLmZPIYSCJYJ0ASDJ7oleS6quO3K5
	 QuAt34Rpei+bTtsW7RlYgJ+p+9cTrJTSbxUnYpwZT67sXXGLWUL5T0ZTYm/vYB01hddhG
	 vqd2Pm/eYW75JWUXqePFsoiUSRy/+rsmYN/t36SNAhJJLc5Xk1OJLlw3oQpj/rmxaoIPU
	 Tc/8WO2S/vN+d3k8bxgWU7DEwW9ZKI0VONBiImnhf8yCNbAM9jaok8xmqIE18Mwq2q4GJ
	 gGoFKWa1MEaLLYIH8rqQ2+2af9ZQ6Jv/GEHYC6n8af5z3UiDvPHUm5bpO9cHOglWw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
	b=ssXLgNSH27/2B7LfzG/elIQ3ffkLj6wHPbHx0fRA10R7C4ziNOo+Vozj5XTl0WWJQAa0
	 VL0QtjbJvGmlsqUrCt3LlHA/+0ReIgMk2mo4pIeSUmsN6dNCECwW3JwPlMq+mLBtjeU2+
	 8tlYQ3KWM16czGpNGqWIlLD0TMD2/JHb4FbPdtz1NODJipfLcSSosJf4G2mDsWwCAmYbI
	 RqCkbwhLFoH5V04wuNpqC4XbN0GoRfZRMoTAAITWX7is/BlToMC+1oAb1cXZr1Tj8nmyr
	 hrRYzDH3gCqRK2Ndm3H0PrepW4SUgvfNeq8gCFmCX5/GURqXBL3dbn1Sqn7d3nRzhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="v7ESx/mk";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF803606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 09:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF803606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v7ESx/mk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so1176144f8f.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796464118; x=1797068918; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
        b=v7ESx/mkUG/5yMGFQ5sbIl6bUwG1nYpZ6SfvDzks6M8UxD5B7Mxcmr07wA1zScSPP/
         p9bFDPrD0uM4lXJgZ+cO0xdC3Yat2aVM1qs4YcW8FWp1cIHHA36nPvw9zBqlYHH4iooM
         +laxqUdqMpdD6ZmkFaZC0ekwQyHPVjTDfSRV1ItqA1LBPn/o1HiFwRtEJWWMjb0ChpXL
         S04/lWLGC5wRvQmuIor3dcUM1gp2pFBnv2TNBXR5qYIQRGu7j8884MwBboCsmvvO+prm
         phzJiZYubXcYeSZnXnWnuPQfV6wQpPEP3/sgBzPihdbvfKJt8hjSkGjr8vKWAIY7BDXd
         Jzyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464118; x=1797068918;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
        b=tSGKiSaxWNrSTVWLrcEWzeIezEDjqCU54TgwNUipcsKpEhc9DQ1SGaAdh8Ltq4q9Zj
         JefB+tTyb9SNnhj+Ne/bNJ0YFQtepgwxGJp8S8l5+OMLpd6RJ8izMQHdH0Lghm5zujU3
         QpvdLzEHQ9eCJ1FZtzY2og6l3DQD9mzIV0uBY/HtcnQ34TEkMzb/vXWbtCg8+bX2LIvp
         isL2NspYbwQejw7DY+UVRvc5JiuNRrbeWfdUh2hA3b+LFqNrSahBfgHTYxH0yvSUoxkT
         eMUvzf6cZO1sPnWsRnAdXc6GQu9ziZM5lft4scc5kUjyMjvnbRjA1IMizR0A4CrtW4b/
         /aiQ==
X-Gm-Message-State: AB4q+uEJ9+d4rHCUz+QQwi6/xzdw9Jtc22A1vXTLuMZjlesFQuQekhnc
	SQslRR8GpdlIgo4fnEKUZMfr5hgsoBbuBrxAyT2IX6+/V0bwmwjrABDW3rbq+4bdjYuJhu1MDhu
	uPQI1
X-Gm-Gg: AZFdTZfsXMlROvnkPMmQearWYV1X0WP615y4Wj+SIES9qbuDbZrcBkupN+3/+8tKQem
	+5pCxa0+wS8eEBWdUTGb8HYqavW+mrUo6JXTulRTPUViRkeMHQjBMlWP3eUcCPInta+uUZaejEj
	5ifFRIB8tjNzCTGAEbxiWPTmxOEMb6YWqnMjn9e0r7t+h6ilF274N1vo9mWXCVR1Uu6v3x5YZg/
	MvcHUgZQAb8T7CnYhi/R7R03tnTRb+m7ODuNv2er1686DWpaAckWpeCrcljYKZsrV9My+79UJeb
	VxLbVY7GUy35pzgAQOT/Gq3vLucCa8WVsxbNoMkkjHlwhBPkhhg4jtgwOdPkbLKeGARmgeVlqa5
	hCBVGkD7VBCVjK2Hgro0uYmJR7URkErqBBQ+SyMxgyI8eSqj7t08YxiUwpkSetZPzCRdenuLY2R
	34BQNcljUepFj3FG37dpVJO2Tz/7BAe4k9phOAxQAx5JzIaKgE2OqOB9kMW5Gk+5Nj6RpHoEnyD
	fcGUsn/tc7kBQEngY+Cn5MHo4oGntQNPGR/Sr2jV1NAKrFt4yRmctLd9WlDx8oC4akUfDkd/0lW
	vOscea5cgk9b1TyqZk8SZX2CFKJkl/4rg36Anqrc2RiDmwxXf9Ob9J6vMA9YePcIx+NAPG6oVzz
	37HqYIImHAs4ozEHYXdQtX4ckWeC4
X-Received: by 2002:adf:e010:0:10b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4d1e291e10amr6563328f8f.3.1796464118223;
        Sat, 05 Dec 2026 01:48:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm10269638f8f.39.2026.12.05.01.48.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <1da6a3c0-a2d8-4303-9f0d-9010e6ec5c72@linaro.org>
Date: Sat, 5 Dec 2026 10:48:36 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
 <sashiko-outbox-233334@kernel.org>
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
In-Reply-To: <sashiko-outbox-233334@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 13:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: pm8550b_vbus has no matching driver causing
>    -EPROBE_DEFER
> --
> 
> commit cad759f37d6629d6eaf0802cb58c4ae38ebac1a3
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector
> 
> This commit enables the PM8550B Type-C controller, VBUS regulator, and
> USB-C connector node tied to the usb_1 controller on the Valve Deckard
> board.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> index 74bc0728ae7d7..0e68c5a6414c5 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> [ ... ]
>> @@ -1122,6 +1123,46 @@ &pm8550b_temp_alarm {
>>   	io-channel-names = "thermal";
>>   };
>>   
>> +&pm8550b_typec {
>> +	vdd-pdphy-supply = <&vreg_l5b_3p1>;
>> +
>> +	status = "okay";
>> +
>> +	connector {
>> +		compatible = "usb-c-connector";
>> +
>> +		power-role = "dual";
>> +		data-role = "dual";
>> +		try-power-role = "sink";
>> +		self-powered;
>> +
>> +		vbus-supply = <&pm8550b_vbus>;
>> +
>> +		source-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
>> +					 PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
>> +		sink-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
>> +				       PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
>> +		op-sink-microwatt = <15000000>;
>> +
>> +		ports {
>> +			#address-cells = <1>;
>> +			#size-cells = <0>;
>> +
>> +			port@0 {
>> +				reg = <0>;
>> +
>> +				pmic_typec_hs_in: endpoint {
>> +					remote-endpoint = <&usb_1_dwc3_hs>;
>> +				};
>> +			};
>> +		};
>> +	};
>> +};
>> +
>> +&pm8550b_vbus {
>> +	status = "okay";
>> +};
> 
> [Severity: High]
> Will pm8550b_typec defer probe indefinitely when resolving vbus-supply =
> <&pm8550b_vbus>?
> 
> In arch/arm64/boot/dts/qcom/pm8550b.dtsi, pm8550b_vbus is defined with
> compatible = "qcom,pm8550b-vbus-reg" and no fallback compatible, while
> qcom_usb_vbus_regulator_match[] in
> drivers/regulator/qcom_usb_vbus-regulator.c only matches
> "qcom,pm8150b-vbus-reg" and "qcom,pm4125-vbus-reg".  Because no driver
> registers a regulator for pm8550b_vbus, devm_of_regulator_get_optional()
> in qcom_pmic_typec_port_probe() returns ERR_PTR(-EPROBE_DEFER),
> preventing the Type-C port controller and USB role switch from probing.
> 
> In addition, "qcom,pm8550b-vbus-reg" and "qcom,pm8550b-typec" are not
> documented in
> Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> or Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml.
> 

Bindings and driver for this was merged for next
