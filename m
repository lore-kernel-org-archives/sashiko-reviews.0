Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236279;
	b=MMeFim+kOWCAInp3lNuYtzpKiVcRFgMHDo0oi52tFvl2DZ1/SWJMINTY4o6L364WtX/t
	 C0mAZFnIk5/Zj41GRn3Hw+Tfx0QONmfqzch7NNCZUm90VpGfq1eAHNh73PXXT4YrlcELp
	 R2BuRRG+cUPVy2BVgCAOCeOIwpvd54S4/8xIjYp3+5RPsdBfy8A469g7gZF6Q3rkvq0SQ
	 ON4aSk4IkDTOEQrznOUiucqgB4f9em4bMIWn8r5gq1+NdlFQcbSr2yF7nKVuN6SOx5btH
	 iiBOYoi5ZYTxK5vlNdNsvAL8W2bza30UroIb2ORylgeV/NfZMSVflmzit2eGn6TC1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
	b=ZXEWnoVYf3nbO4nRJLtd7t6DPIWWodKdosYDzCdENq7UkIcX8e/16ppH5PHLnE4Bdl4+
	 HCuxklZCAG0EJK+GFuNPj0mTGmniOwtNIBj96a3TCFJTmsEw+533t9WP0yM2u+LbwBEYQ
	 P2JOViiYr62bm+yiYCl651nkW5hiyki24MyYyDlfF2/5N6UoW5bWDC2Icmq10uh2qZGgR
	 9xWN52dlyAXl2tU+LMVUx3apdS5EfJtx8elv2FqcddftQO7VIj1hqeFe7UePA1P5FPtz0
	 yWo/alqH6XVtnUdrSjgJj0dZXHziDX0g6dwlNwmR9Fw88jk3qPIEUQfZi6xzZh5fwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5krBcOS;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79617606A337
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 18:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79617606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5krBcOS
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51a14bd405so1072492566b.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 10:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236278; x=1796841078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
        b=Q5krBcOSOrYRZw4ZyKgk57+ZmUKgLgrAfWWZnEMKyACxFy9uLWWGKpuIG6FQdcoS5W
         DnJE6hggFz/CWUq/VaVzDfcQlh8wqPzjduotL9OjHyTaHOldecleWKyJOkzoCXZBEg6L
         jchCC6+xDv8zRZz9SffLB/CsQ9tKGGCuOPJnbz1Iqo2LLGV6sEHh0OgnLMGlH479UcxD
         cKl+zU1yxdvtincjX6a2p22gmz+j9vYvAX0FyJfRF9YhzTZt2qrws9MZyWuLjML9+FTp
         pWCv68J2DEPQswPbXwIzrAqCzYLoy53emZTDgtyU056gCsyPmrUtAmesbSMLIhhLyeCS
         H/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236278; x=1796841078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
        b=P79MvycJF/z8Lcb9yFw1pa8PmksWd8aH1Z7jQH85h8hqKdk/2FpRdCalXDZ0bQ95IN
         FaEElGpVxOqZR3p3oRU3meFvCav71HR3KZSB/d5ZEPJL4VtLcCF4x15WZ490SJOEoGQP
         lb4OwZYLhum4W41nMjnBMFC0s007QP1qPGcluvVQ77I0saHD3OtyUNiZbAqTUYLKO1WK
         KIeITV/f9x85nuFwNKVJrYhuBWF38gJzP9k34HyZCtx8RaHln5s7CZgQnGuGyfvtDIZH
         PZ/xQ8GDgUgfVZYcPDglBrgi4bpEgdOHUXSMYbnfjOxDw6kFALfwawQGFNoaKT80cv8y
         hAPw==
X-Gm-Message-State: APuU4Z/1B6L7x1Dgv5BDjvFSLKhzi4C/ZjHqWqP975QRm5TnT9TL/WM/
	XvnOkE3d6ruGj1Gl5dYmk/bTFsMB0IEHoAz7X6tPjrLLJW3irmnPrjZ73MQa1gQ9
X-Gm-Gg: AZFdTZc2IgWe0TPlk5rjR0iwnX079VXfRbsp/C9y1Dm+hFEPXHfp430483bTKwdIg2r
	1p2zYaXMA9JCZWaPYI+VVGs3cDhCTl3MV9YvlKfq36MOa/pwNqOXmsUzPBzLJ1EbVlJQAsTOxcE
	AcO0P2B4WBYOzViqaLJGjHbsd4zr7JncrHrmmeClRBMwKIp6m8+ZeQdDGXMPOCIKVqRPbVNQDkS
	iRLBgA2r7PDBuTqG0I/khwLFCmYmb/8ZLfaSKnJoUbVi+awLVuEQ6YcVa1dCvtMUMnp4K/57B1k
	R5FbOHcbD/S2f5cgNr7li1xSwRqgGY9c1K2+0V49RHXyCIzqQWExeO1qO49AU56hrDbzN5TwB+c
	ke6q86D9jcpfJ8A6E5AP26XGYY0moAdx8npAXbVcJ4tKMWwz0sOIZI5i+/xMxFIVeiLIh4IYhMk
	Lu+jKABohk6Wyxc79pAUOZMiJFyon0ws0AvI7Sp3F6spYYLh523x9Ym3mpLRTurYeK5c/ssz3p1
	/BQSqFh+JceXcZ+LSPQYoQZxMP5Xp9bHBFUsMKy45O75NMpjdn4hiOhCJf9ktBg2GEInTplVXZ3
	iCPUMIOdHgNf6etyj4oR6JsH3iLVZg==
X-Received: by 2002:a17:907:9306:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c513ac9944bmr3344735266b.45.1796236277810;
        Wed, 02 Dec 2026 10:31:17 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1357856966b.10.2026.12.02.10.31.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 10:31:17 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <99e44c79-d7d2-4800-a72d-567c61a492db@gmail.com>
Date: Wed, 2 Dec 2026 20:31:16 +0200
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202-sm7125-samsung-fuelgauge-v2-1-4a8f2977d50f@gmail.com>
 <sashiko-outbox-246405@kernel.org>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <sashiko-outbox-246405@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> [Severity: Medium]
> Do trickle-charge-current-microamp and voltage-max-design-microvolt match
> the vendor properties they were mapped from?
> 
> According to Documentation/devicetree/bindings/power/supply/battery.yaml,
> trickle-charge-current-microamp is the wake-up or pre-pre-charge current
> for very empty batteries, and explicitly notes that top-off charging is
> different and not controlled by this property (CV-phase charge
> termination current uses charge-term-current-microamp, and the vendor
> battery,low_temp_topoff property is a low-temperature top-off
> termination threshold).  Passing it as trickle-charge-current-microamp
> causes power_supply_get_battery_info() to populate
> info->tricklecharge_current_ua instead of info->charge_term_current_ua.
> 
I assumed Samsung uses the term "topoff" in the same sense as in
mainline. They don't. Will fix in v3.
> Similarly, the vendor battery,full_condition_vcell property (4.33 V) is
> the minimum voltage threshold required to declare the battery full at
> end-of-charge rather than the battery's maximum design voltage, so
> POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN will report 4.33 V.
> Vendor code reports battery0,battery_type = <4430 0x21B3>; where 4430 is
batt_v_max, but this value is not used anywhere in
drivers/battery/fuelgauge/sm5714_fuelgauge.c, where it's read. Probably
for the best if I drop this property in v3.
