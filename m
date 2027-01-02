Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849979;
	b=StDPhHXSTeppUxcy46Iz9zBrzjF2ll02DcFW4xqMJ4JjEt3xhMWfGHPUTYXNJ9EdzB6b
	 3kvx0zYMDHXRepU2BytX8xbHxFMQqMkfpw0AbfY/VjTUpBlWoLPx+yig+Ayd48/u+4R7k
	 ZEmLv8viS738EOwsrC/rQmhrokvVReLVWfVh5/dvo50EG9vcj6oH9Fubm9cPiWKSDFC/B
	 +Q6TI0JjTJbjtB7/trR8dvkLpRxl26OI2ysLWTGjS3vLvg69KJ9B3gRC9w/kMALbb/E3Y
	 5QemeFPlqCrB+Acf9azpOatbAAfHrP0exI0ArCqWN1bmX8/M1T4buE1y6QhNuC8GdGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type;
	bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
	b=q5DchmM8D9wNJZNALorkafxLPuOejXgaP50w36NbEnwKpthJA2vJMtzjZpYzIFylyMHe
	 kzcUWQvp74SHhnpZOCvWXO06C0JB3IheXd9WBi0HFx4TD4eHz6qohSaWs7r6fPmSMOiAu
	 /CRamD4Ti8MAXjoRhOZhGIHttQT3oD8MKydikQemWSuo/gvEIQ0BIUTO2OTDI/1U9vRpb
	 goBGfuFom75ylsBIxdWJayDD0SS9E084RXebEipAO70Rg44F0CsyUKgDMvsketKvOn2Mb
	 dBbI9aGhKIfgv7xwBacbQUi/0BDDj1/2+eTYJjjsgEOKXM7loZNTaBkvq1iD9JD3iQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgjxDm3+;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8753B606A684
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8753B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgjxDm3+
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-926a49d1ac6so16302206d6.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798849978; x=1799454778; darn=lists.linux.dev;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=cgjxDm3+ZBjFBV0Sh1FPJJMDFNFgdQ+JMQqSt7YQOEBtKIQhwhHlzaBFh3QHmw2uki
         PJ5t+wEhJYImKa1F8844xO/YXi81008e0No8LCnDzyvgHal7CbAkDYYAxmunPVdQ7/ZB
         LTIPzHNxb6LUmrk5ddyTh4eih93IWMMrLN7EzP6Qu2q0z2fEa4u0cSLFitMCuuBBnqyT
         o7tAuDC0cWF4CX9tOxa9gaqEtpOdV86BQeq/qOPIn/wTcmeDp34DqV8lDnm9X3qBkZV8
         2HHcVpjZksXxYmdP/3X5NeAjuS+oqeX5jIZSdUniIAH3Wfqhqod2bQZtOB6Rw/GGrhZa
         Qq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798849978; x=1799454778;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=hlTxbSoCVHDnO5s+RxKWcKVN51Ffmjfknpuxm+U5UrY0M8N3UuDZuwpE2ZR6qbl+B4
         PTjEczkKnbJqr04XrfcP4BlOUklVZqnTrtsjQ7DeS7eSnC1xEhtvIcJ/NYQ/z5jlfFWw
         UES0BwQFwDEm16xf69Z403il7LIfphRpJGoPcyPXd7HGqrCIvTx7N1N0n9VwbRe9OtwD
         OB7BRMj+Eb5aibXams391WTcot6lHhWdbEtHL4l438+4OCGfKPUyTELrDbiB3LVKBFO2
         PhETMusSwesjnwt2lAaUqL6SqGaWvyuIoKBGrY9ygomvN0IPgkVXfUSU1mPVWYpnmqcI
         PD9w==
X-Gm-Message-State: AB4q+uEJMfXPzRrnUH/qXWCnr/XXh+ngoi5RWxCkI5QeMDqEVgB14kUJ
	ZYR7f9USOgRU+1/KD4uGq7Q40Lf61CAkTaJKgf9uIZEWj3ZJJ/XH3HdC
X-Gm-Gg: AZFdTZfig0XdmNWePt6A548C/ix/0+5b6Q2nqCJ7dJ5lg4HWj2BuCs2MaZrZVuWiV2K
	JadHNOZgbIiCuyP11uJ3eQbZugjtFXzE9oqR/igkKhLCkuhWCXV+JX5CJ3lUHvhRK4jCrBigzYl
	tX9OIv6FoncHHWrWkzVip2bliTEIS+vEKOGhdTqc3MtKZof3K351/hMRdaY+JDdV8L7Z0HRxGjK
	WtUnimRp/EmNARetNRMpiH4atohJRo5aWHB3AQ+PWHBwnsyOt6xg1l+2UA4+7rYJfbxNTGSRp4c
	qReb6bhrJ/R5/dVKnmVo9qlPrw/s6Z3UVze1eSQkXbQM42VvTS3qCKT7CBVDochD5VWxYP8nbDV
	0OhNHc9IbL2Za/+3WiOwm8SfkOgxV93x/2X6CiregODxvrfp2L/BAItmRV/9z8dfmeLRbUEZlVk
	XUsaT0kMfbFG3zEDD9P3ziYO74zAJzoWTmW0k4Jp5tRyoVb9JcdJkaVPV7oR6VMNzfqSBKeYTqg
	PZzNe6ruFXmBu6SlSfS+CXGc/avANCJkEOgvJBlP0BirHLHlYIs2pC3P5iAxOuiji6VnDZ1vhXS
	ZRCLPfx6OItCn8cAUgVd0rk/vFIE+VIb8+mJ6XVqSw==
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr622646606d6.47.1798849978381;
        Fri, 01 Jan 2027 16:32:58 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm293868416d6.44.2027.01.01.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:32:57 -0800 (PST)
Message-ID: <6b3845b9.9d65e699.142e2.202c@mx.google.com>
Date: Fri, 01 Jan 2027 19:30:26 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, syzbot@kernel.org, syzbot@lists.linux.dev, zzzccc427@gmail.com
Subject: Re: [PATCH] ALSA: pcm: Fix race between non-atomic ops and drain
In-Reply-To: <sashiko-outbox-295091@kernel.org>
References: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org> <sashiko-outbox-295091@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list

Test results for this patch first, then the two review points.

I ran syzbot's C reproducer on 87b69755cfd3, with syzbot's config minus
debug info, under QEMU/KVM with 4 CPUs and panic_on_warn=1. No delays
were added to the kernel.

- Without the patch: 7 of 7 boots hit "ODEBUG: free active ... hint:
  dummy_hrtimer_callback", 8 to 63 seconds after the reproducer started.
- With the patch: 6 boots of 10 minutes each, about 337,000 reproducer
  runs in total, no reports.

This corrects my comment on the RFC, where I said the reproducer did not
trigger the bug for me. I had built it as a 32-bit binary, and it only
works as a 64-bit one.

I have not tested paused or linked streams, or real hardware.

> Can snd_pcm_drain() still spuriously unpause linked substreams and then fail
> with -EBADFD?

From reading the code, yes, both for linked streams and in the window
after the stream lock is dropped. I have not reproduced it.

It looks much milder than the bug being fixed. snd_pcm_reset() does not
change runtime->state, so the streams are left running with a matching
state, and DRAIN returns an error. In that reset case I don't see a way
to end up with a timer active behind a stopped state.

Takashi, is that acceptable here, or would you prefer the check in
snd_pcm_pre_pause() as well, or no check before the unpause at all?

> Should the Fixes: tag be dropped in favor of Cc: stable@vger.kernel.org?

I asked for that Fixes: tag because this completes acac7b5e0734, but it is
true that acac7b5e0734 did not introduce the race. I'm fine with dropping
it. Cc: stable is only in the mail header at the moment, so it should be
added to the commit message either way.
