Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000481;
	b=zEQCmHgL3CYGUGleqGWH9haz3zjVthfyBePFiPBVbzbrhtfxCGe+2UaxLHWHkcH82qMQ
	 JK+aq4zHgtDSMfFh8mEqKzsVic/38y9C8mEtG0H6Z4eKOszDjces5u7gXtDHsLv+hIIDb
	 d6cgLrYc+2/qjTHXuOwXHQNXwj8tV7xEZptTc1Xhm+UuktDo+EJ72BA4zN+dbCNcDXLVz
	 cWHYgWWd2vSx8j0bZqUnAX2zqxTu8EhSZmuuqAgxgVK7jFFswaMAAPz/nBtBvQZhmnEnC
	 LPW5IlNqkHJqPpm2F+VJ4g4HqoAkIm6CyVNfwwDT1dbjVDXUWpIqzQzNAIVy3jAQSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MTjml2V8eVWP6NgNFQwuFh07LChZ9CKnywvHndeI+Qg=;
	b=bNHdppDjbZNoAx7Er00dLcFK2MiV1ZtKYVpRkxcSrLB9Elr9dbP/6mb6X1XwAAkHkWWw
	 4iptwezUp8WI07/Z+bRJSkZD4Pl6J31UEDVFsWBykcgZpkZqc6HKNHRTbBY2bJ1f2P+1i
	 QjClIY93rqsDIr0MfZ4u+9/WtnVodEqMCrAMVXO+FpAtZ84HUsSTeN/QSEP42WWldF08c
	 hQt/I0lkzYp+XEcTLxaFpQjDHX7RcXcDRcqw/4jDXAIdkd+r3kI0JReK4BTdK81U3K1JX
	 RsTlHX8SSocaTyTYc4PtrT9FYZ+wxs4VatWkeq1AG4lpjmnmlNakeYKe1rxNhpmOFfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thnd5VHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 80E7C606A31A;
	Fri, 11 Dec 2026 14:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thnd5VHZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C90A11F01562;
	Fri, 11 Dec 2026 14:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000481;
	bh=MTjml2V8eVWP6NgNFQwuFh07LChZ9CKnywvHndeI+Qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Thnd5VHZVFZ3PRVBjZaEfRuSIfrPHDUPFLLusv7Tv+rgnGFoS0q8KqiQnbBHQf7LS
	 cQArmdQQYndu3Z0wouba6EkktxwXXhS5TucM7cBC7w+tYrO/Q7K1VNPllAzJDkYwAD
	 hVM12klyMxezB9gC2TL4KfwVdhcshqHuTh7UFIfCrRxPAP6b7+PKXGrKR3FEdpD7+I
	 MNj9ORvtOVyADeKIlwiBXLuxv873y8dYCXenNQgDvq3va6tEsLJw3Vmq28NOYY11S4
	 IqPYOCl4MltLlo4su6WvbeXBmyffamLHN7Saz1Z31tyOZVzD1rAuR0HXoiG5xr7Abc
	 Y7rF0cI3t7lgA==
Date: Fri, 11 Dec 2026 15:47:57 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH] dt-bindings: interconnect: qcom,bwmon: document the Seca
 CPU BWMON
Message-ID: <olglh5yni4nkwyht7qzxncu77dji24rrx4owg2nbtdxmmowfzc@grklz726j44b>
References: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>
 <sashiko-outbox-263703@kernel.org>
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
In-Reply-To: <sashiko-outbox-263703@kernel.org>

On Fri, Dec 11, 2026 at 02:36:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: qcom,seca-cpu-bwmon inserted out of alphabetical
>   order
> --
> 
> commit fd41ba4eb1cfff20206964b7a15f0c9cd3467b77
> Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> dt-bindings: interconnect: qcom,bwmon: document the Seca CPU BWMON
> 
> This commit adds the qcom,seca-cpu-bwmon compatible string to the
> qcom,msm8998-bwmon Device Tree binding schema.
> 
> > diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> > index 0f7f512fd66de..7b1409828039b 100644
> > --- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> > +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> > @@ -38,6 +38,7 @@ properties:
> >                - qcom,sc7180-cpu-bwmon
> >                - qcom,sc7280-cpu-bwmon
> >                - qcom,sc8280xp-cpu-bwmon
> > +              - qcom,seca-cpu-bwmon
> >                - qcom,sdm845-cpu-bwmon
> >                - qcom,sm6115-cpu-bwmon
> >                - qcom,sm6350-llcc-bwmon
> 
> [Severity: Low]
> Should qcom,seca-cpu-bwmon go after qcom,sdm845-cpu-bwmon?  The rest of
> this compatible enum list is kept in alphabetical order, so placing it
> between qcom,sdm845-cpu-bwmon and qcom,sm6115-cpu-bwmon keeps the list
> sorted and avoids unnecessary merge conflicts.
>

Ugh, sorry, not sure how I missed this.

Bart
