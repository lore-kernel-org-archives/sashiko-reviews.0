Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824599;
	b=Z707MFqPjVJf/AP3ESmIWo1bjCzT1tl1hIbfRLZruW2e4bXTGpRCxrIrG0jNsy+Z2MK2
	 9EW1V3007gW80f14nkqRW/43tAdZ+GBguGse594UOxUXF8Fl0+d52qgVR5KIUQ3IeuaBq
	 EG3I32F8Td4GFylFy6Bq4+CgIqFOcbYEpZDjc0cEcNAINMnfW8YDGMq04O0sVyosN4npW
	 RpUnvtv4CyS+W1ZoRjusG9dPgo4latSq7eHupcLuTfXhFAq33sIUQEtCsbiGFskqW3NYK
	 rQoAgO33ighfofVMT9DMVH2BVo1Yr4zm+j59RxzoSrqabujriIB4iILg+3SZSSCQu7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
	b=c78XL1C4i45VM0JTiw4NmAfQmZSerc9kFti1uXtDkH7I3o0L+bhvJhXKGVublNqKL1da
	 3gpAmipGmBV/1yhj06Pk9xWzIOslrQ4guyiEt9k//GQAVFlzAmT7Y3BVJx62BUZ/f4tqJ
	 ioeurXowPMoViQxGvg2Il4u3EHbNR6eO6zaaERHWvG32zld6Qe0/3760lmjOEg4QCNE1l
	 mtcQLDRtCT1d3+p5Wu1pFvXZXN9pJgmQXT3qHZLMcQl5xR3arhpw1/sOsfJVtTlWTxmNW
	 6WNuewv2veGOkkSglhLZsNee258ciWquk+7VqLq0X4firWZgoKYdGfO0iGiB8sM2vgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ulGJ/nUU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F69E606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 13:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F69E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulGJ/nUU
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b2d14968c9so5986797b3.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 05:56:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824598; cv=none;
        d=google.com; s=arc-20260327;
        b=M1LlQYJXS6CM4IMXpv//AeROW8i64/AUQUPdF6ReiEOeHyJ8CfS6L81yiy+UG3QEAX
         LHfXioGt6fHpD4wB8RJaL4ezw8PVztZqY/Iy91jVlJbFhXe4IkFHwT/EB6j5xg/voycd
         9C/ckhWcsM5sB3MXnalJHVPZGdx9wWAn03Q44Ur7Fiw7KZ8685fZSNv8qUNJLZictWlv
         cSflyMhc0vkSJJv4hoEwmdW7q8FwxrpJ8iSBP4OylF+XOyMmqLOfidwgMs54wWtrtu+6
         +xhnA37gaCBoMbDPTpU9Rih0vhU8zGTT4rf3j9ng9O40W77u+mtEXU/rHj3Is5VO6eCW
         6LVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        fh=bzS4lM/aJPXUVVzM7ZXP2ar0QUo2xn/bvWtI5toWN9Y=;
        b=j959ssUhdIlRhZp/InEJljJ5AxyrRQ9rgB4Qz7t/V9PTyOp0ShtMI38pKHYTkXTKci
         aykiuP75KQPFUVGcvcy2SgYKkp1k1nnqNYypwq5IdnFDYys62OKCkyc07KtczEB1PRP4
         KurF/Oh+2AYzNEBrc3cdklgW2zyvYR6gtdWsD8j5/xNBBA6sM0L5qSxGX41z0znxZxYy
         Vo1zvDn+zWQmVKjAeQARPCTIbOk0Jda0iXkWxL3TD+GkfE/rgMbO4kQh/1GvkODjW9Pw
         CXseJqshPev1o+d4wtBB0svbk/1V8eQ1qpibFIgDF+cqw8beyMdTsVvW4Q7cIfsw2G9n
         lpiw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824598; x=1797429398; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        b=ulGJ/nUU4cQHsJux5hrQsD1q6vIpu3ZO6nKy41oux1lZsYmCvUqQsX0KxD44Z0cBpb
         IownfXx6aGcqUKiiP2SiXKmg8AYYcadR1OL9PuEVHMqvFpdrX4qQtprnKoFmTWb/2CpE
         RKFhJ3FbqqggYkrMrkvRYrY/5bUn0nEdRZZarf9l0/8q8sdZFCgIeSdwAaMb91De2OtR
         Cg5n4B+u6LveNBe651uz+507cAAB6ajRLi3lFqohfpjrS1+U3uoEeiMEdfSdsQfNN6GE
         2AM7ie2rEqe9xM0KG7jLBBrHZpYEbIJafma7mkjY/AjzhrusCY8TSYzlPIEBM8897eiS
         co7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824598; x=1797429398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        b=cDKI4WBVWvHohoBb+PgduwEk/v/8hMFhPoD6TcJ1T1HSDoO0dk8bjQuNV1hYdPkWdu
         tigDTCr8hytLf2z6gOPSpf18Wzr/zRPtuHLuTYXl1B/fvEnWxc4ZoUxq6g45Br85PQZT
         x70KSwy8ASevf/yMLLT7xamPiri1YyKgmMcroFiYMEWDf63J5yFOsOpZy/W73+d+n3L3
         w+Q3YFr0Nk20BlhcmYqnPBFl6d0o6TxaXDPaBRwiIMFC0/Ga6oxdqBnErEHD+Xaqoh10
         blzaHrf4NMAkjfAyNd1wo/M8mfeP1xqta195ZN2X9a72FJsgymeQiT8RmcNb3pnVQ1Hb
         i61g==
X-Gm-Message-State: APuU4Z98yTemKYM/1akXwLperpf5hu8ZXuP1AK2Pi5ET6KvZoiF4C+rP
	WEnB6PQ4xFGDeT2OtJCR1eNGTzORyqPTepQLh+FCivz2yl54stbX/YlG//YGvF4WWd199sS0L9K
	FcQZxweK/ZM51iHJUTGwlTnkg4COzXs+CcTKiRv4=
X-Gm-Gg: AZFdTZfAKUrZZJo1kueTp0zls/qYaC1XBS7EjdjGxHsJ1421MF//weujvCaVEUGsgrN
	1anHEM4Qn2MRdeZWOScz6g6uq/Z8WUvpEQ/OzukYqTgEG3wvsNp4dMj564/V/p7J7gdNMWWk3wo
	F0Ky2waYnpt1WYRGS2KR+9ouOkg/CT+bSSrjBFyJ22iNbgPHA0XlCbDDMJYjuukr/1FCUSG9eTH
	+BtMkg4su4BbkI0RqxqT21uLKjhSBGGUQRfRhGIkyGDJNHSiXG8qzURp6GJkMSDoBcsxrhpwuas
	ncZtcBuBD/0Q7PyoTD5NtRsKemncWGXRSH5WiJCFYLouSQZTYYiACdJP5dC3GRoXbIHW7r9p+Zy
	Nx+ezDWQZmPN+LmxVPtW4J2V+eNy31M0G49bf
X-Received: by 2002:a05:690c:dd3:b0:8b5:f6a2:3b94 with SMTP id
 00721157ae682-8b73588c241mr10351407b3.8.1796824598304; Wed, 09 Dec 2026
 05:56:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com> <sashiko-outbox-258588@kernel.org>
In-Reply-To: <sashiko-outbox-258588@kernel.org>
From: Roman Storozhenko <romeusmeister@gmail.com>
Date: Wed, 9 Dec 2026 14:56:27 +0100
X-Gm-Features: Aa3M54qfDzTWbFysc2LE1U0e3JFQyCWgRPSnnzeiigGdK-deBqXQe2mHcPXlNMc
Message-ID: <CALsPMBPkVE5WaM7-yVvQ+x6m3AsaT8JMaLgRpM2cyyBDCs+-+g@mail.gmail.com>
Subject: Re: [PATCH RESEND v8] riscv: mm: Trace TLB flush requests
To: sashiko-reviews@lists.linux.dev
Cc: linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review.

Both findings look valid. The perf permission callback should
account for inherited events, and the target_cpus description
should cover batched invalidations.

I'll address both in v9.

On Wed, Dec 9, 2026 at 12:30=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: mm: unconditional perf_allow_tracepoint() breaks fork()
>   on profiled tasks
> - [Low] docs: riscv: tlb-trace.rst omits arch_tlbbatch_flush() in
>   target_cpus field
> --
>
> commit 7adc8e33065af27c0ed01222063a398a06fbc816
> Author: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
>
> riscv: mm: Trace TLB flush requests
>
> This commit adds the riscv_tlb:riscv_tlb_flush_request trace event in
> flush_tlb_all() and __flush_tlb_range(), along with documentation in
> Documentation/arch/riscv/tlb-trace.rst.
>
> > diff --git a/Documentation/arch/riscv/tlb-trace.rst b/Documentation/arc=
h/riscv/tlb-trace.rst
> > new file mode 100644
> > index 0000000000000..c664df20d7ef0
> > --- /dev/null
> > +++ b/Documentation/arch/riscv/tlb-trace.rst
>
> [ ... ]
>
> > +``target_cpus``
> > +    CPU mask associated with the request. For an mm-associated
> > +    request, it reflects the relevant address-space CPU mask;
> > +    for a global request, it reflects the online CPU mask supplied
> > +    at the tracepoint. It does not prove which CPUs or harts
> > +    actually performed an invalidation.
>
> [Severity: Low]
> Is this description accurate for batched flushes from
> arch_tlbbatch_flush()?
>
> arch_tlbbatch_flush() calls __flush_tlb_range(NULL, &batch->cpumask, 0,
> FLUSH_TLB_MAX_SIZE, PAGE_SIZE), which emits has_mm=3D0 and scope=3Dall wi=
th
> batch->cpumask (potentially a subset of online CPUs) and stride=3DPAGE_SI=
ZE
> rather than cpu_online_mask.
>
> The third example output line below (stride=3D0x1000, has_mm=3D0, scope=
=3Dall,
> target_cpus=3D0-2) also reflects this path rather than flush_tlb_all().
>
> [ ... ]
>
> > diff --git a/arch/riscv/include/asm/tlb_trace.h b/arch/riscv/include/as=
m/tlb_trace.h
> > new file mode 100644
> > index 0000000000000..60b48eb0d3557
> > --- /dev/null
> > +++ b/arch/riscv/include/asm/tlb_trace.h
>
> [ ... ]
>
> > +#ifdef CONFIG_PERF_EVENTS
> > +TRACE_EVENT_PERF_PERM(riscv_tlb_flush_request,
> > +                   perf_allow_tracepoint());
> > +#endif
>
> [Severity: High]
> Can calling perf_allow_tracepoint() unconditionally here break fork() and
> clone() in unprivileged tasks being profiled?
>
> perf_trace_event_perm() runs tp_event->perf_perm() before skipping checks
> for inherited child events:
>
> kernel/trace/trace_event_perf.c:perf_trace_event_perm() {
>     ...
>         if (tp_event->perf_perm) {
>                 ret =3D tp_event->perf_perm(tp_event, p_event);
>                 if (ret)
>                         return ret;
>         }
>     ...
>         if (p_event->parent)
>                 return 0;
>     ...
> }
>
> When a privileged user attaches an inheritable perf event (the default in
> perf stat and perf record) to an unprivileged process and it forks,
> copy_process() -> perf_event_init_task() -> ... -> inherit_event() ->
> perf_trace_event_perm() checks perf_allow_tracepoint() against current.
>
> Because current is the unprivileged forking task, perf_allow_tracepoint()
> returns -EPERM under the default perf_event_paranoid > -1 and fails the
> fork() syscall.
>
> Guarding the callback with p_event->parent ? 0 : perf_allow_tracepoint()
> avoids re-checking credentials on inherited child events.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-tlb_trac=
epoint-v8-1-c724fb68536a@gmail.com?part=3D1



--=20
Kind regards,
Roman 'Hedin' Storozhenko
