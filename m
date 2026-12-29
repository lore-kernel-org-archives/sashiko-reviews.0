Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798521563;
	b=SzYPXUSIOJMwrGUww+lREqJjHmc5bYGZ95PGnPNLG/ROscwz58K+Ac2PbPNUmD3Tsa2O
	 qvEdQh62qoVKqTGOdgp5o5GXZTvZL4dwkcr/tzPJMQxgMlAoZPYnDVh4tf5oQKWLuphnd
	 QKVX+u53bIn+8HOzwpnJisjsbSh10HkgBmmguQPauD5gLs6xPDC4GVGaSCu8Z65hFyxyt
	 361XFjfqy64b56G4mdH93EkyvUkPIgfXHsR6+t/DFZP5/iIc3H4geg84axsozg2llR1GG
	 rUArfnm1Cr5J5wPQpF/ye0IYip8dypLHYxO2wP5OP5IG5vN1hxrjEO5Nh0A85a2ixew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
	b=igFI4El4HMxrpqOQZNpGAW2T5eye1VSO0adGKuuxytqkB0yJjafP2IR4TyeAJ5OM90gH
	 VDr2qHWxSwZVSKvceTx78J810TyPhsrINYDei6QjdTnssgBlQa9RKSH7cuJNnogtrtCh+
	 j1mF9gzrCtMOYY5nBcMoh8KLY2pfLjwQM97/gseKRV/fHvPYcaJh/ePzf+7xHCsAkYV9G
	 Wx9xho/YXPMZWUy0Ybt4RyIF8fCM3aYLGkrLAPzZzsoRjKWcjqhI+TeZL8vQVU8vJoHdB
	 JoCzki2VdYtY/Ak94X0fLR7u1gPBWY6+QBNMMyToSV4wiMjCw+fKVQKWK5wg5Jh47Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqA9k0RH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0420606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 05:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0420606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqA9k0RH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so30522165ad.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 21:19:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798521562; cv=none;
        d=google.com; s=arc-20260327;
        b=fJAMoPUv4NoCa7ene5zUJsmXbkg9ziSGqV6oQSGeIem5dDAiQWQYTQ+bsqCZfZF1dc
         g0z8p8LlM/iFETjZN+PzbVJU/JhAYHrPVa4jX0YBya2AYjQag/IF+Q+OklTCyPOsuQ9c
         xTUGwCXHGwKxysORUehrlHj623OvigENASz4tdqz0vTCQAgRE0ZTGBrjWXIalW9hf55H
         9CAtweQmDJIGgb3giSwIbN0DqCSOl9WZU0IGZUqD3gLx8DBVSg7UhnoZso2rVtDAfvVn
         kE7aVnxBpKV0mvC/Ayt3M64qfIzypzfwqG7IeUI3ZbCdWk3TzebkZP+HZEnjx6a7kQnV
         9MlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=pFzFmXEcRQPgM+8kbEb1m3v9tPOFxwgvEeyaaHeL5IMFk7TZwo0p+xYBHTBycW1ut6
         XCqJceF8D+uOJdjMXKuJO0i46ar4HpxbTescyF1uYeJC5Owv/y/CJ7/OCaz+tPUQfsu6
         O8Qvn+jL8/8wdaTIQOh0v3roKTxFg3TFs7rlKVaCkGX063r/VYcppsPkL4bXk3SUhr/d
         dz4ZAp8cB0R47FhYyO2niKDwIUJVUAdal84REmyGe/CkORvOyKFULJ82Zqj7IBmnkEXn
         x344oUCQitJVp7Hu4a39OUK7Zn0dxDNfwKfVcjEkCuSXu7KSXO23b/ZOsiffhJQG10MO
         nkpw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521562; x=1799126362; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        b=ZqA9k0RHiWDGPYLFhhy8Bu60a8TsC3VOzhNTBQcGEod7R4mZDEPWc8MrmJj/5HO6ar
         fI8ZvMklWovvmmM5Ui8UUZdslfUITkVmU0ryuKmviGGJaPu7Ud+Q/7/GNrPUFS22A6N7
         RwJtvEK5Yt2tkEzBBRVPWRkc2GDqmwtwagYltrLZF08FgFACkHBmMPqvqz6UQY+/M3EU
         9RUbsRJ17w4m6VROb/n2DVO15fu7EliOjmA93WQY2LWhgzpZZdUI2A2IhhRWTGydpKgL
         tMJeKWxg+4ywrRoOa/MVd44fh0UVgrzQppeVD/SYCosOnzSnpGbGBiRUMcWsXa2fUjf8
         fG2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521562; x=1799126362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        b=C3P7tB+d6f4ZrBr8AyeaK2lgjCgZC4ImrFhj6YeTEM46Dkyr++LSuRJXFsZYXZukWr
         mn6GypcpT+db+T4yslzgh114B4DWrwNpDAAqRH15QBx0O0B/lF/8HZapYLLS9b/DTz4j
         MiP7NQPapqaFLvs7ocpUW0F0P07VDiqWoNMdmUFBhEtrXPSTZFzdOc1TxoMi/X148Kyo
         o9EEAsI3fxkwUHU1qtcQssoCQ0V1XfBxAWJZCCG4uRmsjO245r3T20LqPKQy8eyN2eMS
         SHcE1NLzBeYlPD0k9s9I0V97c0zM93PCbgzG1Pgk7J42qpBa07dR0wvk7pZgla4fiW/6
         mFYg==
X-Gm-Message-State: AB4q+uFtKrqXMYlz7JeeqlNHjwO15Chu+eeIXXwHkSFebxoAjLusKUey
	fP+b/PncVHlMQWK91BroFLFN6WCmvDe7KSxFq7GaoBxdyJs/wG7fEQ0a81By+mYzDRWATpRGEjt
	5BfedUm9EWTbd03qhM/prHFmRbZJaC8o6fYZk
X-Gm-Gg: AZFdTZcQE0inUHaBzYbQ09baGzT84P74YsElmAmo48IcKGVFV20TVqDaKYE7O511imA
	bsF+wCH8WI2uYNVuiDt16Ci4YTMK2T3SsaObj3SpdRmoeI6/9nhzghSJhlLyhnZQbzuq1xW3TOv
	mo8Uw75QZ4NBFthpFsFUMWlLrqIzOOtPFTaJQrOct2PmZZVkbLUgWstM7p4/lN7dLLorYPYxWCx
	SrBmI3ezKwqY6Co54VW9KsMIou80CCDIFvNPmvZFch9J1X8v+ysIFqeOZI+Ah37vaCTXIaLYBIb
	sJIh1iDChaAgXTdtdSuXScGtUUZIApjU1t1qomwgyaJR6kz1zJ/2V15ikaWaZSSf52Dhx7Bthz+
	xYk8MMQJJZW0aAJLDqqswu/Ko9OsKzYBYQGlTGRtyzbCoIMSD9EN5dFakJMq4insJAcnyd4B4oN
	w6cTIGIHCGda5/Ugq+K4Av4FAr0K+Xj+ApKB6W0MFLnAP5z+rjWMQLxkuZChD8Gw1S7qzDql0O2
	etcwflcGCPw+xPEhTU=
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id
 d9443c01a7336-2f77225aca7mr127878735ad.33.1798521562049; Mon, 28 Dec 2026
 21:19:22 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
 <20261228111426.153806-4-phucduc.bui@gmail.com> <sashiko-outbox-290305@kernel.org>
In-Reply-To: <sashiko-outbox-290305@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 29 Dec 2026 12:19:09 +0700
X-Gm-Features: Aa3M54pHoma6oYK7v4GNggZPr6J1zSNw1v9BOLIu0RiGWtHM3IuKvEZPz8uSzqw
Message-ID: <CAABR9nG5Kr_Tv5VjWKuHBeyAjzYxQK5uJf4ys+HeWm1E15pQUA@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> CPU0                                CPU1
> rockchip_i2s_probe()
>   devm_regmap_init_mmio()
>     regmap_attach_dev()
>       regmap_debugfs_init()
>                                     read /sys/kernel/debug/regmap/...
>                                       regmap_read_debugfs()
>                                         _regmap_read()
>                                           regmap_mmio_read() <-- hclk off
>   regcache_cache_only(..., true)
>

This race is theoretically possible, but very hard to hit in practice.
The window only exists between devm_regmap_init_mmio() and
the regcache_cache_only() call right after it, and only if root reads
 the regmap debugfs at that exact moment. After that, cache-only
mode already blocks register accesses while HCLK is off.

I would prefer to keep the current design.
