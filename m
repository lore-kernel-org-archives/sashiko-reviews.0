Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274465;
	b=NcTtjpG3OYobeyPLRsGQ+LWUSxwzSh2T3uVLe4F2tot7FMMwCI1P4PUQJjgs4x3pcb7x
	 aJdMNzc0mKl4qIWTT3OugxkhaCajel1MqAKALjje6wNMCRtcmlQ6OQIwfIISAGerDQLtB
	 4vaN63gv+3BVIP3nGE6VyxwL+jGKDC9kNnRBfP5pMNUplrgnaQetYtLV4LVe+d8dQ38Mu
	 pXagqZf9B44QIlsYR8oVA338Z7wbCrO5fJIURY7k86coyywNwfO32YDeMa9fb01d6esAD
	 eCwkpiT47lWMpW7uBSaKncNBpAFEk3m23e6tQ4hUaSQ2aSwh4KqU1NA6GA2veXXfhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
	b=rmDafPJfCpirDE9ujtX/q9N8vrSPZbikjEaLLc/OOauRBu2MS/+W+QonoNn2/tATmBGo
	 F8p4ceqdKg7jU0zovHJkrHUvwuxIp39Lh82DzVz9MBk3FLz5tw79KTLc3IGqufOZ/Xv5L
	 NvsX9y6jnxhYobizE9IXTd2uSezaS1JbcACAOdyeiOOUopHm+rt41Dsr8X9rAlDzqQLj2
	 o+c5UM+Fln1yprK7cKxlBOLgQQGDaHgO8uN9AkvXXS1VTfU5K9Vh93CkJzFycavVFdrVt
	 MBdkc/OKi+ccXZs9+Z/MjgoHcv9/XdHtHzXrGgKqfjtxV0ImNWqQj8IiBbbNVWyVbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jdxVmxai;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BA1606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 08:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jdxVmxai
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2937570f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 00:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798274463; x=1798879263; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
        b=jdxVmxaix8RAgYL1OIsRPD11ZmvmhosssH0NTS9GV/XBkB52juquD424z8m/C91DYL
         yklIlNOGaxIEyInz1MYNUphPaFL1UaV/2NkZ82JSTROygvZXQ/qQ5zah1UntjANIPnDB
         85H3a+Fh0G9UM9FeF687YL5srZkvhx8+LBMu3bde+fhAg2LaXUT4aFqSwdMbzJ0UPTEQ
         WyFdKhRv4dIzm3gRkS5h1QCXyZKzppQOJYApidBWoqW4n0t4txVt4xSmHYkFlZ8Y3Sn7
         wFoSmMfO5v2Gegi7ejDYiMutQhSdcd1bObLf6li4FdDfLPeiI5Y3ulslTUpOi+ocD1IG
         /xMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274463; x=1798879263;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
        b=FaPyeOh6BGjkIf1/JNr4QVspX1jHySicMr//PVE/WbGLV4+ibAq5OMWgMkZwctxz6Z
         qU/9QsFA0TB/MeJ0+HOD+t3IVwydxSM54rs4OHlJlM145vtCJAmSh3HBSCGunOqLqRSZ
         JNPzti4icc2V0z1R8QTE50LdrsyKomGmNx16Rn4g1yP/UhKXyRDcfMS9+FBKWnLv9ZPe
         uRzZc/mwvDsEKhqmAyyqol34XIWn5FimFEHpx9cBmvccETBPo2Khygdr+GG6yjX4pmr5
         6A0DOfofoTZoFrk5dh30xHCOHTmYY+1VqsPCk8l1Kzo2enAUGw4/WSXQteM7ktXY+7VS
         U8Dg==
X-Gm-Message-State: AB4q+uHoCGfxuA//6u22VCxAYnfclkj5rza8lv8SkBH0HEnKxs3hlpJl
	aUgZion8x6Ym349rdOpf4QP9vdkbTtTLd07fX00WMFTKoyDNQ+ng9PtNthFzNaqqcsQ70pJBFcZ
	J/PIL/5c=
X-Gm-Gg: AZFdTZdJiuLvm7iGisfI3AKtnN/t94TmUJXNK/zgTFrSvbd32tmpPKZ2buTdpwufyOZ
	xFDWfc6afqDJwL9UiVcj64FtOiieGg8Jlp60QyTT6fG3traxpE73MXhycGg7QuEfvNGEQCBG9o+
	+B/uCmF0FUasg8A1yWU97R7mSsilfucsUa4U7emMPWSOvp7VYIEbYrnRGlpKF33ecziTCCUWmu3
	IVtmjDZCFcXgNiy2392k9YlG6dkX0Vt1j7VNPNbNG9WJWmhomJHiXbqwSbhLFBFltspkbRyCgvr
	VFJE1+DPO/B/7VnSpr6ogLhMjGeFjRmyivAMvxLZPMlDRAkDh5uC7t+nihc2Rl4fgKooMbsPgzE
	EvZl79Lgh/iZD3sD6tB88CXSwYeHgVakczVROQSdSA+nreIr8LOR1McCcp7oGq6mT28FtCaMI0u
	fP97zdh+sr5QwWzbh6HTrbRq21VfmjWShW2cqtj69KeybPPaP5qYWqeiLmr24O9iOm2SUZjZt4u
	fMNRA1ufniM+nmIET8OvyqbwJiMKO0oz8cW4jxO33KW93zHWIz2Bqr9VUUtqTgi9ygqGBg0owUu
	mX9EdFMotMSU+8ZniL8jo/U9YmPn6/8y1QG2Q3febcpKJF225NnEn6E=
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24834423f8f.1.1798274462982;
        Sat, 26 Dec 2026 00:41:02 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm43774667f8f.21.2026.12.26.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:41:02 -0800 (PST)
Message-ID: <10c6dc0785729a8d3c79f759e35da52a31d2b3cf.camel@linaro.org>
Subject: Re: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 26 Dec 2026 08:41:51 +0000
In-Reply-To: <sashiko-outbox-288755@kernel.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
	 <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
	 <sashiko-outbox-288755@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 08:34 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does this break make dt_binding_check by referencing google,gs101-pd befo=
re
> its binding schema exists?
>=20
> No schema under Documentation/devicetree/bindings/ defines google,gs101-p=
d or
> samsung,dtzpc at this commit.=C2=A0 A full make dt_binding_check runs
> dt-validate -m on google,gs101-pmu.example.dtb and flags the power-domain=
@1e00
> and power-domain@2000 nodes as matching no schema, breaking bisectability=
.

This is a false positive:

full `make dt_binding_check` (including `dt-validate -m`) passes with zero
warnings on this series alone because dtschema extracts `google,gs101-pd`
from the `patternProperties` `compatible: const:` entry in
`google,gs101-pmu.yaml`.

> Without a companion google,gs101-pd schema, additionalProperties: true on=
 the
> nested node also leaves all child properties beyond compatible unvalidate=
d.
> Ordering the commit that adds the google,gs101-pd binding before this one
> would keep validation passing at each commit.

The `google,gs101-pd` binding itself is in the companion pmdomain
series [1] so the two maintainer trees can merge independently without
an immutable branch. No in-tree DTS adds `power-domain@` children until
both series have landed, at which point `pd-samsung.yaml` validates the
child properties as well.

[1] https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.or=
g

Cheers,
A.

