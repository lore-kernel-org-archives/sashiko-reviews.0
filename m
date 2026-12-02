Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199151;
	b=nZ+yrAKzPe8486BXMfIG8A/A5lN/IEd/LaFOezJJJtywwMZ3lsehFXU+I4xnC+1D47qU
	 B4BGryoZqEeHIjtQOjm/+sJxp/NRiRN6j8aCr5Tsc5Ks0GvNPDksHLRZwYgXCh3sp0UiZ
	 Mt4WD1lNcs0PET2IKfqFtbK4Diry9MIvJveTdgXeezhBa4+C+XXsgZI15xZEMQDWDLui1
	 tJ1k4uVOSvTAhKI0XVY/j+dJBeO+HYsqBktx7Q/8JOrMgfxgtwc0I8R7vBsJcBuxv5yOF
	 PrLtpwT5jY7jlMMc7TdRo/QEOuED9TFFhVUDxhy++sygZ9Fut+pn/qFBfrYGa+wxkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199151;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
	b=RcybxHCZk5Axk9rLaoVSO3AFv8wsLXnwShrAygVv8377RDkfeUo596X9WqFXZO88lZG0
	 255NNJ6RduFxmFhVz0kxv2ii4xJCfoAZpbVgSipSYfcQdAMK/Z3vW5q5WhEA4T9lB00vm
	 DpWrwr23vvnhJekbYwWRJONwNz6J6UZhE4OEPPbOVbDedcwYzFhOGDzgQBB0DbNlY/San
	 qbLTH9i/5rZkBbFaq3qgSx+jnfv1OINLJhD7kdprIhBDy6LqKODzN9mgRewOc05a2/5ZL
	 qr9mr7AqqoTOHAGhh4vnJif01ipvWy4zSB2kXR+HNZ+xpSfsBFFr1JQ9DbqvrFFxPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F706606A33A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 08:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F706606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b51871c5c4so87471747b3.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 00:12:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199150; x=1796803950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
        b=czmD04TAhcsiPSi/TU9VIoJ4EPcYcKInX91H57XmRV38qaVS2d4dtkkkEBSwWXEg4m
         qvRf2lfLnNVKRhkfMAERM4pv0dqRQ8bL36/Fu8vLi7DqSb9A1UTjaU2O1Z+x7as4Xpu1
         d+xd2NLofJ5TnhkEtvgL4w3B4ySsmgZIh/tmGjJ0ODAtRDSYIQsp6vDRQ8L+6vDKckII
         Y/74hCV5G6AaxYZqlr/x7cuaRgmCL1Bys8nKj83aCH50K8woGRypyPHGijU4l9Kb8loM
         p55K5tbMpr1qVqV8kz3kMCV7GFH70seS22H3OFBFZNSP6NJYmyLNncTCwZRA7hCLVVZr
         fAaw==
X-Gm-Message-State: APuU4Z80TdLDakR4yZeO+HvnzOXX4tl6SVtEfGTVKQ3cxNhunN4Khynv
	r10/JGXf5Zw8dh8vO/KiBKLEba7LHDK9gozSxrFN2rGw5cmn+pB9RW4VJ93SDdNmeH8=
X-Gm-Gg: AZFdTZc/gTO5vOqcG7yl2jPmwBqYxpb/xB/bY8dNnR/rAW/SsVhRpxj5+C8N7qX9vbN
	5cixG3jI3EE6TwRwi2A30QxKY9b5DvlRK8EziwXXmo6PQtX8fZ4ayT7kr3dOes5T2vy1h97L/am
	45g83PDaPuxxkSZAQr2NsXoVeqnUz8zy3O5e1vB2DOPuzbgmWdWqtN9m9HXXIaJnpRQWhp2R7NP
	n234BAfirVbBGKf662QcmgPg/9NNFZY1Wy7OF6grFFWvEBoE8IDnODd25lF+SnGsZXQaDNo15p7
	xCJWHGYzrl4HLHy7yx7/rzeshFL8lQ+6ww0LmfCWyaQcY6d+Cv5EmcZLeBTI6cyfuHF6E71hlSC
	kgpOvELH5Ma1ehG9A7iMMhsBMFghedjMhje/oUtJGiB1x7vKeo1GIYQty0XwuUwfLeOgVbJlssG
	bOG/6KmazQXJWNvJ2iK+ifVxLhRfhTMLOWXDWLeb4slOvj+mtcjUDK4xvoXF3AnULlcSZkVCEw0
	KyKcr+ljX9rPYBA/SxnBkom2o3jNA6VAlUBBDcGDc7NVfT0PDIh0xLjCaeMTrey9HJJLN6h/+FV
	BKbv0oK1v333cDaTYXfdq0LlYwFbxMGWGTZqqltuITjN9KvZhkiZWoq5rNtdJMCR4l8026f7sSD
	7JKR2myrYWpYeHuNeXtX+NYEhNGgJYSM=
X-Received: by 2002:a05:690c:6e8b:b0:8b4:c69d:17e3 with SMTP id 00721157ae682-8b520501322mr164572607b3.32.1796199150350;
        Wed, 02 Dec 2026 00:12:30 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52034f7absm154405927b3.41.2026.12.02.00.12.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:12:29 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller: Allow a device-specific nvmem cell
Date: Wed,  2 Dec 2026 03:12:27 -0500
Message-ID: <20261202081227.6384-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-245013@kernel.org>
References: <sashiko-outbox-245013@kernel.org>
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

> For a fixed two-entry nvmem-cells property corresponding to the
> nvmem-cell-names items list below, DT binding conventions prefer an items
> list carrying a per-entry description rather than maxItems with a free-form
> description that enumerates the entries and restates their optionality.

v3 will list the two cells under items, each with its description.

> Does defining nvmem-cell-names as a positional items tuple require index 0
> to always be mac-address while leaving index 1 unconstrained across every
> binding that inherits ethernet-controller.yaml?

Yes to both. A fixed order of names is how bindings usually list them,
and on the SF19A2890 the MAC address and the delay calibration are in
the same factory partition, so a board with only the calibration cell
is not expected. A binding that needs that can allow it.

ethernet-controller.yaml cannot name the second cell, since the cell
belongs to the device, so a binding that does not narrow
nvmem-cell-names accepts any name there. The SF19A2890 binding narrows
it to rgmii-delay. I don't see a way for a device binding to add a cell
without loosening the common schema, but I'm happy to follow another
approach if the DT maintainers prefer one.
