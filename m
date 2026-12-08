Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722708;
	b=XIo/KH75QEXPDRYkl4L1B3vX3DW1Wn7cipReVbTBySHslk/E3MSFosUfR1W4CWvVrEPP
	 e4+MQnQhRATo5H/FaLbFE98gDWGhynyeI7ObYsuXqBsXSAEdGGJq7x93EtQfetVXak+ad
	 Dn9qwFUAKI9/C/5ioXNfJBJYSpc2I9Bue/QvMPfS3ef+uVaAdXLVd16RIB5fbin8tQ6XJ
	 XQqmesohU2ANObrbL5s2FFi1/3HG3qS0QHIayB0Zhy9A6xwtOiKbYvzHzzgQYxL5MDYSc
	 hLQua4If5pWSdokrfZUlWp7r58E1ZVLgMX7dC/R0Rj92T0GYy616axggtYpr/IvpElg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
	b=Tpn2bP3q26GVEPmxvn5tvT+YOlnt0DzfanAq1VtAG/7b7lOfN0YwcWRsDuDrtLxoqUg7
	 SzDthB0G3gn9uvJOjGEMMkpKgQoVUCNXP52R8r8T7VQWEo0MzXvPcfsMCdKCUGcU7cldX
	 H+7F1fLQXbNO4f+0QT/jl27cGFjWJ0KdsJ7qZwP5AnjvFPNh/R4CUrfwBQJmzh13pAkUV
	 ant79uH3oMZ9FsrvPYwqpTeNInh26+x2ijJdDEENNffVW0Mg+imts+9n8Gf6A/CP5rAUk
	 9ZaivrEZCQ9FXDhqETkKtJNaWs/Lcuhg9OFktQUJ91Q/O9JrH8STnoJHVSd+j52YEkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSxpLu1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525B5606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 09:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSxpLu1h
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b315dd057bso22624387b3.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 01:38:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796722707; cv=none;
        d=google.com; s=arc-20260327;
        b=HnFqxZTVJujrfN3ezuu73m4z81RPM+1IVnPPdnoKFKsKc8ssy7FBjoW1nNXwu+IkJa
         oAQgu9E0E2UFDRPJKcY/AE04DmSw07E8w6md+ovknPizDTZUVrhX2fPi/TEKTRqlYTpX
         FYivI+jGwG0ZfNaJ9v24ipKVZbgWfRSBX2FsLapnw+ERkjBJytj7LWw4y4MHJmRr4JcY
         zPP5AcPcP5d/fmaSMv2X4GLgPeuu0Bn3fcyDl8yqjofQNbKRHO6mEQmnOhtRcP2LmQZA
         it37BISdVOdjj0ONSvIZAp4LaDq+OP+hOmxmbdXziS58xbeapgPHZgvS7+uKnljSrpEK
         SE0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=YPbN11OEpgJM7qlF+QjZB3qsNYwr55L5dUSa2GvCNqLcbtq1N3Ip5+pLo7Kt1JFIZd
         WWmmusnwFpA5scd+cdBHZbdohfvEaBIcQ6taXn+/3RjaTatyr8napbb4Ofu19RvYWCLz
         IwfU9g7pADNvCsC7c3Z766iJTrWCpm01xJceMDCnZZaeSJtY5LE6MYS9yq/vmEyjtCe/
         3NqlLxdXsU7gZw4gywJPtH3zaExXKepEyAk/spYG6KbC0jGWdaso6BQBkuMOl/EM9KaV
         N+rCHxJj6KyCtwyLx/23UOQfui+5/Q/r9jJFEerruTTsS9BD2Waa8wzjjLl40uy7JYEl
         d9Lw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722707; x=1797327507; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        b=lSxpLu1h5Cdz4jK+x6PnbaTsTO8CJwWkw8N3TKMqeCikMmGbLIzH0n/wZhJFafJknM
         2p/+cA0UUYuHMhmRPrWmSyOruSrU2hvZBzQWZGKp3onJMAKEHizpArbbjJ0hnyib8h95
         QWI+v5OiQHskNkwLbRtY4v95vFMItXkOIvS4cUa73wdLuuHMToraCAP38huoIbeUTAnE
         p4D6YGlEvqsMG300PsrlGTrrmHrByDSxA5dox93AmDHN2ObODx7/RyJcBMbgTQ5AwMB6
         ValNZVOgcZCxKSUQzdcZMspFkWFCBgmS/h2LvKqZaTll/4gGUpvagpPbdnZLNH2FNYm2
         L5vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722707; x=1797327507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        b=tbhTEITXuGI5FeV7MciOk3ltviFgQZP5+ciQTyRoRmVqeSybItkZ8NJiOGwOGo6OYt
         jgX+l6uG7lhst8BnYBV2ySOJD4xq7cnavhWw8e2sLbWAV+UQBCml1Ezr72jBnybqZBd2
         grjkSy2L/aVOuQYWMeDY6slgx4tbFRZpcr3Oba40eQ0PgHlF/8kdRVXkN0tiaactL6M1
         P7tPPClatDYFzdNbhaEWWrY1CNZYfXrTJanMhaynKcSABIdnLhgBqcgIskH2gUK1L58E
         9U1F3DTj4MqRj52+yYRETHeun0r8Y0OXZJLL/pTYCTtXtKjfjRrSAjDmRht3e5rrejxQ
         Jzpg==
X-Gm-Message-State: AB4q+uGSkdTXHx27MWlapTxFOYeKVZG10uoUbVWL+vbU83sCF4USHdWb
	/xxaHeZn7OhTHR/LXIQh4HgvOUj1MArH6YlBy73LMFmdlW7F0gjyui2fvrPNmKwY8PSoO8nGJrf
	oRYTcqz8ZmranHvtouahmvE5MkZ/7s9S9BTTGbXM=
X-Gm-Gg: AZFdTZe1VSd2WjjS9mWnog6GmXRdpvHY/v+CyFdoNdklgX4aC6hL0w1gge7o1AZ/rCL
	+OcIZ+zvRmr+XywCb2lpXR/kbHqLS4IV4frDGkInBM0pQAsVqpK4BhcKCLlzhoF7/3tMhCOv8JW
	YOzPEQiJVntuthLb3S2Hpu5XAGczjiLYitPMDZYJP1xrwyALu70QVDQNtdTmA9Ph5Sg0Hdvidx/
	jP5zgVmiSY6ijNf6pNx67ZB7WTlQQJNxOkL1xG+lwr9t8+GOLc0vrBrymx/cNTZk7OwH3rfIYQR
	K5U2q/UtMNV1D2krxWfDrc1xbHiZc5py4St5iJ3pIh+pmQRuCM/Llofaz+pacjQ2C1JDUQwIHEl
	c5FNelli9SUyZ3IV2tzESRYjgOzKB/n7/15Dtrzc=
X-Received: by 2002:a05:690c:4806:b0:8b4:ccfc:e3a0 with SMTP id
 00721157ae682-8b660d4c7fdmr56820447b3.33.1796722707160; Tue, 08 Dec 2026
 01:38:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
 <20261208093209.291091-5-a.s.protopopov@gmail.com> <sashiko-outbox-256089@kernel.org>
In-Reply-To: <sashiko-outbox-256089@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 8 Dec 2026 10:38:14 +0100
X-Gm-Features: Aa3M54rdtSwcfdJyA7GsLVPqmpTxQtRIwhQ9h1ytJr4hBmWclafJf0SM39RYmn0
Message-ID: <CAGn_itzmp3ieakkSOcCNJNvuD5aatQTzqv216W8nStFzvwz0EQ@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 4/5] libbpf: Take only functions of a module
 for a module glob
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:33=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] libbpf: libbpf_kallsyms_parse() drops module name on 500-511
>   byte symbols
> --
>
> commit 536542a310edb70f730c69da8405a6ff9671b360
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> libbpf: Take only functions of a module for a module glob
>
> This commit filters vmlinux BTF functions matched by a module tracing
> multi glob against the module's symbols in /proc/kallsyms, updating
> libbpf_kallsyms_parse() to pass the module name to its callback.
>
> > diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> > index 558469f621389..868de3577e1f7 100644
> > --- a/tools/lib/bpf/libbpf.c
> > +++ b/tools/lib/bpf/libbpf.c
> > @@ -9730,12 +9730,13 @@ static int bpf_object__sanitize_maps(struct bpf=
_object *obj)
> >       return 0;
> >  }
> >
> > +/* sym_mod is the name of the module of the symbol, NULL for vmlinux *=
/
> >  typedef int (*kallsyms_cb_t)(unsigned long long sym_addr, char sym_typ=
e,
> > -                          const char *sym_name, void *ctx);
> > +                          const char *sym_name, const char *sym_mod, v=
oid *ctx);
> >
> >  static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
> >  {
> > -     char sym_type, sym_name[500];
> > +     char line[1024], sym_type, sym_name[500], sym_mod[64];
> >       unsigned long long sym_addr;
> >       int ret, err =3D 0;
> >       FILE *f;
> > @@ -9747,28 +9748,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t =
cb, void *ctx)
> >               return err;
> >       }
> >
> > -     while (true) {
> > -             ret =3D fscanf(f, "%llx %c %499s%*[^\n]\n",
> > -                          &sym_addr, &sym_type, sym_name);
> > -             if (ret =3D=3D EOF && feof(f))
> > -                     break;
> > -             if (ret !=3D 3) {
> > +     while (fgets(line, sizeof(line), f)) {
> > +             ret =3D sscanf(line, "%llx %c %499s [%63[^]]]",
> > +                          &sym_addr, &sym_type, sym_name, sym_mod);
> > +             if (ret < 3) {
> >                       pr_warn("failed to read kallsyms entry: %d\n", re=
t);
> >                       err =3D -EINVAL;
> >                       break;
> >               }
> >
> > -             err =3D cb(sym_addr, sym_type, sym_name, ctx);
> > +             err =3D cb(sym_addr, sym_type, sym_name, ret =3D=3D 4 ? s=
ym_mod : NULL, ctx);
> >               if (err)
> >                       break;
> >       }
>
> [Severity: Low]
> Can sscanf() drop sym_mod for module symbols between 500 and 511 bytes
> long?

Yeah, but can you find one of such length?

> The kernel allows symbol names up to KSYM_NAME_LEN (512 bytes including
> NUL) in /proc/kallsyms.  For a 500 to 511 byte symbol, %499s stops
> mid-token, so '[' fails to match and sscanf() returns 3, passing NULL
> for sym_mod.
>
> module_syms_cb() then discards the entry, causing
> collect_btf_func_ids_by_glob() to skip that module function when its BTF
> FUNC was deduplicated into vmlinux BTF.  Sizing sym_name to 512 bytes
> and using %511s would cover the full KSYM_NAME_LEN range.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208093209.29=
1091-1-a.s.protopopov@gmail.com?part=3D4
