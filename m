Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005172;
	b=OF3qYKH43F6vpnjQMJPMinKW6GQ1cmciPWQfp8QTsFj3u2tNaZ/YRQGyZeoPr3gIOa19
	 1aKyx6oWxiEkgRN11hF5jBTD10AcNiRKG+SFBy/+v8/k9fcv1epw3kZA7+HRDVLpGbEXK
	 S9cZNhKAb3ufweypZv1dz/GDYFS3yh/0aZUfHMnC0/CL+2KfkjfbSV2Uy5oc7iH6SYF/j
	 yLzoMHrju8qi5Dk7JO6KAV2cOwEjhtEuh3oLL609CLTACTSj2iXiAfYDPcOLk/gyjK+pk
	 Zxa9PZL8Vd1W3I6CVetLh7cd+kTeY1AVFRFWTTaEsBvKlt2f+zK6s7vB1Uyv9dITzng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
	b=Eg9NFFcvvQ2isGPoH/1KaGYWdfC/VjAjVNULgxN0PfNnDMRYytqZUxfIan4hxMs8O7f6
	 lbe7FwztJyVtT2+TIJeywxTpJ5gZ49KPCrP2n104yZzDdB4KuvqNmwbQgxnbNNqckHJsG
	 Re5yDCNmna5YvnjytI26/qi6R8r+lFeTrM/IKjp/NnNPvl5int3IJ3esUS8CIwOmfeJfm
	 JWecWyClHPx7+LnVa5k5jdldsN0JG8WfVBUAYw5KjEF5i4hsz3GlKLI76BS/q1RzJ2gVX
	 1iIDPo2Xlo6diwfpDJYpJ8BlL0i5AtcZT+s9VcTnOmmgSXXOe+i3pXnPeJ59s8PFrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=msF97+iF;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC402606A697
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC402606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=msF97+iF
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so213189866b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005164; x=1797609964; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=msF97+iF7cyjcu0hXUWmy5TwvRCp3Z6CjNUshIu925De5+9Ze1YJAqnjWv0zSDcNnJ
         CVhptC26ICLBwGn8eBD44esAKZ2urHUIk/679sQZV5rljbX3lmnmMCEkjg1AMm0GMLyi
         OmmUic/BFe/NSvQ8kdg8urszNSUnpx3W74DyqXGI5nToOg7080g9CrfgNcIQnsWXZT64
         h4gGObiwBXjKUZvTjkY+MM5VH8novJtZsMfRjR7CAOWJrIAMcVPGSrO7fHT2/TD5Bm9P
         QktmHIIjW2p6c+l3vgO9ouyWymKynV72QewU6wPnSvPwS+FlqCs1Vz5wpaK4k59LCF4N
         Oi8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005164; x=1797609964;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=hpd6K8yNhjpi5lOVEU9AM9jz8oQ9vxkY4b25/W/orksi09zUjFcR4K1CkJuKTv0Zsf
         y9xfRFaQw/6t8eq+1y/MtlYMtW9L/gMowWav5snBxeedixHOOiQFRA4VcmZ8n0AnCOCk
         Xcp5oXlpufSMOTLUwKtw5teV/At3kLYugmIqMHH4MN8ZjTQxU7uGkffBeFmaX+7iN0Z1
         NO4XTNhoUOHhoztnCcLqQVzT5OGXNiPEq5f8Wjr/DfL8qOeHb9AUvT6EA2XPMb+wXfL3
         CeXSM7gu1iUwzpYaXIm03sSC9YMWtlDt3PfvyHfLtc41PvFe1p6eK7eSJIdCK8kJvVxI
         cUbA==
X-Gm-Message-State: AB4q+uE/isCXtw1zuW3nCcGRutnjYQmNBg9gZkkVZJITJvjwBlrWrRM1
	0VR4zXeCuRZb7bntW1MHyGkAIC48uQNWXiUm491B2AMd2XyKNT4sPbZ2IPARZnKkLcZLJq5/Bt3
	I8j0f
X-Gm-Gg: AZFdTZfxsyupH29mk93xA6Why6zVtYXZsFninFh2lLiNUvNGVBTXPk2NdOk4IphkQbf
	1CoYVATIZkZRMMVwKbVVMLDZZ3tUDfv7vIU3xxOZOH0yksjfTbPCaAaKjK8dX/eljT/ZqO4Z6oX
	Syje7YqCxKPdm1fQgtPQqCTDND1VRDj9u17w7pbjAporeTgCMIB1tIdbSfVAXuWivzGtrae+OVg
	e5PHca5IPcISonNF3VpiZjkW0t6F1Nu8y72Y4Vk2sjYYSi/IUHXAQj2k4PJq/U7QFHHN7+rRiW5
	QU9s0mZHwmHB0mhK9Fysp+k+JVljOCz9wB5PjJW+4RuELQSaE8Pa6iRsw3P680h5MnoWDWlTP5T
	f+Z1IvmF+dHUI2p6eg5zFLpBmobL0N9xYK7eSe6lUMxifJsNVs8wA7xkZ5wpvadcJOvgtQH8uJc
	abvtEWStcMDnkWpgeS0lAD69jyR/WIkK2lOxlrL8UEu/twpucD8vSAOUXztXIRvKwTCjcB9Xe9L
	q7Dvd07V+7i0hcyba93/p7hSECaAa2cqG0cY28tQUJ/mqELEPjspos7Qy1Wf2D5T1smVjTHOkm8
	9ZS5yu0G7Q9xdc/XrLRitxwLcMQhv37P1eamsfDgPZIBhrNK
X-Received: by 2002:a17:907:db03:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c55d11f18a0mr226047466b.38.1797005164253;
        Fri, 11 Dec 2026 08:06:04 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm6045631f8f.18.2026.12.11.08.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-260948@kernel.org>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260948@kernel.org>
Date: Fri, 11 Dec 2026 17:06:02 +0100
Message-Id: <179700516262.4130260.2312329649953194583.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tOa3oVuwdiBkydvmVBXcp8sZarOgKSQfDb06nCFFHv8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lnOt/8orjYTz5suZFH3U3NJ8g+3ssmrP/NNdmF3v
 P9P+rh4RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyW5KR4WF1RftkOZkggReG
 7BkrmyKLvl28dNn2yE3tKdNta3QsbjMyPOqeIdl1LmRfkd5RxkW1ITnvv141lX7ZYCrWt7Sh6u5
 SDgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-10 11:50:48+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] clk: divider: divide-by-zero in divider_get_val() on zero
>   recalc_rate
> --
> 
> commit 24f67a187b3a43bff680836b43f4d947d5b64bf8
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider clocks where
> a zero divisor is invalid return 0 from divider_recalc_rate() and -EINVAL
> from divider_ro_determine_rate().
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index 731eb00f7bede..cc9f5cc67d4d3 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  		     clk_hw_get_name(hw));
> >  		return parent_rate;
> 
> [Severity: High]
> Can returning 0 from divider_recalc_rate() trigger a divide-by-zero in
> divider_get_val()?
> 
> When clk_set_rate() updates an ancestor while a writable divider with
> CLK_DIVIDER_INVALID_ZERO (or a writable divider beneath it) has a zero
> divisor, clk_calc_subtree() stores 0 in child->new_rate and
> clk_change_rate() then calls core->ops->set_rate() with rate == 0.
> 
> clk_divider_set_rate() passes that 0 directly to divider_get_val(), which
> does not guard against a zero rate:
> 
> drivers/clk/clk-divider.c:divider_get_val() {
>     ...
> 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
> 
> 	if (!_is_valid_div(table, div, flags))
> 		return -EINVAL;
>     ...
> }
> 
> On architectures that trap on integer division by zero (or with
> CONFIG_UBSAN_DIV_ZERO), this causes a kernel oops.  On arm64 without UBSAN
> trapping, div evaluates to 0 and _is_valid_div() accepts it when table is
> NULL and CLK_DIVIDER_POWER_OF_TWO is unset, corrupting the divider.
> 
> Returning -EINVAL from divider_get_val() when !rate (or !div) avoids both.

Yes I think this the proper way to deal with this. Make this a separate fix

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")

-- 
Jerome

