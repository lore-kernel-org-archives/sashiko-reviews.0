Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796900673;
	b=tcHbWUI0iWrHOhr7ZuL8J36Bw9fMZkFOCsqJ+8cif8w1AnKP1s4XelUU4Ufo1SPWj03q
	 2dMP2JMy61nK7R9VyRunCzl7qqvzAqziloEMjaHXLFTLFmBsyI1DPygawNwpAH9lZAY98
	 B/UqftybJHFzT1wUd5xVDQyDD/T1xFo1kLC2dyMC5hC7YJItMYq23r3+u8LP/kjhdYybE
	 mKnSMtH7RpXkS7rmfBH1nY/8DuT3ZCWj6JQzdJJjYb8eJ2eR7IZr6nUOpUv8LlTL4gcSX
	 ahqntunzRF0JALmtJ5MtaGs64uRxvE6qZ9omQeKGVmnqDwFrfNYaiF7zZ6bsCtkF/6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
	b=3379BSGU32OYjJesJSrVGSl1odamGnWY9QmMjEDtxK+efQtfRXd49lOZRHAtHZK8R2Lm
	 JNL3Tko2PmUbMPNXPL16K8hs8x8+W1JeQJ7O+XCtS9CJu9Qz94b+mYe8Ldvz/UatYRtQk
	 mP6M8BAY+gznYOGeh6cTUfj1muo30O658j9vuJunZkoHEIlZ58iWmWsVBVQAf3EUI8gnE
	 kAtKJKXMfL4RMMb7GsAYOF+Qj88k6PX+cC2uVuXKqe5cLFnn6Ee1WouQQht/DOMKp4d8T
	 ugYcP3cpT0TMIgeLpLEomD5XNpVSubl9Lq5FbslBozU/movuTbk1bKvhKhj/lDukpxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyzWqNAO;
	arc=fail smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E80E606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 11:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E80E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyzWqNAO
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso398145e87.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 03:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900672; cv=none;
        d=google.com; s=arc-20260327;
        b=ZXYp5cdl/gciCPciYM9YtRRWL+Pp/FuUQhBPvwvdbVtKv7IuwpzgXHU6PilX0g0cNO
         vQ5LkOS0lWjCNP5wJgop67qlH8HDDfuCmckiD5nXwYDShNEe33psUSS2vmGZkCCv3lT8
         Mh/crYmgnQIguuk1ykvla7h1cqSyTWS48VnzvDPPVFVehwkXBHo1yWVI2dQNOT3N/B6V
         6aWtyouApTaYcHOdIZ/Hsr29x6XcvOIs3x4qG9X0u0amyHLNdr338uSTD1qCTN8oSwa6
         HG/xM4FZk+crYrVeSqmO+GHtXVMGOeU8F+K344rkux5ZhkHWB+W+wprCN1tXFXGDaw9j
         UGpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=BjHJ2pD8Ar4wq7AvSIkpcqotNjdTlpYSLUFBmxIuVRcXPGMZ+Gzg3v1uW2ZDftR6X+
         by3PGt/JofoRwCp//63LELOX7bIlKdKUZzJQDNL6keA9LNxyddYTQmdUnnEYhqerubk6
         ojwoHQWGHtFC/P/YnZCTlIb37L3C8fVO01p4YAx8wt/NfdhpwmeQI/uhWhadX4FV49oR
         7d/Lc4bcTlbUjXwgNAxRALi4qpt3R4ptyJMAJ4ROFBEGIcviZacHd6NpfRvBGrLp5kJs
         a5vUW5U9yN3xdeIgjrRcB1nBdyaoonYugQfqpEpFib8pm8NdD/eaaA86Gsbk3XAvdEEr
         EdHQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900672; x=1797505472; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        b=jyzWqNAOsBlrv75kOeQJjFc8kDppVzo/KbR9kkbil6IMZmTV7Pm5bN98gLueXQpC5i
         kvNWyFo1L7yDp6sV2xlB7lZxYOhiaioYJ6rQ/XwtYxi/yDlCWcOh6scANH/O6yNqn6B+
         77xLDSIprpiATWSFkCJ3kmKApiIeEMXvunjyKIbjSz+gQCZtBChWlwXki1TRle/WGt8Z
         eOc5u/eempeRUo78welz+mpGAa76LojIHCRgZ1EUALd+qAztbrxgxI8DInfjuvdGtRsF
         63innQ0zGqvJMZ3lOwS412wyK+WVktuvs/xRGoMecW1LcvVbhLO9XeSgtwb+YEVoIhtr
         ErAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900672; x=1797505472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        b=IhShWbh4WoGrKf+VzWPNpuVf66l8wPrZk7P5RlmImhsalcD4augntiTmFKr/oC+jon
         NgHmKZDy1Z8/grLSR2uNRZlzknQvLVhfdfKnKPE6GaubgdOusRpX1SPsy9MsjeWPhP9c
         0e2eRwYZVVp9qxwD7adMHMZjQzt1mMWXkqGuCR5NpL9CxFIsHZ0ssaIWOO2xCfKD3U6z
         CP0MwntrxutLaPK1MqyUrBgMKzDmE8AIw+eZNKBocuN7NSAvYsGhsP15xY8Mycz4x2ME
         BItbihxblxl9o5cZfrl6eKE9wrTk0YnwJhSzxsidRIs89AQ6JGFHgox/+h2zsIovEyHB
         M4Sw==
X-Gm-Message-State: AB4q+uHVYna446JX2i27Xkvg3HfPKKvH8LKNdwLprRLnp+rJH63Cod0q
	/PUrqZYphSwUawysAbATQDnuvJa6u/zwqqyRfJtSACBuiUqpApVeqOMx33VK1Y/kYpviI86mBan
	yCoj9STHddZqjzV173//WLdfjkPhTgsP5A/fg
X-Gm-Gg: AZFdTZfW1RgwWtnp2ibRmp+G5AOPaAWO5qBGTci5TZsikou/3Zur8gaSGf9v+eDgBga
	wWtj/h2s6vQwVIoHiqLBgF22FUGfqajIegit9XC5+6ddluzseKCnReaWZYYkgaMIvpRdzftdeRT
	m8qYfaxWVHgjB8a7KeEdn//qMjIVT1QpGAFYLRMfBDSjt019B5kntn7kDcWOWOv0yqXL/4mGd1N
	pOKRyPAn5E3Xd5+UlGTY8PTcp/hx+7ywUtVwYP+WqP+udL9lfxCCZQE43eqobOvxbo5FuOa/fgD
	vpZXKqSlPFw4K+2hfai1u54cxw06txxsVc8TcECZ129DFkdQchdUQkUogYYcDXWM171HwE2MMK+
	XQ8FxJVnFlhjZjoBK3hPB//N8pTz86aONU857+ptZHnFGwf36d6cbE9oFkKQINJgs4WFa0KPWaV
	O/H4T/2G1TVlEG2E0yvkGch723jA2pn5KogNSzCs3Jlnhfdx1rvri1
X-Received: by 2002:a05:6512:4017:b0:5c3:94a3:881e with SMTP id
 2adb3069b0e04-5c3b49f76a2mr1284784e87.8.1796900671398; Thu, 10 Dec 2026
 03:04:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
 <20261209090933.58563-3-kerneljasonxing@gmail.com> <sashiko-outbox-260626@kernel.org>
In-Reply-To: <sashiko-outbox-260626@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 10 Dec 2026 19:03:52 +0800
X-Gm-Features: Aa3M54qbzqyNDm86xBg8Cb1gfoClyf5pZq50Aley2zGdjYhdYlrf3GXo0qE3HR4
Message-ID: <CAL+tcoBmqtrjSGS69sNBS=Yy4VdjDKtVC2Q2C5k9ua3WLAE7Dg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/8] xsk: group control path only members of
 xsk_buff_pool together
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] xsk: commit message misattributes xskb_list updates to
>   xp_alloc()/xp_free()
> --
>
> commit 9d3c65cea5e9bde7d22d53f2e1df491de3819440
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> xsk: group control path only members of xsk_buff_pool together
>
> This commit moves dma_pages_cnt into the control-path section of struct
> xsk_buff_pool and moves six data-path members out of it into the
> data-path section.
>
> > 5-6. free_list && xskb_list: both updated per buffer by
> > xp_alloc()/xp_free()
>
> [Severity: Low]
> Is the commit message accurate about how xskb_list is updated?
>
> xp_alloc() and xp_free() only touch pool->free_list.  pool->xskb_list is
> instead used on the multi-buffer zero-copy RX path (for example in
> xsk_buff_add_frag(), xsk_buff_free() for fragmented buffers, and
> xsk_rcv_zc()).

You're right about this correction. @willem Should I respin the series
to update the message?

Thanks,
Jason

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090933.58=
563-1-kerneljasonxing@gmail.com?part=3D2
