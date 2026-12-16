Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424286;
	b=DaJktDXfsoUvapZ5Ak6eC3ST2En4LYnIi1NO3WNIgyljAYNhb7W6bA2ah6YnwGXN7qbn
	 cRgyHt+zJI754um41exZZipcN8gUWxzhdhBaGXSym8XPMtEX29E1b5nhKiVZQZ02Y6Q2l
	 tQpI6gr8Wpv4La8AUA76/9kudQnfKAxWbKGkC9cU9xN8NtUWAyEKKHWX1FZf9Ix/szdeH
	 vmnKizkruTtdUWksNbcS5E3XPGzQsZ9SQU3GAKdQia7kI1PYV/nc9sfL0v/EBKDzXbgaH
	 TynTJ429f2gB7u5KXJKf7D3Ta7lN2bc0c2NtUI8dY2BtQu5GhIL1lF2JpYEkB8SVV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
	b=AfyYpVI8VvJbJhzI5WZdkpj6koLIIv5TWxu6Vgq6Q0kHXqmbLxz2m1oUpkquuu4xaH3z
	 khm93as5kKr7LbDSogcE50H72EUagKr2j3xibjPDjc6VD9OYceuVXXRoNnL7se+D6V5sO
	 Zh+9hKO3bZtnSppUopJur4f7Sy8eN0ffPMVeKGPhau1UIz1mgxqkz/fe/8GdqRuPk31Fc
	 iys/1S3CyFRoDD3jjTDd3q1N4PGXbJHMV3/jWntDuVYPsFsTH1rlUM/OW3onJ4xQGNWiS
	 K6Hp+Oh1V4cZH/pkfs5+JGFjXbLxfA78+4iCd5s2EHmNLoWqgwe7qlA1x7F+zYu+ovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnY25ZGT;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED3606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 12:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnY25ZGT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17149135e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 04:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424285; x=1798029085; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
        b=WnY25ZGTNLiQ/3s3u30fDHJZwhnri+newPwkEnXxhjdO5J8WLOItqbCeN5QB0mEeYl
         XdYn6f5imm++uTYFuEog/GmUl25s2vW2pbXpAM8R0XeYyvteO0Qp9HPvvUtD64YqS/CJ
         Z/Y0bIUiriJtQdiHU+dVqq2F+Q3RoEY+fUVIQZCnRT3NaF5/YoszmzVRulXF8V81us1Q
         AJmAiIcB62xYM3omEQgVHsnwyiV6xGRGDKtTfJGdgzLtH8KGmHxzSMLeEKiCdMtQbhzd
         mPRK0BYQZcbj4sGDV2yU4M/pwdOTg8gJnGpNWBpipWd2kicrmMoNY4Ntt4vN8KITjNE/
         FnQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424285; x=1798029085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
        b=CNDcSpkS6DOCmLt//3hGsY6GSyrmh6YtqrsMOBlohhUwkLZY705zzXj1xWyZBgZ6Bg
         kOzQ2nahxjDofyRhUhC7vvAGFMiRGkGfqSewrOuCggmizfhlbw/3SYQm7Y/VpYhGIONS
         kotc0G+6bjgDb/QD/jYe+AAop0AacI/+O0Wm8C/4iD4T8KaPlTYL3X1fQop6g4QF5xBw
         loW+EF8A1HMj9GnbKaZpZYe1eou6Wo6kYc73/JzwNG0KQ20D9N1bFMpz56vyWmtsQmxx
         m4Ru2wF9LVJsf0ocU9qu54MgoYWpQROLIYEqhHYMo583uBkb+ZkQpV6FHin5D2hZok41
         c0aw==
X-Gm-Message-State: AB4q+uGaITAC4kZtDKscMETmL9EIyn2Xb77mCF3iuaCm0FPDVBUE5Ofg
	WzWL+YJMVyV9wNEwRYeyB2S+PY4eOMFbJSOilXYwXlmM6t5xGHLoMp9ZWYOWHH/0
X-Gm-Gg: AZFdTZdoFtBk8rSjzuRD7tu/HEDPAz7rc4IctTi5yO1J7s6clAbvxuXPApOZXzWH410
	Bybh2BmqX4Fne/Ds0Bo1WOkOufBU86aK36dM6aParuYAdzpqI7GypEwBUjyrvjkN3v92ft2Ltm0
	obmi77qnGL70CtAoPJfH/R9J8TxXRmDvt3MaS5T5TGbrjnUaksWjm67EfRNoxBy56FEdubjs2Ar
	pT+Okph1q5/h5mamRJrzMiOAzdiQw9xVHQecNkZAgX6W0ZUjaqj4zMHdt/II+gc+BwsDfNSWn7d
	I1fOtaIiIgJOhjMbZzh+hO2e+jh13JniK6dnfN/0yPtXMieDYtyuTgSlic54wsZRZLPmnxZUlx4
	zxDOGXauvNhwMRgrCRqGn9qqCGTEsyKNSMMBBhGgHvZRly3nh+a8yxFNTMUlwe2rbCTtIHAAEfl
	nR+kVrhfie2VQGU2Yge6jf8O/5j4s3kgvRNwQIRbQN5Ee9w7pSt2marFokNMGTbMLw1VYUtOs/d
	s1N7vo8eIXB22r3OrZEVzDzsUvwW+XnF+zczo6wKrCThEGdDCpzdE2QqmDMzbLGttNIewQrfG1n
	ym4q6UxQft0nTioSTCrKfvw=
X-Received: by 2002:a05:600c:3492:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd93cb7110mr40684055e9.8.1797424284626;
        Wed, 16 Dec 2026 04:31:24 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm139737635e9.14.2026.12.16.04.31.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:31:24 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 13:31:23 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCHv2 bpf-next 5/6] selftests/bpf: Add section-relative
 address to bpftool btf dump test
Message-ID: <ayKEm1LBy-53g9ZK@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-6-jolsa@kernel.org>
 <sashiko-outbox-272924@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272924@kernel.org>

On Wed, Dec 16, 2026 at 11:47:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/bpf: mk_loc_btf() fails to build due to missing
>   libbpf API
> - [Medium] selftests/bpf: test_loc_dump() expects unimplemented bpftool
>   format
> - [Low] selftests/bpf: mk_loc_btf() uses named LOC_PARAM rejected by
>   kernel
> --
> 
> commit c1ce2f88040212a67814f9cb1a82b1047abd1d59
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> selftests/bpf: Add section-relative address to bpftool btf dump test
> 
> This commit adds a named BTF_KIND_LOC_PARAM representing a section-relative
> address to the bpftool BTF location dump selftest and updates the expected
> dump output for LOC_PARAM, LOC_PROTO, and LOCSEC.
> 
> > diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > index 3600e7eff992a..8ba540d18ce13 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > @@ -202,6 +202,10 @@ static struct btf *mk_legacy_arena_split_btf(void)
> >  
> >  static struct btf *mk_loc_btf(void)
> >  {
> > +	LIBBPF_OPTS(btf_loc_param_opts, data_opts,
> > +		.name = ".data",
> > +		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
> > +	);
> >  	struct btf *btf;
> >  
> >  	btf = btf__new_empty();
> 
> [Severity: Medium]
> Can bpftool_btf_dump.c compile at this commit without the libbpf API that
> defines struct btf_loc_param_opts and btf__add_loc_param_opts()?

patch 3 adds it

> 
> In tools/lib/bpf/btf.h and tools/lib/bpf/btf.c, only btf__add_loc_param()
> exists, and neither struct btf_loc_param_opts nor btf__add_loc_param_opts()
> is declared, implemented, or exported in libbpf.map.  Building BPF selftests
> at this commit fails to compile and link, breaking bisectability.
> 
> [ ... ]
> 
> > @@ -239,6 +244,11 @@ static struct btf *mk_loc_btf(void)
> >  			    BTF_LOC_PARAM_SIGNED);
> >  	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
> >  	btf__add_loc_param_value(btf, -0x20);
> > +	/* The address relative to the section, stored in the type name. */
> > +	btf__add_loc_param_opts(btf, 8, &data_opts);
> > +	btf__add_loc_param_value(btf, 0x40);
> > +	btf__add_loc_param_value(btf, 0);
> > +
> >  	btf__add_loc_proto(btf);
> 
> [Severity: Low]
> Does encoding a section name in BTF_KIND_LOC_PARAM.name_off match the
> current kernel BTF verifier and specification?
> 
> btf_loc_param_check_meta() in kernel/bpf/btf.c currently rejects any
> BTF_KIND_LOC_PARAM with a non-zero t->name_off with -EINVAL, and
> Documentation/bpf/btf.rst mandates name_off == 0.  This test encodes a BTF
> format that the kernel currently rejects.

patch 1 allows it and updates btf.rst

> 
> [ ... ]
> 
> > @@ -433,15 +445,17 @@ static void test_loc_dump(const char *btf_path)
> >  		"[7] LOC_PARAM '(anon)' size=8 flags=0x6 vlen=2 values='address 0x123456789abcdef0'\n"
> >  		"[8] LOC_PARAM '(anon)' size=8 flags=0x2 vlen=2 values='const 0xdeadbeeffeedface'\n"
> >  		"[9] LOC_PARAM '(anon)' size=8 flags=0x39 vlen=2 values='*(fbreg - 0x20)'\n"
> > -		"[10] LOC_PROTO '(anon)' vlen=6\n"
> > +		"[10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'\n"
> > +		"[11] LOC_PROTO '(anon)' vlen=7\n"
> >  		"\ttype_id=4 value='reg1'\n"
> >  		"\ttype_id=5 value='*(reg2 + 0x10)'\n"
> >  		"\ttype_id=6 value='fbreg - 0x10'\n"
> >  		"\ttype_id=7 value='address 0x123456789abcdef0'\n"
> >  		"\ttype_id=8 value='const 0xdeadbeeffeedface'\n"
> >  		"\ttype_id=9 value='*(fbreg - 0x20)'\n"
> > -		"[11] LOCSEC 'inline.text' vlen=1\n"
> > -		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)])' func_type_id=3 loc_proto_type_id=10 offset=64\n";
> > +		"\ttype_id=10 value='address .data+0x40'\n"
> > +		"[12] LOCSEC 'inline.text' vlen=1\n"
> > +		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3 loc_proto_type_id=11 offset=64\n";
> 
> [Severity: Medium]
> Will test_loc_dump() pass against the in-tree bpftool?
> 
> In tools/bpf/bpftool/btf.c, btf_loc_param_str() does not receive a struct
> btf pointer and never resolves t->name_off, so for BTF_LOC_PARAM_ADDR |
> BTF_LOC_PARAM_CONST it outputs "address 0x40" instead of
> "address .data+0x40".  Without the prerequisite bpftool formatting change,
> ASSERT_TEXT_EQ() fails on the LOC_PARAM, LOC_PROTO, and LOCSEC lines.

patch 4 adds the bpftool section output

jirka
