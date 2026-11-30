Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069420;
	b=yeyP1eD0djB0eJkdayzvqYdEpylR9Hg4w0AqFoKINYeBqtKNdotG36q/KEQry3JAZCeW
	 utjfz2NVbAsg8RVr4jXDPsRgFhil3wQXMVrJzznMsk4LAAn6/92EwYOZkE0EdsUM0m4ls
	 zm80wlPijzMYWGRijlzkMXAc4QVLct7a5pNJvBaxUN1qffGLTOZUNvk0MlBnvmrMYUlJ6
	 /ZG6upf4JwjcLlziUdXMPQ7N6jIxZfn9K7gYSmU0ghod32tlcedJXx58/qzAr45FjJFUA
	 H48mai057JNDS7gXQVX2LdhXVrmUJaG5lHIuPJWJ4H5wlFwUrL82FJb8jHBzGZYMX1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
	b=J3UDH+kJHdg4gduJ+fG93Heii2WBeaVHpKKPrQwJFCP/optK++sdIfYs73fZ7ynkb37Q
	 LPl2fNE+ls9sxC3/VJ6Ap8mP0qN0OIJJkyEarLWyyPLZ++2Z5gvOthrSA9N5pHo8u7AG7
	 QZKkNq//Ytxz8IOekyZR/USp8nBxnDV/56vHKJwo9MT3APTRJMSM+6irJxcMNuW2blnED
	 x9EehtixPo1lsUd/+r66ppeevxObA2H2GFS6fW35sp4On+BbgNhvg7mBpTN+VxpEt186o
	 LQK0Cu+yjlHvMZliA/in4KPZ8dSGVGiMUZ/+gmPQ/jwmPed9b/z+EyDRFCN2PzlH94Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqf0xRuX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E65606A320
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E65606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqf0xRuX
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db35e7953so10916002d50.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 12:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796069419; cv=none;
        d=google.com; s=arc-20260327;
        b=NVsShwzobZSqHT+3ZWznxvYMz/03SLMD2GjbrUbUfz2z5WYCiGan1mG1xpqweUcSWD
         hvE8M1tO1uMxzHyV5U021r3TsyJy3+jqWa2QYNghOhXkhw0JpkEcX90CR5sGRuDl/cPm
         FGFyZMUCrnDqKuXIHW86WQj6xLtV+fgZmcybz33DPMTYxNDC6QMLFgrDr4lHgepllIBc
         l8qzPhXUlpfz47fOlAsj9EGjcw6cxV+LA8enC7cDYJ72Ag71UKQyL8vVBCXJCBWhPG9o
         6zhdlM3OdfGsm6jvNe+NY8OPuPbHTlaSTJ+v8h/x5UYb4SK3eJrahrbEGZ7+J2c3pU93
         C8rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=M3hakNNHrLOJYdJJjVr5SbMrcrfJWB/aipsfe1BeZxZd4B2YbGr4ndXPnkcrNnFHmG
         ZZAT+NYW++P0iEm9aqWniPJTw3/rDwhtcozFEy0twQydcWmgAl6HeKaulawZi6Z/hAiJ
         7cjBNWxN/8iOqDICeWsR+IBtr0nvH/mqaNCzFy8P8sgq38iDCedc/6+Xwd022FT4aRmF
         Jk8pTKZV8IyxKeNnVIkXiIFB0FVM0AmaAXQQNmuOH0rPp+Mf5BelMqZRfhZFYHB3rY4w
         iubx+M6bGk8rzhnGY3FluAs/Ybla5KtqhB9jsR8aFw/b51C9HYvfYH2oFFj96qhMv8BH
         E88g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069419; x=1796674219; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        b=zqf0xRuXEtwUKPhTf6nylPf7PYXID+0Vvl2zNW2Pgz7BBA/VdiOpGpooiiNP50bxXu
         vFfj8yhlPR6HjfCNUNz6adxTPH8gVHYOTUNzJ3CBz0tzC7DTdoYX3cl3GgJTD0/d8Um5
         DakJs7NduaM2grsrWYVkoTRN7dLq0Xq3qLwcGOOtHysdr0gA/39zPcgUd3xG/YYg3K1d
         BkAbaHrbr4iFMZv1F+Tig9e6BdyRjVaKnYf+3TP83IxQf2RbYXDLJqLyYgl08M/eEc0Z
         GhDB2gmxJpQOHIY59vCxI5Cp9YC9GfS/YwzX4MGmGs1bB2OMv2V3gSTWfMtlv/QOlBPy
         1aJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069419; x=1796674219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hlj2bD1pu80CnPqVDf7YuxxFuayDdGju6L1NBypYbs8=;
        b=bYi9Bh4PvDgMLVPR1DOxpJXcYo4mqap3WD+YI2Tjqd7npvOKRbslxWJE94GDhyBMBv
         5fwSEuGKm70xPjZf5vhPscgXJHp7hT1RpG2mc3/iiQnzoKgGwHXsBKPBbAdrL8hGlKg9
         Gkb2xCO7Tzas67G625EehegkGs84Kx5qMfNaemLUpAQSFrfxbrBpF45GXGp+7WaVAr6i
         bwHS9z6g1fjtFGrM1R6emhXcA1udKHSg1lAfeOismlUkGvhz1rPcOPScRGsISOvzNF4S
         avmq9Hl+A4C/XT+1X4OALH8a+m+AWsZ5yeihc/gnx/ItKNCKoYXAbtjucjYNSQ7QVeQc
         hfYg==
X-Gm-Message-State: APuU4Z9ohyhyd5hMsY8eThy07qX1SB5i+Fr/QahK3aTr+dIfo2qHTukH
	JX+unOXJDcQ9Wzot2FWS+GLKi942XG0qa+JfFxsePQzWEAbppD5L0HJ1y+2geReJ91nAG22V65/
	KVTIDBswxmH081YIEpoNBErDw4a82fJS9L9gT
X-Gm-Gg: AZFdTZejL32gc/NNttd0CvoIrDtWcerUxiK+5+s2tvxutqCKi4TbazQ2ILThMj1Dvgy
	fNQPO5U5w9QxV0352ULYx9AyE5BAva3ubMoDZWPbUi20RHBWNMBo/z23/XSgg/KcWeKmip914xt
	pjGXoaSTmMJMjkAoRAq1haIUJXdJOf9+Z+6Z8GxAEujJqVVOOELEOL4K/08Wib1L1GgOL/pRO4Q
	vyvf70UxreUGI1H0EqrBDbpjUBJgY6zR3Aw8Mk3E80FhPP7kqj8UDR9J7BMWEPRTOj6CLa5LTF1
	3WDAzXnxyru5VJxXbpJjuvdjT6f/Nv6esdnqLrbfnZ4c3LZHH2Y/W7w21BifB8uKrgtQv1V9GpL
	K3yCsT6ERGPBSx9umT9heDXA0RnpUkQpAfOIma4lO6LPCVmqFFj6qrdUmn6cFZMZhZAM=
X-Received: by 2002:a05:690e:1209:b0:67d:c588:e55c with SMTP id
 956f58d0204a3-67df42cdb00mr12511889d50.5.1796069419078; Mon, 30 Nov 2026
 12:10:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
 <20261130180425.150703-5-a.s.protopopov@gmail.com> <sashiko-outbox-241768@kernel.org>
In-Reply-To: <sashiko-outbox-241768@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:10:07 +0100
X-Gm-Features: Aa3M54qaUscRNI0jT9Q8E-HIf8NIejRSre3QtpLMqDZZdLrPjaoPFDh0t3fneik
Message-ID: <CAGn_itxngd3NsWqLK4Q8gWoacdCmOgfqbrr836AtAVRZ4piu0g@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 4/5] resolve_btfids: Do not tag functions
 whose callers break on a skip
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:02=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] resolve_btfids: excluded_by_name() omits d_obtain_alias() and
>   d_obtain_root()
> --
>
> commit 479ac467ac3a9800596af92b0a8c1b53839d7fc5
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> resolve_btfids: Do not tag functions whose callers break on a skip
>
> This commit adds functions to excluded_by_name() in resolve_btfids so the=
y
> are not tagged for fmod_ret when skipping them breaks their callers.
>
> > diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btf=
ids/fmodret.c
> > index 8fa63cbfd3037..401c9b7d3d80c 100644
> > --- a/tools/bpf/resolve_btfids/fmodret.c
> > +++ b/tools/bpf/resolve_btfids/fmodret.c
> > @@ -122,6 +122,15 @@ static bool excluded_by_name(const char *name)
> >               "aarch64_insn_write",
> >               "aarch64_insn_patch_text_nosync",
> >               "tracepoint_probe_unregister",
> > +             /* The error is right, but a skip breaks the caller */
> > +             "vfs_mkdir",
> > +             "lock_two_directories",
> > +             "btrfs_lookup_csum",
> > +             "ipc_obtain_object_idr",
> > +             "idle_thread_get",
> > +             "pidfd_pid",
> > +             "ksm_get_folio",
> > +             "__d_obtain_alias",
>
> [Severity: Medium]
> Should d_obtain_alias() and d_obtain_root() also be excluded here?
>
> __d_obtain_alias() is a static helper in fs/dcache.c whose only callers
> are the exported one-line wrappers d_obtain_alias() and d_obtain_root(),
> both of which consume the caller's struct inode reference on entry.  When
> the compiler inlines __d_obtain_alias() into d_obtain_alias() and
> d_obtain_root(), its clean ERR_PTR(-ESTALE) return for a NULL inode is
> emitted directly in the wrappers, causing resolve_btfids to tag them and
> allowing an fmod_ret skip to leak the caller's inode reference.

This doesn't look realistic that it will be inlined... I would ignore this.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130180425.15=
0703-1-a.s.protopopov@gmail.com?part=3D4
