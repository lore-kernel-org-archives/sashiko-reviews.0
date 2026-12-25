Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230671;
	b=NmEfRJsysNDvlyQsVrNnmy2SdEgiICL4r77s3C4jdxZIrSJ1JJjtZRLvM9/PlEY8EUA6
	 JbEjBBf7x+XKOAccXfXtQ3S9HM9BEHzzWCWV3nhz0jRFnjmfeFuL5ENZUsJyRxecfrIV+
	 WMt6/nGT2PtkTBf8c01TYhgXzERZEEQyO/zWShToMcsLEbArHAlSBirHVBRsVesTkFWqq
	 ky6PTGT1553XudPYnqVIV+2nZo1Wr9e9GGY9X/NHbw74EkHTUFAKN1RIkFX+GzIzb7jiZ
	 EEme29P9BsauYP2tAQIrA593p+aH/2HX6VyUftMRGu8ZjF8pQohTaf4Yl12c4utXF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230671;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=G/7cB/MM86QyGZ7E3JyBxK8rDlMz1lAy5E5fdHVgeI8=;
	b=ZLyd5qqSrh6P8YfvSyQIk/ci5HY+dWz0/vSk/zdnFDqaQK4k8XKBuTVnzl146nhgD0BL
	 KGY95PzhasMKn0EjlZ0nxNgvlVNsFiNbIuir6DnkHTL80UnY+FtaVJ3bmUuAhYFsKw8kq
	 4kJ5Gr13x8wyEyUnIGq9hZ0N0YC1Bw+OaF/u+rujijYmJDqLHwaKDrT+9M2obvU/QR6EL
	 JhDQnSPWo3TWKC7bfsk5vfOePwkXM2W8XohcIzLeLytQyZZ5hJZ1kLDMeO5iuCOwtI/il
	 RQbkp/lIl8tzDB5ogHiZg8D44oc0RmFpzvXvj7m8mlxgHQYN3iAeUeUSGErfSbeY4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=aaWEGHLz;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Bdlmv1lE;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FF7606A321
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 20:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FF7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=aaWEGHLz;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Bdlmv1lE
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1798230659; bh=G/7cB/MM86QyGZ7E3JyBxK8
	rDlMz1lAy5E5fdHVgeI8=; b=aaWEGHLzmTqMK2hoMjoBqkPu6bR+NN+RZphNStGh30mQLuWwHE
	ZUjscFigikWlPtlqZwORE4Bc6DG0vAFsJ3AA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1798230659; bh=G/7cB/MM86QyGZ7E3JyBxK8
	rDlMz1lAy5E5fdHVgeI8=; b=Bdlmv1lEYp1IuQrB3ohpe2LfQ6iFcLoAC2zCOZboxroFvJtoMp
	jUKZ2xYR1XXj25ZbpEI5tvSmC5tI+F1ULhxFcSBzICK5Y92Y4WgsLDawkYOg0gcPaP5XMuTEs06
	gBW+52Lzk6zWulWJqTRm8FUy0KjxCSwzijebpTauT++THdBvG/xxs42R4x2J0OiS5AT4yEIC69E
	BPHV2fwJDZhfoOFCbTZA4KJOnvlYy0hPT0rWUxYiN9/zxFPcCDLMDfTX+tcxgdAHXNlcM7mCvLs
	Q5PEVTvuEXvu7/HAT5559mLetdd/21i5uWXR6ni1Iu8rXvZKFcWX1WScpjgBDO7cn5A==;
Message-Instance: m=1; h=sha256:uVpmym8ItIZda1fPDELnXzuT2TJghM9OL36n1NBd
	Fjg=:vN8dUvOoB7O+n5EbWcO8vDFd4iElkbrKWuQS445KuB4=;
DKIM2-Signature: i=1; m=1; t=1798230659; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PHJvYmhA
	a2VybmVsLm9yZz4=,PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+,PGRldmljZXRy
	ZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==;
	 s=v2-ed25519-20261206:ed25519-sha256:4bvK8PBBgEqjRXNlT2A3BkmI3GBX6bM+g7sr
	x9n6fpUzJwTVgJZEKpUsGD251Jk1Xvex6rNaJEyI5LhCynfGDQ==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:GrOzcqmUw0Xr+mX/qBCTHfpLqP4W/NNKZnbTA7B15U+cFzZ3
	n4scXYGsWWykR//0+GWnAhgk4gIcSWp6aIvdMdr5cYO52T6Kncc+AOsuCtv2cG233JMp7w9l
	6CXMSyNgiOtM3mpixkwJzY6vPrYNLluqtM1Mk6LRh05zKdm8y5hCr/JjhhPvJNSFT17T4aun
	0wdFCKusUKuvXJr4NvGvJuZzLaY/1DI/59Asqw630VJv7bp89B9YMBOCdQrzIOL6hc4CoCLS
	hOPqmr9UOG0lNdGnpHWalkEFs7tiwHvjUq93zumaofgttvzHGQuU73TQ6wrQMjfDlSAfEMj1
	xx6IuQ==;
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 21:30:59 +0100
From: =?UTF-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?=
 <barnabas.czeman@mainlining.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm450: Add initial support for
 Samsung Galaxy A20s
In-Reply-To: <sashiko-outbox-288398@kernel.org>
References: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
 <20261225-a20s-v2-2-bb6af1d21315@mainlining.org>
 <sashiko-outbox-288398@kernel.org>
Message-ID: <88fbdea7ed12cab52863c9192773526d@mainlining.org>
X-Sender: barnabas.czeman@mainlining.org
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-25 20:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: sdm450-samsung-a20s: spurious manual
>   __symbols__ node
> --
> 
> commit 95ac1eb289a14746c5a39ee14d6ee904ec52987a
> Author: Barnabás Czémán <barnabas.czeman@mainlining.org>
> 
> arm64: dts: qcom: sdm450: Add initial support for Samsung Galaxy A20s
> 
> This commit adds the initial devicetree for the SDM450-based Samsung 
> Galaxy
> A20s and adds it to the Qualcomm arm64 dts Makefile.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts 
>> b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
>> new file mode 100644
>> index 0000000000000..98b1c15ddaedc
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
>> @@ -0,0 +1,292 @@
> 
> [ ... ]
> 
>> +	vph_pwr: regulator-vph-pwr {
>> +		compatible = "regulator-fixed";
>> +		regulator-name = "vph_pwr";
>> +		regulator-min-microvolt = <3700000>;
>> +		regulator-max-microvolt = <3700000>;
>> +		regulator-always-on;
>> +		regulator-boot-on;
>> +	};
>> +
>> +	__symbols__ {};
>> +};
> 
> [Severity: Low]
> Should this empty __symbols__ node be dropped?

The device is not working with erased dtbo partition, it requires a 
minimal dtbo image with board-id
to be able to boot, in this case vendor bootloader needs an empty 
__symbols__ node to be able to
apply the minimal overlay.
> 
> dtc generates /__symbols__ automatically with -@ and runs its checks 
> first,
> so a manual node triggers a W=2 node_name_chars_strict warning on the
> underscores.  It also leaves an empty /__symbols__ node in DTBs built
> without -@, causing fdtoverlay to suppress its missing-symbols 
> diagnostic.
