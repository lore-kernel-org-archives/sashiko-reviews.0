Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085325;
	b=lXXoOwu8em9lpNZ+F2IyPsr9e/H7Ndb6VRYTX/kqx8JUmVxeDVMVdUqg9xioV+eUzxWf
	 65QQCskcGmZ+PnjLedFTHnsMSZidxc3mVjJwzryroB6VhZFJrjjwMoyFMqow1yOzr4Eoz
	 N4nlNZzR5ce4SyLjydeOBv/iT77lZOws+Y9wLSYPU7N48xonbfk1B43x1C+j9HyHzvLqc
	 TNQoXr9MyIEGzZ69YtPNzrG2lij7S76zR77cz2qd/63fNk/U1d3jnvXOwB59P46Wu35G0
	 EDZHyMurgeytdV08+PHtnykfuFxOQqGQvZzQr137BmoIh+hUYZcequ9egutjHLQM+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085325;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NzDo5WR0b2EaxtKXTzGtVuAon1B9/q2VVP3mIFv9+Wk=;
	b=bXoPq2AsPAJNLc/svqI+pDRvfEOxRvAy5DHliuxZf8BBl5FknFPkcP3mHOXKdqK/aUMz
	 nHz398y75CgGyJy3uvVhrk6wsyyHDkRrT9FTLzfTgaTlJ9JkCz9YcGkKGK5Gr9qF7+HPx
	 wfNJLJcgbRzb5E69IoSL3aOW4NGw7C3YQhR9XeZwwjKFpOZJEK3Fd+WgsuGJTeSA0zt0f
	 DAAfN/xF5uTRJf2oY/fKv/6jfmFwXth5ukFkv/+4KRIKAtgFw+rAcPcpvYY3xEyH/XE01
	 EkIUv2ovXnsD6NE0LmFai/uL5u+uwddu2VFVWbh2ai7nhqMSMQG4A7BeZwSprq8kAvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4ZpN6yN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C22606A333
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 00:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4ZpN6yN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6C41F00926;
	Tue,  1 Dec 2026 00:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085325;
	bh=NzDo5WR0b2EaxtKXTzGtVuAon1B9/q2VVP3mIFv9+Wk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K4ZpN6yNEWjBgWdEdGqnIq+Ii5xWSqhtdNMjQSjn3YQ48KaKw8GIyutrcGCjVW08n
	 uRmbtnqaXWMxbSTRBRNWSs2N/O13ylk4KHffZeu7PGar2vU9Gb9gEahMh4jnKpb7TS
	 NJNDppJ3syap5gaUXPrZnWYTDUF7GbyKj+8M5dFYcndF13eB5sA2ncKEdNXxJrT/+l
	 uHFZXyznP2jLWwNg7htqdkbBZyT/41wO62wEr1iuRbbR/fowkF47AicnjLo5Ry+48H
	 D1PqDsakD+WetNGhOptAeAvCc2j/2MKdoZdopbOScVDrhBV/gyj6utdpUSsnCYjx/M
	 M22gvNzrnuNRA==
Date: Tue, 1 Dec 2026 08:15:03 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, kasan-dev@googlegroups.com,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/6] arm64: entry: Always inline helpers used by
 non-instrumentable paths
Message-ID: <aw4Rh3x1Orng0oW2@xhacker>
References: <20261109114500.20298-1-jszhang@kernel.org>
 <20261109114500.20298-3-jszhang@kernel.org>
 <sashiko-outbox-206977@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-206977@kernel.org>

On Tue, Nov 10, 2026 at 12:05:42PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: entry: missing __always_inline on !CONFIG_ARM64_SME stubs
>   in fpsimd.h
> --
> 
> commit ed5f3b4320afc347aa0402f3b75096047a676bff
> Author: Jisheng Zhang <jszhang@kernel.org>
> 
> arm64: entry: Always inline helpers used by non-instrumentable paths
> 
> This commit marks MTE, SME, CPU feature, and rescheduling helpers called
> from noinstr entry and exit paths as __always_inline, and updates the SME
> entry and exit helpers to use tif_test_bit(TIF_SME).
> 
> > diff --git a/arch/arm64/include/asm/fpsimd.h b/arch/arm64/include/asm/fpsimd.h
> > index a67d5774e6728..e7c881c1c1f79 100644
> > --- a/arch/arm64/include/asm/fpsimd.h
> > +++ b/arch/arm64/include/asm/fpsimd.h
> > @@ -749,17 +749,17 @@ void sme_enable_dvmsync(void);
> >  void sme_set_active(void);
> >  void sme_clear_active(void);
> >  
> > -static inline void sme_enter_from_user_mode(void)
> > +static __always_inline void sme_enter_from_user_mode(void)
> >  {
> >  	if (alternative_has_cap_unlikely(ARM64_WORKAROUND_4193714) &&
> > -	    test_thread_flag(TIF_SME))
> > +	    tif_test_bit(TIF_SME))
> >  		sme_clear_active();
> >  }
> >  
> > -static inline void sme_exit_to_user_mode(void)
> > +static __always_inline void sme_exit_to_user_mode(void)
> >  {
> >  	if (alternative_has_cap_unlikely(ARM64_WORKAROUND_4193714) &&
> > -	    test_thread_flag(TIF_SME))
> > +	    tif_test_bit(TIF_SME))
> >  		sme_set_active();
> >  }
> 
> [Severity: Low]
> Should the !CONFIG_ARM64_SME stubs for sme_enter_from_user_mode() and
> sme_exit_to_user_mode() in the #else branch below also use
> __always_inline, matching the !CONFIG_KASAN_HW_TAGS stubs updated in
> mte.h and mte-kasan.h?

Gentle ping? If maintainers prefer to fix this, kindly let me know,
though I don't this is an issue since the #else path is null code, every
compiler should inline it even with -Os

Thanks
