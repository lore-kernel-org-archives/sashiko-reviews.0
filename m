Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088393;
	b=fbJk7018LhSkVIIMnlAExJEHICoW4pzpbJxO5wnlKqo3BK+MxyOYfBj/kh/3pae7kvDn
	 U5nRT75hBrAGeFjB6j+bfjmh7eTzH+OjXPNhgq1wEfwjzTRNvrthdfqVlbD182V53gUGe
	 fDGF0bLgWGjLNLY2+pabwlArQuc7LV+RkduPA+RPZJGWHIdnI41QIO8/COvI+v2neMbnb
	 NzlVyWeDNwWx6uqRU0FjLju9SA4P7CgqA64jEoVHPjJ3DkTuumfh1aoT7rN850zYob+Uk
	 V8yza4NewuuMqRWZK3p97ZZp1spewF3xqfP0FwoggeJFHCHoH1IA17unI7uDNYYd1nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
	b=IKTLt3K8Aym6UAV8kM+mRet+w4Culfdzcbfcoo9rh200wh/SqZ/Z3nicfK/Wp490YLz/
	 q2hEutOu3UdVWaKT8cGCXnYntguLkLxBTRVm1e8sBdc+SbCAgb2SOy1MAdT8welFXZiL8
	 KQjEqy8uy51cVSrP+QIWfN+SoZqlWiHJiVcY7dT2/EUZ7Fjlsxm9p/Q7UbHf0SzBLequj
	 Ibp/sep+48Kdez8W2IWafL1h/KaYDvTnBsT4Uxyrx1m8D8rUvFmITom8B9U2I7HUDRcpg
	 uWXGNYXeRNyoV9BFTOB1xuONgRtvDDH1q7g0J4pTdMXa13t4+JM3I/TFJUQH//q8xIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XttXJFFz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA39A606A325
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA39A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XttXJFFz
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1685140d50.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 07:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088392; cv=none;
        d=google.com; s=arc-20260327;
        b=f9ihAiAabA3mrvsM8RUI7NtxI3D1uFyHlPi7hGUEjw+FzsMK1xW4j/XFDQ+/JJyE1v
         I6ZDwO2T/+5+hly+akdLM9jufm4990KK0FJDYXya5sV+gn6/eznBnl95kYS5EHaK8G+I
         2PFPFrrstT36Xhn1AbPRGOOzMtd21oit6fzdEklC4SqhNgJEeKsa3iH/4951E6W0+VJU
         MnXIjNPZnrWRaHkOkaBJFlnG7x1HnmZxhJyM12QABe2TLkXVHtyapXFxOHbJuueB3Pks
         L5aK2AeMZZGqnT7ofk7M65wJ50emRhjre6fbTMQeEq89Qxu7mrOzn19uuM+kTsgLr2sg
         mKRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        fh=DMBIdvkmI2fMoK2XzDa86cekmz5A/TB6vV7fBzRBfKU=;
        b=hhK768lGc2BlULYJJxfrUIqD7XjV05l0WAtFUna90UyDN54R7GyMptNHtD5KhHLQKW
         5XzM7Fa2IyNAC5lyKiO6Fe6PVZmyHw+V/N6R9DPltghqIM05qIIZW3XdIWwKKiCXQ6SK
         C0lFnI4WFGWp7vqhZDf/IH1H08eKwsEVXtjR9q4hJud9T5ZCdNjNavzhizS5dwcXLDr+
         nFdTnO/QPSy2bouiGfDiznJd9ebRvAOhKFNRa/b9ikWx+DzlJ8fQjje6KTd0M5ehkjW0
         a+8/P1P/Q0jzaiu6SXaLkb6Cc0xN61QglmIMfRd9zOI9mciJiNIPwMBcaTvwBiblIMrC
         u/KA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088392; x=1797693192; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=XttXJFFzf9u/SpmH+EnTadKSyRPwM3mHsDI6qaTW5oW4WX84FMYZSb8YLNNHkfS6S/
         uYfGgWFjJ1jihpb6Z7RF1k8MN2t0uCbb/7TNjslXo/Vr2V59QiU0yA+7XJsd/w0sh4K2
         Q9HWD1Eh2OC08wJMw98N73O5xXAFtk6mU3kg/DUXNIk/jZsBVV6IDZ6KKJ7pwmVzIq9k
         sw7xvchqLV4knXY9YdjMN8cyKjXm2f+8k0jEKlTibNORqXgoKTyhNNnY5ymhNCi8kQVY
         NG4YcpNgBfTGvr7I9seyQowsGXPjqJHoAWiAoRlTUJcQAkdPhWKrUc6A42aTfFRAm+SC
         G1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088392; x=1797693192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=R8m2txO4niiJ17P2RIQNicwhoQqCjZeqEZcQgUOobhaLQMzF14hGYzY9tLP11AsULb
         s4/jUZB1jmm7wMKoJctJmhLQxgCIb+JhdSEuTfzTTBJt2A71D6/FefApsrc/heEpM03u
         6kJjCfdM3AM4/wsC13YFHGhZEKs5V0eLXdJaJiCdi+8x+fbdVybtBPogLaOcoHgFqa8U
         ozxaEXRv+ZNq7tBj6qpMMcBQx6ak2jzQEgQJYWViMqizcGED5aqsUzHarDInnqPHvb5u
         mrI7H0FK9+zKNUtrRNkP8vyIxHxaQkKevsMX6rm7y6J6b994UvjPLv1+12GylmWhfp4v
         efcA==
X-Gm-Message-State: AB4q+uFnswQeIhIpg4B2jv5pXx3tFd46eh1sjN930OByjoXXkSuGgbrk
	MUBvdZWUcfWAo9Z91k3yQx+DcwT90QaTvOj31qHwc/cz30jf4ZPNiPV1NnP7hcpz+DFq3atJO3u
	BHJsSviLWtqM4dq0tQZKMu+SZ0DUlu6SDaJN/
X-Gm-Gg: AZFdTZd0dJps06d0OXeDQA4ROUqo968TlZy53mmDq9J8Hy8g8VZFigdkHG7vsXhqpff
	WiCLqR0MDV2eEsFqIcpJcKrvWed89fvGmohXqLgJ2iIW/UMqrsmxGBAXvdvpH0PqIs2RVILlTUI
	IURSjoWEHID5ZKXsHROsthEcXxHplBEz7E7qssCRpQuNH8f2Ehpb7wRrai7JzK083KDHTvp0x/j
	JmjJUUAK6hLUSf+rFX8+X1qAtrueS2OvLFy2MoAegMjzI4vpqE39In7ZjsBZp3/ofco/YW5Cvh/
	CdUwNMoUa9gmMWYi2O/qm2yZYhDvuk8ecLIQs8ziwvPYw1pot+JmtbOCfI2Vir6YkwMyVDygPlh
	bvImCaNIuwcBjgpNVabt4fp3eBK11BatZ1ba5tyRkkdK6Wr9y9jZEyukpfvlwz/KR+Ryb2U2RAB
	lKuCRu/vPhP4DD0Q==
X-Received: by 2002:a05:690e:144c:b0:67d:be72:877b with SMTP id
 956f58d0204a3-680644d761amr511531d50.109.1797088391762; Sat, 12 Dec 2026
 07:13:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <sashiko-outbox-259217@kernel.org>
In-Reply-To: <sashiko-outbox-259217@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:13:00 +0100
X-Gm-Features: Aa3M54pLmclzr0JD830jbxTfXYaMRitdGY9dmjjkFl3ER-QsuNPAjL3gAHK7eyA
Message-ID: <CALcvxfEjxGX=oO_3jW5G9H9K5P7WHvwsH3aJyWowCFfe2-rF3Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 6:01 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] regulator: max17135: max17135_vcom_enable() returns -EINVAL
>   core sentinel

See below, and my reply to Mark Brown on this patch.

> - [Medium] regulator: max17135: race setting vcom_registered in
>   max17135_probe()
> - [Medium] regulator: max17135: constraint clamp overwrites DVR in
>   max17135_probe()
> - [Low] regulator: max17135_vcom_of_parse() treats 0 uV constraints as
>   programmed

All three come from the calibration check. I have proposed to Mark
Brown to remove it in v3: vcom_registered, vcom_programmed and
vcom_calibrated would go away, and the driver would only warn at probe
when DVR holds a default value.

> - [Medium] regulator: max17135: missing power-down wait in
>   max17135_probe()

v3 will no longer clear EN and CEN in probe and request the EN and CEN
GPIOs with GPIOD_ASIS, as Mark Brown asked.

> - [Medium] regulator: max17135: unsynchronized POK IRQ races with
>   reinit_completion()

v3 will call synchronize_irq() before reinit_completion() and wait again
for the remaining time while POK is low.

> - [Low] regulator: max17135_probe() ignores active-low polarity on POK
>   IRQ

v3 will pick the edge with gpiod_is_active_low().

> - [Low] regulator: max17135: max17135_probe() never clears
>   MAX17135_CONFIG_SHUTDOWN

v3 will clear it in probe.

Warm regards,

Michiel
