Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917719;
	b=cW+HfBCb8gWFhUMp60QccoGkdCNVkl5VYFYjryJDhLZ+Oj+E55zEFfq/tyhL6Qqt9Qo2
	 84GWJ4vgJzu4lwhahV60uiia2OIXokSaz/PGW/eRqZHUoz/EQ8hG6f1JWL2wQbXaHE51t
	 1JQob6BtcQb9it5R7RHmJ9zLi7OZkjZiS9AwqwVSyTAfEzUG22tobB9YuHbh+Lmqx2pdw
	 IF0UrAKJcqhGd3LnH2QfPJ280avuzCTu578yRE9E66Kr1t6MAEUqkYUZWoSCbiLLQjq2w
	 wLqBQKvKGh2084D/eh4R3gAc3/spFK0ySyl+T5bj3Kax+IHQavkxM5L00Te+Em19J3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
	b=Itc6Lcn4RkHIfMyyMgk/FFcj9Ho8gHI6c1vsGhsbAqz/NjNdz55xxcL5Ee6fQsDg25c6
	 rTx6VjP50d1yKZajnYFHbAn4SQhWfilpz1re1Ljy8NlFdqjDOva3bRjNEoAssjSM14OUl
	 TmUrj6VSDi7Ep69dwJgjpid+9+aaFYQbyOatN5kR9BbASEszMx9UgcbBLetcjUQdC3fxp
	 8tNGZtAhE5XPfpvE5C4CwCRel70m0NGIKKwxCe50kedjxp7YIJa7rUvCy8bAC3O4sdVjg
	 RVaxRHsqWNnSQLccURSTYl/fTlvGBgdUDVj31iij+V/RqD/H0eSaFEtQvqpQFuHgt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEJwMeLn;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A32C606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 15:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A32C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEJwMeLn
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso3099131a91.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796917718; x=1797522518; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
        b=FEJwMeLnccvflvmDY2m3WlfWud0XjwUvmM3gPZcmIlyzNaAwIQfWaSK0XzeDng6exw
         UdUi/2bxDwLAXAIWlClOM1x2ZjDBMUvWM7XdVmZs8FzIy5aT9hcM90kQmzrDGrDI6RRc
         7JgLhQL8vQT4zHe4bP74ncucAh0Gt597hgOPgjqcS8+sbwZE9j0alG//MBXVKT4SiQ/w
         65ZDP6plFIMAjiR40+IJVkkjc7XqyRenjuP6bkfmjBKqbKu4/vTZst7NOn/RaoC4gAbm
         W2ZY6XNNt/RIAwEKWElvIhMbm5pNdnOIlxo7Kb16JFauQv8EeK3MyUedoBfNyjU+4SuH
         rRkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917718; x=1797522518;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
        b=LaZrQFfG1+9w6ENrZSOqLzTV2yA2m3u2bmYVSU85c/ZXgxMS8nZwj7aM8zdCPogIEY
         FN4+W5jr4Pe9wwX0EYXwDg9DOCHA4DwjTcimUwgT74awhmEIG0xKME1TBaqs/cm/qCU7
         mkBRuEfIsfx5XwFNtD+aFOukMCzvio7yBwW7pWhi7alT/631XVKX5oWXNf3Qw3TQlLMq
         jYKagei4e17K3vIO7vuODPLF5CXldY5VCniVd3Fe8G2t4xiR1BxdquucpHK0494kU13d
         b+PccrsFTPiTtdwZajp1zVtm+qad2U+XEUcRQ1E4MgSTHe7DoGGcHUZVB617VRN6VH9+
         lVYA==
X-Gm-Message-State: AB4q+uGMSnSLE6VM0CSdNHqpFOazQvx0knsjdU5JtEg3CmyiytTHL8O8
	kcA9akYUPVrVGfdTwEv/jgiTYmpx7f98VIBM/HrMbXjBiGyR5OgZNosvMGbL9HON1wjE62eGtJ6
	PsOCaXA==
X-Received: from pjbsd3.prod.google.com ([2002:a17:90b:5143:b0:3ab:1bc3:c7e6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:e7cc:b0:3aa:6b5d:a00a
 with SMTP id 98e67ed59e1d1-3b86f5512f3mr7134095a91.53.1796917718363; Thu, 10
 Dec 2026 07:48:38 -0800 (PST)
Date: Thu, 10 Dec 2026 07:48:37 -0800
In-Reply-To: <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org> <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
Message-ID: <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
From: Sean Christopherson <seanjc@google.com>
To: Brian Cosgrove <cosgroveb@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026, Brian Cosgrove wrote:
> Hm yeah. The resume debug message can read the new clock with the old
> offset. I=E2=80=99ll move it after the offset update in a v2 of this patc=
h and give
> folks a few days to review v1.

Before you send v2, can you give my big series to clean up guest-side timek=
eeping
a go?  IIRC, it handles this bug, among many others.

https://lore.kernel.org/all/20260806233609.212337-1-seanjc@google.com
