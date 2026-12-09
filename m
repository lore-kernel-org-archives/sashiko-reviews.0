Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838901;
	b=Qm+ZkOo6BMuMmhfV78fF3/BcretK/pLoAP5Xnb+pc80Bx+DdzYh6emGGySBYFBbu8h6o
	 VjR6eubH1HEHeW6qyo1lPGpcPouhfzE2BU50Mx+eRbJhEWJ76DVwpluHaW/xGkjzvGzJC
	 +/tQgez9dmh6VE4Ht/kMJhlRZ2R63B/50mfBmbHO9bLOBE/DKRehaHR6V2eqCzABY6K8E
	 O6LWdVZmm+04iysP3VyzFTGjrDRd5sh9dGHseDe3RJpjueuKY24cHeIZuOkx7VkMtVQ6o
	 kqwc/L9gu9zGEGMaatksDQtkYYRch18jzdwUGg5hNHEjRvKzZ/cuFnTA7xpkUMzRneg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=iF7zdi6csgCwLp7gpVR2Fk4JzPF4TQajtJeRoL/k0Yv6WhmPcAYke6bhQNtXvfl6TG1q
	 uQ9vhlJR7eTHNG/BGb1r1c71nU5B8ih+1rcAc0hAYGHtcxMyRcF9c7XiTYQfrndWIIUoM
	 r6+NGaS/s5ylSjo+BqVGrrBc7cTgH2Tre8zwBdqOa7wPFRuZbeJ1YuTRVVHdG1CwkqX4G
	 knxvjLtWm4OcitrPSMJQPxRZsChNRvc7G4uVFIEHtWYjhtmDuS0t2QNm89mxvDKAGynlZ
	 wjU2hUb7A4DTQu8dTTTY9OgAalcNCb82abKyBbs9wdqluaMCeGAuVgMJUgisKn0AM+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kI09Htyi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B43606A327
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kI09Htyi
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5545be03b2so172849466b.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=nmadIhO7K8f3SajIy/oxxWSj7t25A1DTkAFI710twROf3NyClOnmR5hIC4nZ32kTk/
         YVJDB3wRWa9TDelIKXskLFe+eeOaWmXWwbo7PnGoLarNAiGdmQy6Yx8VfRaHWH6g3x6u
         S/+JJlxlsVI0RXzumx0xz4HsZXmIPgaRX31+gz3pCDyVUEMwhHKqqhgDWvPG0+ATeSn6
         IhOrOTOZDN0tYzwA/psHmzHO2luDw0KuJ5JK00eRE2/Jjm6IonQsvzk40A3LjPiqXYQh
         +XLhKiiM0vzyU57eMLPu0EiqP8MW7QyOs6JsUvhlCKfN9tMDpUKAFhyqgAhOUddjf66o
         s+nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=P1kRDTrKixWuiBozPan3scyQ1h4p1qCX6YUXtWHFTsg=;
        b=JE1QI44UWzzb/6XPQ0q9xJhTBvon8TSZO7FZ7wJfqNaPL5lCcmpeq9IwkBa4hw/KzA
         /Zx5pxFZEwI/uURJDgOz1ZpPgmL3h00KWv7GVpgBZ3xSEBm4dVjyf/Nj0WXIbvD7cnKF
         wC9A/icJlId0qXLkyk9d9Q9h7D0ZZtQPM/QOG6k2+G6HNe50IXmy8vDkStSSJsFPnP9N
         qwasiCOCagS92MAnFWVQ9FAjYfNld1bg0m3rtEVFgWemLN8VPdqNiTiuraP3K31RC+W5
         0tSVKZ+ryDRNVbrAKSxUk+r6scq8zYO3IEPmpwMTUHhGq50DeQTwYwcQM38PAvc53ts3
         ohcQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=kI09HtyiYsBoO4fX7wPeFyLDg2589bEVbw+L1BsUIGCxL0GlmfpDdT60kYXuz0LGt0
         aS2grb9FU1Cj7CtriI3TWwfnQHtDSCq4P9Gdx5EqLp8SAtAhU9kdpYS569TPy3dxA+r4
         lhKPRiQOmO4qDWpJIgGs0JLnO82hcXIhsC0IYeh/sT/A9yHgkliwpmJebJfnaziWyqBn
         evHrM1MQOEdM0th3ExFvZDoz5061zhWuzneHsrFvQkf+2kbTbMRZ/4vULH9TdiZN0k7g
         6OVTbKgMmYabqJPJ/Cq4U0rGIqh0bnfoppscQfwufs7ZE+eJt6wqEER4jsCn5HmLUrDL
         l+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=V5X1WRNOaTV0MCRk34Iy3mxpvBFDqg4KNhZDaVGEFJ4q0iuKqWULtdc6RGMPkCctA0
         ArpHuC2OJrjyh6PDw/PxAYwrUURxsnmgoZcrVqCXPOQNiuDls+G2h/fkKmlfd6ELZTsY
         uN+Baj19Ca+tN5ID1O6nBdJh2lLYvtdJqvZ+bDRfXgWXHwRxmEy6THlrELx95kTinFpl
         UI9NUfjsy5kGMsSV3Wmvv6MorFhQLpeT6fHiLK4usVZfu54YFJSzl31e0FiegUlMkH/C
         DdPbCjqYWMt96I/lEYonMM6INA65J5PqKphsY8hgmJZMfDE8itqriEvtxzCXng6CdcEG
         WmuA==
X-Gm-Message-State: AB4q+uGxbK0U7lXr5QCl2e3pw3y3fTV1imX6K+Ws7liDoHTKzGWh4ZPl
	FC3kFERi19/Md6dpoe3MbVSjnNW1rhKpNDtSFxkxkicRC9988ntMj11kAi8Qi9Ho9vPAw+7nmIH
	IVvnZHEMdWAnIII761tjUXR6KuPtNVYY5qMOa+2yuyyAtvdJp6DOG1Q8x/jY=
X-Gm-Gg: AZFdTZcc7LUkzkdO8CFL7fn3A4TlTtbPS+bZHhrGSOIYkSJwbzjdc+xZMZ9Rtr3pakw
	TflFyAIjpCekniD6YkZLpiB3CyqiCnViynqoqeiDqCBf3u+MKxPVnweZd032bQTX+P/WQqo0b93
	r7N4WOOfoTvY5q8VmmiwLmkU2L/YITH/PH6IThaFlUyajeEorbIHFbRkVQrfmq44AWrpHuToL31
	bOvHk432iKhUHLkOBS1WBJMLqqIT2fbdwnJMzbbUfuCRlvIQj5//ph4Ve00u3SLukJ24NtQg+XJ
	Gggp5n5xpypAH2a8hcxQggG+S4XZ8qnII1fWeBW6o2ReaONxhD58aGdzqM1crYEjSNKh+jNVaPJ
	k4445UUWQAxHm2kTzuWTM7BQKztU7BCbNsIkwsi6SF+b9SYhbHomvNx3LvtAyHd/EhcCVqqYTgf
	9dygmv8jl047HmqbukYIxypgMJeK7AzcmlUGwlHeIoH6f4fHwb1sP4TC4pQlgp20kEfdmRZrIVX
	yX0h7IpfGW3GZOVislCGWfAC7mLrvOJfg==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.
