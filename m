Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408602;
	b=COxsRDhFjeHJJh88jLmefl8ft8Nx2rcrH5aQe4JHFsSDM4fx+kcIas3yg8sZ0vNFkphB
	 d5TRIQi145ymPbEMKO37gABehL4qK8tvtlLvxnrBNYmmtNSEaMFNpiJCL8tl01wBNsgyj
	 BpFLRI7iQaMBpobPsLGPm7KLnKE+5MXyf7PZUruv9OKQ4OMJqkI7clzuVLd43i7/nYQty
	 rHcVjaKlyeNfoxtl+YvXKjim//SgmP1/cOj4ShP6irGEdIzJ0yZ8bTUKCHm15oPv4k86y
	 GMf9BZ8MDEv0AJH3FKuJLNVZheFum3QAXZQGnUakDgY9kMmV6bTu2fWtc1bAlfKzVLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
	b=4tNopYrvlINebOWHnFEX+nmXFYYL9uo/e9nM2UmENt+FSZeG2Q1NjCoNlJj38plGg06R
	 U/Q7PE9DfSDJMjAdV0wyfMLotV0XuVHubNYG3xovAc3498EIi6SmgtjPIRvDOVUb2LP//
	 i7s/epapAVcV2oUATtTEwIgNxDhTL4EnJV1ZbDOTJvi1X/2aDseH+RNUUepO/FJw9uSg8
	 n3+TWiYNhvp+AdtIpu+DezhyQ5zCChUZEpcH2CaYB/qr4bPhimztqylOZXdd68t7t5lx/
	 a3hb90UhjNK0j8V+htWDrX6S/rnUGXznn20eScErRsHcaIS0iTWzBaBRxBsxu4cXAaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLUK+vI5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C94606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLUK+vI5
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so169941cf.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 00:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797408600; cv=none;
        d=google.com; s=arc-20260327;
        b=G4Ovd9JPNk7gbzb6lXLXnRjA4/5GV+lk3yCw4dHtU2TH+PEiAYRLc6+Lgk8oeldubj
         DWfjpmuTWXo5xq1VvfpP2pra1SUsfn8rCrkGNNwzsdH2TEsRA1sAdy2D7/Dd+wc+y24Y
         L4smcOlSsT8qfbYgRRnFj/E0gYDEy7mr3dINgqZrWO+0rCQIO+dpT8Z6a5Fa28QucKmt
         RFYdObqerXwRk7KQeeOXTX0ODAVc13PVF4KBrRMa7Xa6O3RwZlxObadKFm4NKEIZfjt8
         otRXX57MRUlePVhUbqmLIzRyb0y6UshlWivxAuT5BCY7igJEXS7vtCuysFr5QQZQQJjB
         iw+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        fh=5WRQmWey/eNyRfI5g/sWfeAyOoN5rwo1UMEZgJHZ3hQ=;
        b=bAfUTQ8tRqJeoDgxz/MzmC+JD95BJb0Q5BMAzrq5NIJR00UGyIqBtJuq+HZIuWmYes
         jUffqcfJE3NPwoWEdE89YDaPmVSiPAauPDD4yhCS1932fp9w025OtrhYvU27BN8Nbo56
         Uj6FP29BGlh1dQqp5RQ19AYSNj5OvZrLJg4sEuk9umWUBWkjaa/5gy/NAaqczKrD1KWP
         rA5XF9e+gg3flzE1dXHFXWFmVC1iSPI6lgjaTu5MsUErzKmP06ZANwajy8u1WMEHtSWw
         vd6jlXx3/H4HVuVNeGAaGlq7K5pX0nQmfXsnIDPXQH5iWnjeYt4Cf+i99AblLjWQZ9cc
         Rrfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797408600; x=1798013400; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        b=bLUK+vI5UIDZfDtLrjR6Kv0nBEk2Wud6tD42BSx3e58P9LsFqbtQauM6fXVOZbfvQz
         ZiDJ9bfFFwYTiGDaljfNhqLZdhAdHA6lFI7d+ACC0fwUY6g2J6ZKxzGFe2hso3snz/pm
         keEd2yew2QmcXC9EpGLy6Pb0Shg0lQTCCRwHGSqYcESzsduERyMO35FbMU0AaApsHbxE
         ud/uJIbrno6J49pW7WJe2si3EOK9Wv+pHTYdneK7zM64KuTHaq3XMMHqY6n/YGh0l4HZ
         9xB+IwbmwSwxAkuV21HquIh0LDdHAAVASaxjH/QXAaNblKDBNT6sma4hGYQjvoGZJkDQ
         zdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408600; x=1798013400;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        b=TBDrBOmkq8x+ugLrPtesb/t6po6OYPkRc/uJVxyK6lAcUuVWHpQ1VALmjWvgQcATSB
         aL5XHy+XlmhFYo4kcVkIXiEK4FWe5qSOoxeQ0ufbH3hJefV4qWUn4YEr7nKFyESviCfj
         Bz9U88sE1d6XO/CHwXnspo6+swlj6GtnaQo7nEPhuxnCq3vV/9LevVs9BehbLohPZjfR
         wiDTrrlzw+zARJJ5WG0qAhxk06/Zzye6dsYf+27wxNww80uFeOVOUvi0yVPQQZ9Tcrjq
         kh+TWuviUo67FPTl9OK+cDqt0TTGcMlvflPyUvnZcZua1L5zCAHLYiri5SKT+hEUinwf
         rl8Q==
X-Gm-Message-State: AB4q+uFhHOos4ww/3DZddeaw347Tvj6qjQT5Ce5Z3OdK9SveiFyoj9ay
	u12t391SVC9tMieuVTm5dXKMz0NE43gvpQ97BixopD6l5c5GB+agAkP7jkVmyscwVAgYKj6uGX9
	oRdRdBVt0X5UA7Qe4qsH9V4xdwTbf5vGVu5a/tl1J
X-Gm-Gg: AZFdTZc3sVD46wa7dtWUq04pQ5MqV3NYYu++1pOxgodSq06MWXa/5fYmIoaI85lflXf
	p7EhtSFrAmcKrGDjjFr1chOFXRLIv6bz//i6QN7c4K2cld47xiDdYQ/Iie+is4ibuPpmNNIlMM+
	SUa+VoadaThiinOC0ULVhSoSsnJaCWQ0ks0qL1jWQFYYafl2gyxlwJCfByU2pNraFYlUST+x6Ug
	VACfHYfULlYZkytWqm+pcHEH7smWmIOVZdceSg7y/7f/xz8mHXF7y01c+12uTkUwAgbdNIJ3hAI
	cXHOWVXZy8cQrYZEuA7pOybDwsu8bDaUUFZtUgy5vY30+CDu10e66rHny8v75k6V3GqaZuWxDuP
	+y78f5oxj/P6bw15vqYY1lBEENkK4j/VlWxxr1jtyEfzzAWpyUG4P6lRVfsGVG0hlWbO2XpDmIm
	9FAUAk
X-Received: by 2002:a05:622a:6d02:20b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5603d7d74d2mr8834761cf.8.1797408600077; Wed, 16 Dec 2026
 00:10:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com> <20261216055313.281856-12-irogers@google.com>
 <sashiko-outbox-272356@kernel.org> <ayJGEuN2NDvVMWUO@google.com>
In-Reply-To: <ayJGEuN2NDvVMWUO@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 00:09:48 -0800
X-Gm-Features: Aa3M54rzEhhoxfGOMZK8rUT4EIHuNRjlrKzNbmgB0E6XvwMVi6bc0ugBfgEMA3E
Message-ID: <CAP-5=fWXy4Xi-GmFQJ03-jiDhrJcFrriQetwLXFFNfw8cdLc1Q@mail.gmail.com>
Subject: Re: [PATCH v14 11/24] perf config: Add core.lazy-load-symbols config
 and CLI options
To: Namhyung Kim <namhyung@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:04=E2=80=AFAM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> On Wed, Dec 16, 2026 at 07:10:16AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] perf bench: unreachable lazy_load_symbols restore in
> >   bench_symbols()
> > --
> >
> > commit 36965c61691284292f8b7443b8370ed60c64e835
> > Author: Ian Rogers <irogers@google.com>
> >
> > perf config: Add core.lazy-load-symbols config and CLI options
> >
> > This commit adds the core.lazy-load-symbols configuration option and ex=
poses
> > --[no-]lazy-load-symbols on several perf subcommands and the internals/=
symbols
> > benchmark.
> >
> > > diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
> > > index c5043fc081982..0dcdd09762117 100644
> > > --- a/tools/perf/bench/symbols.c
> > > +++ b/tools/perf/bench/symbols.c
> >
> > [ ... ]
> >
> > > @@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
> > >     char exe_buf[PATH_MAX];
> > >     const char *path;
> > >     bool orig_demangle;
> > > +   bool orig_lazy =3D symbol_conf.lazy_load_symbols;
> > >     bool skipped =3D false;
> > >     int err;
> > >
> > >     argc =3D parse_options(argc, argv, options, bench_usage, 0);
> > >     if (argc) {
> > >             usage_with_options(bench_usage, options);
> > > +           symbol_conf.lazy_load_symbols =3D orig_lazy;
> > >             exit(EXIT_FAILURE);
> > >     }
> >
> > [Severity: Low]
> > Is the restore of symbol_conf.lazy_load_symbols after usage_with_option=
s()
> > unreachable?  usage_with_options() is declared __noreturn in
> > tools/lib/subcmd/parse-options.h and terminates the process directly, s=
o
> > this assignment can never execute.
>
> Ok, I can delete it while processing the series.
>
> Ian, I think it's ready up to this patch and the later would conflict
> with my changes.  I plan to merge 1-11 first and rebase my series on
> top.  I'll drop the first 4 of the v13 from the tmp branch.

Sgtm. I can rebase the shrinking changes afterwards.

Thanks,
Ian

> Thanks,
> Namhyung
>
