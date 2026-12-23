Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023890;
	b=qrbU/W+XJ68y9ap1bMBoSmCOPNh24kx/gmvzjNKPzyoic6X9yGX3Sab5wfe9XFqzbZpe
	 SMOcJu+sYYBnOedkQpleGMvx9tBQAA3MecjNujQqWycqApDio7oW3D4G3NpQuT0WrLNqQ
	 8Avh7qcrZ0k39vJ4N1tYMFQqOEeV+AUO+veU6wcPUwGLt4lBW9T+8adOnrIYbTFmQ5rdC
	 hYhnDccqRPGr+FtuE17J1P+SstjUP1vP/Zd4RyxkrFG7e08j8OyEykEoBSFGp4kUtuLV+
	 qCjcjFH1Cvix6jbPcvO4puvMqsPzucu+ArHTQNB7MXpUJur9MVL1I2czrLbufEkoo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
	b=EYkduK1g4VyNvKBlQsGpHfERhQPiMLwspz4WYhDYc/AprYSqlT5n/TU/48wjcBQzFFkO
	 P6yNyXjdXGGIwiAO7tpPOwn7wHSdFAYr0+q3eX12E7InrakvW8G4fMQr1UCQtBu7SnVSh
	 ah3/Iz1huSEzExIhVRy71OThF0KDUvSZ+d7ARrKqaZRsmYdKO9kvMBfkrkBX+Xw1A9UMh
	 emN5cqU6iVr4yoV5UnjpRyvAU/qg7nXojRyUibrF2R26pZ3aS/KT2CBoizer9kdtIRCeZ
	 5K8q83udZT2Di+fFdlFRWp9KB4tXe6TbH0v+tCrfGzR8OjvP8jxwEZOPmEXoq+Ho1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZMWHQF7;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1C2606A33A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 11:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1C2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZMWHQF7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1080996f8f.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 03:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798023888; x=1798628688; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
        b=pZMWHQF7cST2wBeqMzhDh4ydclXQRqhaNeThFb9u7JKwmSLzUmpWnWtiyKWL1nVBFw
         1EzLOpyhu5IZ9pc3ylo8fbnoeK1OBg5DVrtv6LtUfelxgnHbma2NBuNBaWCMAn892bgm
         nF8sPhSOIbpSdmMwmfNRu6iCu+ZUulGNZfoXZrcOUyJfUuAk3vPmyJ6naUp0rJokt9TD
         5+SFUPa22D4CMon6dl9Y3QmBJFmFL/v4stJAVHNX5vuL2VG5GWx8S0rF4tjb8V04epGD
         XZDrjjXFcortEvTtSNL0ZB5wvxEmBlJddZ03C5t6SmMHNFdLKyJGDuVXaACmgfC1yd1S
         TYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023888; x=1798628688;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
        b=sAxFw+6ST+KAs/M9+uZCqdGyoZsK27mUw84Osp4GVGhzB1P/2SzlZ79iBkxRvUEEqI
         fSoZ5u8APEI2gJsIQ/aZj6VHm7ce88C/WnrdzeH1enaGWjgy699v6EXn3Ay1awbfCfSk
         aBVmBkVx5/UNDglDjyup57HcszNhcFfSAG7Lo82qJnAMPzcTdhoKGdO+EStPg6Syxk31
         sEt7C+wG1LBkvALYOLs+jh+g2g13TZEXewn/HTegzEcTnbCF2/Wjg8uU6RYSU26AAjpK
         0FBEKc1eR8KwhpFnoG/70ZLob2REXRXIN6y6mxPqOzcQRcEYpGalRP7Ns6TTNJvkZ4Pc
         af+A==
X-Gm-Message-State: AB4q+uE+wS+v1tkCni+3fHkLHXvvURsR4rfMklvh9JxCph0I8hldIuRI
	TOlEU4k2AMy4XCsSyo0menUKHBmvLvIp6nMMOjOGChjWTlBbhnPsvO0pNSRuJVDQbramnux8Y7k
	VRPLO
X-Gm-Gg: AZFdTZcDzR4N5F2ITkQcBh0AQnmBE5zPMhZ/3IVvTkoailzQ7nYQCzkzJDHEwiEDhyS
	Kcsq7UprRYhI6FhZIQ5WrBpjdbRRMTdM48AsKW2EOxjNQCMlT1zjUoudvU6xfFs0ewXeNvYJYIJ
	3mZAgV018xYTCAe5d/di3NS3f+oVHVFnPRy03kngtJ9l4MNFHhbZa374AqdBTelI5gCzS+kEFO4
	gejJzE7BLFmEcqmBcEHgxDmLg0xXbSFdeAnF/E4M6axUQVUgKppl3bq8sF/eCXnjtFHcKcn98e4
	Q7qDppvHs3gQkaWjQ872K6iQcy4cg1tQniTgBhT5UDYNFgsK307PfiuF3RkPRelS+X6mjTiZi8N
	iMJZuteAKfHnvNsXXIGvxzc+wK9GZFAvEITxaEh7Gj8vL1Zp1UbTkQULBANdNY5ck1KYtgvRERB
	tnpT8ZarpGAG+HY/T1aFh6mxX7J3jmLtAx89ZGmjinxdyHTykDK56J7wEP0acH/dAY3ic5ULN3P
	5TxaDYlKdyBx33sh9BaS3M16WUzc6Y/LqQiEkEgPfgOxJdWQhn79KSMwGT23IOE9nq18vVZxAfi
	tyaj3CkVrcZe4786WD9E/gao0onFb1FxFeL1X6BHDxbOcD0lLjDgNctmeqg7Vac2oRBM08wT8kN
	uwn7gfzzlR2UHbR6yep4AGdX9Tx4PouQ=
X-Received: by 2002:a05:6000:4905:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4effbcc85a6mr10249260f8f.29.1798023888274;
        Wed, 23 Dec 2026 03:04:48 -0800 (PST)
Received: from ?IPV6:2a01:e0e:1000:b929:ab37:222c:64cb:a139? ([2a01:e0e:1000:b929:ab37:222c:64cb:a139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24193407f8f.2.2026.12.23.03.04.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:04:47 -0800 (PST)
Message-ID: <7fdcb5ca-521f-4247-a458-28f0b54a0099@linaro.org>
Date: Wed, 23 Dec 2026 12:04:43 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8550: extend the AOP merged region
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
 <sashiko-outbox-285868@kernel.org>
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
In-Reply-To: <sashiko-outbox-285868@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 10:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: sm8550 aop region 0x78000 mismatches sm8650
>    0x75000
> --
> 
> commit 9be3b9226437978a672ff386a5573c9bc7cbffb4
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8550: extend the AOP merged region
> 
> This commit extends the aop-config-merged-region reserved memory node in
> sm8550.dtsi from 0x74000 to 0x78000 bytes so that the protected memory
> starting at 0x81cf4000 is not handed out to the kernel.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> index 03f6d40edea71..309fb161d8446 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> @@ -876,7 +876,7 @@ aop_cmd_db_mem: aop-cmd-db-region@81c60000 {
>>   
>>   		/* merged aop_config, tme_crash_dump, tme_log, uefi_log */
>>   		aop_config_merged_mem: aop-config-merged-region@81c80000 {
>> -			reg = <0 0x81c80000 0 0x74000>;
>> +			reg = <0 0x81c80000 0 0x78000>;
>>   			no-map;
>>   		};
> 
> [Severity: Low]
> Should aop_config_merged_mem be extended to 0x75000 instead of 0x78000?
> 
> The commit message says sm8650 covers this gap with the same size, but
> sm8650.dtsi sets aop_tme_uefi_merged_mem at 0x81c80000 to 0x75000 to cover
> the 4 KiB chipinfo region, and sibling QCS8550 device trees such as
> qcs8550-ayaneo-pocket-ds.dts likewise reserve 4 KiB at 0x81cf4000.
> 
> On CONFIG_ARM64_16K_PAGES kernels, a 0x75000 no-map region ending at
> 0x81cf5000 already excludes the full 16 KiB page at 0x81cf4000..0x81cf7fff
> because map_mem() rounds the next start up with PAGE_ALIGN() and
> __free_memory_core() rounds start_pfn up with PFN_UP().
> 
> If only the 4 KiB chipinfo region is protected on SM8550, 0x75000 aligns
> with sm8650.dtsi without withholding 12 KiB of RAM on 4 KiB page kernels.
> If firmware actually protects all 16 KiB, the commit message should drop
> the claims about matching sm8650 and needing 0x78000 for 16 KiB pages.
> 
> Also, the comment above aop_config_merged_mem still lists only the four
> original regions that sum to 0x74000 without mentioning chipinfo or the
> extended range.
> 

Good catch about the chipinfo region, will update and align with other platforms.

Neil
