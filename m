Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464131;
	b=GPt7taNhRmNX43S6ODOWvZDNqejfHOx4nse17APu/JbtyUp+RkgIR/MixRPGh+ql3k/H
	 GKoKttSzUzRuU8WA/6s+aUUzYA8fRmmrcrxx6OsJvhi7tb7z/YKTeClzFLvGXpWiMZW1C
	 4JBUdbjPK1IKTHkM3qIlplOAVgwsreTeqASoS2oZ7tEkbdpxujMyLgRbmwOJG0Gv37SQ5
	 kBrRtmEvN4XDWxWNgbr0nQ3Bh/TqgSzJMSVn9sFpyYuXVfp+N44eJaUIWuwfDKzeBdHM9
	 c5G4Xk1RrIGWXelfgNqq4CrHY+stn11jUNp58Bd3/VkjIgYqZl2bIlF/ygIJHu2pk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
	b=un4pBav0w1UkgxW2iPpKG+emZITbmPgf+UHuPOEh9oI+CSKet2nytfbCy2jdGT1Xjl7I
	 4Qwv3fY+0S5C13XCnafhumyNQKN73UChLMCXxK3rGdjte2fIsz1E1QUvcwI2IZihHeOjU
	 3sIK9SjoLAaUZoLWntb7eh3cb70vLS10REolZD8gImCxcbNRmYIkjBu9H38FJlD7gdgZm
	 e7eIaVWMJOG8wAF6JKs8ophWVYFIQS547pZ5IyzE/ey6aeoak9+tSP9J4kE74kP0flqgU
	 QIl4ZLoLCxaSWryRtuaKdbsjQO//qXlxE2/ldA2taHjWY3isVCsr6yezQDU9gf03TAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzhzJz0j;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEF6606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 09:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzhzJz0j
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14452335e9.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 01:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796464129; x=1797068929; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
        b=OzhzJz0j5vznPwaQ4EcEnM1e530Y6imdhr9umKod9P4YOdfjdNAVbtIyVoUfmf5GC6
         cwKDYbreDTb9tkhK8g27vOQccDkvWVzhCAxOYiu/UL57KRh9TvaXkv/jklNUrSWOgYqf
         NngQqv3vtSujO7qUE2gBUYtA7PieaD3SUO7HcUwq9WoV+/fCMpdzkJr8TF5WkOVRDkCg
         bMKD2FA2voQ9IIlLaWfDM2pNPeIYKE81002U+oX5qYiyYl5d/+IPd7CGsVZrcrn6uE0W
         8ELmfNZUVsHCk13uXTHCMsfa3VWvLGl9G1geQ3M69tZqqtOX/534wrdHjDQuS+XA8rst
         hwyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464129; x=1797068929;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
        b=CvOirLW+p1cqGyC7vT0v2MLPVLlbcbJ6xP48zgL+ufwBy9QsVB0joL8h0Ym2YXNVgW
         PX9fCmbuVkWpsCb7AIlSeT7Tzu/o0kC9dEv7pFoHxPyXsBAJ9raoOxgv8TIgcKtlGFRJ
         4F/E0cvaShZrrMjxkYNfCeSdN4yKZ4UyP/tFKg56525cihVxMlM6NZ9deZTMtCHEO3A2
         9+RrlclWkThlIqMWMDUghKjhCcS5mcDbbZ9RACV8ok5AzSynikxTHZrTDAsUKsZGOdcu
         PxeNsQfebLzQgXDfxOJ+Ny2HmN7m8sFPh6rjP20aJARfeSrlp0z9Oio2IYxDmcFmVtKP
         tVug==
X-Gm-Message-State: APuU4Z/o5Bq3SZveQqNdD8K1rtMrRy/b/rmve1LkzI7PzO+M5gCDPE1Y
	hrf8y0NLxIj+Vx9IZqMKyV1LsFIndil0W3x/pAY1t1r3SQRdDoRFZxz63A6gifyUzD+umWvXzGg
	x+48b
X-Gm-Gg: AZFdTZcokUbpoKROKg6/vMhgVXOwFLnDcMNAJf/kDjlinwVkkA1Yt4ZduvbOUULxqMx
	BvGlJg/RZ/4U5ulE0KXmLAOk/ZsiTcJQyo/9s6zlipYagI1YZu/bRzwl+D3491Ngoiyod9F8RED
	gdMRrNQkukYzuE/xdGJrVTMlWNBH+rzcvvsUGxBPXIhcJJsoJdQHdGesraMT37p02vG4aT9AILJ
	QZY5R3kQqDLdiqTMq6iaaUGcwSHxJrDgMYKAUr2q0Zt57gccCAIDpqQ3ggnAhsruSFAliJI9WG2
	Zch9UMjPy2kouG9pZU7wbviqnlyq/DM4QS8AMTNOMIzvVYRbM/g3x0E5lvbyo6Mc1iDRcaTi4ve
	CCVpnLyVt9hzod9LCPcAMIPEsGqCEqQSfeDIh4TijL/k2vQma9tpP2z0g9rN1PpuV4lJQkQ3KOa
	oH1YIi1GQkmfn5qDs++y4U3uu4IbiS76BryQYKb3PP1HbJKIW7bgoJg/X3S9sSur8V21OKXneO5
	c1/6Uv4cDbTYGwE3XLCyqJE4TDKMwM+mb3NAlpq63RlPV73kmvaRCBg4wBAP/tKvLwI1jpi0HiM
	HCEkWHNFvQevuFnF0eJxLjfGN/Fx1XSvQ5Xz4g3t95im0g07OY344U0veiujAuLOhBO4jOZfTB/
	zEiXBlzk=
X-Received: by 2002:a05:600c:3f0c:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bbeb8ecc6bmr88104395e9.27.1796464129274;
        Sat, 05 Dec 2026 01:48:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm239176285e9.2.2026.12.05.01.48.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:48:48 -0800 (PST)
Message-ID: <8d73eab5-b009-4d09-93c9-e9583436c7dc@linaro.org>
Date: Sat, 5 Dec 2026 10:48:48 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator and
 Type-C nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
 <sashiko-outbox-233329@kernel.org>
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
In-Reply-To: <sashiko-outbox-233329@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 13:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: pm8550b: unmatched and undocumented
>    compatible on pm8550b_vbus
> - [Low] arm64: dts: qcom: pm8550b: undocumented compatible
>    qcom,pm8550b-typec
> --
> 
> commit cf2d4fe502182acd6818991415b674bdb540bbb6
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
> 
> This commit adds the USB OTG VBUS boost regulator and Type-C port
> controller nodes to pm8550b.dtsi, disabled by default.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> index 74d23b8970f4c..feb2395e920a9 100644
>> --- a/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> @@ -45,6 +45,53 @@ pm8550b_temp_alarm: temp-alarm@a00 {
>>   			#thermal-sensor-cells = <0>;
>>   		};
>>   
>> +		pm8550b_vbus: usb-vbus-regulator@2700 {
>> +			compatible = "qcom,pm8550b-vbus-reg";
>> +			reg = <0x2700>;
>> +			regulator-min-microamp = <1000000>;
>> +			regulator-max-microamp = <3000000>;
>> +			status = "disabled";
>> +		};
> 
> [Severity: High]
> Can any driver bind to pm8550b_vbus without a fallback compatible or a
> matching entry in qcom_usb_vbus_regulator_match[]?
> 
> drivers/regulator/qcom_usb_vbus-regulator.c only matches
> "qcom,pm8150b-vbus-reg" and "qcom,pm4125-vbus-reg", and
> "qcom,pm8550b-vbus-reg" is not documented in
> Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml.
> When a board enables pm8550b_vbus and references it as vbus-supply on the
> Type-C connector, no regulator is registered and
> qcom_pmic_typec_port_probe() fails indefinitely with -EPROBE_DEFER.
> 
>> +
>> +		pm8550b_typec: typec@2b00 {
>> +			compatible = "qcom,pm8550b-typec", "qcom,pm8150b-typec";
> 
> [Severity: Low]
> Should "qcom,pm8550b-typec" be added to
> Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml?  That schema
> currently only permits "qcom,pm6150-typec" and "qcom,pm7250b-typec" with
> the "qcom,pm8150b-typec" fallback, so dtbs_check will report a validation
> warning on boards that include pm8550b.dtsi.
> 

Bindings and driver for this was merged for next
