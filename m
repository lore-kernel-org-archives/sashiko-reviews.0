Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429968;
	b=2zOmCLgpTd4WVd7u+ccsgXdF/Iky0fNHNrODwWWwYZXlWs/d9/M8aOLqQ5V2G041/3mf
	 Pyn1fTrKGD8qKb5UOtdYszypI6Y8Bd0uhqtJBX8y1o7M2EJwH/p+Q0jU1QEbOSk7XB+Yf
	 nQeAvxwE3u5Tv3wggtJF57W884C59jj6LAgQ6bdz5ho7B7SX3VmEy64GgLNQlN2Kn2xdM
	 Y97ohXaJIMk4Pr1fZXmbRyatUzTD8Ozkj0f6upk+3t4rFdquDPX39wJXaIe06pd1ECqyk
	 rqVcUNpLrykznLG/3mG9NEWa0C2jizjtseRGuqid0NjblYYgVCnqPAZWWKqq3PigsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429968;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NVMwZkUY1JRQ+PvF1kdKkf+jbDSmBSfB7Wxbab1bo9A=;
	b=KbenM3EiQegWZcg6Pi8RMxCRD50n2fVggOVTovIPP8Q9c0KOyiXgTHHiqXmZivk9mFeU
	 LhZOmEFl+JElJOnGFgKJa8aJ7+JikRoJuQ4jYnkX/RMIthTBP9TykWEd2WGzlOhuZghax
	 X4QZZD7pXvz7sAPVTY8GfyzwdEfRzNgSujt0JK7B97ZJ/jIFry/6JvmWMjEz5XL6RH+Un
	 XyWgEWkc2YftZdhlEBU2S6ktt0ZCfTT7bzP1TkIr62+wnB/fTFHHW/9iOt2+MKCFc+HPU
	 NXH6OlSKBqcfIjVhTtpRYAgZ8zXaxBc5EDQ684w9R9iG6VjgrEErtF379oENm1Ovw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN0+63Sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D55EA606A321;
	Wed, 16 Dec 2026 14:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN0+63Sr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A31021F00936;
	Wed, 16 Dec 2026 14:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429968;
	bh=NVMwZkUY1JRQ+PvF1kdKkf+jbDSmBSfB7Wxbab1bo9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LN0+63Sr+opWNQ7qJ7BCwKdKtRpHozrbwG4H3GmGXvOURx/8XhdqkmTd85itB/zS8
	 KG4BjbAyF9T1eg37/2wei++bUTR5+/oytrt38cbcZr2Ek0NRW3AgFVEspCcxyaQizY
	 3thLQ8wwZVnw20snhrKvP/Ny83VoS8PPRzRid6gxQq+bOcU1FqwN+NrdqZV74rvK1T
	 M/cvGoPBIB27ufBBuz5lVEq7My9l2eR96TaePi7EwKPJ8yoVpiwhkqI1a0WNjJ2S0w
	 6IZ9+LSz3WDz8eCOhqQRajPTiIIzvILrs2XRgne2J96aR6KGMUmbgGtYeq1XgMK2/p
	 Mp2h/idNDoacg==
Date: Wed, 16 Dec 2026 15:06:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/7] dt-bindings: arm: qcom: document Seca Ride boards
Message-ID: <5b4cwrnujbqiow3n5vnlqnvqz3otocsorpuupsufjghcyrsfps@d3ml575vs66n>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
 <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
 <sashiko-outbox-273128@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-273128@kernel.org>

On Wed, Dec 16, 2026 at 01:57:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: Co-developed-by not immediately followed by
>   Signed-off-by
> --
> 
> commit 95320801457bfe1d3cdc768916067b4652c9bb16
> Author: Yadu M G <yadu.mg@oss.qualcomm.com>
> 
> > dt-bindings: arm: qcom: document Seca Ride boards
> >
> > Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
> > Document its two Ride reference boards:
> >
> >  - Seca Ride, built on the GearVM variant of the SoC, where platform
> >    resources are managed by firmware through SCMI.
> >  - Seca Ride Embedded, where the operating system controls the same
> >    resources directly.
> >
> > As with the Nord SA8797P Ride boards, the board compatibles use the
> > SA8787P part number. Both use "qcom,seca" as the SoC fallback.
> >
> > Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> > Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> [Severity: Low]
> Should the Reviewed-by tag be moved out from between Co-developed-by and
> Bartosz's Signed-off-by?
> 
> Documentation/process/submitting-patches.rst requires every Co-developed-by
> trailer to be immediately followed by the associated co-author's
> Signed-off-by, and checkpatch.pl warns when another trailer separates them.
>

Oh get out of here sashiko...

Bart
