Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796425691;
	b=lp/5cl1D5JA1lU1wND8ZM1KwDSOdDMeymysyDRBuA6q/QVs81Akmdu71u7nZXNQUwvnX
	 z6ucz1DF8k4eFYT4uh18J0y6tQs0HEoHVFbpRY1HW87QiK6tnlDUviWJJMW7sNmOhMltD
	 wTqoIjmlz2TImCcA8PZzeE7m2vDrddi2TstVjU01YjdmBsY0xzYNUj3fon0ASYNhe4sEz
	 jYZGIUn8gymDaejsfX/yeZXJF7RTOPP28CC/9er+dZbp6jtWh5QwcfnjRIg6v4DbVfS3t
	 X2smpydhUHuiUgh8SglMkl9mIEjgtKrNqqC0wXzsqZFcaxa3jteYg4JTua1TP93AySA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
	b=2bHVxWFJLjHX/SnNSAjc7hljUX0JsSRq9xyrt6DmwNGjqBzoXHFaT2t9qZGB8YLbjZql
	 8O34uOFnVyuy8GhOD1f7K2Wh/6nuXPYO1HVUk7Op4Kzz+iO0ZwndQX1ErmlEzPbB+/UTK
	 BMa6bDmg295gvYCDlaL/ilmciZeDzJ6Xcf7WxfyoNhBv1vsg+62wsQDlteHbJNOZpw77v
	 d4yZveqhJ6DKBhdbw7UM9tM8tjGH4o+y6kmA/QZWYAYtKKrsFpRPefpGwyv9mk6mVsD3e
	 LDSkWfHILsJt0s4Uil7RuBtP5d6BaQiXNThwhcp8z7psEgGMgSNFGCLzFXyKOOgKwiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bUejHf7e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B6606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 23:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bUejHf7e
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921cf98f9e4so8242916d6.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 15:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796425689; cv=none;
        d=google.com; s=arc-20260327;
        b=f4TchJg7SXuLBqT8jAkMtiI3wcE7j7k0lLz71NOIQq4k64OtBPHbVvsqv94X9LCbHX
         OpFryLrl06IeeK98pe7AOQ3QG3q7qjedr2WYAYIjXDTZxh6T2ZS2KC40bMxNKiP5Ng2h
         rgnhV1y7dkLVdeBPkkgiyYAusM80VKEcSmHDr0IqdcEp55BzdTtTnwOOalBv4kKddyQz
         LdtEucjA4patPPUnWzE0/j0C6Z9BHs8aVGFjXzW+V8w9BXgs2z1CmyhWULOZOFRY4rTy
         AjJVwDWA+1vvyHJrPBQhdR2zWDpze2s0ZBugp2gw5Q5iBfXnrLD89IcHisHEv3i3hG57
         Vurw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        fh=wpX2D9ryEspW0ZlabYL50xV4mb9QtRXqse4pJhLRyxo=;
        b=GT8yQ1RrQGuUe5F9oh1at7ZMrzfTRZ5ahdH2hv6tarqvfcP7RNL5Al3/7Yt7aQb2wJ
         v6jiAST/aLCDpdkLOPrLm+vclIK81A9QyvD5HrlMkgzRyYw2wiOAvu0KOskJ1tM47mve
         qJVc2dojR0i5c//ED2jhLJ3gHJ0VELtQvN5m0OL6BNeSs1m3RUaxfeure7Rkdkv4GRT5
         D3QhYY6Cyd9DiZV/xb71K7X+q0lrBOX/pcz86UJ/k4EZH1Wd32tyxRRf8xuVGxkr1+jz
         imsq7DRyYw7AUbfJGsUBVnl+JcIe1MJOMv9jbaQX5/bwCmtmErzGhETZrLpl5AnvT/HB
         0XCg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425689; x=1797030489; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        b=bUejHf7eNbz80KKF4CoePMXL30TCv1p/ecSdaBNLqOzAeB0FVJJ0enYCIvZw25WOM1
         PMWitAhWg1ChSeiu8cHdHrKd9R9Ou9MkbOODp0kNm3U8U79nrYb1Wxr0PiFF6xHSS3pE
         uqMuUMFVAUVvXOVhHo8scVSO3cL2KI1pzlrDtoXMg6eRDGGYdP1gQEZBaNKTezG8D5VD
         jHIhFJHaReEp4yijbLrOxJJzeyUC63+p5tcRf0hojH2fEZ3g+PT0/HVQb1ph3bNPTZ0Q
         AkTYIWeJ725Ip45Tle0H+DwVjskGTQSVHNSVR+DcAOR4ZlsVI5U1VT4PcMS1aqrfxZSf
         d5Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425689; x=1797030489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        b=vlDykqDfr+8yPH3xrgyvOi+GUTHLh1HrQRQOYT7HonEQJLJ6U6ajarv9zAazgSO0Us
         hxxf2bYoEkCMMOvlh3OoUJIamasEopXZVSeokONraz06F2rHYqdQJoCPrDNWOVkZ8CRT
         7GWUIMjRV1VR4DeRRh5o82pdE6gBb3B3gp0Sqt3is2eK2XAMXR0oHpA/lFXyApa9ryRO
         m7Qdvh1ohTWcCyE3l8PTt9mEmdwjcxAVRT63+RaABrZy7hkGokHTlMvB0RsOXfZXyyZd
         m5bwmt1SOnQtKBSUjfK8ZfNvQE/gAytEN/PIhZbE5xC6YuSMojqfT212xfFCSPGdKCVd
         K4Rg==
X-Gm-Message-State: AB4q+uFmFmvR0W5qcS8UCl2WZg2junbg2dtphcZd9gn3J78dsrIVUXxn
	UVZ2/XZzm+GvkjUlHwysU2aKJCAwra792wzZ+RMufiB+j5dJkYeB5T9YY37R3VQYTMCF2NCCSHB
	fqa5jUuzAVc6H2tedUS/vcJk+AK4YBG4rgfulQbD7ALDmLwomVH0cSNMj50w=
X-Gm-Gg: AZFdTZd+3/HDAA6iOeSpkwXSDPCYoArPT+Z7CcGKPtjt2ssFyArRtFKPgA8tAxzOErC
	SjujLQrE3w9Eze7nk3bqOuPrME8IelTn5QlUjypFg+flejGIvPbi+N6z3LOX0023ssJRHaP7lMM
	wu7T1VqdyrL6a3SDaDLLl3xHBGRK3gRfZVTzbQpzaUf9da87pCmo/Tqnmm/BexTMBwGJi6W/rdc
	Pgx+hmd3GB6HOXPcY4XV0E6A7I2lqT9j6Mpk1zXDgK72BVErZKQt8b1QrmKCSPKFXtQM2l6RS9H
	MTAxtL+GJPepbvFtMrYvQC3dvFI8mcOr5FmGmKFPgmlCQHhL7MZQvoSp1UHEtkNDRfwygTbQd4u
	6IvbLUx8aLQSQSeUEGnf34iLs/D1Qdw7/KLLviPCAi2BC1f/uu3Exct/FVB7fmoP8iwIBeg==
X-Received: by 2002:a05:6214:4a93:b0:921:d702:f4ce with SMTP id
 6a1803df08f44-921e2463eacmr54563146d6.22.1796425688605; Fri, 04 Dec 2026
 15:08:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203191820.2576904-1-elsk@google.com> <sashiko-outbox-250519@kernel.org>
In-Reply-To: <sashiko-outbox-250519@kernel.org>
From: "Hong, Yifan" <elsk@google.com>
Date: Fri, 4 Dec 2026 15:07:32 -0800
X-Gm-Features: Aa3M54qwwrabrLh93w3pqHsMQOq-xceZTQ4xhof9xZ5dQEXs9uY4DUmBz6aK8OA
Message-ID: <CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com>
Subject: Re: [PATCH] kbuild: serialize scripts after scripts_unifdef
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Masahiro Yamada <masahiroy@kernel.org>, linux-kbuild@vger.kernel.org, 
	kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:18=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] kbuild: scripts and recursive scripts_unifdef still race on
>   ARCH=3Dum
> --
>
> commit 4bf37da0ae8b1fb30389763a88c140890a30608d
> Author: HONG Yifan <elsk@google.com>
>
> kbuild: serialize scripts after scripts_unifdef
>
> This commit adds scripts_unifdef as a prerequisite of scripts under
> CONFIG_HEADERS_INSTALL to serialize the two targets during parallel build=
s.
>
> > diff --git a/Makefile b/Makefile
> > index 5aac6f1b011e1..787e041b5d7e3 100644
> > --- a/Makefile
> > +++ b/Makefile
> > @@ -1518,6 +1518,7 @@ endif
> >
> >  ifdef CONFIG_HEADERS_INSTALL
> >  prepare: headers
> > +scripts: scripts_unifdef
> >  endif
> >
> >  PHONY +=3D scripts_gen_init_cpio
>
> [Severity: Medium]
> Can scripts still race with scripts_unifdef on ARCH=3Dum?

Short answer: yes.

>
> Adding scripts: scripts_unifdef orders scripts after the outer
> scripts_unifdef, but not after headers.  On ARCH=3Dum with
> CONFIG_HEADERS_INSTALL=3Dy, arch/um/Makefile defines HEADER_ARCH, so head=
ers
> spawns a recursive make headers that runs scripts_unifdef again:
>
> scripts                       headers
> $(MAKE) $(build)=3Dscripts      $(MAKE) ... SRCARCH=3D$(HEADER_ARCH) head=
ers
>                                 scripts_unifdef
>                                   $(MAKE) $(build)=3Dscripts scripts/unif=
def
>   cmd_and_fixdep writes         -include scripts/.*.cmd
>     scripts/.*.cmd                <-- missing separator
>
> Both $(build)=3Dscripts invocations include .cmd files for all existing
> hostprogs in scripts/ via scripts/Makefile.build, while cmd_and_fixdep
> writes them non-atomically via shell redirection.  The recursive
> scripts_unifdef can read a partial .cmd file and fail with missing separa=
tor.
>
> With CONFIG_WERROR=3Dy (such as ARCH=3Dum allmodconfig), the recursive he=
aders
> sub-make skips auto.conf and drops -Werror and -Wl,--fatal-warnings, so
> recursive scripts_unifdef also recompiles scripts/unifdef and rewrites
> scripts/.unifdef.cmd concurrently with scripts.
>
> Ordering scripts after headers under CONFIG_HEADERS_INSTALL would seriali=
ze
> both invocations.

Problems with ordering `scripts: headers`:

- It serializes `scripts` behind installing ~1,000 UAPI headers on all
  architectures when CONFIG_HEADERS_INSTALL=3Dy.
- Running `make scripts` standalone with CONFIG_HEADERS_INSTALL=3Dy would
  install UAPI headers.
- It leaves the redundant recursive `make headers` on ARCH=3Dum (and the
  CONFIG_WERROR `scripts/unifdef` recompile) unfixed.

IMHO a cleaner fix for ARCH=3Dum is to stop `headers` from recursing into
top-level `headers` when HEADER_ARCH is set, and invoke `$(hdr-inst)`
directly with `SRCARCH=3D$(or $(HEADER_ARCH),$(SRCARCH))` (since
arch/um/Makefile's `archheaders` already generates the HEADER_ARCH UAPI
headers).

I will send that as an independent patch targeting commit 268d191abc57
("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux"), and
keep this patch standalone for e949f4c2d6a3 for non-UM architectures.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203191820.25=
76904-1-elsk@google.com?part=3D1
