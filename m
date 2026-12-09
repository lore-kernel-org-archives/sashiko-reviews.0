Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843738;
	b=JUx9JXW1CA0HlA2KKMdKu6k0raRbMSFGM14GLyQWHtA55nwbg5ZjXQtkOcLJiBdmBAq/
	 GTzWnpV/leY78t6iNqj2jtbsX4Js5m5zypQhbIqoo2NpSOIZjOQdBZhco1dStVtComo8H
	 dDVbOLbweZF45Rbt2iIt2LMSLqVP9E0O1xPhKFQ3jFRwdZxtTM50Jtei+EP//5lvW8/yA
	 63ngQNjkDIVj+E7KwiEcbDzfBGrpQzOPo6fPrOqriPkHqelogoeGfoTFer/YVoP/cDYXv
	 xzFbU1OzlCY0H2aGPFl7e3pTQ6oRACol4xCmbjaQ4YwBC3jVK7zwpWfpgzkezmcJqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843738;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/TcVcHEtWNBGBB+lJN0RH/p0u+pFJ7zrY1swU/h0edA=;
	b=d8aAnlBrbtC6CkGvfNAzeR7X8zJ1eTRwEG6KFdOIbeRZ52M547wkiU1g1+Nk01qgJ2Dh
	 hTcNu8ZTRI4HirxrZw9Eg1sUwH1CnjQuoiyqV7ZOZ7KJqZEGgwTyjmqRiBZGc/NMj5YZh
	 fD/GGXKSIjOhlbnvlx7ycXBPlLJtPZ7TFYVm/BXAxQv/iW/S+uoVatMBdKlpWp/Fb2GeS
	 va4aCMTSXq/+5dyg2NfNSTyTyJddJFuEiQjsYlR8C9GC1KAhGrXcPYnWmOne4UFdlfqqD
	 GBfEzVl7vHIuHfbsPKoTCHCExXsfUcHS/jeoPKOGPcC+eOYn9oTHBGB0LzEqAIaWZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs80411k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0042606A336;
	Wed,  9 Dec 2026 19:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs80411k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC3D1F0092B;
	Wed,  9 Dec 2026 19:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843738;
	bh=/TcVcHEtWNBGBB+lJN0RH/p0u+pFJ7zrY1swU/h0edA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bs80411k/MjqiJC9i3GjXoHl93EvCMG+H18G2ugNZstMp+sK3tk6eFytGGT+uxren
	 vrIu/pZiWTUlqVeFY5Kk38dvsodFO6eQs1Cqdy9coG+hAekSnMY5ufsoMROx3jw+cA
	 ivEeKeEpaP84vAZuztjcUwSCHTNNlLYxTMuuczS4DJ49+Hd3tf2+expZjlhEZt2gcZ
	 ma8eKIM0xMCJ7QcY4+QdNxYEN4do2+1bsEIlIVw0GgpFR3iyErf8aacyDb7DLxxtMa
	 xJqyAla+56y/VdflOtFuxMs1hvt3Luo4efaQ7DV0Q36JksrJKRApjx2jhJEkQCQW+N
	 gduHBuoMQywiw==
Date: Wed, 9 Dec 2026 13:15:30 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Maxim Storetvedt <mstoretv@cern.ch>, 
	devicetree@vger.kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v9 3/3] arm64: dts: qcom: Add hamoa Samsung Galaxy Book4
 Edge devicetrees
Message-ID: <axmoWcDpFtZqFtds@zenbook>
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <20261122184337.6551-4-mstoretv@cern.ch>
 <sashiko-outbox-228235@kernel.org>
 <20261208194550.GB2206218-robh@kernel.org>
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
In-Reply-To: <20261208194550.GB2206218-robh@kernel.org>

On Tue, Dec 08, 2026 at 01:45:50PM -0600, Rob Herring wrote:
> On Sun, Nov 22, 2026 at 07:14:04PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 10 potential
> > issues to consider:
> > - [High] arm64: dts: qcom: swapped vdda-phy and vdda-pll supplies on USB
> >   QMP PHYs
> > - [High] arm64: dts: qcom: missing required QREF and refgen supplies on
> >   tcsr node
> 
> Now warning in linux-next:
> 
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen2-1p2-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen2-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen0-1p2-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen0-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx1-1p2-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx1-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx0-1p2-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx0-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx4-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx3-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx2-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx1-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx0-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt4-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt3-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt2-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt1-0p9-supply" is a required property
>       4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt0-0p9-supply" is a required property
> 
> > - [Medium] arm64: dts: qcom: missing required input regulator supplies
> >   on wcn7850-pmu
> 
> And this too:
> 
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vdd-supply" is a required property
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vddrfa1p8-supply" is a required property
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vddrfa1p2-supply" is a required property
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vddio-supply" is a required property
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vdddig-supply" is a required property
>       4 wcn7850-pmu (qcom,wcn7850-pmu): "vddaon-supply" is a required property
> 
> 
> Please fix and answer all these other issues.
> 

Commit dropped from -next.

Thanks,
Bjorn
