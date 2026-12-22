Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904945;
	b=ZyFCR29Tc3dDlfRNHqSa0yBMjcDbYh8Dlpy7bpEZF8nvJnadcx8avUt2O8MBI9fhej+d
	 WtXy3UXR9ar3yGnImm3hIcAUJpEpH+1zvNuVq5oWBHuqKMqCXi/5UHysldmHZZ0mil93b
	 b+ADVFUtGyVqWqrAbOVJTIOzLDu1H/WIAf8w4COOMcXmWWJFJUM31uexhlaRIET4kKWDv
	 qMWaY7al1mvO7nLFUT0C3MxsGBDfD+tb+R5jMM6Ms5/m0AU7rceXSncY2gBXd0SGstYlv
	 XjduuL37ss5YxKiELKkZ5EzXIbmS45EFM3g+bs1sM5OM10HVD+Ra2CPPzEtl9C9bXMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
	b=veRzVjcBoEFYOYWCJyFxQxC/ErqcRXiCen4OoZ0E7epw3S7BsShDVTrSUVmf3fl/wMl/
	 XRIygw8rsrKBJx9htWU75qWyclXBIGWms4pY/8ehiGA8LKX4pgpcT/uEQ95JGgkk+u9t+
	 V6XpAWqMIIUyX2IL+57pZ/3aQWxcsllCOgqP0pYUNQER9VzqIVmuaB9wKqewEbTcmLGVr
	 BtwS3xukvJt1y/BR132iy0MGkmAn7SiSE6UIbx4PnWbO25eTYbsYw0+IkioXymID/4J4T
	 BWGIAfKCS0Hil5iavEy0pGb+jL1q/n6RexnsFK3kzcbm0uSrgOylyKK4XBzyXkoyJFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9WXcTgN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3029606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 02:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3029606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9WXcTgN
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5864cc3a8beso176693b6e.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904944; cv=none;
        d=google.com; s=arc-20260327;
        b=CUkF+YS7IaYAU67uQT/WQgg0Vq6eoCPdTm180LEHSkqQyNKa0EoGRsvF76gqw2NjoA
         qs9ktTpn9tmG5v8Of22fNhT0Tc2FwiO/m4VDmGNBYUhlEas6m85sygO391nkDTONq01Q
         WwIm/UjJN3v4K2bZzB6KouGSDXnvdQWWoiIx4LxzaK/fZekY6To1suHuDnwekAPbZkp7
         Lcdm1xUkocAEQPK8qvFmZX+vRfCHp3nZ/uxzsLIadvEWj+SxV86lDMivsN5zjYfeJwE4
         Vjlum4NlOhwSf9tTnRv1l+isA3UJ7C4yp99FLOrFnd5VovwID2TSYewkRQI6EHutAPOg
         agVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        fh=LJoLPs4HHkLLkd2o41KA3mKN+hXT5YoHUQ+W8rAf6o0=;
        b=lxT53Ui3I8AIWtpNwT1W5b+kAuLbNFwqh7KOi5cUbM2Bas9en4VtMgP3tpjajmyPlv
         J0dBR2OV2a6JRL1Wqak60Upc59dXWLaf3rsaWmk1BMNU7wYsX7z/Ilswtdx86MvKaX74
         WXKsaPr9MHICJsvACrk7fIz+nVw8Zu3qv+MLJUSa1gnQY4TAF0r1gr2n+pn3ouadLYrI
         GqNCYDOVNNYAoTcN3Hzr0vQGb/8A96MqVZS/jAvo9tJqAcKtd/h6grvTxPCUsAqxbuWx
         V1pJ0LnT0WFqPnyE1k+5E/1IRmD5HLLMgoAkhExNapgOAdIERpSABkUUPNoMs2aRxF8i
         lTDw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904944; x=1798509744; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        b=K9WXcTgNKkMfhvwLKdBFv7KwCBtR/vUFXCVGcImD8IMI1jdDYwKeW1PULZTKU04S6d
         coMQZUKBy5dyXOKsDR4vNKT5Nkyw5vBkIiuSMtzOiYcFlO5w2HBRD1A8nxdq5mo/T6Fi
         Plb4zWCULRFoTgC3SD1NXbL4tVx5POkanJFtitxoZusI/qaxxSmtyzPw8oAkTW6//AoR
         ynmfZ2mQVO7E+8uKlVq2a0jIwkHkusUEb8ZqUC48sghD3DMAISh11ehF10dNBece4RN5
         Vxy/yVfB63nXEbtRKQ9QxVozJfzdLIJYMxPDY6iVJa4sfPStfKxtNEautOjIvvgyZLvD
         0Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904944; x=1798509744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        b=vNGOLOr8VuqYpkK6BYkSAAVZN8AZJdCeRoY/odhIQ2NXkMSfV8tR63E6fC9egIr5ke
         okDGoiJrU15/r2wPLXJj3D2KUFteg2pcNZgbhsbq49a948xyDlaxawh5d0H9g8nfgA7c
         Pf6Oa68TO5wor4DE51krIHnhSZY4W1Zc0Clat0AFvshEouoLFiyGKBBE99MW7clXeJ8D
         ZQWVlvWjjTTmcRP7gfb75U93lAH1nYnm3lFYdrv/RDqMZLhsviaPGX2ff+nYHlCRwUSl
         lNfblsfL3LsrGU2xs0FOEHH1bBaTGGnI7klZsLMWuWPw9GGnY+Er1x2tfHEYmm9eWM0j
         uVeQ==
X-Gm-Message-State: AB4q+uHZ3wZ/Yu7y7vrg5ABOzB+E2oVo+Hn7QIq8t+6Kxax9DOy9p/FB
	m2s56i08AVv7ruX1FnpU8ZbQT8r6vQlGmUb2pfzXtwalecNI/ompCvqLvFUjKTAy1dvAJjXHppP
	+T6weN86TC9fvlnnfCqxuF42Sup+8Wr5y/VhmWt0=
X-Gm-Gg: AZFdTZfZYRIwrcN+vYB4swNrtQV3X4Om7lSzzig5NHxjhxwvJXnQ9kLNgWWDRoWpm7e
	m+1Frz5H4Mr51Mef9GB3TJXBXq0q7uDxmK6zJEeOTXJcDzvECR6FtDqVuD4rhzZGQIBDwO+IXZY
	UyugTH35wWyUnLEtG0xdjqKmHG9boTzDaUJGdo2zBASOEf8akz5SQ5QeLNigwQGlV4DlW1jYVfO
	YNsFlvuXF1XgSwjK1NqDHEjHCKPJ36S3kLAJC1NtFJciu2kBC2K61zahOQi4DurBIUPl31Ma8Ln
	kF1ahAkdoeOFYyNOvaGuOn4BG76vbFvfKlkLKdMjS1lE7Ao1kVaFFmw1PosHNbZ3zD+UQfMTOCJ
	whTOA48+2btXakX8NdnIMwGzShVZm+P5QeHrS47rOtRrysGHwylFjw9CQr5hkIvQwdulHNJFBPL
	dxSFBZNHLtk3hDgg==
X-Received: by 2002:a05:6808:c125:b0:580:426a:63e3 with SMTP id
 5614622812f47-589a396ee03mr563418b6e.51.1797904943490; Mon, 21 Dec 2026
 18:02:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221232806.4149866-1-priya13swarn@gmail.com>
 <20261221232806.4149866-2-priya13swarn@gmail.com> <sashiko-outbox-283497@kernel.org>
In-Reply-To: <sashiko-outbox-283497@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:02:12 -0800
X-Gm-Features: Aa3M54pl5LPasULzI-6aoWD7ywD5bKi25F6JFiZTuylNPnbTwK5tkntpcmv-KzM
Message-ID: <CALwH25RRC01r=AH6rYCw5oWMYUnpE-95ViwGHp0pN=OmdRCadA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Keep the difference of two numbers that
 a jump compares
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, eddyz87@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. These are fair points. v2 will build the
difference on the existing equation helpers (assign_sym(),
bpf_eval_diff()), keep the gating that add_distance_equation() uses,
skip speculative states, check over_limit() before allocating syms,
reset equation_added for the other branch, and drop the extra
propagate_bounds() call. Please don't spend review time on v1.

Thanks,
Swarn


On Mon, Dec 21, 2026 at 3:47=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] bpf: unconditional diff equation creation in
>   bpf_equations_jump()
> - [Medium] bpf: shared equation_added skips forget_sym_equations() on
>   other_branch
> - [Medium] bpf: missing speculative guard in bpf_equations_jump()
> - [Low] bpf: add_diff() and jump_operand_sym() duplicate existing
>   equation helpers
> - [Low] bpf: jump_operand_sym() allocates syms before over_limit() check
>   in add_diff()
> - [Low] bpf: add_diff() calls propagate_bounds() without marking new sym
>   refined
> --
>
> commit 94305ee629825a1b0677985f18afa45eeba8f1bc
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> bpf: Keep the difference of two numbers that a jump compares
>
> This commit updates bpf_equations_jump() to record a new sym and differen=
ce
> equation d =3D a - b when a conditional jump compares two registers whose
> difference is not already tracked and is exact in 64 bits.
>
> > diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> > index c84ebcba9486b..2003278fe4e88 100644
> > --- a/kernel/bpf/equation.c
> > +++ b/kernel/bpf/equation.c
>
> [ ... ]
>
> > +/* Like assign_sym(), in @st: give @xreg a sym if its expr is @xreg it=
self */
> > +static bool jump_operand_sym(struct bpf_verifier_env *env, struct bpf_=
verifier_state *st, u64 xreg,
> > +                          struct expr *expr, bool is_ptr)
> > +{
> > +     if (!expr->coef || var_is_sym(expr->var))
> > +             return true;
> > +     if (expr->var !=3D xreg)
> > +             return false;
> > +     expr->var =3D bpf_new_sym(env, &st->equations, bpf_find_var_bound=
s(env, st, xreg, &is_ptr));
> > +     if (!var_is_sym(expr->var))
> > +             return false;
> > +     bpf_set_xreg_equation(env, &st->equations, xreg, expr, is_ptr);
> > +     return true;
> > +}
> > +
> > +/*
> > + * "@a - @b @op 0" holds and no sym is @a - @b: make one, in the range=
 the jump gives, so that a
> > + * bound found later for one of @a and @b reaches the other.
> > + *   if (x < y) goto l; if (y > 64) goto l; ... x            d =3D x -=
 y < 0, so x < 64
> > + */
> > +static void add_diff(struct bpf_verifier_env *env, struct bpf_verifier=
_state *st, int idx,
> > +                  const struct expr *a, const struct expr *b, u8 op)
> > +{
> > +     struct scalar bounds, zero, sa, sb;
> > +     u64 d;
> > +
> > +     if (op =3D=3D BPF_JNE || !var_is_sym(a->var) || !var_is_sym(b->va=
r) || a->var =3D=3D b->var ||
> > +         over_limit(env))
> > +             return;
> > +     bpf_eval_expr(env, st, a, &sa);
> > +     bpf_eval_expr(env, st, b, &sb);
> > +     scalar_add_scaled(&bounds, &sa, &sb, -1);
> > +     scalar_bounds_sync(&bounds);
>
> [Severity: Low]
> Can jump_operand_sym() and add_diff() reuse assign_sym() and
> bpf_eval_diff() instead of duplicating them?
>
> jump_operand_sym() only differs from assign_sym() by taking st instead of
> using env->cur_state, and its is_ptr parameter is never read before
> bpf_find_var_bounds() overwrites it.
>
> In add_diff(), calling bpf_eval_expr() on both operands followed by
> scalar_add_scaled() and scalar_bounds_sync() reimplements bpf_eval_diff()=
,
> with extra intermediate syncs and BPF_COST_XREG charges even when bounds
> is unknown.
>
> > +     scalar_set_const(&zero, 0);
> > +     scalars_refine_cond_op(&bounds, &zero, op, false);
> > +     if (!scalar_intersect(&bounds, &bounds, 64)) {
> > +             st->equations.infeasible =3D true;
> > +             return;
> > +     }
> > +     d =3D bpf_new_sym(env, &st->equations, &bounds);
> > +     if (env->no_mem || d =3D=3D VAR_NONE)
> > +             return;
> > +     if (!bpf_add_sym_equation(env, &st->equations, (struct bpf_sym_eq=
uation){
> > +                     { -1, a->coef, -b->coef }, { d, a->var, b->var },=
 idx, a->off - b->off }))
> > +             return;
>
> [Severity: Medium]
> Will calling bpf_add_sym_equation() from bpf_equations_jump() skip
> forget_sym_equations() on other_branch?
>
> check_cond_jmp_op() calls bpf_equations_jump() on this_branch and then
> other_branch for the same jump, while env->eq_env->equation_added is only
> cleared in bpf_equations_before_insn().  Once this_branch sets
> equation_added in append_sym_equation(), other_branch skips cleanup.
>
> On revisited loop jumps, stale equations accumulate in
> other_branch->equations between cleanups, inflating copy and scan costs a=
nd
> displacing newer equations in normalize_equations().  Resetting
> env->eq_env->equation_added in bpf_equations_jump() avoids this.
>
> > +     propagate_bounds(env, st, false);
> >  }
>
> [Severity: Low]
> Is this propagate_bounds() call a no-op?
>
> Before add_diff() runs, either propagate_bounds() already cleared all
> refined_sweep flags or no xreg equations existed, and refine_diff()
> returned false.  bpf_new_sym() initializes refined_sweep to 0 and neither
> jump_operand_sym() nor add_diff() calls mark_sym_refined().
>
> As a result, propagate_bounds() scans all syms and charges
> eqs->sym_cnt * BPF_COST_SCAN only to return immediately with
> refined_cnt =3D=3D 0.  Should add_diff() call mark_sym_refined() on d bef=
ore
> propagating, or drop the propagate_bounds() call?
>
> [ ... ]
>
> > @@ -1008,9 +1059,8 @@ void bpf_equations_jump(struct bpf_verifier_env *=
env, struct bpf_verifier_state
> >       refine_from_reg(env, st, insn->dst_reg);
> >       if (src_is_reg)
> >               refine_from_reg(env, st, insn->src_reg);
> > -     if (!st->equations.xreg_equation_cnt)
> > -             return;
> > -     propagate_bounds(env, st, false);
> > +     if (st->equations.xreg_equation_cnt)
> > +             propagate_bounds(env, st, false);
>
> [Severity: Medium]
> Should bpf_equations_jump() skip equation creation when st->speculative i=
s
> set?
>
> When CAP_BPF is held without CAP_PERFMON, env->eq_env is allocated while
> speculative simulation stays active.  Removing the !xreg_equation_cnt ear=
ly
> return lets speculative states reach jump_operand_sym() and add_diff(),
> which allocate a 1024-byte buffer via realloc_equations().
>
> Every other equation producer skips st->speculative, and
> bpf_equations_clean() zeroes the counts on speculative states at the next
> instruction or bpf_flow_deliver() without freeing the buffer.  The dead
> capacity remains charged to env->mem by bpf_equations_bytes().
>
> [ ... ]
>
> > @@ -1030,7 +1080,16 @@ void bpf_equations_jump(struct bpf_verifier_env =
*env, struct bpf_verifier_state
> >               op =3D bpf_signed_opcode(op);
> >               jmp32 =3D false;
> >       }
> > -     refine_diff(env, st, &a, &b, op, jmp32);
> > +     /*
> > +      * "a - b op 0" is exact in 64 bits: a 64-bit jump, or the differ=
ence does not wrap (above),
> > +      * or an equality of two numbers that fit in 32 bits
> > +      */
> > +     if (!refine_diff(env, st, &a, &b, op, jmp32) && op !=3D BPF_JNE &=
&
> > +         (BPF_CLASS(insn->code) =3D=3D BPF_JMP || !jmp32 ||
> > +          scalars_fit_in_bits(scalar_of(dst), scalar_of(src), 32)) &&
> > +         jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->dst_reg),=
 &a, is_ptr) &&
> > +         jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->src_reg),=
 &b, is_ptr))
> > +             add_diff(env, st, idx, &a, &b, op);
>
> [Severity: Medium]
> Could creating diff equations unconditionally on pass 0 regress verificat=
ion
> time and memory usage on large programs?
>
> add_distance_equation() gates non-equality jump diff equations behind
> tests_rest() (env->path_sensitive or bpf_xreg_in_data_deps()) and calls
> bpf_equations_clean().  This path creates syms and a retained diff equati=
on
> for every qualifying two-register jump without data_deps or liveness chec=
ks.
>
> Once sym_cnt becomes non-zero, bpf_equations_copy() loses its
> zero-allocation fast path and allocates via kvmalloc(), and
> bpf_equations_subsume() loses its empty-equations fast path, increasing
> verification latency, memory churn, and -E2BIG rejections.
>
> [Severity: Low]
> Should over_limit(env) be checked before calling jump_operand_sym()?
>
> When over_limit(env) is true, bpf_find_next_diff() returns false
> immediately, so !refine_diff() succeeds and jump_operand_sym() allocates =
up
> to two syms and xreg equations (potentially calling realloc_equations())
> before add_diff() checks over_limit(env) and returns.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221232806.41=
49866-1-priya13swarn@gmail.com?part=3D1
