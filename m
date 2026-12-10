Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914080;
	b=WcXVNMuyLuLUSg5JnqQNvU7WkoyTdK7QmOt+Ee1UayVSiRcbjanRBxmeLAqAxU/iuIM7
	 l9lMLKEmGCxkvVPIYluTblv2nd8PWAgoVC9WW8LT/aycSPkA7LkPIu+9uSvvmmKcCyQEw
	 cPEkDJhOMP1rCx7n3K8uBqFRZXulccqhWOh/WO7G7KT95AHC9DNYTHKK+BsaXRzzlfY9K
	 tPMOCYWphcJpsyPaDTpdzmCezPQp1DVIU9aYAaDZJRvrmKUpqvGvo4dL1JciaK+HOCOB/
	 kiLVRPDQp3GQKvR+mFTHQLeraHCXA9vSnE2a7nH/HLzd0bkkUeHqxjF8NFt0dQwX79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
	b=J4vCAy198JDNzDU5WrB5xHhawmTCy5IhubPV2Ny1FXBaUeYvxVNbYhtQJgM3SXmXTWpf
	 YY5e2oFJusr3bRwt/LgxWYok1HqpKxrNEfOOnO56+dAf7Ynoxpb1KVBbO56rfqG77Izta
	 KcK9mvblVuSsXWwXJai7GKRSYctRJ79bDyS5ivOZmo8PaFKIsLZlaggLESf9YPnldlQLh
	 iDveU0E6bagA3YXK+6fTnGcwIACFX+O/1pzcCtr1ChxLllH+bzFXR0jpkTl18ctGTet/C
	 pbcreVRqD3szMSdxfg86idCCY/yKnuNgmuTxN6T6wehGc4FC5zOvC0qHE35G3GgSejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv4afclx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F4606A336
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5F4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv4afclx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17199365e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914078; x=1797518878; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=hv4afclxLVaBpq+cNE8hZcbQg7ITedWj+EgLKkK9pOtuaUWay7POiEEXeUKoCi6QoS
         Nh6EgjDEiSoChMRheqSlHa8HWWp92A0yzlAzE2Mo1RpuQlGGGFoRxpIcPFiFWDMyzo1i
         qEHgJW0ix6nNlgTDrsTPMweWuMyBoX0kbsCazBAs7AiE/TEjFrTsqzpBanvbFMeTJP8g
         OvADYM2fRTzK9ZGzaISgRM7ivJfrWGn0cD4DTAsweAliBebJbz+7BcJVVeirZUfGYlkj
         8VcrjF/OSxFuf2h6sMY+wEQLjkF7bxW3t76pe7yvv77l72B5HrilmW4uFSFMAe74igiK
         cJpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914078; x=1797518878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=NkfSNAbUTL8gtAafTPLIr/CGhTLhpLDzSZOuc40jsCVxuCjvziWuXz2v9I3/85tAm4
         bMjLSw0VHNvve+CyrQJD0NOZjy3xJOQyT5e2qQXXkGAymiUSemD7whUVRV9UfF4jOWEf
         s4EytsMDtPbi0hSOWsu+2HU+Paj9qI1qQoWHvsqurmouh/cZt6mGukavrlqKY1LvRmtN
         oIyYFx+dZfOzx23lJcYM4AL97VwlZ0JiYlpbwp855fcfVoYijIJmjBzZnDZNNr2qSJb3
         W/9PjtR27lx9oirkLZpzB20FidQJxf0yCQL3GUWXtFYaYLr/cyl20XGMD7duZ7R9Xpqk
         oUbg==
X-Gm-Message-State: APuU4Z9DCZ9h5SqrPrGWHIl0XZ7mgRWfHmgomdSjJ7j28wewVFP2QZ+x
	lRvljB+Sp3niumOvzmMXMadnmu5XkgdxTJXEjJifaWTpohecaIWiXd1bvVPb1g==
X-Gm-Gg: AZFdTZcBJS+Kndv6jrZ0xNOS3g3oEMpODq404M8Uz/gBrJOQxZ8Nv6b1FwTbnThXQO1
	xc/WOoEKvc4uEYkz4MUpJ+uUyOSHH3JXlheGVFMiO5ntOrD/UDDzezHJUamYt0iXcBnqgybI8pw
	HYlA+WhxhPO9LdUWsqr5Mb5idVFTtrB0a7wwCWM7ptxA5UZIoL6IIUl4Krw3DV9lCA7iSyOsB70
	NkBTh2RO1Zner3+4hQcWbJ1Ngo8HM9d710xjSzp9lLM9++e7t8BAhYhGT9q1QW7zQz5j3nesYeK
	5yAVdtE2yv44qiqEflgS5G6biBSCdww8pcgxm96Tvcs3VvTwJjjWTicS2c/01PcLLqnoHJe34DB
	UanLBd9DpQCNPIrtbIJH0J/7yyLcqkTjJ1E5EhkTTHY9wIDQQjhzEp6RPVTzhh27N8DkzHGzvmy
	Q4ijQKx+iEP30HmaNAL30rogrLNebdx5EZZsOVri6lh5DhmlnHWToH5b+NpJLUUcDLJrIWY8iUf
	tf2VIkt3zo9cooACMNvl05dDgkvP9jQLqRP0kZBXWtWjc65AcE5WRKuaN0qCT6IRt4+dhR4UJxJ
	82yduA/z7k7AGYB1Q/DRf/WaeDlcFeUJLP3F9v7/8K3EASZJzTkTfmBacAjwgQc=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr14909235e9.5.1796914078321;
        Thu, 10 Dec 2026 06:47:58 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm66405405e9.11.2026.12.10.06.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:47:07 +0000
Message-ID: <20261210144707.3847891-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261308@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com> <sashiko-outbox-261308@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 02:34:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: invalid chassis-type value headset for
>   dt-schema 2024.4

"headset" is in dt-schema main, it was added after the v2026.09 release:
https://github.com/devicetree-org/dt-schema/commit/bcb597bbb0c988b490fdd6ed08d023d6ddc538b9

Stanislav
