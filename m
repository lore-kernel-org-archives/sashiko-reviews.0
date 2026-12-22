Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907506;
	b=SHpcxOl4OtOH1HdiKGvbL8jhuBjagu3JVL6oAebhz/uss0N56Bb9oeajRU+NkHHmwSs8
	 hC18nNT6j2A2avdB/BoZ68tH4USD2akuBX785ISkpDVn3w2fbfaLu1OxebevL6iUEYLnu
	 az8r7axzZ+mggpk9eAWfj0aDHmZEGNNbzWkcedNgPopkEKjHvwXvnsuvlM0r5oc67fZI7
	 5LjbcshjXBRNCXZI0MODCrKKibK4lOoOG3m+mXaeLg0g0c6z+7J+K+vpl9x0bMgnFY/IE
	 9Bc908LeQ5UhtckATcEY9BXimLBr/3/nm9bJe0CorxYi3Doaz8U4h28+BFXcwlme/SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
	b=TmlzR9jv/O8S4SGX7n8k5k1SafoR3+GUuXu2KAhaH1V5yF19GCQJgz7QHBYNMO9a2LBs
	 WKYa/oHQq8oW3c9/h8/j4UEX+7DIhOc/lS4AV5NBzTI7xMvj+ydrFG3f3Imer+xYG1Z44
	 ZBLQG/jduiobToQFSiA3tIhn2ZCKs/sGargscs84nscmIi9VwuZmAkayeuy79QLe8eImV
	 zJz+RdOj1TtRp+dBy+xFF7XCdrVSnVDeQZtjS3LFZuJjMNgYpeiw/w2AO9JjefZTqdWRq
	 dTmnWeLYkhE4C1aB4S+AG8g8GnlEfOr+yunJm/XOhkNd6y0oyabc6owvR5EMP8AZ1hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHK++SeU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF1E606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 02:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHK++SeU
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58640fc199eso145386b6e.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:45:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907505; cv=none;
        d=google.com; s=arc-20260327;
        b=TP4TMSj0L3HEuJ12hAx3je0ZGVRalFyOq3yL9xb5U62TkoB5NN6+eIP+ipxjcBqOK7
         6IYsTQ3cVCJqBlUdR3QdoBzckp2pFxYtqMDGgthYRwN2J5a9zXDMHU9dGcwzglk3OdKS
         mpIQJSeUwI9GFFmUFHek5IqpG1romZ1sy7hUZCJEv+obvC7Tw/NKcyoVdQ/RtjSwaABv
         kZGuee57L36XikRLnKcY8aeLJhqba2HIJhw30qbb7LgPuWpyGMBZKLQ2u1AI1+TzBax5
         kva6Xcmv5DbBTed26Gmxp3pBOeAENrnk/9SheQqvMt81RjWmJmR4F+VHSNgigqLsSmQW
         n3Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=da+ja9eHyhJKXdlIqCdBkBV8sg+t4Jpk8O0hx7flHzhy7amUPOp873odt08MRIiR60
         HD/NXAZq908RK0Df41XLk+9acGfX1diq2773TQCMDI5LK6rn+47xCwybtX7AsLySkNMa
         xR4sQpv7HvdGq0ml1qq9rt+dypvYgtxExw9uoBfkFhAUaIVjFiVliJL6pBnKLTwNaNQq
         NJr6CtgeAepXLPtPZZUn+pMvcqMB0bAyxxDKetPHDhtOIYjxBhJLXzJ40O9elBLEMohA
         39PWbakNOmT2tE0DGHzE2iwjciQg1mB2rieJhTV/QnWipVuicr3znGQHF07BwyaQQpgC
         jeaA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907505; x=1798512305; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        b=fHK++SeUsVqCaMlwCYezFaw898Door91VUmpKijvuWDtObmdM9EpZT08PIsmAunR1D
         O4mgUiscyDa7GJrat/Wn7UmSjoRMNJowzZ6PC1iBRQkPE7dRNREoOS0BGbuzjwVYsyEY
         6pLhWumdnvB/datksCEuukwuqztqYDymwcxENoYekg/ra2Qbijw7QJqkYmC28U91aral
         S9gyWKy3QzuhbSosTLFIzOlGAtvZdVeLJRGfBdLIStvkAjSKOkjmUednexIBXbHRMn+H
         yivPmyygBH4bQ4bhrxVD/Ic1iOMa3yCpTzWjdh+HNHR3XiASG6j9VyL3+NEbHTnTzdbY
         DXyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907505; x=1798512305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vShOmroL+IVFg5O2uaStzrQb0QmZuFGjGvaS0v9CdoQ=;
        b=a/97UPC+VFlKHw22e/t/ejkwcy7RZouWCA4wMWSGYQ+Bpyd3kBqcMPAXqxyduAg8vy
         PvdFd+/axtFeShrqfEu1H4km8kGOUpa5+E+waqtcK5phNftpez/hqQSF20vCnZWGtDuJ
         bdVqbQoufP9gZk8O+w5K/it3TCwF6sw+/3AFdxD3+zslyKQDGYrrrHu+pC9IZQesnKsG
         Muz54jxwTu2y1Z1ARFHiHQawcI8vPIP9qt6hEhwMjYxpfubkWqK4Ahd1k+PGPJUZQ72f
         /7aoVIlWkZiLU13iqNbVUxoRjnGbnR+QV/Ssk2zEJ3177Wo2H6qfL2DOSH5rGC2eIHCe
         GZUw==
X-Gm-Message-State: AB4q+uFZaIi5R3n2a6nRHOKmDfSfI5K0MUvRv2aElAOsX5NLILgZ2oG9
	a6kQQFEPGmTmk/swWJVDshAR8MU05c8Hx63kh520rUqQ6viQn+IXExdg+S5Uztpi8IJnD14nMHz
	Guemd/9W9p3NT3UrqQajSuhVOMPw5B1+x2lpGuxw=
X-Gm-Gg: AZFdTZcF3dnhXKYSatxI0iD+WetychVpYvAJ55wQAMRgfSUXuEmihJ95PHKyLF0DGwF
	2ppSEe0kojOBkluwoTPppFr9jZaZDHZ6sBxsqFq3LFHdjL0nvKiqeoUFemhwazqHsfMnBz9MUtG
	qoc94bhbVVDYWqinwxbdQRsDSvcP0AgABHl28f54jMH//DM2Sc470e+yqG4wl/MDvRqiWyACoGI
	7SdzFVqGWXhTqfWtdJMMFMJOil6Zmmuc0JsaaJKeb/h3o/hzCvGwa1vBG4P4Q0Hpwh45i7ozx6X
	HAWfn9gFy6VQf7GgNNMpTD8pAfWJGfHD7v7p4zJ4wFkgslCnglHzJe6e8K4hnrmfWSqE/rPoQj/
	4N7cjIQgouzLJdYcP5VMuHfCwCGiUr4I7qR9dxW2YOlm/gnxr264r3HyLBDklTa4dwKKcKl+tuQ
	BUZjDBnYCwxd0cQA==
X-Received: by 2002:a05:6808:350b:b0:583:3349:d687 with SMTP id
 5614622812f47-5899e2afdcfmr686399b6e.48.1797907504954; Mon, 21 Dec 2026
 18:45:04 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-2-priya13swarn@gmail.com> <sashiko-outbox-283610@kernel.org>
In-Reply-To: <sashiko-outbox-283610@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:44:54 -0800
X-Gm-Features: Aa3M54qQFr385E-jm8vVzb75GxGcku1-oNTAYzqDdiA6W7aQ178T_aACSlaXWU4
Message-ID: <CALwH25RqJrC_OE0N2uJuHJp2tESv1iGCCs_K8QkDdPpqTV_M+Q@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop()
 passes to its callback
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, v3 puts the opening /* of that comment on its own line.

Swarn


On Mon, Dec 21, 2026 at 6:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: multi-line comment in set_loop_callback_state() violates
>   BPF style
> --
>
> commit 372af1bfe44484cc2e70ae1ed4fc25b3c954cae7
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> bpf: Bound the index that bpf_loop() passes to its callback
>
> This commit bounds the callback index register in set_loop_callback_state=
()
> to [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1] when Spectre v1 mitigati=
on
> is bypassed.
>
> > diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> > index 03817f2f7ab4c..5a6960be60581 100644
> > --- a/kernel/bpf/verifier.c
> > +++ b/kernel/bpf/verifier.c
> > @@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf=
_verifier_env *env,
> >                                  struct bpf_func_state *callee,
> >                                  int insn_idx)
> >  {
> > +     struct bpf_reg_state *index =3D &callee->regs[BPF_REG_1];
> > +     u32 max_loops;
> > +
> >       /* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
> >        *          u64 flags);
> >        * callback_fn(u64 index, void *callback_ctx);
> > +      *
> > +      * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
> > +      * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may st=
ill
> > +      * call the callback with index nr_loops: bound the index only wh=
en
> > +      * Spectre v1 need not be mitigated.
> >        */
>
> [Severity: Low]
> Should this multi-line comment put the opening /* on its own line?  BPF
> uses the modern kernel multi-line comment style, where comment text
> starts on the line after /*.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.41=
67978-1-priya13swarn@gmail.com?part=3D1
