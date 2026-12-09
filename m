Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859569;
	b=TYDQfHH9zoJgVa+Cw4Z97foxyUEeeFLhxuQmz9Lxeqnxeyv0ynVuo4BarWJSUanCkHJ9
	 3cJzohv8+D4chESH+NpzoCIyqU1YiPWjDg9pE6fSjv0caitzQmJkn/N+eHxFmGzCSK+IZ
	 V7CjYsM4v+wKySRRDIFMAx8QDTcpwvX6JEdLBPCQ/ttEjKbHu6Fpbyo+0WwdHUgYclyLe
	 3kYWzrqYpYNkQMx+H4OBwDY69pDB9TiOknmcOfxYOnYV/ytRnyCSZpQKoGaODhS30FnwC
	 X1OoRhTUf3meO9wo7YRWqkUONRITs54plk0ro/G+eKiv7bkKgjV+56irVRViKw03Zsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
	b=fjA/9iuSpLfoJ51s82xB+M0hyWmwuiOLre2T7aDyfAmOWNK7dSlsJmc64E90ZW2mVywC
	 SOdkrJ9yBuMmqtAWbE3VJDuKxCOpIkOqIQGjJlBmmSGyrQCXel/aewRGq/apDSb0w+JLy
	 i4Fpxy3ib05tlOEz/hIfaU90F1da4hl9aA50OIsYwD/HUx7LEInAre/ytVN8qjTitwecn
	 30SzyCIbxgxOrEWsJ1w7N+al63T3TVwPVLctDQfvrjzz5Daf/NozZwcWWBMRZvoUpkcz5
	 +MpEGb2ThirtV+pUrXNpzPZ5I4gw2keLiaBpNA1QHTnoM6CJAfY1464xsHyrkunUxJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9pqliZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6091606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6091606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9pqliZ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2645044a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:39:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859567; cv=none;
        d=google.com; s=arc-20260327;
        b=cmc2mRaUMPGLstWxjqH/ddrqpqvqGXV5U5xbOVR4tgd4vNCEsVmQsxDq3Y6TTZwxuJ
         mxFRsmMILnYEsqxqaCZZFxreOQJDbEtof/WkBnu9uGtm5i+SIqPIVsr3P3JQksi4gzJR
         oR76wSsDm2l9ciJGzPqCGfHNjYkcgoWH9Sg31YcgYBh8SyMGfvxUUl5pDr6RQd7huWfA
         4EKMsnCnn7dCMsNeo69QNlfM9/cDD+Ugd2g3nZQCCBcAc8IKH5g9jonJazDWivI8A+wj
         fL35xlVrAmYQi9DGtTGoDH23liqdgvzzpgGe2OvaHz67xpz84FbZIJF5wjriTXAFSRWW
         i+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=jC2v9bhWmnwriE7tE9X4WC/xK1nUNGOmxl1PwD5GYwyhch+wbCxzCCoeb9FASo6rCZ
         4n/7+MM045lKDZw4OjyR37OSlmpjt3vfcw0vAEMKImKcSgKM8I7PkDqaIutVF9OHAMcp
         ZGuyKY7oFRAG2zb4UeoUF01jLyHnMIxFIvogtcyD+6wqPrI0lPbJS9QtkDIHyzNOSfwM
         DchsfUGAx1Fe4QSOwAgl7kjrIx7N2fJgFhemAZw4Cbsj76y0bF2CeDK2VKhtD1d+wkFv
         eJVedOMEQivNFoL3zUCfYT4hNyTeGdS/z127smlKuGzssZzO6j1Q0f52tK/4tpT+cwSl
         yWBQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859567; x=1797464367; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        b=HT9pqliZM9lzMV+KOROrzVtYMWRhU1fFLBcxictt/7FVq3VI2brtMupqFCltDu2IAq
         kI7jXp6beMDEMCrMlFIOzhZDFSPAGu0sWgacRbQPUnbGzhLyX0i2Kkibe5Y1LBt4nooU
         V581fNpJUHC+qrBnxaM7htnWjWLT8oJ4hosbbUXBNDSGPdE8H9450az8GyKOw/b65Irt
         kO1ul3ZjGXT07Xu3s03MxESIbmeTaWYc2zG07ORkKFXXxr7AY2er2v81/IeGwDbHFbAF
         R6alCTCjL8tVOi+/wy3Lu0vlKJnlXUmblj7YRgOHyfMI902e4rU66d2zoalRhasHml3x
         CTxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859567; x=1797464367;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        b=XZ7qRRC/zBnHrtoQX5At/sqhR83G7spIqvqUhOexG89yx4oGh0Io5lGOBDTSrmUuSv
         csf5EXmLc2w7R6Z+09Dww0EaVT2YYSHMELZgZtxGChxLu8l8jPb/H4jWiYPqeEWTtimj
         C0NAnxvEg+mLsTyvX30IUUnsq1TfCcVLXTUR7er8S1PZ9zDokWkzW6aUNC/hLzpsOmm7
         KVavDVz03pJXeULh9aA+bS+Kts8Dj68fSi+hjxG/rEsHTNSe+cLJcePIfkRFURn5txxY
         /BqRsD/aIAEsmBNL6xrQLiut2raeDhGGwBYuN2ESGOT1qFhoALnE8xuDOyT15JmOddhl
         JOEA==
X-Gm-Message-State: AB4q+uEB/jXaOj9jwhOnoKeCYsJ4WuylJoUdpGjz8aniG+c1m1+HTpxv
	UW0Vl6p5UdkKzl/DJXmbiH9JzrEGW6uh/9YhWQnsAtuNXGw1BuOfOaa3VgrkU2oVSzMYJBc8AeH
	RE7jqtgFN7jUyZpd9FzsEncrGPvdAR5+qsZtD
X-Gm-Gg: AZFdTZeJWzHF9FRuJcEofYCfQtjms1p/bClD1rXKkk1UlTyYuF7r67CYUl4r++iqBfV
	U2Ozhnda4sNxPQCyvmQYR44mJP3hy6Kxj+xUokGkyQqfS0mPVq8INArKgx1r2yAIaqZio3ayF/D
	wLYee2+n1c5WeJcSQNnQOrAFw5YCIu5s01cYTxg6SnPsyKJ7bJO7+lUZj5Yhks/cVVFL3cnrjlx
	K3pkIkta6yQjUBuHEUDbqXHb0J47N7SHTugzO8mU8LZiIsYwVykv3J4cl0IFQN7XSYUVeHBiew+
	A5RHOP28qjOiEiACwbVL06nt4StOZrcJDblvZ99pi5tVSRU96ngyQIDOroVD6RyoOmVFH1HW9yA
	2/haZMFwgKCaUEHVGvsFBulMfcAKIXOoKfLTWEVJANXjD/DqTs4jmY22vt76tvYubx/8fkFaY4N
	pjmxWngPm1KVWrtH2fWWtUAGhHoir+t4xqrl2AiiC1MrdELgA0mL//f670nTnW0WBE3v/ctBHij
	TGib+LSWF473BqT9ezFZaWEWawnaxEJFcsBn+w7LOtUvgaeSA==
X-Received: by 2002:a05:6402:5107:b0:6ba:201b:ca31 with SMTP id
 4fb4d7f45d1cf-6be5d677a2amr2511694a12.6.1796859566636; Wed, 09 Dec 2026
 15:39:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209222517.14081-1-rosenp@gmail.com> <sashiko-outbox-259803@kernel.org>
In-Reply-To: <sashiko-outbox-259803@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 15:39:15 -0800
X-Gm-Features: Aa3M54odQn5sKSHTr3y_Eg8sA8u1tO-nUxdNglI5SJhp4W0FbWuQSHG-pOk488U
Message-ID: <CAKxU2N8YBFfCv7F7toyQT0dhcX6odkZ4hkPRXa8TJGNNxr9aAw@mail.gmail.com>
Subject: Re: [PATCH v2] serial: arc_uart: Use platform IRQ helper
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] serial: arc_uart: inaccurate commit message claim on
>   irq_dispose_mapping()
> --
>
> commit 581a0b352af740d68e1d8716c756dd923a8d3767
> Author: Rosen Penev <rosenp@gmail.com>
>
> serial: arc_uart: Use platform IRQ helper
>
> This commit switches arc_serial_probe() from irq_of_parse_and_map() to
> platform_get_irq() and moves the IRQ lookup to the start of probe.
>
> > Avoid calling irq_dispose_mapping() by letting the platform_device
> > machinery handle it.
>
> [Severity: Low]
> Is this accurate about platform_device handling irq_dispose_mapping()?
Only in the sense that irq_of_parse_and_map needs it and
platform_get_irq does not. Missing irq_dispose_mapping is
pre-existing.
>
> For DT devices, platform_get_irq() calls platform_get_irq_affinity() ->
> of_irq_get() -> irq_create_of_mapping(), without storing the IRQ on the
> platform_device or registering any teardown callback.
>
> Neither platform_device_release() nor drivers/of/platform.c calls
> irq_dispose_mapping(), and arc_uart.c did not call it before this patch.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222517.14=
081-1-rosenp@gmail.com?part=3D1
