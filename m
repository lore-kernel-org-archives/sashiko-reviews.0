Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678151;
	b=3ymvNupohwfa/fGk1tWxVkRZ//NsC3wWrG4wkFLS0d1Azgum/1f0SDHWPCjXjKTQbQPl
	 jGxLR7I1gafxUTEc2dQkXx5NDYQrNXw4qubIvYG52gUSWMhBhsKUw8/WAMUaBl4oGz9NE
	 GU3qf6sXOlwaFrNGRAdMLv8iwAy1sJ4gquF3WifbKQgb8jiftfbh0aizHAfWHUcPfpQm+
	 l62kpTHxGz+orhjf7KQKPsMlgJCRtXiReHN85NfAtwaYc0qNhzlxPhxPTonVDpahNHNdx
	 3ewg0Mu+IdT9cpI964T+vfOZQ1P/ODkmPGme9SGJtjOuESpY1oqfZGAtaap0d3dWF/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
	b=4JuLjsnlWGcNqMguuBDnGLV/ufxDkF4/9SxDRgcKdTYM87Vn29diZU0FOkgPjEYLJizJ
	 +yRDNIBDfW2Nahh2vrCLKEwV7CseTq/HtkbS8V8vO6pUdfoKSN8eMN8i0D+BjJfvYozPg
	 v2XcxrHFJ6USVGBSj0g1nGugmKGQneL/JHVoFjeoS52N3D6oesHYfFbZoXZALb/YQ/dMO
	 BybhGQHHjgOrDEi2kqB8eTKdgUXescGcsKvHjfEr7u9i518RehYjArHY123AD1xiRJWH8
	 tyOuLCN0eDQE2zby7LVrZYi1MfSO4qns3o8nDiTQIogxcqXoer44RBOpywHMtcPZXrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5LqbiZ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A321606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5LqbiZ1
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04b676219so24178605ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 13:15:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678151; cv=none;
        d=google.com; s=arc-20260327;
        b=bNikGnISITSG/QVhTSxisx4JeNjcrqCldxAd+/73ohUn/cHiThuTC2M1rsGayLUVTr
         B78rmJk6D+pGALwHrA6EWINHIn78hUD8l4CXc87qV9jKrelDeKMKJmfPkLVaWAznltm4
         auYMd44Kj/SIrWwW7v2LGyb+Gntg95chzKXEZHetRdZuLdFsheHhzr/zDDBo1S0g6v64
         bdRzlkWVIjENHDNHGDANLl8dmAXgdkMLODT4SV7RUIseC1nx+tzdf7yEpg+97a9RLSXO
         3Fs+CoZfx6IQ3fsuA8fI3njXnsNeYjGH9e8P17K+m+oqoJ587tfpBFUvT6/hWeEk/fUa
         kB3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=d0FuXAcUKbLRuhY0Sh73XA7EDI9C0Ou2y1fBMMpjN/pNFpzdmSoRaBoZq7sie1LkRh
         tifHxzADcIR1rVtDl9p/x2vXeyP4Yq4kWOI/QZ31Vw6SeVh5ChhoSzDRyiPOvGaGOK2O
         hgSrViCZeK9Rr1ViIOh0Hx7q5oHk54jcLI/OKW3OS3QMRXXp3kcDc6vp0haRVRK0ASYt
         EgQPcImJg13LM0hSwW4MD2wCYd2r1l+Dvq5uRI91qFX0uBEHUcXAiqPk7n8rBziRZ4Qr
         U7X/UceC0W4Y9RUbNnccwBz9XEzA6lbTR/odFueye80RZKFJWcULttz5S1Im0okM2p/Q
         QHoA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678151; x=1797282951; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        b=g5LqbiZ1NLwOx5lKw9fziUIsDZtkcJlcvCOsmUTJeHfmfTfw5Q05A7+tK8SmnO2Rko
         9XnUQfZXBOIaOwHM/kmEtE5Uxm/zF3bd7iIB694CHMDP7k5UDcFXUpQ+wlKuGvZevTZG
         JokHnctcQzRLtJl506ewJC//VTX9MiAE/N2TKUdpwLSn6mZuBESZQ6XzLF2IsH4laGj1
         DAldprTy3TJvf637WDDVc2HxhFIARq2HNMosW6KiMJIpbSpIb7DkIeHjxzNpdsbZMHmJ
         S8UgiQLvjFnEFATZF/TZ6/lUM7p3hZ/dDR/G27tJ1CGSlcgORtr7uUrNBgt0eLDLGFdl
         eTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678151; x=1797282951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        b=bVEKkLL5+g+h+MoGYb/McI8nOrSG3txUKTH1psSm52DGfXmWsGmcFBl734/j/5AHs5
         Cinepnxn8HlsgcUNxj0mQdXnQWmvL3GL4AEQ0MNrKTVTSCWbdDrYoQl3Q6VdwMTmrq8l
         LofjHZfoZu5eTw8OnVa+4JLzNsAZevfss5MNPk8QVJgAwjaGt5m9qD6J893VHu+yQiy9
         Nw7e8cppularcBcjEhM5aNSE/4nBJCo7RGja8i1KL4Vet7Zmt5eh35L1WRORfeLk5Vn/
         K24lQyLWEvWo5IUyzpjSt6V2AM7PQRyV/W1JZxILDgyrpsjqfhUjQgQcbd5ysBM8RLAT
         rT1w==
X-Gm-Message-State: AB4q+uFxWj0XqP+oj2KkWMz8eG9oRZd4WrNWlLKOxd4z3HX9jibWrRHb
	kOLCTznCq0quh1ipj6fYlvKqiJd3a2Vvmr6ZZuS6+hb5ZhH+fi0bO3za3QOVsN+rzdhJ4syZ1Ij
	5wtJXINXIj3jztbuXoYdcajBqnb5LnvVw7L/n
X-Gm-Gg: AZFdTZfY7zHgTVhHL3MT/nwUfo09vLrdslkuaY8BRqdpFUYkyzZH5LRgS6/1N5Bg6gb
	BKcR+NSU1L0fh/Fgazf+JH9hujEQrmwOEuo2aiuLn6KWh0TCs8fWAEg2GC82UN49o/b4rl1u6iA
	/IeIX+exUHXdgINFQhpprIJxtmZ82yNzHWKfCn3r2emxdJrWnjxw7QT/rpLlYB8rJ9unW+l4h6h
	aKBjh4ENhkBr4P1vDKUfOnA0om0LGNDteJqVJ8qXQBuhMHAcAjeUynhep1Vll3Wx2jXq4dDuPKm
	VYx4tbbap4J5TmaX7FBJIUlgovdUZW9oyWFlg9K5HUCV8wwLUWFwyWjFwlweVYulqY0BF77fO2k
	PsSqqnj98GzLkYVck1JujUb8RW+Xd03BKhhw9SK+ZCO9+RIR5Z40GuuOANQ1nyg88KP1f2qcxaZ
	aq/phDNj5pr9+n7St6aIS6lF9Tvff6vmXm4jC0LowlytVoTaCqapM=
X-Received: by 2002:a17:90b:4e84:b0:3ac:8897:7ba5 with SMTP id
 98e67ed59e1d1-3b5e06a9134mr10242024a91.59.1796678150663; Mon, 07 Dec 2026
 13:15:50 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
 <20261207114353.491662-2-phucduc.bui@gmail.com> <sashiko-outbox-253961@kernel.org>
In-Reply-To: <sashiko-outbox-253961@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:15:38 +0700
X-Gm-Features: Aa3M54phGtdUv941OwMgamTZFUCBtwAH26AsgMi6fpDCrtr1oBlWP8xUq7TecLs
Message-ID: <CAABR9nGmo-yXTRvE_-oLBV6MefHpow=1zuauNyPRkT2t3WBxBw@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: fsl_mqs: Use dev_err_probe() for clock errors
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Will devm_regmap_init_mmio_clk() still log via dev_err() when the core
> clock defers?
>
> Immediately above, devm_regmap_init_mmio_clk() calls
> regmap_mmio_gen_context() -> clk_get(dev, "core") and propagates
> -EPROBE_DEFER directly. Because its error path still uses dev_err(),
> probe logs an error and returns before reaching this dev_err_probe().
>
> In the TYPE_REG_GPR branch, syscon_node_to_regmap() can also return
> -EPROBE_DEFER and still logs with dev_err(). Converting both regmap
> error paths to dev_err_probe() would suppress deferred-probe errors
> there as well.
>

Thanks, agreed. I'll convert both regmap error paths to dev_err_probe() in v2.
