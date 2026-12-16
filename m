Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420725;
	b=1/Nct1SroDRJDJ2kpNXDXEnxljOWZx3VYRTGm1uAv6bgKdGM76KWoH25hYTn4UIvM4t8
	 0u5tlUn9TPlbRmD1GjUsoB0vT24HcNB8v0VAXSveGXNYSWiVlX4MltAWSD51uQ3rZ7v0H
	 Xt4yzlPlVCD9Y+m4kkJqf5hVvMTwa85CpYslldDSeoms7VutL9w9K1F12PrvaK2UM4Jjm
	 2QMPev0z4KPVBVgEbbwVFoCDYwbjQpdightc/6SsyIPo8AXxTr29VEcDjRGAof79S8cZL
	 ex3DCKM9D3uAsGs4vI9ertzFA191rw6x7rGssCN2kg/sS6EBXUaAQHDLgQULMw+nRWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
	b=Ae9gS31Crh61XioVfvAxJW5S+V9Vga2S4Megpt2lObMkuitAsC1cUpPaPw0l63GLCA+m
	 8EYjh22/ZSaXkrlXvMwinWXIEfQE2g2gVMX4O624aXsG7LLqIxtCVlV+RuyT3ReNVh5kr
	 Fi7BCf4lyWBiedKKkn7Ogad5N6PqQS/+jkl3Xpjz56FvhM7quxDRdKaal9ksPxizOWVXA
	 Ylguk97mLevhu3qErbEDau25pyOJ6KSllwrmB7TsuEoALCkcAKIjZQVQlV35yDvxvVsbm
	 tvlrXJObbZTIsHdZNoUHkddKnt/P4Cf1qM7W3IutzPBomHcHjZ28Af3YGA1eqtbaG6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCmYyfi3;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857C7606A321
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCmYyfi3
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so298114766b.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 03:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797420724; x=1798025524; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
        b=SCmYyfi30EvWdfZGqodpiQnmnzb3HRuKVwgoRZx4OIZFNm42jmEQbF2suMICeIoepV
         XSLmnJ20EDry5bEIm7xueOQ1aRWIJyOl3eV/UgXEvUOu6fyc0Sxeyp0cVPYZ9IHQdRJE
         cA4ScfaA/YglhDWB4pLNB8+i2kFWdNYPLjlPp/TnYp9hn2rVDlyiDuKES9asqtq7bymF
         WwigSvkjyPVU9LsCVL9zhsn4THdoKpnOS+/pSWtrN1xDCCJUqkW38fAF2pJ2RVIeJy+s
         ejKYY8tsruAZA15eaOVkUtMD6RBeKB0AeQTChIMEtTbpmzweXtbrH7zLUcvEmWJ3VT7t
         2myQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420724; x=1798025524;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
        b=jYeBJ9l6EXKn33CC6aQRqF9lGSGhjZqxXBa7ZOyAUZgbpWWs5FgwaUut+uRQZ+UCDO
         S3+66ym5usqsxrQmsqAIxJXMgx62kcAXWdQj5++aip6HQ/2le+wrmwL3aT+4dOCDiv2t
         K8T2MRHl0DhgG8qd8A7mGj45C2KNoMGFH5DesrKPtuO4CoZAC7MK0hYZ8ktYvRetcLBd
         DYUpOO9CjsqxcAxrOWrHhOvqVdUTD3TD2CU3qTWihszoHUeEsh8+rHUPo2QeNa2tw46E
         iilZXo2SgtpRIrrcsVeGB6+nRVpXnn9BC/KJGxsH6O6w0njyErtvIPhjULaZkS4fFfA9
         2ghw==
X-Gm-Message-State: AB4q+uEcwK+BqPAT5wg4zcuRPQ8XQo1YlTNhUy1lmqaoBLwB3bacjhXs
	UJZydqvVGrQxqf23H5VK+zKPZuE+KSxHQXbiNo9dEEbVCZkIXD/318qXLdsVJAeq8bIJfhoODjQ
	nRJaIrAY=
X-Gm-Gg: AZFdTZe9J8bqpezwyPgluz19ZZeUTPZ/lWTLBsoZYZkbM5AI8QB1+XYYyd/GipYMas9
	uyBrp3sQkeldiY5nE7Ep7LIekyLieFdIY88Ys7JTX6j8smIJXTlOUAZncga2GXscz8cabQHmK/t
	Ff6Y0R4YRRI5O8pUsrPLhzN53ipAhNlN0YHEg/FvndHZOsPLVwU/huLoPKY2ROf7wv9I9GzsZW5
	YgyU/Aa03rWaawOKKbNa9AJ/KF96oU2kUfSid1XBIZB4T50W41Af7zx3cbLKpxXOYLlhx4N1u2n
	i+mrMyXA5fhxAC/i9d+C+rzmFDD8JJlC1cahCjgOL79Y7QPaIPKQVyGI14JV9zGjiutsWGhflvU
	ylzOAuteudSa6wql+sq8MeZo7EPXvklQ/YPxan6PWMU+OXOuCj8aSVE4Z0NmztFfzTdE/VLOH+Z
	jDz+RUZIzjs1MbwqpO4fISZ+7tGr/VYzjNlps9a1akjxGeJXwDRTxledgZKG49IuCGcIjwjh17U
	/an/OYMZhKTEDQzTNArszQ8ruvJG6UgF46uW8oK5XwIzPBseD0s0HmLIc9GigPth8wb1dQPVFE0
	5u/fEo8NqjYDsJP+hpp6mZB4zX3Qg28fHWsX4b081w==
X-Received: by 2002:a17:907:960d:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c566e42b74emr235890166b.4.1797420723871;
        Wed, 16 Dec 2026 03:32:03 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm5061261f8f.53.2026.12.16.03.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:32:03 -0800 (PST)
Date: Wed, 16 Dec 2026 14:31:59 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v2 3/4] KVM: arm64: vgic-v2: Fix __is_be() for EL0
 accesses
Message-ID: <ayJ2r2XT8nI60L4p@stanley.mountain>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
 <sashiko-outbox-272708@kernel.org>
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
In-Reply-To: <sashiko-outbox-272708@kernel.org>

On Wed, Dec 16, 2026 at 10:09:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: wrong Fixes trailer for __is_be() EL0 endianness fix
> --

This is a debate about when someone fixes a bug and the fix is incomplete
then should the Fixes tag point to their code or the original code.
Sashiko is correct that we should point to the incomplete fix.  If you
don't care enough to apply that fix then you don't care enough to apply
the next fix either.

I have repremanded my AI for this mistake.  But I don't think it's worth
a resend.

regards,
dan carpenter

