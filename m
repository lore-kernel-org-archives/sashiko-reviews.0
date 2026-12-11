Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980009;
	b=xxUOgPkocgkAIfxIdxCnLCHh+JJULqylaA0gmeqnI5ZNuztvbrwMDvAczk17u7bKKOD1
	 S61PtMXSv6xNxEBsAYP0u4SybT3QIFmYLVELT6RtHYoyirRXWi0+opfE4DrJMeNUJYXxR
	 Z+wJHQ7JxublppEcMZsOFRlxbNK6XWhx4w/HQbkUvcYQIdj6zkZNGRZg79mm4D28t93pI
	 0FQSDJ4lTXxi5BzWg72ynaQnbkqt5m4DkCmTtUDW8BiGpqc7HYPIpD2IlpZSV8CkM+CfG
	 EmJYZ6LEYDtoZambeP/lg9nOvgOQmWk9Jeb1atJ3voSUkmx73eZhrA1+D3A4lSwubaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=szJfH77vMdReth6277zzBWvKA1rPTcdrKk3Ylp0E0zQ=;
	b=2BX4ILQmlvowUpo822zEVvAFMUJUOmOPPBc8ZSmDXG8dZMtsjaxttny/sm/hsUkaj+tg
	 PM8Pe9jKdg6UyWTCoECWK4YUp0jyKlz4itUYQGMwENNkhXKxRgt+pxw3awLxEmUEzX+T6
	 LUWjAlBISnBRxM9klp3Rz+hKCQi2YuStXxVtICWRP963WstLgFXjeP8IHq9Xniv+USG8w
	 IQsulMYWKuVQjQuV79/KosoWNi5rInK/eUidrgnuK4boR49t4lnD2SkpuTLzdQoo92Vjg
	 zJtbR/4jv6q7bI2s8eKEG02Wos62f9x9Zze9gGH2sWRCppeFYzLRnYD0zRx5mNz7ovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="u/vylQep";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1BA606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u/vylQep
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so416590f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796980007; x=1797584807; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szJfH77vMdReth6277zzBWvKA1rPTcdrKk3Ylp0E0zQ=;
        b=u/vylQepoL0TGw/hjpeBTbo1lBeZJtewMSvdHuaBpvZeOOn6dfl7EquH/XU/7YPkvL
         zdEufH9aPtTp0RhvYkruRVKTbU73VKqqXSBct7yBVGTWr8LUCr9yXRdwHn+EaVE/MEGN
         l0+KkAcvMnvT9VVkrIynXfKEXwj2ABNgl5AvhJ0fKa59BnU9nWAHZCYCkwLHXb9aVP6x
         TaHiLc73EWw5P69OWvi+D3uqW3zfXZI26GyFTGq+eRg66PoPj+jna74HCbWxGs/9LSGF
         JecULFg5Dy7fvjF8wGagB0ouPVnxJvDu7OiLLLLU9T1m+6yUskIG+asyTnMV5P9Qhtj1
         L53w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980007; x=1797584807;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=szJfH77vMdReth6277zzBWvKA1rPTcdrKk3Ylp0E0zQ=;
        b=NfNICgXoOGJutTbAEKtX8zJlLNX5s13vw3xKaBAclRE7faxzD80BgcDzCRBlRRGINd
         20zNJmOJTNO5AtvHRa2gHcTNCGt6I57AZOZpjQIrBRUJnMsAj1CP6XpdCj51MgPxfAYX
         Aud/SqLzod9rXsqVySayHIrnidhn5mNZpkKBxY9+KUKpYWWm3tP1TYKQwNjxS7XWD43C
         7/YnktvzhgXSXDF2zUuHqa05Lr75GNDJFrqEMLiOn20iIAcR9RDyrT90SlpVK++wnp7Q
         oUGGcGTrDnM32HK82593TS0WhAmvq/kuDKpwOAs6cyqDlkihvK0o7HA6lLgAtiANjvZO
         rh2w==
X-Gm-Message-State: AB4q+uHX36AwNBNpiZW8g5wOKMqT/bMOIZqriTfyimnQUxRK+STLZ50b
	UjvRLu06xRTdGlRBggbdZcb/TimHyDAWoZ21Pns5IfhVd7IJgDcy34vMe6TdDlwzQIGIWZ1clqm
	38GZ6CaI=
X-Gm-Gg: AZFdTZfESJoBQFRh5CJt+2G0A3pvwtao8/C4V5/Whg1Fwb0G1gKlvRj+NuR2RvwDRZf
	MFf/QJr2Bddqc2ub4kWhvizXJNuC8K8JcoRvfflzkdrxxaDSMeWW+4ZpVWf7s1IJOru9+PRFRQl
	ZRc4H0C5I+bCNIEMMHvd/f8wMjeHQ9V1f17rq+UdgfKmfn+0ioLn37SHpIbI5MfUUEpzE1+hEiF
	TLX9cTZDTXOXP/7EM2V1BGxC6gWkqr7RmfwpXOoYAS+VbpmjScTVOQQhb59pbLNE6bKqswaOhCA
	NEZ5gsJ7fXfs8BPraw/D2+i+NHHVaPIKWEv+gPQgSyUx3bNhyH0KTr2aVqsNcZNmKF7zpIjfCC0
	WWd5oA5HUW2QYUGa/4jNQUSolAjSyDu0labsweNmmmOMURrBbDfb8y9SO/g5ymmXP6Kce2kvJL4
	TQElYcjcB6zDxmBeK4gl/PfwW9vDaZxJ1CbOL9NxHdBdNKsk98b2THXtsVecstLnq3QsUhGq5z0
	FrKDC69duc4oP3CoAGAkNgvVyGoGv5qiDzC84LQy8KcWAyEKewqzzzTOfTrBrkKapbHb+gFZ5pp
	ohUpWoIZ0mVlcD6sJ1NbkjhotqAW+txG6apv3qe8vZJF9nC1MxoQCf1l/2UCKocjmOEQft7r82b
	R4ftx/5GbZl2BzlqwDLwCxGYKTo6e
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr2971600f8f.30.1796980006935;
        Fri, 11 Dec 2026 01:06:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34225184dsm3393760f8f.31.2026.12.11.01.06.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:06:46 -0800 (PST)
Message-ID: <0ff8c13e-3b2b-4aed-ae5d-03298bdbdbb9@linaro.org>
Date: Fri, 11 Dec 2026 10:06:45 +0100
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
Subject: Re: [PATCH v3 3/3] usb: typec: qcom-pmic-typec: detach the port on
 shutdown
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
 <20261201-topic-tcpm-qcom-fixes-v3-3-8dca0188915e@linaro.org>
 <sashiko-outbox-242908@kernel.org>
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
In-Reply-To: <sashiko-outbox-242908@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] usb: typec: qcom: NULL deref in tcpm_vbus_change() on shutdown
>    with VBUS on
> - [Medium] usb: typec: qcom: missing port_disable() on
>    qcom_pmic_typec_probe() error path
> --
> 
> commit 4cd6e3b2d4452793cc04ed00c87bc010696a9646
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> usb: typec: qcom-pmic-typec: detach the port on shutdown
> 
> This commit adds a port_disable callback to switch the Type-C block through
> sink-only mode to disabled, and invokes it on probe, remove, and a new
> shutdown callback.
> 
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
>> index 58d1e6aae637d..be7508936796e 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
>> @@ -132,6 +132,17 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
>>   	tcpm->port_stop(tcpm);
>>   	tcpm_unregister_port(tcpm->tcpm_port);
>>   	fwnode_handle_put(tcpm->tcpc.fwnode);
>> +	tcpm->port_disable(tcpm);
>> +}
> 
> [Severity: Medium]
> Should the error unwind path in qcom_pmic_typec_probe() also call
> tcpm->port_disable(tcpm)?
> 
> tcpm_register_port() and qcom_pmic_typec_port_start() re-enable
> TYPEC_MODE_CFG_REG after qcom_pmic_typec_port_probe() disables it, so a later
> failure in probe leaves the Type-C block active presenting Rp or Rd with no
> driver bound.

Good catch, will add

> 
>> +
>> +static void qcom_pmic_typec_shutdown(struct platform_device *pdev)
>> +{
>> +	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
>> +
>> +	tcpm->pdphy_stop(tcpm);
>> +	tcpm->port_stop(tcpm);
>> +	tcpm_unregister_port(tcpm->tcpm_port);
>> +	tcpm->port_disable(tcpm);
>> +}
> 
> [Severity: High]
> Can calling tcpm_unregister_port() on shutdown while sourcing VBUS to a sink
> partner trigger a NULL pointer dereference in tcpm_vbus_change()?
> 
> tcpm_unregister_port() destroys port->wq and sets it to NULL before calling
> tcpm_reset_port():
> 
> drivers/usb/typec/tcpm/tcpm.c:tcpm_unregister_port() {
> 	port->registered = false;
> 	kthread_destroy_worker(port->wq);
> 	port->wq = NULL;
> 	...
> 	tcpm_reset_port(port);
> }
> 
> When VBUS is enabled, tcpm_reset_port() -> tcpm_init_vbus() calls
> qcom_pmic_typec_port_set_vbus(tcpc, false, false), which calls
> tcpm_vbus_change(tcpm->tcpm_port) and passes the NULL port->wq to
> kthread_queue_work(), crashing before tcpm->port_disable(tcpm) is reached.
> 

Posted fix in another serie
