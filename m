Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068945;
	b=EPI/gr0wDWnvUaDd2XFi8X6mYbsJafGl1dMvvdC0rmkB0vNLYiWShf6ujob3tXBtHxoY
	 RXzQ+LQV2cmN2/YaCHTGbtK4IniCmkr0NSR8M78EWR2vuEbGYpGu95xIbAlOGtjFDb0CR
	 Wcp066QnwrU56YM3L5sRSp74pXtNTl0V+c4u9Dz+dpkCCe7i54tNj/2Mg1X0IU0SOpHqY
	 gaOjnUHbOsgETrTBtAfkLcHEPOK1RxVTKBgOP7f9VFm29A1BVqWIGC0jsFS3pVP0t2Nz9
	 qq5392TxdUnq08SQeu6WvM5RROWB/YqCwjnyKc4b71i/RWG/U9GYkJfPZr7jVE62M4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
	b=Z8eb+p+ap0e2BREeHBTUiWDEc5FeUD3AAuLS6ieP8OriVNabr/sfwH9XoTz5qFYLcDHf
	 f0xVqbaHuVgjR5PUJ5McNG21OESV937APQf7ay9GcHoIa5eG4JwDcXKqW3LHSvZPP3Moe
	 k3JRxVn5dPTcmtJlZ8RMLIgrnBW/NuoVQ+CUnMFVMTtUwEg3iKzv/0FYgHzS39wNrFVnc
	 sa08x+hgHsxU3JtXrE7ggzrDh8wtrTZ+4/h4keoMu6y88HU4mwxDV1knSprxErWmgBugm
	 ZkS2CWYItEc733Wyc1K3Ct5v2EHv5Hh6X/Vf0EWxlmcn7HtEd+VJ4PbEMrc5EgYkYRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkoVfces;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A96606A320
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 20:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkoVfces
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4dbdc9592so29020487b3.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 12:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068944; cv=none;
        d=google.com; s=arc-20260327;
        b=oW8Lflyaq3/WHkWt4WUHUgpAkGXgzJim6bKbdRQOXsEDkwUx4N75ky2Ucmnyqx0ju+
         0Z90UqNO1VvlXawJ3/zM8Fa5tfA7PTezKMjy7vvs5vfEdt9wMZx2XSRVROoEI8ThT4b3
         qWCRSV3mOcA1hAEfhtCiBIkeX3e1C6oInJGwGO53S6uU64OZqrKO+OGpALM5tI930stX
         kKVDozwuW5bMk6fOaXIAeP+FzLMCBWG+kV6haVwCFu0dQWn99AxpukJBJNKTARgPpZQD
         PKcnOO65EPVZbD0B4rh5ukU8mdR36uUuxtfYTW2nEzJLKkV2iKSIR2+t6qJbhwPrAnMn
         6NhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=A2+0D5BJU0CDAwZX/jfS8WKPLFLdZh4vrascq3iqOZ/sLT6g7Nyi56fBtHbOtof7Ry
         IrgnQSrT49yrJNdxBzYE5lnNVR/xBNe9TrerL/JrFVeTnUH30zuldYLn4xiexuj1nHlA
         DTlcKsf20v6nOfmlywd4UzHnA3HpiTCF24R2wQhas1CQXTe6IsziodtBC1O6YuJ0JSfz
         gHm+ss3uuQ6yXZo08sB6NQsyur/3m5zPtvh7Col1YMo7S2DwToghl97ySqq8rItzmv2i
         fyNa1aAZ++k+y4WYLgoRVRnC+2pcxZGaiWKqvzeIvbc7k2B/iiRrqNjUkWUHEQ5kB5Jb
         Sqnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068944; x=1796673744; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        b=wkoVfcesVKniGYoNbm9x4ThvZacz5OD0TOkBVP555PjwXaH378OP2ZWZpGxDcnZKoH
         wlxg6PWt4pstq4RTZui/EfsMWR5s+lrO8Qu8QabzZpykS89/nKTFeR/yFnImIATp6e2P
         Z2eD0a9qCF+494JIRikzObiQVYmVoHFTz1oZigz8P44vIWyyfFRAH4L21XxIQedM6vkS
         5B76DAtGiCvJK7zvK/ydliqmppcfNTyc5lxuWUAwzeOIfYj6kQrB0uRhdJiaqR5Xa8Gr
         aCGXk6GhBZ+3HjvEkiQoyhik+4N2H3M1FCeeACvvOXfBe3FsiV8mU3iV6eXkwRFjdgoU
         J/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068944; x=1796673744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        b=y1nfJAL1vTsGKjm8BDSc6FzuePeUFueqRMxYGrI0GAY7iZ4g8pU/Plz5YpJgOe/W1K
         iKhqR3TeSkb+jHoomkUI+OTgWu0ouwOCXkrCOUO2oJBlngVEtg3w8IZ1mctdGGK3Fr/t
         b58GQSe7JAOEGjZpwqv9ftw115HX9RHAyyNdjX354sZRRHt9SVA6egxNa3O3h+3+3+PQ
         qjuULN3bZTFWGqeLdc14ioRh8n9Kbiujf4xIPIVr3JnexrU3FCjtkOFVm9ygHvS0dPmi
         Fdu5kmRWX3RgHb51QU/934C2Jquy+xtrWpJ0CX7cim6LHh7JXfHCFP/pa2RC1/0MCGAC
         PIgQ==
X-Gm-Message-State: APuU4Z8UCTUu05X4dKCCXGq6e6GCaHGUBdFWe93SstkH9wvWzpNywqv1
	iMkngz32B1HY6lvwvZlC331zUCWWvEWGXOegeYQ1gZLbukN9AoxgUAOKRPa8f4nVPHoYCl9kfsO
	2y5VdSgn3hxvy0/pRnHqiDD0XUwgFE5+QTOmI
X-Gm-Gg: AZFdTZfteHXLZMhEM9tjXC7zYsJLj0ztDGKA934YK7NAlLQ6V/iAfnZ5EyVks6A6YB6
	9ziPk5NBj0NUKBQWZudvm4L5HJu72BKZjFG2bxAqYJi9dzgcnOraT7BXsA+EIkzTItmoG4Y8U0K
	bYgw+ieYx56/WyUcxhU181bC0a7ocoOpDWYv//tAepU0rTUyFmBKsqt/j37E4BM8b15h0yYa7/t
	EHgk70+SZy/397saS5E6lYG0v3l4RjxKv7086ZEMf+C/MW+5SSxwtqVfZ/N2ep1HaZ8yOsrHM5L
	ZK7U+BDNNPVl9comt7p2Lzm/TrvZ3tFeGfTa3ntFEgQ/1SoHMZZD1jsZbaFXK+HQeLz00tLG65r
	Cj2UjQI8Fd/kmnLAYIQr0lwWpU5oY05+x7pCVapwzVhIgcfWWDNQ3oi+jDZlivvIGtqA=
X-Received: by 2002:a05:690e:4384:b0:67c:11a9:bbe1 with SMTP id
 956f58d0204a3-67df449947emr10145544d50.105.1796068943901; Mon, 30 Nov 2026
 12:02:23 -0800 (PST)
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
 <20261130180425.150703-2-a.s.protopopov@gmail.com> <sashiko-outbox-241770@kernel.org>
In-Reply-To: <sashiko-outbox-241770@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:02:11 +0100
X-Gm-Features: Aa3M54qAsBV5EV3y4iv8-kEIY80N5hyJhq567GsGimHAlD9ohuLp_uHIzSFO_gc
Message-ID: <CAGn_itw9PE1jSH4jLbwjbsE7k1xhYa9WrT28yTZ49iXO5+=R1A@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 1/5] resolve_btfids: Do not count errors
 translated to NULL
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] resolve_btfids: transfer() drops errors returned via IS_ERR()
>   and PTR_ERR()
> --
>
> commit e1c82f8bb3175c33c159c6be7643d5ac46f3da7d
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> resolve_btfids: Do not count errors translated to NULL
>
> This commit decodes 64-bit immediate comparisons on x86-64 and arm64 so
> the fmodret scanner can ignore error values in a register tested by
> IS_ERR(), while still tracking -EINPROGRESS across the whole function.
>
> > diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_b=
tfids/text_flow.c
> > index d7d3f9d1c6c1a..44e772e2deb26 100644
> > --- a/tools/bpf/resolve_btfids/text_flow.c
> > +++ b/tools/bpf/resolve_btfids/text_flow.c
> [ ... ]
> > @@ -156,6 +158,12 @@ static struct text_facts transfer(const struct tex=
t_flow *flow, u32 i)
> >               if (insn->kind =3D=3D TEXT_SELECT)
> >                       copy(&in, &out, insn->dst, insn->src2, cast);
> >               break;
> > +     case TEXT_CMP_IMM:
> > +             /* IS_ERR(src) ? NULL : src. Count no error which the fun=
ction tests itself */
> > +             if (!insn->is32 &&
> > +                 (insn->imm =3D=3D -(u64)MAX_ERRNO || insn->imm =3D=3D=
 -(u64)MAX_ERRNO - 1))
> > +                     kill(&in, BIT(insn->src));
> > +             break;
> >       }
> >       return in;
> >  }
>
> [Severity: Medium]
> Does killing insn->src on every 64-bit -MAX_ERRNO comparison also drop
> errors that the function actually returns when the error branch returns
> PTR_ERR(src) instead of NULL?
>
> tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c:bpf_testmod_r=
etval_err_ptr() {
>         int *slot =3D bpf_testmod_retval_slot(buf, idx);
>
>         if (IS_ERR(slot))
>                 return PTR_ERR(slot);
>         *slot =3D 1;
>         return 0;
> }
>
> When built with Clang, the inlined ternary in bpf_testmod_retval_slot()
> (idx > 8 ? ERR_PTR(-EFAULT) : &buf[idx]) is lowered to a 64-bit
> conditional select into slot, followed by a 64-bit compare against -4096
> for IS_ERR(slot). Killing insn->src at TEXT_CMP_IMM drops -EFAULT (-14)
> from bpf_testmod_retval_err_ptr's tag, causing the fmodret_retval
> selftest to fail.

Looks like false, until robot can demo how to actually fail the selftests..=
.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130180425.15=
0703-1-a.s.protopopov@gmail.com?part=3D1
