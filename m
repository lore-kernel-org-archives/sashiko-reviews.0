Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897472;
	b=lNUl+al3J/A0i4D2PJ5lTJoI+fxPNxXW0TFvcnz3FQFn505L18AaPusEooT4q+JVaMBz
	 ciGdq6wawDXnIxAnj7Hxsrt10Zj9puReeBx7T6NIzLzSRRp2oV6T9XdO8z7dJ+o59cmN9
	 GQu51a2rOjVSYFMvfbslRO2lC1L+W3QyK1BZzbTWSWchYnGSOe8InAR9Gn7zP+Llt7Bzd
	 jm20cShElvvZXZeEjpEByt+0ej9hDwMv5FhT2ogl9ZQqpMHopvE/x3aNSpbU6HtAMuPG5
	 GziuoHkiLP7m6RXz1Upqz1kiDHNLkRsPY0aH5rKnlthdP7cRnskJM+lCPnWHYqPAZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897472;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
	b=EAP2ZoixhtEO2iWApWNoVsSoDeKV6uMk+Fqb2RZXH9zZ20wuOhmYa6zGZiCLDaETyAig
	 a50hI9Y9zT6nj0ciOyT0vhUxNtMYn0UNAtCcJ+11FccSwPl77Qorz3dfsPVyiEhxw/BX5
	 MqVaKv+UDu7LOmRgQmys3H+qGBGchRqbuGKrYHXbXwmrJuQVLDntGCh1jk2N6rdXNGm1l
	 mZxfbXgnrIu3YIAaOFj9FQwFFiNyMceJSx388N9ChICeKjofBSDHH6rFEjJGT01bwCNxW
	 x8FtjymvzaIHgI71KHrvRMtZr3XByr9RuByJVyb3ztwd4CIBRBq1BIuZU6pGchkoSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pd7XbCLH;
	arc=none smtp.remote-ip=91.218.175.115
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614AF606A6A8
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614AF606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pd7XbCLH
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897469; v=1; x=1797502269;
 b=pd7XbCLHKcDfVQaXNbrnnt5ghJ4Lr0MmNBg+xevi7LD6Bc6CAVBMeg2uJWaSdVrpsx+bUy09
 LKG3AbBolE+7e6j8kw0ppajqd3jHwyZdAATvMm0uJfrvG7oElA/ICL1RIfqV60Ng2Hr5xgGTnl6
 sze4aPqXgfPE6PvSQTjz+m5M=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 691f7d2623107b15;
	Thu, 10 Dec 2026 10:11:09 +0000
X-Mizu-Trace-ID: 691f7d2623107b15
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c390766295so3658e87.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:11:06 -0800 (PST)
X-Gm-Message-State: AB4q+uGN8SiKGuiwkUH25u4eP7M8GQ+g9xhGMHnUcbcny3w5+Rb0PvOR
	/I9qTMQPJfvczKAIhVKb3gBN44skjtlEjVB8o1gdvSsiZBVPkgeWJdf/iL2EwJvUANlUwl/uvoA
	4q0bWAtF5gJtkFNkLaYrXN2U0KYtBE88mxK5UFry/
X-Received: by 2002:a05:6512:128a:b0:5c3:9c32:f5b0 with SMTP id
 2adb3069b0e04-5c45af5d6demr88671e87.0.1796897465151; Thu, 10 Dec 2026
 02:11:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-7-fuad.tabba@linux.dev> <sashiko-outbox-260586@kernel.org>
In-Reply-To: <sashiko-outbox-260586@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:10:28 +0000
X-Gmail-Original-Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
X-Gm-Features: Aa3M54oD5hwNvtA5bb04uQCafe44pVxDFYfyUSSWxKGYt3tcPfuYMN-Oor_yKzg
Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
Subject: Re: [PATCH v3 06/18] KVM: arm64: selftests: Add protected-VM library helpers
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:55, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Can GUEST_ASSERT_EQ() report a failure here before the ucall pool is
> shared?

No, the host faults when it reads the ucall instead. The test fails either way.

[...]
> [Severity: Medium]
> Does pkvm_idmap_gpa() exceed the guest VA space when vm->pa_bits is
> larger than vm->va_bits?

Right, where the default mode is P52V48 (a 52-bit IPA and no 4K granule).

Cheers,
/fuad
