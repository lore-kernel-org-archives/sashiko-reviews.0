Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798447195;
	b=AdH1MLPWW7dx5hT96bUmn7B9SAuTaUw7C0n46d2eSB3+05rDQaFeIy+lQb1rlTZBR2nM
	 x/zJ9wZKxW7OLp+hIbpl1MqzQQ2Dj3mlCcNPOhF4TsTtCYTcJ3CN6DCiZ19cm5GR+lioo
	 qIJ5DhS88nhfQ6D/jt8RjO9ht5/6wDEwa1rGqRCArqtdaNiQGDnXBk/q/z+BUHP2QSeN9
	 tagSfvYSmH1G5cLiRNzyipdeR9pCsGa3D5uAO6jiOF22HWpbMKt1MDArSKbSrM+lYet/2
	 Dmp10zPXwj0psu8yYxFcOnZkdR3PozGHl7nIFTmhLkfBKWxbtr5UhQ2OMchJNlmVucA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
	b=lbbEkCf8KqQlXAop34LVj4vAwJJYCG+GUclRRN8et70+z62z2FvDzVzEwmrcn0zJZFCO
	 N/KiKITyxvUlZgWog+DN3h4dJkwQByEaYFNkJqklKLQPbtWLAwBSJdFjnBwGD/d4CJaPn
	 2GIl3xQIL03igCQzvU7Cp14jBCKDQouvb0nbfqqBQCdvWzGGhwx9lm0QWqFUOActUt620
	 T6mgZkz16vJNuY6IXAqP/Ovz+i/EH08hkvmZ8pGrxZj5+ro7e3n3UTJt6dj2WG8i8MOMG
	 RAXHwShWTOGnqYakIYlrO6cbDaBATHYza1+Pad3ePXKUUfa05GSvuoeZi8dm6Ysodaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5URjuhg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FDA606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5URjuhg
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b91ed58f1fso38777047b3.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 00:39:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798447194; cv=none;
        d=google.com; s=arc-20260327;
        b=heZSoNQYMP71ZjTagiajXzM86yHqZ12uGEjVPh49pdTix0dROI9U1hxQgkcfuNnZv3
         0vqHaPp3JJ4MAq01WqZO7mNce2h5jJ08zyt/YusNsha277p9u89aXucj390XA57Q1Y9y
         eb+AsFrgB15WQ/nn/H8C+P4pWNSEqiBiMV9XAc+Zd5zpzd4n+aqaaNxftHH6TAy8s6Xn
         vwRy9mmd9uLOjbAK/B0V2uXsCwB/+bAYxZEOyBchHeuc7d013XDQ4RmfJtVKTNUOgQTT
         wXKHONbUBsYIL4BBN5AMkRzIM4fNZV7v2xfFef6Yzl7ZF+7FqVDOVrXHIfLNYSxW+AFk
         bI0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        fh=3c+rsNfq6pU5Q0d9Dq49Wfggrven77+tepxIh1zYSlk=;
        b=j1nPZj245daHe4oE6u6zxHf3rW6elIaWeMCZUsSBChJUFFRxqxcs5vOOuBqNxxtCP9
         +2H3p5p7G/GFe/zWfvUvyo9p1sVyjPUfu+s04k0dnaUDqUt/Xn5nbIpxUB2+APenAirX
         J2+OfzJuo3sx0PZk7nfYQmQt2nwNShZtYhMqz8M8ddV07Hj2APVY2Ie0zVyD2cFL0/K3
         SQt190MaHgaxfdeU37r8I6lHGSTxwMaqOmYK2VkF2XRA7anXHg3tRvAcCClYMDojowDi
         imOntG1wQ0Aqqirz0RJKYmYBC9Lql83X+0/yHqny17qUfg3nxjY0/dZYUpwG9Vno1Dpa
         m8sg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447194; x=1799051994; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=g5URjuhgzpoO+blr9gvZTgZtdSfiIs3ojmdRHtEAvHRSpvP+GpQEAPnncVEElBUIxR
         LaJ5seeOd3RfyEUaP5bMagpkwDGLblT+dcm83A7xBffYnVhzWIw2JFq6geiqeEZMZj02
         aI2qKxA0vfHDz1KJycMIzoYCsgsiO22Iju9iVMtgQgsOQBbWcGYO1o1n/fu956Pw3q8o
         GibIlnp83kgvbe8OUEHl8orXjRCJci4SslYZN9OrtaZGvyYw/QuveODDyd8E41lhp2P9
         0OqBoJ8rUXrf7gbYS6bEokw0TdGR33bgL5R6ATwlyoF/hxHgHhIZIbEvrLe332XVMs+/
         p60g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447194; x=1799051994;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=eGQZ2tQdN6I8I4RudklkPXGZFNiFtmeNT6Gtl7gIYyFv2YLPwpKqdufX6uAGjHn/WE
         Uil7eboEWqKxP8NWa552Nqg3vNNvHc3haFmjuAxtWBtCtfyG/d33/wLwMs1m5bmNjbQP
         rJmkc/FKgbWmlY2aMurGFnxzF4a9PgOg/wlab8koidBv3ner5rMkTNHZd/bffoPWbcLh
         9u504fBpWSo3slWmnFhBGmKHb5/QooauqSPjr5S/cRgdJmCm2bvviq61jAbQ2jE0VyqY
         O69JG0QOVrhy5FeTuwnDxYJVwNGybI+E1PQhrkncroP+EHh+WIefK6IMgsNEm674MPYO
         csMQ==
X-Gm-Message-State: AB4q+uH/du83NOCVfnOWEGiSdmtmZ8D7Bp2g/KIB42MLqSC4pCd5DTYL
	kXRt4nDAMAK6UxHdAxFO3Fkz84Raf4XVq61s+xLioruSjJ0q50YVaMuBYHk3Rzvsyr7CoRfhesE
	sEUbYN6VZK4amlF0qdR8AUAQp0delgWlhLwbND2Y=
X-Gm-Gg: AZFdTZcZ4tz4dQw2t5JNnlcTPwvAyO08R9f0XzA1VFecm6vvefTrHmep+lgi2KEy7Jh
	bz3UevFNM2vGfBgtRWEudN62ArsUCeAmiuDQw/VT6BUO90dKOIVHBoaYxekAzVIeTj31Jr9l11v
	FkCGo9b/Yv8cn977Il+ZzUcfjO2juUGjZWY9uYCacr7u5tPvE3+E/AJQfq9Z/Jpd6GJbDNGWhe1
	6+0cPwsF6hH+Q+WEBHj9vMA2K5GDXU0x6liU2nPvAFKmMRyruLRr+xoYYw5WelQnC/GTsm9eNVG
	VIL9VmHx7slyTY0KSeEktWG5l7xi6KwZKzAOeBvQNlLn8iEcns6NeVzervWAyYYHMWOCePIvtFb
	Pv83csSt93nWqDp7pjUK/IRS8TrcoxcFTTN8jyGUfjuPFK2W4kMb1simEdK3/Iic8l5G/YKDZkc
	aOlsQ9iyQ/4zGB1Jw=
X-Received: by 2002:a05:690c:13:b0:8b5:f48f:5d6d with SMTP id
 00721157ae682-8b9193a83f1mr60945077b3.56.1798447193746; Mon, 28 Dec 2026
 00:39:53 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227171446.1873479-3-bestswngs@gmail.com> <sashiko-outbox-289699@kernel.org>
In-Reply-To: <sashiko-outbox-289699@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 16:39:17 +0800
X-Gm-Features: Aa3M54qNWdiQA5AN8gODoXWHEUr-FUrvFp6RenCKilvKuSyuyZs_BABve46tMLc
Message-ID: <CANgPUi2AvLVABpDM=_sa5QaicHDzqgkCVYtCMrp1UM-gtb0u8g@mail.gmail.com>
Subject: Re: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-sound@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:23=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ALSA: virtio: malformed Signed-off-by trailer missing closing
>   angle bracket
> --
>
> commit f2ad3db9e16c268d435d51e87b34bec71df177f5
> Author: Weiming Shi <bestswngs@gmail.com>
>
> > ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
> >
> > virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
> > channel map's hda_fn_nid. When a device reports at least one PCM
> > substream on one functional group node ID and a channel map on another
> > node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
> > entry with zero substreams.
> >
> > The first loop of virtsnd_pcm_build_devs() skips entries with no
> > substreams and leaves vpcm->pcm NULL, but the final loop lacks that
> > check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
> > a NULL pointer dereference in preallocate_pages_for_all() during
> > virtsnd_probe():
> >
> >   KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7=
]
> >   RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404=
)
> >   Call Trace:
> >    virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
> >    virtsnd_probe (sound/virtio/virtio_card.c:244)
> >    virtio_dev_probe (drivers/virtio/virtio.c:349)
> >    really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)
> >
> > Skip entries with a NULL vpcm->pcm in the final loop of
> > virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().
> >
> > Found with an LLM-assisted code review and reproduced in QEMU; fix and
> > changelog drafted with AI assistance and build-tested.
> >
> > Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream har=
dware descriptors")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+705c4b84e2357b9d@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com
>
> [Severity: High]
> The Signed-off-by trailer is missing the closing '>' on the email address=
,
> which fails Developer Certificate of Origin trailer validation.  It shoul=
d
> be:
>
>   Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227171446.18=
73479-3-bestswngs@gmail.com?part=3D1


Sorry for missing the closing '>'.
I'll fix the Signed-off-by trailer and send v2.

Best regards,
Weiming Shi
