Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542217;
	b=kMB0ooUhUoMpD7wd3qxMDploaCJ7yf5k54j7XwWMqD246x6POcqCPBEVqGMi6xHkPkZb
	 Qupsj8t3eHY6ASSAGD0n6A1f0yaIggKt10lHYWH+o+WdiGr3nVUk2SoppKTbby9leK/LA
	 KXb2jhshVvIdNZbI4JdLADbpSkdH62/0h2W76hIRy8n6kw7O6JXUSnJ4qKifYIL1HwQ7u
	 CdGRrHyowMdI1o1VbSQHjBl0yMo/jG2ZM4YNyLF93Psd7C6vg58nu5EvS5G16n2+/mGYh
	 fM06dUAvg3+Gc8g8wueNPcK8ehz78d0Dgkj5kpDWJ1SDlSgWWG+mXiGm7r2VgGuUnTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
	b=TNOaAX2X/EBqIX1BGmTxwN3qcHMeWTVPWJ+ZpTPQhOxxpQ7Aa3Gw3TzGd2Nq3vfxPbsI
	 iVGqbIr2qWhSy4Pn/HVl5Qt7bz42ZjmMYx5Ac51i7Xw5bOA+UuW9A0U1+9ynkjUxtR8nA
	 UVulgRpgcGjZMItkDtsG905AMjlpQApt9trduBsNiqVT/ECzbEwCv9JqvpumaiMK46p/J
	 MTfqyvyC4yg4JHt4KQwEGY/MEC3lL6QdwUaWuOy2d5xSQU8Tg3oOM2/rGyj/QfEFawNwf
	 fOWerPn+vrwwnvg1GlrIC8VV+KvHGWRVTUygcF5MhH0SAPpssUmUXZGZb+iiISLt7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKBBNbbf;
	arc=none smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B1D606A332
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B1D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKBBNbbf
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92116014bf5so7747806d6.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542216; x=1798147016; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
        b=nKBBNbbflS+GvKj6m+ArLtGLcHgk6ld+Hc6Y1R06kuTBJn1rTQGi2Cgi1T7O/ZDpdE
         nkIBYIn5Rxcu4dIG3uOTy/gWOrHFmVkl6PSK7WKwnmxpigvd9QcUcw54SO7YAA/X0GbQ
         et/lg3lgDr2ZB/wKAIYW0RADL+Cjk25RM+sLTXke5RYQyDZYka8XK87JPX7USLz8u54A
         Gg+4lRFrxQqs3EnliOJN1Z4EmLCIlv7ZQd7PX9iw74I6JrbZmkJ6Gf1ek59Tu4mq2gy6
         Kl9llCIONkAUpV96ZLs5ZkZJxCEh9jw44a9kpnRLlzTvccc+DbxmboEnKV9R41UYHVSk
         41UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542216; x=1798147016;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
        b=EoNdGOKnjd8Hm4Yqk0WnEZYcXT+Isp4f+8zR/t/Kxnteimg4PB066+e+HO+roglUlF
         R3Fffb3lpuEa+PXNgkUtUSIAhQ1NcZy3hpZ/fP7m8cc/uWuCIX69QOVpHkkr98QbZOCf
         RNB+tb3wnxPIz1G8OGtyDVy5gLxIlQ+WXcHPAj1aFVgylqJJ+ZQdVRxSjodO0ZfIStAX
         iHVRibnojRSTEeRAivpBdtAAZQNEQvTDVpGMi8xv+9EmfyYeufNy5rlAbGJRr7nQYyDF
         9zgZg84HTqGDtIBlI16OWyMh3EqgR3WV8z7ngZO9lN6RBV+Oo1QZoCOWPIRlWwi7FKjM
         tT3A==
X-Gm-Message-State: AB4q+uFvw198i15Pk/oB1VOtZEg9j6TAmkz3Voj/+Nih/TNpVCcl3ZLw
	sXKHwaEJ4TzEXkbTrYxEIVWIbBg45I8DVfy8vD4/4v1kclatmOqdh/26xek75YgcTQI=
X-Gm-Gg: AZFdTZftal7UYA45owUgJaA6BbscL6ZQK2n0njaq8xrr+RmSYxx0hqqAgxewzK7u+Rg
	EzbwfWV+obiTDPTlbwEIi0ARgOxyIvnHaErqWpNbcYAkDxa4AW16Yx/fZlCSHHEnDHZEMjxF/kK
	1j0KUT+kSLWU8XwlANvHVf2bfLzuPWSi+YSZfF13Im8aR33zYKGhKx3M9gdlcLoa/RxUSBMmnBl
	bQTZFizODNh2T25yjQ/o58tKgyZZwxgQwI0dxJC1nFMtPfFqwSN0jdOxyK0Vuv+vCAh0OIAEK+6
	UkvAmhcOGE/CRLYxDLTZMfLdlh7mO9XdK7+pkKwq0FwDmwPCSOIUavXBFiJB7PPqoErhOL3cxgq
	I2HEy0Xx5FYi6J4nX/7m4XYcoHn02SYzsQyBFHvPi+0RHy/f0xtC8aiV0zWhuwl1X4GDazaiNH5
	xqVAVOPhEtzp8FGp/gRHhnwUbKNHdwexgoW0r57CSiHD0qV/T8ZfxGPELu+ZNKadOG2gD3spYly
	QxLs24b+QtLXB68/EEkgbhDWB63QJI1iBRxZAYDTr5gXYbKCw4QdBoWab5CE4RaimuMsdbc3QPp
	mfG2xXDt8gZ+IGw2W3P8e0n0fyuvvhthu70GatrxEm0C9rH8tJQzNQa1+KFk6trb0P543hlXKa+
	eb9tIFdVcn/ucyGHwnySVvJlgpPmOXA1BOA98zlAL4RV8amK1cEoUE7g8EcpBvKYp8PhbIBp6gW
	62Fg==
X-Received: by 2002:a05:6214:448c:b0:921:57fb:4bb4 with SMTP id 6a1803df08f44-9245338e506mr62351376d6.14.1797542216295;
        Thu, 17 Dec 2026 13:16:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm53594166d6.9.2026.12.17.13.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:55 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 07/36] bpf, arm64: Return to the landing pad of a call that faulted in arena
Date: Thu, 17 Dec 2026 22:16:55 +0100
Message-ID: <20261217211655.3274108-11-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275797@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com> <sashiko-outbox-275797@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:40 PM CET, sashiko-bot wrote:
> [...]
> Can assembling pacia1716 here fail when inline asm defaults to armv8-a?

No. pacia1716 is in the hint space, and clang's integrated assembler
takes it at armv8-a. GNU as gets -Wa,-march=armv8.4-a or newer from
arch/arm64/Makefile. bpf_unwind_leave() in include/linux/bpf_unwind.h
already uses the instruction this way.

> [...]
> Can both WRITE_ONCE() calls here trigger false-positive KASAN splats?

No. The words are x30 in the registers that the fault saved and the
frame record of a function that is still running. KASAN_STACK poisons
the redzones around local variables, not frame records, and the kprobes
and ftrace code of arm64 writes the same words with checked stores. The
tracer scenarios run without a KASAN report on a kernel with
CONFIG_KASAN_STACK.

> [...]
