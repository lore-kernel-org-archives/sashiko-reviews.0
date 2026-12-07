Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643743;
	b=1aWXuxsg2AbR2rV2I+Uf8uuIgqQIS3vMwatgUPmyeU8FnWCuQsFNbyVHCGtJo3oVCYDH
	 DQOfLhbR0huRICr6A32bK2sM17UspqO0tcPESwsOQ6Q6VcQ6IxRC3c3FCpvvacwSvsVrb
	 iVxoECYH3hyGy+XYY1IkFeA6IwtCgSkiSPKXIAsPzjZILqIkdfCjk/WgraruKW/9DORAd
	 S2jrA6tZXMnc4R4NTjdErwMOUdOPFT7FzG/Hj06wFqiQjzevxQdU8Yx4X1zPKkALU2Y1c
	 dY2s0xgihEtzJRseKZN5dwgyhPIJZoBzGQoAxC9dBiqLBj+hCYFEjvrz/Y977fK/gnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
	b=kF6C1ouF/F/CT6tv08fP7m13acZIi5IV1VBJcAbV3UUOTUNcexhdIfZu5X9BStmLPHkb
	 0PI0foQPutIi0d5lEzsdwfWzyUVq2uClQGKxQ0al4vSEDhORkkhldZMzjO0gyjeVaQvYI
	 crqp5W4oNrORUiurYipXn0Shc5hCUUxlIqeysA9rmANsh5tRMOPrG7bkG5NTc47FxJoiG
	 mb6Z/z7drJJ42YOwUntstUO+hIK5pmLilFxPOKs6KkgBgE1aSmdx28Qyn3dWJsm7ygkKY
	 bjJBZU+UkeHSO3E2Z3K0LHYTDH5//WIhT08KMSMe4oZQT2e1WL+CRD6ZDd4+s58KM0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PN97kkhC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D72606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 11:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PN97kkhC
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4a76f63b243so3500336fac.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 03:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643741; cv=none;
        d=google.com; s=arc-20260327;
        b=Vb9oqfnFFEQQScWOFPOpi5dbIX6LFfuRrNTRCdJ8kTvuHEo0XNubIH+ECfic8CdT+8
         HjWFz0jcfYQyTW9TzCt5egGo83h5omaNjHe2YYEf8b+npTf5HYVczH9qgE6lvXlVriDq
         l3L/QbEfXmhE1mh7DiKhGE7YC1jcEAl9O8/Uy5VOoox59iyCjBZERRZsD6LOnYl4kcKy
         2eIlfljBQZX5RbsDxMlVag23+ZP54PSgHOvW/gqMbQlSFHcgXw9TUQKuKbVGhlIknIfr
         t1GofglbBbKoFeJY110yBa/qb7cr4d4Fz2i7JWXLkbDiYM8dd8aHKNVNcwwSRz4W6UQ4
         FWug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        fh=YsxWaOd2OjAuGG1nbQblEFuhVtg7MGbYhb0fclhSrM8=;
        b=ehCmI7HTDlF3qt3nDrVTJReTT33Uf0l9FO95CVJ1Htl/crwN5nIQt4tqsE3AWuR67c
         rTvUfFgAMtLAZAqziYzG4Ttwo893IkhEf6f3qBrBgL3+12qoI0DsJyhNWsz/DOYTMotA
         hpqgs4PKjNkUFNrLGhZU/9KSW2489GBOvF0zi4+Am9hB9PEK5SGvcjeLBpADJK/kBP/H
         cGgKjyI5/6+cNCaK8Ga2KLka9nMLwWWTcJBcKrQ6xmYt3UHPWjdKeKC/l2bkOoCqg/XU
         MQrbxPTxKG2p06igNoVOfzW03bBSMEeiFqgBSsiYPCnjvg7LCOLvPbi0ao0/CJRzQdIU
         ro3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796643741; x=1797248541; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=PN97kkhCrLsjfAjJ/gim9kF+JbwKUAwxlpdDYT7mOjvEN08AMIzCDfpOSKQSChqd1y
         INC7cD35dTWBHJ/U7faeuTeWbdTEa3akzPPhL0XGLmjG+DcLAxu8mICZbnza+v6quWbC
         fVTqJmQaJiOXQ0BhG8uev0L6Weg6eKYCleOLAGX70FqXNoDhHZ/Upb3eWPz3lRqJ3GRF
         FXoG3hRghZRcpJw3kBs/LXbD/OuKEeDi3qTtTVo0nhMXnnO4nJl9dEBX3hH3mpAXyNIe
         s6WkxhXDAJ3wLuLEloFUpz5peg+Ln+jWfSUmkyBDfRaxQ8SJ9DfZ7fCXn1k43WcJkPrB
         No4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643741; x=1797248541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=gX04kU0mAPqxvWkR0xbNudaRNHqkHnJjUCdGKW2aHnLgKEYrX2RkixiyMU0Ta9//JN
         pNxt6oiJOBIwo+8xvy4V/akFZsK9MYHWzMtay7IMuL0G7SSwv0GH3NwZxQ3zqJ1IFNf2
         9N/22FpGsjfCFvKwpPlcb6ojWCzWd5TmTZBm+jWSKDbBaG8/usYlPd+vVTbM/jQqdtF9
         UoYEjNc2lqOmA50pKrUZeLWWWD39ZpWrHm2l5PAX1lo1ydE+RzkVuUTHfajX1sJJd3uD
         ViUmP7Jf1RC1SHhD1E08TjeIRmmyHDv5QzYI20FTIdZLsfLZKlz2k8M3psHjpVLS3dzx
         gJNQ==
X-Gm-Message-State: APuU4Z9WGsMnJADe8RM4AJDJvXb2fltTwAE1F21+Teelw2etJWPpT87/
	eHosvANtmL3kXTpgLDu1qU1omCmhgEAJoe6yY6JqLm6khl5bbfNu4zdlGEWyTU76nL0Rrin6JD0
	fth+QZvm+blGvP/SRfNm2kWbubbA3b2eYiiOAid+ZO7QUa0kMXxz4BkjNbg==
X-Gm-Gg: AZFdTZdCk8OFMapjbjzfB/I+ijUICGeNsNXbILWU/fzZxDbE/3stlezue3JPa6wVQD5
	gT7TUp6nkLw8baBLm5AUg9kw5lzYdjfsXhilD3rjRBhQc2cL56dLdHsztll+Qn2iPoDxs4db7v4
	3YxyKxnGYan4p5bIiYu5ib7AfYKU4ibsTXQQkWGuDtaBKmroIfhCpKDeoC98pzu7+HUxW0Vwxlg
	y06c9+vhNW5aUF//sYe53si+D/Fp2yFTdRYDeyFZlliw7oKOp/ij5En3Dso8SpZ+hoYStRr3FEK
	KPtw9VCswwrknLeEvuMSQWIvb+9R+8fQ9dyEdYpzia9dgoirgFq4bVpxT3r8cejYWtDW++H2+/C
	TqvFmSrFGW1yW8pk8IbdxgMAH9LHwMC+2elfwQsY=
X-Received: by 2002:a05:6808:2e4f:b0:573:8f51:6f1 with SMTP id
 5614622812f47-57f207efaafmr6174440b6e.23.1796643741358; Mon, 07 Dec 2026
 03:42:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-3-cuiyunhui@bytedance.com> <sashiko-outbox-253162@kernel.org>
In-Reply-To: <sashiko-outbox-253162@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 19:42:09 +0800
X-Gm-Features: Aa3M54rOAyDjEW-tTzVNxe5CUqpq6bBKCJtBgJtlP32aZZa1pCwIooTbktFUn3c
Message-ID: <CAEEQ3wnajTMw0hhVfW74L_YR3uAt9bSUaPzmreL88-sjrVhF1A@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v13 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
To: sashiko-reviews@lists.linux.dev
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, 
	conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, 
	ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, 
	samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, 
	seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, 
	cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, 
	apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, 
	nick.desaulniers+lkml@gmail.com, morbo@google.com, justinstitt@google.com, 
	qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi sashiko,

On Mon, Dec 7, 2026 at 11:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: thread_info reordering spills syscall_work into second
>   cache line
> --
>
> commit 3ffa0e07d317a203c62cf46226a4dea95f6f01cc
> Author: Yunhui Cui <cuiyunhui@bytedance.com>
>
> riscv: add infrastructure for preemptible this_cpu operations
>
> This commit adds per-CPU GPR tracking in thread_info and pt_regs along wi=
th
> exception entry/exit fixup helpers so RISC-V this_cpu operations can rema=
in
> preemptible across CPU migrations.
>
> Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
>
> [ ... ]
>
> > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/=
asm/thread_info.h
> > index 523e95c1eedb8..7889ffe8ecc72 100644
> > --- a/arch/riscv/include/asm/thread_info.h
> > +++ b/arch/riscv/include/asm/thread_info.h
> > @@ -61,14 +61,20 @@ struct thread_info {
> >        */
> >       long                    kernel_sp;      /* Kernel stack pointer *=
/
> >       long                    user_sp;        /* User stack pointer */
> > -     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_SMP
> > +     /*
> > +      * Keep the offset and frequently written GPR state on the same
> > +      * cache line. Match the state width to pt_regs and assembly acce=
sses.
> > +      */
> >       unsigned long           pcpu_offset;
> > +     unsigned long           pcpu_gprs;
> >  #endif
> >  #ifdef CONFIG_SHADOW_CALL_STACK
> > +     /* Keep both pointers on one cache line for shadow-stack checks. =
*/
> >       void                    *scs_base;
> >       void                    *scs_sp;
> >  #endif
> > +     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_64BIT
> >       /*
> >        * Used in handle_exception() to save a0, a1 and a2 before knowin=
g if we
>

Thanks for pointing out the syscall_work placement.

Yes, syscall_work moves to offset 64 in that configuration and is read
on normal syscall entry and exit. It also shares that cache line with
scheduler state.

The placement keeps pcpu_offset/pcpu_gprs and scs_base/scs_sp together
in the first 64-byte cache line. Without CONFIG_SHADOW_CALL_STACK,
syscall_work remains in that first cache line.

The SCS bounds check uses both pointers to check the stack extent and
end marker. With CONFIG_SCHED_STACK_END_CHECK=3Dy, this check runs on every
scheduling invocation. I kept these related fields together for that path.

I compared A (the current layout) with B (your suggested layout), using
the same base, compiler and configuration, with
CONFIG_SHADOW_CALL_STACK=3Dy and CONFIG_SCHED_STACK_END_CHECK=3Dy.
The only A/B source difference was the field layout.

Both commands below were pinned to CPU 2. The table reports medians of
10 measured runs per layout across two independent boots, excluding
warm-up runs.

Elapsed time in seconds; lower is better. Change is (B/A - 1) * 100:

Command                                                 A (s)
  B        Change
perf bench syscall basic -l 100000000   12.5745   12.5700   -0.036%
perf bench sched pipe -l 1000000         2.6050      2.6100    +0.192%

The observed timing differences between the two layouts were small
in these tests. Given the scheduling-check access pattern and these
measurements, I plan to retain the current layout.

Thanks,
Yunhui

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.45=
91-1-cuiyunhui@bytedance.com?part=3D2
