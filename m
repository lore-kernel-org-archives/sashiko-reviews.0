Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574146;
	b=Fvyvq79E6l53Y+Vr4VirqvkhXjzfg6gB3NVBeTcjsXR3jSpwfWRYRJTKV9GATTzR7rUv
	 nln86LJeWo1BbOrF3mubNcKiq0No9rWVDv2V6/GpCFXb8uKsJKxOChjEY9XEWTk+pLMjG
	 6ROicl1GzCVyDwEV1xiPW4ZQL0jvuyKaETWf3p2lHQQ2IrfQM8Q6reAI5ktH0wonaG0yt
	 ydP6S613biowMIAIRBZtYhv0jUPAB1xdWS8TGO8Au2AHzvias/AmEP+Hv2CPKJm/JzdE7
	 WZAbARQ8Y+O60Xyi688/KbRWDaXLfaAxZw/ln7Q6qKhFbjeybnewPZ0o39c5SnpFiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574146;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CvArNH2uCssNQKYK0QOAEuhkXJ8O+867LB4zhHQCT3k=;
	b=GKJ6DavdYx1KAjlpV6ojbvS5tFpVUySDfDCk6B2PWauMIsTu794zjcXtf9b+1EQ1H2+U
	 u5qkth77168jbZaqhqT3g5Gbg8t4g2SNPDy8M6bRz5v/017krtxs6oyDBDsnrIxGU0yej
	 OGYq2o9Hk5G/WQQ9VGxsYgwt3dB4B3yQ2HOFDyEz6woukBq0XdFRyI8mnxB9f4B1JOoF4
	 n/KncIqTdYp165WGqPZnwJ/j8r4freIsu4Hvx4mDPNsLG9MF7c3nw0D2bn1x1xHtrOL5f
	 hAamHMffD4o/VQwr353vUyHBdKJvT+5WOPKKoSddJtlQDanwrIhDb3OeQ/Hq33pLzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJCvzin0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2138C606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJCvzin0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0AF1F000D9
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574145;
	bh=CvArNH2uCssNQKYK0QOAEuhkXJ8O+867LB4zhHQCT3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fJCvzin0adYHBF6Vs+3vrnoIIYTrx6PmWLDsviKR4F78hzxWdd8ipqgf8Lb4P7naf
	 CGaKvsPIE/Yjpv0FIliAiQ1sblykDzw1DJQnU3TB2p63V0hmOVJIpMcgt+ocyzjtXj
	 Ekb5tCEddXwkNYgYeASkYGiRFeuQC4sHorcxmWtZlchVc9HNMda4cAs/vv9aVli1cd
	 rMz/4OLeUI9IZ+dRP/u5E2wp62CTwOzjSNVAB89IKyTvM/xNBkmUhpHl7w1YoIpA3G
	 vW+s8KhTdp5sQ9s1jfKs/9kZOoK2AGdhKeexF7hixz3Bu+e16WT9BDUMv/k0ig0PYM
	 QJKbUQudka6DQ==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso10791546a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:55:45 -0800 (PST)
X-Gm-Message-State: AB4q+uEV1+XUoxgjD2nhH9yJ+rEN0pmJG3CpkNEqTZO6Os+e3891fPfQ
	daT8BjNwNj1yXPDVSBi734yL2+2pjyZH+SSFsdCm/buoTLF8fUa7RSR2QZCsWONtiMHQdd5iEwe
	a1lExw5Hp/RXyjQIZo4TnaHdfjQ89yLQ=
X-Received: by 2002:a17:906:630c:b0:c42:4557:4532 with SMTP id
 a640c23a62f3a-c59e126d17amr1539490266b.5.1798574144604; Tue, 29 Dec 2026
 11:55:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229191644.694646-1-yosry@kernel.org> <20261229191644.694646-22-yosry@kernel.org>
 <sashiko-outbox-292002@kernel.org>
In-Reply-To: <sashiko-outbox-292002@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 11:55:32 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOdmtyC_H0GtrqNgPFpWe-nsiw+gHsLQUmB+hpDSConEA@mail.gmail.com>
X-Gm-Features: Aa3M54psQWrLfot2yIWrWLauIvu7Vd_yYWHrQsIhA_odrxMoojxCkvOkju_5Vl0
Message-ID: <CAO9r8zOdmtyC_H0GtrqNgPFpWe-nsiw+gHsLQUmB+hpDSConEA@mail.gmail.com>
Subject: Re: [PATCH 21/28] KVM: selftests: Verify userspace writes to reserved
 GLOBAL_CTRL bits
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:27=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: selftests: silent skip of test_global_ctrl_rsvd_bits() with
>   1 GP counter
> --
>
> commit 228535fc9d67c427452bb6321a84de49079e9927
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: selftests: Verify userspace writes to reserved GLOBAL_CTRL bits
>
> This commit adds a subtest in pmu_state_test to verify that userspace wri=
tes
> to reserved bits in the PMU global control MSR are rejected on Intel and
> ignored on AMD by hiding one host GP counter from the vCPU.
>
> > diff --git a/tools/testing/selftests/kvm/x86/pmu_state_test.c b/tools/t=
esting/selftests/kvm/x86/pmu_state_test.c
> > index 921e04553fe7e..a7e6882b854c0 100644
> > --- a/tools/testing/selftests/kvm/x86/pmu_state_test.c
> > +++ b/tools/testing/selftests/kvm/x86/pmu_state_test.c
>
> [ ... ]
>
> > @@ -184,5 +208,9 @@ int main(int argc, char *argv[])
> >       if (kvm_cpu_has(X86_FEATURE_PDCM))
> >               test_live_pmu_state(true);
> >
> > +     nr_host_gp_counters =3D kvm_pmu_nr_gp_counters();
> > +     if (nr_host_gp_counters > 1)
> > +             test_global_ctrl_rsvd_bits(nr_host_gp_counters - 1);
>
> [Severity: Low]
> Does this silently skip test_global_ctrl_rsvd_bits() when the host has on=
ly
> one GP counter?
>
> main() requires kvm_pmu_nr_gp_counters() >=3D 1, and Intel allows a singl=
e GP
> counter (intel_pmu_ops.MIN_NR_GP_COUNTERS is 1), so nr_host_gp_counters =
=3D=3D 1
> omits the subtest without logging a skip reason.
>
> test_global_ctrl_rsvd_bits() never runs the vCPU, and setting nr_gp_count=
ers
> to 0 on Intel PMU v2+ keeps MSR_CORE_PERF_GLOBAL_CTRL valid with bit 0
> reserved in intel_pmu_refresh().  Dropping the nr_host_gp_counters > 1 gu=
ard
> covers this case, or an explicit skip reason can be logged instead.

Realistically I don't think the test will be run with a single GP, but
I can drop the check if it's indeed useless.
