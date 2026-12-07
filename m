Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630380;
	b=c4xWmgfre5ESSRmib1cwTIcMfGTcAAM4JKolSWbv6t3VnVm58BBFccZ21J4KRIim6GkK
	 sgr7iMUPGsZOvDaE7wRB/2E4+e02xFcRuHaxAZrefv/NigO2xH85mlOndlXQKEv1RmbRv
	 6jLegHMEHw3RtnIDKfijzhVTlrYLuA7WBcDVDVN02Et4prWVg4TBf26cUXd01NXYtOv34
	 1hzrmZKnj1gcXn/t8WMBga31mWApo1KIHEtEYcqrYMT4Nf7QhhB51gjkLRN5/IyF+W+ML
	 4je7HyBs/ZmYYN0ktqQjsGYK1al59zFfDxXKHRzcqCnUlJsUYf2iDmIM+dKwDNVZAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Transfer-Encoding:
	 MIME-Version:Content-Type;
	bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
	b=AUZrRVOv0ZWJrb1LF+JcloGarDKTfzGSx3ZHgi0ZbFiWS3rT2D4z/qj09MEqrb0erM+R
	 zMA18NQhyqlYFfTWdCp6CkkS3yRk2143h/3oCFopXrtlh2gLJHAfA4zJCTdm+vFAQ8XTL
	 IoCsplGg8HB5SRGPF6/SlDowXM3lBPkqbP1hiso7GfLNN3e+MIg0Ok0eTp8ZYOXzJa5RI
	 Wnqrc/UKagTt/df7Twz/6g3/RvfI97Z5COjxJ9b5jtx1TDP3MCik/lIG6JEc57xAstX4k
	 6dUy+84QLbCC1EZEoVAsvXhno7UB2vuMb6A6R76GQtawiPpSKClBWBHeMTQ4FoyWGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZwUzMmqS;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FAA606A334
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FAA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZwUzMmqS
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so362654e87.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 23:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630378; x=1797235178; darn=lists.linux.dev;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=ZwUzMmqSraAzuKNyxxlIAmMhtQTVN9A14EZjndzSy7snxmv+HtBZNtYuXT2e6mci8H
         ABrdSwGcviAkSBVNwH4C6e1l9dcNVbyeXVQc/r5w08hev7YKQkV1tzVihqCtlAJwoAqp
         w9MT1h+I90aK3QQTrqVsb02RE82Le7w9u10Csd5oZinTqwH5C8Icf8/u1nIAx65AYwEM
         khSVEXWQT/kPHKKR96OnKVAJ0aqL1Ns5umtfJHFxo3zPOK62rc1TvP1tpdo2QjRKuL9P
         Sytw9/b4IrzCjxrvaWGVjRbtNDW6Z2C6SBh8dS70Kd0K4Pq5PRve5EIzrrz6+N0muMjG
         fcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630378; x=1797235178;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=JqzLakbyEL4I+r/GWHtdQ7IS98L+9q8C8/E24uP4ujQljU8dJLlwUr5XbjJ1CvVnb7
         1pDMus4h1GnM9wxSbc/hS5aUowsU2GfcLrZoosYubtCU+96zWBt1+6dMKB0P/P/UUQ0z
         b9A9itNTxlAi6LJIk2TFT7pvtH1l7Oj3gyM6o53gsmJPSmESB5ocbCLJLDCC3l7LvStk
         JCTa66PrMbTJ+Pks6riLx93gnPebq1LQR6mk/wPJ7JcHhmv4+3yxv0iKdMs0dI4A3fC0
         rdDipvqELAOF08N45TsoXJP5OUpb46Ex+4Qnmu/vWyORvS1VtKWgDaBoQKh9sjytJCnq
         nFVw==
X-Gm-Message-State: AB4q+uEGs8T/g+KQIMLNCEUpoxSKNH9TVa/mUKaakY4LBOjlkhsxrdHL
	4rV9XS0/7dBFpSzLcPvMIKiCn078Wee/nywyRlLx/DyJpQkY1lZWe59xtd7alRFJb7eWTg==
X-Gm-Gg: AZFdTZc9evjLL13ctX1kRqWdNDChzxurdTKL63ZLACRRCuYVlLNUfl/2mt+wHa3krTl
	T8MBtfs2UiCOonkc2m7fAQfOVV6p34wnc7AP74OCmEL+g6YiZUKeTrbuQeYa2sd6wEVjHWMNqjl
	/lrcTmAVP3O6YJDF24+phEX1u2X5r2ZvK70OtNn/e/Q1Go+MRUy/KhRo9LmAxBzW57JvtwT1CpS
	mSG1eo0uLmPmtdEzFW+PtXeFBVATDglIyqo3OSiY4x7OE4K8RDsC4vAddNa7Zm8TFl3V9E2cx2T
	MSnemMgF6vX7dfs821jfkYlJ/KTmAdPC3tjBlWxU79IJktHgSYS7as/p62ek4+EJuf06C0NfA1i
	43Kfqggz2ks3cwewfTsADPAmURlm+4bLIJzVNroa8ZN9ut5rePPRKz3K4Z1k0/GsEam6qirQtQG
	1HxZ+mjGIjc8Stf9ST+M7j0rf067Jni13zMDSAxnlqfUm9j+VWyEQbnLISdN2lEOu/zjqGKnuQu
	fB3laM7eaYy6N2X2TZW1Dq0XGF0QPtQ/jl4UHr38wFHBJos6t5DphWrI/T3C9Kkr+/FP5/EQ+O+
	1H2ru1m7eCMLqvVWhNgEAggNjE2JQ+b2CXMzFb0W7v+uH6QMqdTIjpYi
X-Received: by 2002:a05:6512:1102:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c38617149fmr2258151e87.26.1796630378195;
        Sun, 06 Dec 2026 23:59:38 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa36ffsm2714748e87.70.2026.12.06.23.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:59:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH net-next v6 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
In-Reply-To: <sashiko-outbox-252482@kernel.org>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
 <sashiko-outbox-252482@kernel.org>
Date: Mon, 07 Dec 2026 10:59:19 +0300
Message-ID: <179663035968.6.14152098522832634192@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. v7 drops the firmware initialization sentence
from the binding and explains the preamble restriction. The CS7542
register description identifies a 16-bit MDC prescaler but no preamble
suppression control.

I kept clock-frequency disallowed. Its value would be a requested MDC
rate, and the driver currently keeps the existing prescaler. I verified
the APB clock source on Almond+, but have not established the prescaler
encoding well enough to implement a requested rate.

v7 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com/

