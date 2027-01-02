Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896870;
	b=LD5ElzUTfGaGghKQ36OTY1wzjtUVnAN6UjljXKT4Wn+f0XBB1x1kjok+JC+M1HHwOXEo
	 KJ01Nh8l4z8alCtaWb9aoy6txoe6Vm3+MQ6BTBDW7BXEE5NqP3+xXiYODaI5M9sycUoBY
	 iGGbu89ZiEhEWjOHbTPcQ+gwQhbHXYslSHRIDA09uk1DJF2aZt7KvqU0uDMqN2ff/mSwx
	 w8GoZlGWKw4aSmxxVOObXQFKMF7pJetnogpM9IJxrMzpTEgOdwXl7hWgImeEWgfuw7/Ip
	 VWC2hOb4X1RKRVBDYK1fGe85O2N+ygABfTzJ/jnDVNQhLyV4dldDyAp1FVgq1O1PVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
	b=fn8NdduB2yc00OV+EVcsrolJIz2oZjzdjHdM17hE6CyzVYwXOdEW1Jc0k/JtzLkw+SOO
	 5tV7z2Lm3/zWLvNnZjfn5RIzvJHfXjFiCINw9jFoJUGx5Jzu92ToiFbMQfJ2hD895f78J
	 6/hTxsiFbun8Iq3UgeviMw7gnud/aCZwxCKmyVu4mIl1yo9+mSw6kofAmAwDvxcmzamyg
	 oThsXPwMZ+KyoDNM+fG/qKOHFCKzHsRRYBMK44isKG195IrKRRJq2SaFtWF2IvnmiN1El
	 qz7k385NVwOs8HYSE+fLJBobfb3jziEKjagrOfACjr2Jnvf05yDNao/bKv/tpVbTMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juZqc7DL;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C72606A683
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C72606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juZqc7DL
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso1762365fac.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896869; x=1799501669; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
        b=juZqc7DLIDVXzzX18arnp22wrFWlY+49j/84HiDMUQX7LFQVTfsNL863iW2xWsvaj2
         ck5v38Gsg29zKZT2m6LZ7wbyek41baFVuCF87LHM4xjEa5JkF4bvQB24Z3StTqUNZ7no
         tYz6eBd1LpUVllIrPuYb4hBUiRBECTRQuQ+CyJ/5EAYcHxXGz8z8WBZ/cCfQtMbdhyIE
         +ZPtfkNYPdfYL14CpWq5o3vHRxfLlZdax2Fgz+F/19kMdfMIlo5clqpeGGyO5qhCbUzY
         Vwb8iR187iT/VMzG2HDfkdEiaoMQQqYkyvB6VGnCNdrlXV1DMajXgCfBY6Fhu4SpAIMD
         uwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896869; x=1799501669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
        b=uMPXPdAhV9s/KsWLnDcL7ufmstylvdAVppYJKZF/gNi3E48zY8ttRuR6pU+5jxC22J
         ZeFnot0yULYmLI7qy4HA39UqCjfPMyGbH8idPUi+SmmtTLEiSSsahLp4/Hn3MFyQ0Ssu
         3JJCzUHGT5xIwHhANPV0kOv1duHWTic8OTLgqrL9RsXozcFDnDIs6AIKgxYu/mwgWZLg
         vEtTj4EQ7CcUKNGSNlG04yrmamxRDP6Fer5O+ZQgQ0fhg9bcRm1ohOy6ZL4IFouUPVHE
         Aba/pJLeZEJoyfpjTFd70LWM3STVNFbDMJApyTIwFatsia1hIw8fcrCkrvV59rMo+xfA
         S03A==
X-Gm-Message-State: AB4q+uHb+iPz1Ht4ifxEnI2QJZTC/COj3z+UPi713d4xLk3YMOQloKOU
	8NeHHwDyfHuFKodUWgjVPTcSfhGo+3NAVQP3xv2ra4slvfrr0nvyDeo+oWNrZVI0uCw=
X-Gm-Gg: AZFdTZc7Kcgqd0VZjn4JzcPy8Jx1RExxHKF+nydo3HAmkhRiBntNXuovBOuBZJ2FVNA
	qtSWakng9lge5UZJeKfiM9P1L4KAxlmoQsU6nNx4tKFhK8uMI59gI0apiSXzbumwgirCZCHatc1
	wz9BNrjEjEKv3Pb1u1ZBHdGJt7NCvt6qcCHBAoZcetsl0GE275LTnnwV5oO4HCLbO5V534b4qHm
	vB24s3RovTHsAfrG867dbe/A0meAxLBC/+K6i1cCTP94c0XG6u+uteLIhoIID2S8ivqE2bv+4Du
	4KdQr/M/E5ii8saFEinz6Q7quixOU/WGSs0NRP5yvlZqHaBcAh+c5mjEmcCpen7WKlRDQI0DB/2
	fl+TVTqDAkfLivnl+PM6GG8EbINt4asb4LAT1/FMhGYTOuKvDJlSv4Mi6wwsUqcq4gaPu2PCAvz
	vHjImCZZJn093SsQdYvyBurGMvf4LThor47fcoseBCkTQCz3/x9HstEONJgByHEC5mx+QL7xMB2
	Elr5Q+JyND47ROtA1TDTy6QA0zpQjghcSCwln54jUY6kyackMXYftXhrmMGCB1HYEsxw4vTr6aX
	9zNwWWtdFn/REf9+fz8vphbBvfAI8H7VDX4nRV2auhl5EDEsSsfu+4lpWiAhmWnLWco7zG/R0qs
	ob/1sCVDNQlyucxgNPnXCWQW9+MH/f/OpqYNJs0TQzJLpymPldT1udYw/jw==
X-Received: by 2002:a05:6870:8131:b0:518:abff:ab1 with SMTP id 586e51a60fabf-51a7988fadcmr31041549fac.53.1798896868875;
        Sat, 02 Jan 2027 05:34:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31362629fac.11.2027.01.02.05.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:27 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 05/10] libbpf: Add a record API for consuming BPF ring buffers
Date: Sat,  2 Jan 2027 14:34:26 +0100
Message-ID: <20270102133426.801732-24-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293048@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <dbc73165f6718aa0afcdb324313d218e9db3d020.1798645332.git.memxor@gmail.com> <sashiko-outbox-293048@kernel.org>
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

On Wed Dec 30, 2026 at 5:13 PM CET, sashiko-bot wrote:
> [...]
> Should this documentation note that callers must also call ring__release()
> even when ring__next() returns NULL?

Yes, good catch. v4 adds a sentence saying that ring__release() also
consumes the discarded records that ring__next() skipped, so it has to
be called even if no record was returned.

> [...]
> Could rec and rec_reserved be placed at the end of struct ring instead of
> the start?

It could, but I don't think it would change anything. struct ring is
allocated with calloc(), so it isn't aligned to a cacheline, and the
callback path's fields were never guaranteed to share one. These
fields are also only touched by the consumer, so there is no false
sharing to worry about.

> [...]
> Can r->prod_pos be updated as soon as r->producer_pos is reloaded, rather
> than after the BPF_RINGBUF_BUSY_BIT check?

It can. It only saves a load while the record at the head is still
busy, though, and in that case the caller is about to wait for it
anyway. The reload in ring__release() is mostly the same story: the
caller usually reads until ring__next() returns NULL, and by then the
cached position has been reached, so it has to be loaded again anyway.

I'll leave both as they are for now.

> [...]
> Should this skip the store to r->consumer_pos and the smp_mb() when pos
> already equals *r->consumer_pos?

I did think about this one. The store only repeats the old value when
ring__next() returned nothing since the last release, which in the
documented loop means a wakeup that found nothing to read. That should
be rare, so I kept ring__release() unconditional instead of adding a
compare to every call.

Anyway, letting this be as is.

> [...]
> As reported by Tamir Duberstein on v2 [1], does smp_mb() from
> tools/include/asm/barrier.h work safely here on all architectures?

Same answer as on v2: I'm keeping smp_mb() for now and leaving the
choice between it and the compiler builtins to Andrii. It's a trivial
change either way.

On LoongArch the tools header also turns smp_load_acquire() and
smp_store_release() into compiler barriers, and the existing ring
buffer code already relies on those, so I think the header is the
right place to fix that.

The Valgrind part is true, memcheck does report the x86-64 smp_mb()
for touching the word below the red zone.  That comes from the header
as well, and it's the same for anything else that uses it.

> [...]
