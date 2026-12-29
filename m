Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574108;
	b=iYGr6X6SQZrDjxWV5+qrrBHVXGg8ZZ+yoPOceNbxeIFuMMv1IOr+cXGsX5GVFsUuN2xN
	 56YbnrXMk6ON8/b8JBI/hYvAc1YJnOuvAc9yklPz/lhH8Tyc2OICp0M7K9WkuopoSoWYM
	 1YSRo3PfY6JmAJMe1DkdsFpWy2EjX7BmjDYO6VWHFYNp0gou7hYwOQiaXFhEHyHJTqshi
	 KuETZexBlT9lL5beTWrKG/pO1Q9QcMgnjloYg/t59aCMbPQK+Bw2djJOEKPJDrXL8emWZ
	 gE40PntKBrBXxhf4VeYaq5aA9mh7ebouE0cVRDw3tahe30EHoBdXphnyZGGuo88Tnrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574108;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nhqm91jCidwQ2u4WhwNzttdZX/s1rJlFc5p4wBfQsWE=;
	b=kmhFHyAeybsAmSqqKHC7P/LIJJLK5ysCfofmG17KV3r8FGOyueAUR05x1Haup+KKARXK
	 sw+/xexNWv6tqJIDkG/UxqHE3WcXeBRMlOmcQfCBtG6DQVJtfXfooplhLtHddigHGMN7p
	 a+3XBWafIHQftQSzmdwBWON7CbJWuoDGr+UH2dyY3Z2YqHV4PVufgaWOUAbQgbiEe87dU
	 iyhA6LU7ofm2nEajztumFCRHHw2NJDx0QCU9/QnJQoUAIM4cDlfZ3JLHNeHP3RyyT52OR
	 fz4AVjALe4Oz+y5opLYoAd913r2Eh8GdKy/vv7U3jqGR31gIOgmTy/OAuFOjv5arS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6n0AWfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5724C606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6n0AWfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1D91F000D9
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574108;
	bh=Nhqm91jCidwQ2u4WhwNzttdZX/s1rJlFc5p4wBfQsWE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A6n0AWfhe++yoS0icb7pNuPrnzfEKPUHyKt0PnSrRVKxnpaN3lm66POKSK91EsXNp
	 s6E2uWg1vyT5fURqvEC0wPuVKzqMfOwuH0E5AeoFJKy4BlYPCu3AstfIP+RV2Xeq3K
	 He96Ctn41nKBkwIlnfSiIhWNDirTsgUM+DcNVWgOciPLI52lX0UMNVuCCQaVhaBdzp
	 SaXQcMaFXjJfUwKYJ1FnOYhAZ/mPQEHKcixTYDO6ITp5X/DcgMyYdpXCD/SK6LOSBb
	 6CryEGnT63GlFgkWM5pqmt84koXTBDfgRrwy2qeFOr6S60LbujP9UxchKYcd9XMGVj
	 gbdUXHnI6JXHA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c567aacc198so948627766b.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:55:07 -0800 (PST)
X-Gm-Message-State: AB4q+uHIqDqczg8BVm1ntjHWcdPmpALFjbMidvKsOgItjry4DeAp3sYg
	gO+GKBdduciG5e5fxbeEFgyZrNQkr5qvrquH1GP+Jhk2vbpECulzFrpkZH1Tb6rJL6BA7kNr+Sc
	SOveHPFckoERfpsy2STJo3ZwPriOg+9A=
X-Received: by 2002:a17:907:3f10:b0:c48:9228:bdcb with SMTP id
 a640c23a62f3a-c59ea5d8943mr1663238366b.3.1798574106916; Tue, 29 Dec 2026
 11:55:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229191644.694646-1-yosry@kernel.org> <20261229191644.694646-14-yosry@kernel.org>
 <sashiko-outbox-292003@kernel.org>
In-Reply-To: <sashiko-outbox-292003@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 11:54:54 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNAQznvgS=_Yw1R0qs7uBQVqxwJy7eu6juUUYeBa062TQ@mail.gmail.com>
X-Gm-Features: Aa3M54p9vfHmRf7s47RkQyJ5COsBsN5M6XhKU-Q8cjNyLd_Kvcc8twuJacuvC4g
Message-ID: <CAO9r8zNAQznvgS=_Yw1R0qs7uBQVqxwJy7eu6juUUYeBa062TQ@mail.gmail.com>
Subject: Re: [PATCH 13/28] KVM: selftests: Add a test for counting
 instructions retired across VM-Exits
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

 > > diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
> > new file mode 100644
> > index 0000000000000..f183e556f66ca
> > --- /dev/null
> > +++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
>
> [ ... ]
>
> > +static void guest_assert_insns_retired(u32 pmc_msr, u64 expected,
> > +                                    const char *insn)
> > +{
> > +     u64 count = rdmsr(pmc_msr);
> > +
> > +     /* Relax precise count check on CPUs that may overcount instructions. */
> > +     if (this_pmu_has_errata(INSTRUCTIONS_RETIRED_OVERCOUNT))
> > +             __GUEST_ASSERT(count >= expected,
> > +                            "%s (MSR 0x%x): expected >= %lu instructions, got %lu",
> > +                            insn, pmc_msr, expected, count);
> > +     else
> > +             __GUEST_ASSERT(count == expected,
> > +                            "%s (MSR 0x%x): expected %lu instructions, got %lu",
> > +                            insn, pmc_msr, expected, count);
> > +}
>
> [Severity: Low]
> Does omitting an upper bound when INSTRUCTIONS_RETIRED_OVERCOUNT is set
> prevent this test from catching double-counted emulated instructions on AMD?
>
> amd_init_pmu() sets INSTRUCTIONS_RETIRED_OVERCOUNT on all AMD Family 17h+
> and Hygon CPUs, covering every AMD-compatible CPU that passes TEST_REQUIRE().
> With only count >= expected, a regression that double-counts emulated CPUID,
> INVD, or OUT instructions passes silently on all AMD hosts.
>
> Unlike Intel Atom errata CPUs that can overcount on every VM-Exit/VM-Entry,
> AMD Zen overcounting is sporadic, so an AMD-specific upper bound (such as
> count < expected + NUM_LOOPS, similar to assert_pmc_counts() in
> svm_pmu_host_guest_test.c) would still catch double-counting.

IIUC this would require using a separate errata for AMD's overcount
(e.g. INSTRUCTIONS_RETIRED_OVERCOUNT_RARE), which is doable (and my
LLM suggested), but I am not sure if it's worth the complexity.
