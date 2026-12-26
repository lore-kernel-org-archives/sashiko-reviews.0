Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326417;
	b=k2lYlT8l6HlOb9kzTsvoSLPw6ZUV/oB6c1Wg47btidDfQlkLxMLYNC03AJ8zpAK0xUND
	 MiSb90HGmeS0RaYDeu+KYpI8n1S9dxVoNL/nENiqBWrQMs7QzAc337uJ/7J+SuznLmT/A
	 zcnb+u6nXn9PFEMpk6zo0v96kqAxOrZzYWxOezvDOZLgo3HruxAwo60ZrJUOOcJ9zvJCP
	 n+Kps1C9p42lGukIYwQ/dxqxRw9zTr/Dju5t4v21/Ky88l1wcwVIEzFe+BuS75MwDRDzO
	 y6NjahdmNCQqDq10g5kA59qfJEsfJ8pdK6bxAR8xXM8LoUkdz7/FYHSKh9vQ8IASrUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
	b=zstDbqeLl7vXXFbPo7eE3euuAk7N23mXawyWp/+cYogLjzv0sSOfPXGahA+XxU6XFCfs
	 KzVGZXVO9JtpUUmEYkSz9c1fi3U7p5jOnLNUWKpATdUa5wuZ+dNoG4UEgB0GoazchWKyC
	 IlkXUnsWCB/2gBTGWpUttx3q7IZQAxni8mU+yXS1J7nJazKyQhp0BKZXgokKuvbvgiN7Z
	 vQkZudJ5q3nmdjzCoVgqL4J7nRyXPxtWxh7+RZhR1FoOGz5pt2EeCUjxba11vMNbgKRqy
	 Ty6koFvd0bYsK1olFDlHgou+FWOcLZxj1PmcM8dFmftZeRNP4AIQqoA/cYJFHJG+BGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b="nBcZDZ/o";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F2E606A320
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=nBcZDZ/o
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so29257285e9.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326415; x=1798931215; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
        b=nBcZDZ/oHDlB5n4v0RTeb7bojIlw3MfQXXEkMK1zsrI9t5IWRuWOJhtPb8Skfx7r6d
         MygFRfRqTRSOC3JMuQEG/A414ioc7hqXWECis2bxB0p4nVbe3jqJ1KRRrItr2fFnK43E
         1ssiAD9ixzfCycD1RtH2IOzvsguHr5nIpZAj3yt6aMyu6RuJgPttPjzuFFl3qFHVGEtp
         TW9BlEpkO+sAIj8U5DxeiQRfseIMkF9cDiMTtHjATP3tPFFiciQIyXDaY5z2iXRumNGJ
         Qb+i4HiZNpS3+YZAFm2ylXFsy5VoIbnIZlNwj8/saodE0P5crUTxLawoTJTNY8xw9Qne
         X99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326415; x=1798931215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
        b=kErC0pBt1zolKGBcN1t7DOQ6gTBgThjWbtIBzKfLwZ20mxV/2Rt9jzQate1Qwoc4LS
         FKXa+evt5jeDvzUPlzHFt/olCEflhO3ehj7MbmGfZFOHaEFX8kF9HOt7gQGed11jIDgG
         nPkNeenaWls6SYc3RTYw1hoqculEQZgaI2AUCjG5G/WxO4dVeio+RogOcxgdpT7M4vNv
         t+qxvS/R78KmESIqEjbjaotH15PhR7hlxJCpdUNaWwHkYp4soLOs21VrATsLL7zanOiQ
         OIadlbDXfc+OOCugJjKkauO0HwmB/Yanwbzccw7ErHxE5LD9uxfE4tIveg1fdPT3wO1u
         2XtQ==
X-Gm-Message-State: AB4q+uGfJUPbouCGokpc2YLu8EnMz3ti/E4oTmEG+zN1LcieN+p1yjKg
	Q5FBJ4TvCHVi1c7JXLDfKhR2g03wRq8NZYmZYrgYjgk9Ux7IE6U+FtDUU2NcD/2ewwkuS9tHKXG
	BDQBfouqvuhg=
X-Gm-Gg: AZFdTZcBIeyhkhoszMSeqYg8G0OrOjNfc0zZaeKt/zX8+28XB1WzF99QRl4MI3tTQMs
	wKj7XduFAM4RAjH64b6RI0Lo2NxM5m0uKfLkIn5dyGFlapUIg5VyU2HFXfXuQDVv1Pspq21Mpu9
	ojCiSb0JWKHUlIuPu+KEtWWANSPSzBSZ2i6vwI6nSRMp/nWHJCjEV8OU7vvqVO3vMukL/fmAkGF
	XAU04qkF7VWfy/uKSdm+Ru89QAjSMHQqN2+eIZCm6yzQqok7C39pWWLBePeGh8UkEJ4fQyhaRAi
	wDmiBK+iiKee4fcw04ejQcGh2Efgk28TdPFavoUEW1A28ZlJyeoLJR2I+wz3uqagc4u8FP4kbQo
	lrqWXkC6sce4UeLVoJT3pvhxZemjaM+UdYDc9+YNPT/imhUD+jk9mpkqM7DHey5+9IwIxFLChSk
	Fy+eV98S2EZ9IA/FQHoOIRbUqa3FbWguC4x06SCNLAm2IOUBSvrjeDH8Sou/xtQIe4C9pe9lMQK
	SZr6Zin0v/wEMfbEIcYdQIa2UFpsUGclqv1bcFou3uv3852DWcz8YQpN8TENR38yIdRMjLDxu8i
	hsa0U1fq1rfoAlqEVZOpkNqWkALcfGO19fxPRHcP4QjH0uHUQ4S0KYKRlz8TZiaBXk88R9OyIfq
	z0Yj6dP86rr0CkIM8RZyitBul8mAn3LW1X5UFz7jHNxg4UgpYe6+4n2NzWFnyL2XpprPxGMAAEM
	heDCnWqrCDTZf0mifnKVLACMiLOpyk3xW8wE73ZqGOQmHvZLlxzTGYsRStIxMz6SVZluxp2VJHm
	eanNkW4XGd3Sm4mWTrTjYAVqGe/VysTaJDLZErqSXlKLoqz
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id 5b1f17b1804b1-4bdcf8b7635mr263463935e9.25.1798326415041;
        Sat, 26 Dec 2026 15:06:55 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm34050093f8f.48.2026.12.26.15.06.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:06:54 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Sun, 27 Dec 2026 00:06:51 +0100
Message-ID: <20261226230651.41759-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288986@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-4-sebastian@sebastiandrazsky.com> <sashiko-outbox-288986@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Should this also restart the pass when aux->speculative_first is set?

Yes, v3 will do that. A speculative state can come to the jump first, from
an earlier call of the function or an earlier trip of a loop, and v2 does
not check it again with the 64-bit jump. Without CAP_PERFMON a barrier can
be missing because of that, or there is one that the program does not need.
I have a program for each, and they become selftests. My answer to the
review of v1 was wrong here: the state does not change the jump, but the
result of its check stays.

A missing barrier gives a loader nothing that it cannot already do in
bpf-next, as far as I can see: a call gets no barrier there either if one
jump bounds its size.

> Can widening BPF_JMP32 to BPF_JMP here leave stale zext_dst flags on 32-bit
> definitions that feed the jump?

Yes, but no real run depends on them. If the jump gets 64 bits, both
registers have packet pointers in each real run, and no 32-bit operation
leaves a packet pointer in a register. Only the load of data, data_meta or
data_end from the context is a 32-bit insn, and the flag is computed again
when that load is converted.

On a speculative path the upper half can be wrong, also with v3, and then
the bounds behind the jump can be wrong there. That is the same as a wrong
guess of this jump: no other insn reads the upper half, or the flag would
be set. So v3 gets a comment about the flag and no other code.
