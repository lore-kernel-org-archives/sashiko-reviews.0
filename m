Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914040;
	b=xwaS8nJEfW41o8M85rLfsHfJj1a+xiB9h+dU6XMdNZ9VlInuUh6DPCxFugl+1TyhVvYW
	 9XzPmdWjNEcMXxVNGPdaDYoWnbfGYZDTiOBWxV0lsaTf1wa398dmY+kXpW0I8X4qvWT/e
	 VdX1DNtFz/X5oi//s78JV3T3qeYXA+XrE3FdXsu96wEhjnMxEBoFIY0r5Ha6/tzq/1nT4
	 pSKEexIdZeTNyulTu62wsx3Qk5OeKzjFvve9xgI/PxFFTRcdYNecgsM0s9Mk6l65uM47P
	 x7EgKTwYeCuRBznwQ39wOWRcyaYpqjwKU1PwZV6KhINY2JPXB9lBj8/+GvtyF0LDoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
	b=X1fvkJqjnOKmVzeEt0jwwFRRC4tpzDa8Rz5ObpQLBYDfkkyHgREQ3yA6h+VFBebGVEo4
	 dvcfAP3U1J3ipQ64bijIE4wJWXZKUqTxW6M2VBVqhRp6MxVbWhivYjJPnc0d9lhemmf6K
	 vTEbkWuWQsaqmM67R4i9HR+jrjNnal82prpvAoIT1x3dshIPOO9w2FU4cMaweFuAl7rsa
	 uahMz5SczMnH0/1UKDqsOw1uBRxbdZWRNY6ILm3NX198oVNBN8i5xKPKlL+eXUGJDCa+l
	 5N4I/nvJP+kebaWhma5CreLBVXkXIyyKz6LYqxkzxt/xc1cCJ/f6nafxLFpMlnQnHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euk0tU08;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4F1606A32E
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euk0tU08
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so573659f8f.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914038; x=1797518838; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
        b=euk0tU08w4kt3jEE7OPcciPNan5inXVvHrzWGqLOaMZ1Z7qSbkLAYdiRSsATeZinFH
         a6Fuv+lq6ZkdP6G8YEa7TQCfyHSrl2S9hcNXn3S7bOMoL71inSV17Kvd89j3nBJluAsY
         afOjyoyUsfit5yBQ7o5uJeVfcLXcnZ/lSU2Hjl9gJWrVMcXNowJp2/51ViXzcwOR+csP
         Qq+uLCbF/KFz1iOQu0ojgsDz9Od/d0ZwMobUWwBx1EGMN3Dj2GTtR4JGO7JLzD4fs46N
         1Up4gTVpfDoHRc6NoQJA4twb6lLo9EAPDvkRNgurDPfgIdHQcqUuWM24mkOrKz5V9T6U
         ME8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914038; x=1797518838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RADftvx5cMLBPxpkIoP6Ar3lxglGcHqA8zKcm4drg0=;
        b=KQfZR5sl91UUJ3kBXdVGHfQ1vbspEGNHQLmwps+hT59Nq9bVRu94+oEoKa/Xm+8b8o
         +K+mhMi7wqw8rMQOjVMUGRTtovo3RvId24IMToeS/sylaq3FvlKU0z/PS4Z/7tW0xBFn
         eJXPdz+ZHFO6Wvwe04VlX+Ty5tQ5gkWpkucIffaYhTwtr1B/Xqn+wQajK/d/1pXZEIHR
         XsRzZPb6ybkCPogNbMpoIg1eZCIn0n9Z3azuroc8+H87tK2EAmy9FY0om0QZjs+D94EB
         WC9KYY/8BBHS/eDY7LWUu2nOSQ94WzGtGPFp+w8eYvksOyLercSVeCFRvO7c4/VMrIWC
         iFyw==
X-Gm-Message-State: AB4q+uG2pU4P/cZyMhh0d7P51xSnmafw6iJ3TvvblqwecjD2OiXX7SbW
	DVhiw68oq/qWq3AlcwVKjkQIt34p7ZYEJzk1q3N0u4U/d5p1WIZJl3Wics3v+sjA
X-Gm-Gg: AZFdTZdHCG57DcjTgIQryGn7dxTTLRorahyubONs3OBAfhqq8fIghqYeLmnRjvSkBD1
	B4WIqxrGp/8UaxJ1Cz3iBxtGa6dkwhyVaPX1vOTsY43qVyzzDM89pPRzkfS9dbMEyC/5AaYbh60
	Jcmmd3R0p4oLdLtXdX6alYhmhKB/HCR0wOdN1VsduOAyIyQcws6R5LFEcZ3LCLQIHxpyt2Ewso5
	3qd0ZVYpjtdaRxqWT/212LgSf0dolBudW3FLEUNXimMdxLLY1kCGxomDvsZ8bPDlqsnoE4axLXa
	zdcuBnQmwpOnWRZPcqdep+7j1rWfD3OsAmiXWiE4LypEaQ8TqsUcTbw+fdWIDj4qHoLHh7y5SoC
	LN1rSzUsjtm3KjWd0S/UDKo0GRAvadtHep9pQmiQBjOa7MfRHqEqydYAOCgfvFCfgPYoxQ+ChO/
	jzI0c3buOztpkI7sgvnmXfeJfANs6+7ABYD3zjmQ1XpUZ3mfOkCwcXfKOVBrhYXLJRsrZUa0Km7
	aoLHAKvJRU4vb0bhU0PCysJXIUvvEEC/cqp3V1jSeOtn8XNu5W24tmhLNNp55i/fJrAGmrc0BjF
	E1WFb/6xmkWeMoK0dTRk3YRFCgcrB0EIYDPBhlM40uGdDi6rnT2fHaQGc6Nz2w==
X-Received: by 2002:a05:6000:184a:b0:4cd:f74a:cc73 with SMTP id ffacd0b85a97d-4e047c1b205mr12163566f8f.45.1796914037678;
        Thu, 10 Dec 2026 06:47:17 -0800 (PST)
Received: from [10.25.29.234] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm13477558f8f.49.2026.12.10.06.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:17 -0800 (PST)
Message-ID: <090e9f5c-02e8-4245-a7b8-fedb527a1eb1@gmail.com>
Date: Thu, 10 Dec 2026 16:47:14 +0200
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
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input
 callbacks
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
 <sashiko-outbox-261252@kernel.org>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <sashiko-outbox-261252@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/2026 4:15 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ASoC: wm8962: wm8962_gpio_direction_out() does not clear
>   GP5/GP6 DIR bit
> - [Medium] ASoC: wm8962: wm8962_gpio_direction_in() leaves GP5/GP6
>   debouncing enabled
> - [Medium] ASoC: wm8962: missing get_direction flips output-only GPIOs
>   to input
> --
> 
> commit f10fea8ebc22392995bfc69c8122b20e30f6fff9
> Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> ASoC: wm8962: implement GPIO .get/.direction_input callbacks
> 
> This commit implements the .direction_input and .get GPIO chip callbacks for
> the WM8962 codec so GPIO5 and GPIO6 can be configured and read as inputs
> through the GPIO API.
> 
>> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
>> index 1832685aca40d..8023ac36c83b8 100644
>> --- a/sound/soc/codecs/wm8962.c
>> +++ b/sound/soc/codecs/wm8962.c
>> @@ -3505,12 +3505,82 @@ static int wm8962_gpio_direction_out(struct gpio_chip *chip,
>>  	return 0;
>>  }
>>  
>> +static int wm8962_gpio_direction_in(struct gpio_chip *chip, unsigned int offset)
>> +{
> [ ... ]
>> +	val = (1 << WM8962_GP5_FN_SHIFT) | (1 << WM8962_GP5_DIR_SHIFT);
>> +
>> +	ret = snd_soc_component_update_bits(component, WM8962_GPIO_BASE + offset,
>> +					    WM8962_GP5_FN_MASK | WM8962_GP5_DIR_MASK,
>> +					    val);
> 
> [Severity: Medium]
> Should wm8962_gpio_direction_out() clear WM8962_GP5_DIR_MASK for offsets 4
> and 5?
> 
> wm8962_gpio_direction_in() sets GP5_DIR/GP6_DIR (bit 15), and those
> registers default to 0x8100 on reset, while wm8962_gpio_direction_out()
> only updates WM8962_GP2_FN_MASK | WM8962_GP2_LVL.  Switching GPIO5 or GPIO6
> back to output leaves the pin configured as an input in hardware.

ah, looks like a valid comment. Think we should either do this or not set
DIR in direction_input() and solely rely on gpio-cfg for the DIR (which
would kinda defeat the point of the function).


> 
> [ ... ]
> 
>> +static int wm8962_gpio_get(struct gpio_chip *chip, unsigned int offset)
>> +{
> [ ... ]
>> +	ret = pm_runtime_resume_and_get(component->dev);
>> +	if (ret < 0) {
>> +		dev_err(component->dev, "Failed to resume device: %d\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
> 
> [Severity: Medium]
> Does wm8962_gpio_get() always return 0 when the codec is idle if GPIO5 or
> GPIO6 was configured via wm8962_gpio_direction_in()?
> 
> The reset default for GPIO5 and GPIO6 in wm8962_reg[] is 0x8100, which has
> debouncing (WM8962_GP5_DB) enabled, and wm8962_gpio_direction_in() leaves
> that bit set with no .set_config callback to clear it.
> 
> When wm8962_gpio_get() resumes an idle codec, wm8962_runtime_resume()
> clears WM8962_SYSCLK_ENA before syncing the regcache, so DBCLK stays off
> and regmap_read_bypassed() reads 0 even when the pin is high.
> 
> Clearing WM8962_GP5_DB_MASK in wm8962_gpio_direction_in(), matching how
> wm8962_i2c_probe() clears WM8962_IRQ_DEBOUNCE, would avoid depending on
> SYSCLK.

yes, this is why we have a comment about it for the moment

> 
> [ ... ]
> 
>>  static const struct gpio_chip wm8962_template_chip = {
>>  	.label			= "wm8962",
>>  	.owner			= THIS_MODULE,
>>  	.request		= wm8962_gpio_request,
>>  	.direction_output	= wm8962_gpio_direction_out,
>> +	.direction_input	= wm8962_gpio_direction_in,
>>  	.set			= wm8962_gpio_set,
>> +	.get			= wm8962_gpio_get,
>>  	.can_sleep		= 1,
>>  };
> 
> [Severity: Medium]
> Does adding .direction_input without .get_direction break writes to
> output-only GPIO2 and GPIO3?
> 
> When gc->get_direction is NULL, gpiochip_add_data_with_key() initializes
> GPIOD_FLAG_IS_OUT to !gc->direction_input, flipping every line's initial
> state from output to input.  Writes to lines acquired with GPIOD_ASIS then
> fail with -EPERM in gpiod_set_raw_value_commit().

... are you not supposed to set the direction later on BEFORE doing the write?

> 
> Calling gpiod_get_direction() (e.g. via sysfs direction_show()) also hits
> WARN_ON(!gc->get_direction) in gpiochip_get_direction() and returns
> -EOPNOTSUPP.  Implementing .get_direction to report output for offsets 1
> and 2 and read WM8962_GP5_DIR for offsets 4 and 5 avoids this regression.

