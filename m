Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514640;
	b=n2/91Q5TeBelQ4v8+nNmQTeZE0lsQM92qMUto57JuESNgvIVNhiXqSIoTVeg2WyGSHRe
	 V2Y3r0sf3xtNI9RzHk5cpfKJPpKkIRr/MWjYOqxn08Iwr8si7POv6DEaOfOhwSq1ZNWVq
	 0GjT6JMAJ2lO2/Nn6qoPnRUKHnPe8g4mOxyYFAcnPTkfUO12818GmTdzlSvbE6xI9eCYX
	 /+8oJyx0wh6pfZ4jAz+pCL1yiR0eLDY0X1/TpahEkg3iKVwtJ+LtGh3M1pBhwn7rq9Tja
	 7b8JC7G7YEUuUxosk0TW15OKdYbEMCkcfEdLmU3Lhu2/CGn0ocRfQo0WAKuCRwxp7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
	b=2sJnKplutLWTP2q9jfnT2lAD2hIxVPatqxhCQJOn6YND9ij9R3tDGEHt/5VCXH4kkSW8
	 2YwPT+xvDu5m5gb6b0hC0QKoHOGnPFzNPVq5E1nZG9gEv3/OiB+qztJd3LQHYTzre27Ys
	 /JBsofN8UPK8RHV6UC/R3i3/DsWKr8/d/f6BydplQ7nc3Bm7SSJt1Ishesq+I9hId8pdp
	 jrtbJH1jp7wmkl+eqdxBZghKknSRuVbWjGPu1PahdXcGKwAr5zORaIo64NsWYRW4+cWaR
	 sBBMXtdpRrUr4d/4FVvKdFzmSYRZN6ex+ejTAkvZRVQE5J0keCCaZxU0Sjdst/zw1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HZ3OhW73;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113B0606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HZ3OhW73
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso368508f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797514637; x=1798119437; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=HZ3OhW73y7XB6z/Is1AJQfGsfYCK6KefCBmDsljF3Fa2AOwsFNcQG51rxH+IRUaGAe
         lTzdCSXvOXdvHPZAkK7ZFBJM6ZbMd55I2ErMwGsvW7nQGBMYV2XqGVv9IFiBftI087zV
         mDvo5nzaKVO01s3SOUzrgdhnHWWVyBQCo0vqyNzsJ8HSlf1g6uRbR2UI6f6oMlZqu5tM
         pM5epg8H3zmmbqQCWJIjVz3QPDG+40m2P/DaQC6c+uwcDLaB9aol117NYJORMJ+kRNpN
         CPtd0TWLCXcAI1ZI/CxJ9eKh7bIT0G22ZWb+ym/mf8PtZ4eg8uGQvgFJMDpopSMQd+Jn
         ZIkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514637; x=1798119437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=rYPJyWCfPZyA9JkifVOxhaV+kpRzlNBAzQ8i5nvsisznkbmHjI4VnT87qklb5Fp7KL
         kq/cp3RfSSXURKpC+mlNo1lI/77cCwd0UMDVjhBEk6HalIDbdIIJdTZlLLlA/AWjsZnH
         DNIBEptDHKKNXMPLjoBxEIECEU9un4FHUL+4IdOepMVeUaLTcvx8ceWbueOGiRbYUobg
         P30PtawwI7d1gXsgj63GdGoZYVPVtKVyDuDlYfFwydMNNzQJweV95QtTHAMaCSR4SDnN
         nzHOts6ODLBExGNwcTKeLzX8cRQ0H1A+BsA1LdFS2YwKpqGQZzabaaoJJDQFGZ7VGVHb
         RjpQ==
X-Gm-Message-State: AB4q+uEVx+8WhI0/U+h8VoQkivhew/pxT8z7/YTLSEgQUU4h47L7/iOG
	fbzSn58XLQxpZ59zLd8bID7cb8woYgMPwp30SDqY1W0Mw2NdQ0hpM+Wsz6hMiDmfB4mxR5+HW8J
	M+4Uzvf4=
X-Gm-Gg: AZFdTZe40MMD1W3lu8DTXkLP0sJ74/y4PU/xLiE+RE0qr4YqlH7DP7h4ZDzDpnCnOX1
	zBuAfsrKvshYODgdOLeaOQ2XBGhsBWfWF0UlJSI0g79VH+h2AHe6DvXMzIyMxpdwaS8J4wIN3vG
	f/kAqFbvOV8NxpDSHnHbdiiPDqbE22kf9ks3diMW+vYaOcnA5qmMXQ3ULEAPQbpfFwm0pq45I82
	M5r/QjvEzQOoueckJZwnWzU5+4Tiqv77kbjMC7j7YPmq2gNOf4w+Z3d8c9em3K7dIvsOU66b2QE
	atjhv5NBcLEddkLxHgUSGkWFG1pfKBnog09Gj7kc3M2Knpbf/BqB9IEW0GJKu+U2j3E66mJOv5X
	r1kr9joevWlwWAANLk34WbMbKxjOIrabLEynOPs+3s8TBWIY4tIobQjjei6THD1UWcMEbZMdixT
	16aXFhvHTCC6r+TOxzOjNq+VFBNbBdr93d9QIQXfDpjhetY5PuhlBOjqy6hPl+8+RBjPRxPs6mt
	PV3d77d2SNfRpQbb2+NQEiO4rCPlzq89YeRSQfsm1etp2oHcQkI74aNRHzEW57AMvmb9PTIXAyN
	w/eLg4D73W7bHeLxXBPCgDl9Fe+1mA6HMBlVSXrwzUQEeVUDt5fL
X-Received: by 2002:a5d:6f0d:0:b0:4ec:4dad:e43a with SMTP id ffacd0b85a97d-4ec4dade5ebmr2820883f8f.49.1797514636523;
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm13584455f8f.7.2026.12.17.05.37.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Message-ID: <29601a3a-487c-4239-bc2b-9cc707a7c9ab@baylibre.com>
Date: Thu, 17 Dec 2026 14:37:15 +0100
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
Subject: Re: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
References: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
 <sashiko-outbox-274941@kernel.org>
Content-Language: en-US
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <sashiko-outbox-274941@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:55 AM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does snd_soc_component_update_bits() actually acquire component->io_mutex
> here?
> 
> In sound/soc/soc-component.c, snd_soc_component_update_bits() only takes
> io_mutex in the non-regmap fallback snd_soc_component_update_bits_legacy():
> 
> sound/soc/soc-component.c:snd_soc_component_update_bits() {
>      ...
> 	if (component->regmap)
> 		ret = regmap_update_bits_check(component->regmap, reg, mask,
> 					       val, &change);
> 	else
> 		ret = snd_soc_component_update_bits_legacy(component, reg,
> 							   mask, val, &change);
>      ...
> }
> 
> Since audin_probe() always initializes an MMIO regmap via
> devm_regmap_init_mmio() and audin_component has no .read or .write
> callbacks, snd_soc_component_register() always populates component->regmap
> (which uses a spinlock via fast_io).

That's a valid point indeed. However, as far as I can tell, there is 
currently an asymmetry in how 'snd_soc_component_' functions manage the 
'io_mutex': 'read()'/'write()' take the 'io_mutex' also when calling 
regmap APIs, whereas 'update_bits()' only take the mutex on the legacy 
path.
There are likely good reasons for this that I ignore, but since we don't 
know if in the future 'update_bits()' will be aligned to 
'read()'/'write()' or viceversa, isn't it safer to keep the proposed fix 
anyway?

> 
> Commit c8874647313b ("ASoC: meson: add AUDIN driver") therefore does not
> sleep in atomic context in audin_fifo_dai_trigger(), so both the new inline
> comment and the Fixes: tag are inaccurate and could trigger an unnecessary
> stable backport.
As far as I can tell this shouldn't cause unnecessary backports because 
the AUDIN driver has never reached an official release. So far it's only 
in the 'for-7.5' branch.

> 
> The only behavioral change here is propagating regmap_update_bits() errors
> via snd_soc_ret(), which is not mentioned in the commit message.  If
> switching to regmap_update_bits() is still wanted for explicitness or error
> checking, the commit message and comment should reflect that and the Fixes:
> tag should be dropped.
> 

-- 
Valerio

