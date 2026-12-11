Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008682;
	b=y9i6Y7pfQ+BUQEl+Bbl2ojQGzVF6UVrs8xQZnhjC/QdlTzqXbxakGjxwfGI6zKKx3OnH
	 j3RPBrCgBTIABJgjrmep4bJWjAzImtIDIB//lmnzsKjp2OlfbA+U+L0uSrwI0K242BOzY
	 VyUq0QIEVm9Iq18l/sqk3puJMaJoiWlKwwQO/CqtmXN6J8ppmkkZoLubn61cyTCD4KCqU
	 AKuv78MFFyyCndHe3t6qmHsFjeW0c+L3ZGQ0JRgDoPOsiLNSKm9ARyoN1kgHILxNKoBq9
	 DUYnF+4j/h3TLsJjmImOD7sFO/Ixr6km5nTpfr4BxAc7Dot5PgjfWw1o6WkhvfcJITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
	b=st83iwcmWjdICWyZOZuS1QouwxkZw0myRdSyfxpTTznAF1QXzC7WFlcjO+syMvrnuwXj
	 7eSCqq+x4WOdW916zlCf6wbtQ3J2F3jbRSyHGD8i2JDh76PishFui/zrvLqIM3qDsRROp
	 G1cNgHbE2A26/q7WTvuonRpLTthqVYIvoSXQJUtjqciyVP4z5TJLYoPhvaLIvzK8qqGXe
	 CiXKSHuFnxLHr+D+hqa8CjknA8dR76sXu1KElIp88xeQiZFHxoDTWkL7xRoEA4fiSzUG1
	 e6NhVCZCDLGn2XxB5/Oypy9OReAdA5T1dMa16eRDlfXIjHa3u+3fyP1Rxps7olSTrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=oGhI1l77;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080A4606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 17:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=oGhI1l77
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f01f296937so10170615ad.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797008681; x=1797613481; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
        b=oGhI1l77E78wBE9YGr2THhxqbklnSoD2UGZlzq38HJy5I3/M8+p1lEye57+5YLULho
         251diWzbESCnAvq2qk6z/LBJZsn/WwDKCFHcImIs2WD8vF3I7cnPOngFupuIVE88zv6U
         DiOCf5cu/DE67HGwQ3oXSvhkLlDO23WREI1D32tPL8UEbXwVcpREc1wjpcB77MRwOmdA
         aKR3I7RBrFBNwZ/lOKEUmE1eEi0crRxtNbDhIr2cRQE1XHbmMmaaBZ+yXhxW1gVqlI0M
         jgmPHa1YFNipUyuKdeBOaeDb/3D24Gu7tepdbX0qMuiiLlTdeVZ5ZdrOINtbIai8hAwb
         2vmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008681; x=1797613481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
        b=NvWL1+mZ6kHTyNJg9EcGARyYqfmuG4neB2Xfpn0yuAZufYu0IGGReyO5TwlVbQC3xh
         6g3VZWuyl4qqIPbNM58wkmGKt0GNMlv69vGjRyvBVk6IzlXyGGMfftOSFYPQcMUuBnU2
         2dhyx/ILXX9zUbrZLkntBOMvahBzQeQVNQY3VXRmcuV3m3IwHZQWhjvywA7jD5BoUKNc
         oO2a5dESleMwfdiBM5XGloj2XpLH4V+7GOsIsMcqMCmxz1wVlNLMcE4CX/FjWUii6dKJ
         d76kMByO6WbW7ioW8mGn4pEskEuIeU7uq87470m22MbJcK+JpSgJDkvByq3yJTwFl/ug
         GNeg==
X-Gm-Message-State: AB4q+uEEor8xo1eQigB2DaEZTumpsCzjeyWQUanOJ2BbF0eXs5KmF9F7
	ZOj7swFS5Wye474mIbWTAdIE71f+xz8BP2Z7B8E6bIkHyVFmCrlaiMOaQEI43tzr8Ds+J80t+5w
	akKhY0KQ=
X-Gm-Gg: AZFdTZfj4akW3VJzpE/MGmqmCDsFC19EgPlqHYeUNyMZfZJl7yETNpMJ+Lza2oMWbsO
	ZD7dsrEbaW7v2bcB36mIKZkgdNAQfIUMnHb4QjIiVb+YIGcHgUq80g23rLzIHdNnMJYB/gStMD1
	Fy0CevRO382FA6PjdsayUB/2xkFDInevSPsjoapB/Hn9DhC4ex0HEA9jbXdBPdQWuJLeNCKTmsq
	IpQKciiMAhNh/M0VrAH16ggwDeAmKzCKA1iZcVVphSWCD/mWgWAGux6kOQ0o1Y8tXjM6SPWch9E
	u7oAeWOcxrVYrHm8yzNM9BcClgFDXM3As415ay80myrUNceaKLFFv6OISYXXeBNVTI4B+hssD96
	4uaQKS4UGXFkNrb61EYil82mwYEja4V3k1iU/ddQGWi0j/OpfGoc8iKEJpqs8arB3L8dgys50Cf
	+lZL1YSvSZBhYk9uclK3cJOOsNCL16ZyW+XxgmaqYBhMjo2WgmgJNK/kKuQvOjcSkvApdOHccfT
	38/zYMMxJjvBOeI2bo7CWaZ0Och1Jr0Ami6AD15Atkb8KXHqh6D7Rm7x2dgOu4OnS8K5ZFqsSde
	U+kNwUf9cEfga4vYy1xsKlL7L4Udr1oYz+/pCr9sPzuS/ACL42MfEw==
X-Received: by 2002:a17:903:88d:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f47b8f10e5mr21491105ad.17.1797008681329;
        Fri, 11 Dec 2026 09:04:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm22270455ad.4.2026.12.11.09.04.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:04:40 -0800 (PST)
Message-ID: <1c537f0f-4d0d-49cb-b01b-bcb7941ad9d6@riscstar.com>
Date: Fri, 11 Dec 2026 11:04:39 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211165256.3050979-1-elder@riscstar.com>
 <20261211165256.3050979-2-elder@riscstar.com>
 <sashiko-outbox-264034@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-264034@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:59 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: malformed maintainer email in
>    toshiba,tc9564-msigen.yaml
> --
> 
> commit 7dc676b83008b708c0cd976ea9428eb94a45bdf5
> Author: Alex Elder <elder@kernel.org>
> 
> dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml
> 
> This commit adds the devicetree binding schema and MAINTAINERS entry for the
> Toshiba TC9564 MSIGEN interrupt controller.
> 
>> diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
>> new file mode 100644
>> index 0000000000000..fa427a5b46709
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
>> @@ -0,0 +1,71 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msigen.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 MSIGEN Interrupt Controller
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Daniel Thompson < <danielt@kernel.org>
> 
> [Severity: Low]
> There is a stray "< " before Daniel Thompson's email address here, which
> can break email parsers and binding metadata tooling.
That's weird.  "make dt_binding_check" did not report this
(though I suppose it's just text).  The problem was present
in version 2 of the series as well but not identified by
Sashiko.

If this series is acceptable, perhaps the maintainer can
fix this before commit (or I can do so with a follow-on
patch), but if I send a v4 I will definitely fix this.

					-Alex
