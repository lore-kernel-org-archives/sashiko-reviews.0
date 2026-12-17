Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538247;
	b=P1AVYe6BCcJanahdK8phh+NYYGF7lcYsPFiagzJDEd1ObShijUjIhs7mNV5Wx1ny6aiR
	 EhoxJOdrgpPG88i85FX4h+7JtuCbNJqIO1zhEx4MKCCUrxduIgbV6tgssNpeunud+RAdl
	 Gw7WurL91h/P8ig5qBZ1slykHFIBVTNo4ltQ92cUboi2NMD0065XCkh+3VIo5xaggq5Jb
	 uuaXK89szAU6egXZRW0eER9cZAgaQ2hzyvdFnTdCIsCt90PYLvK89fd6X2mYV8r622kVQ
	 pEaGw2fFVjP3i+TiZb9FQJVvCHgX4GPXW806mbhbT3dtl2eThrYZLjZWRkZg13qBCRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
	b=L6YLumrM5mO7WT/nN61MCC03PBbrsg3e95qJn2GHnPXT2O/Yy120yW8iMS4If98H+8CU
	 JNOu2mbPAUk3GJsvld0byZOAnhiYUjn1T6pqF2LNScC/PgKdzsNdQopR3OFZUdZX+7/Lz
	 FtoucVGyupDmaHe9WV6UXzxcI8lqe/8wNk+rPafVOKLJ9MdM1Z3txm/TkCmriDx+lMOuk
	 bePHUZN1ynWFyS159luG9kj/PYPrvvYEL9jPSLGBvxk+THwZECiy03nZZNEuDy3LJmU9U
	 SaS9tPLgpt+3wnvV7GKvTviubtycFH3eb2z3BtmPbhSqiLMhLSPuZYLrv5DLGJ43s6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWyJ89Cx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574CA606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 20:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWyJ89Cx
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so944002e87.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:10:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797538245; cv=none;
        d=google.com; s=arc-20260327;
        b=gGIcBLSyI5itATyE3vmcXTIXcEVGXAj9YIDQ8KySHPgmbVD8P85gk0y519CO1pp9bq
         Z7+Jv8M1W9yAxQYPizQSKyZcKMV8b32tCwt/nSmIzFefsAR6n0HaL4pRa5kMb2ze9c6b
         DBwCBLXnUG2IaKBqqVa5pIOIf1mGO4yKN4sI/oBdraqvJx4AQxjny0lNuY5SnLscsTAD
         XH5L/i0c6LhEAw6wudZU4EOAjGQz/BpFo7ku37gsMUKrl9AAkULU0XzPE8z2Mw9sHgWM
         bEmHnXCWFVNbVFRON0bg0sfKaMvY2BvG+iqk6bCjjLpQoqIz6QWePEwUrlxaem3VeVNH
         r4hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        fh=lREKCon0M+dDDn6DAuNj1KIcXWYYTatyh/xvZzeuBFk=;
        b=FyOj9EUCbN0Dc6LOg+pcZ2T1SXk3FyIn1gV6zRTfMkLTS7fiUVsryYPScHhBwB3FwZ
         jCQREaAaWM4UtZ+/9Cw2VyjfsDcxr1STxiQBLRbE9ac8BovEeN/fXEi7vuayn/voWv1Q
         FB7ASnDh1kQ1J0B9CJWFiZzrrFPd7BXtNSEIdNAsBU/VzUbTFjqh9jvGta2MRK1ar92O
         u2i8Px66jB3U9TItUxYIUIce812C8oATyugqkIZ91/+zbcjm+diNRZAPZxqVs//VDv3e
         /A1wq6Qsn5VSwpo7wFiuEL7Amtu3rhs+w09HxpNwhzba//v4aOz+3hqy0QQ/OklJFuKB
         wXAQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538245; x=1798143045; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=mWyJ89CxmK4qLFYDXN8EG24aTd8JjuWmyny5VC/5sp0Vc7V2ndfLcAW4yzXaOOtRVb
         Rk7BzS7wjiB0FtHDm4v5/BqA+CCHuDVQ03vVE2BmEgy5tbzTcPiC2xYaoFHPHFMG+ULU
         r2N0Vb7dJPyh3QTSm9ZI6uxjo2USj2dwx1MVVoIC7C70im2mPbDDBhUnt6CoNgM+4O3c
         LFdjkKqSznmnPBP1C6oRIb4imiWt22LdzWd3CyFEuLZ/Y/nilt9Ra6Kat34PnMNCaLIu
         5v0z3zoeTyGC8d3ZDt64mPUbgQoR2xXq7f2QjMZroeTwYoRCz7jNjwGuioPM8NUiizn7
         e3lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538245; x=1798143045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=eRgdhdqOtrSVUTodwGCNYwL9JIIz+77yxydSYIlSlBQWjk0aTid/iRVsLoviyZSCey
         UlGhGx+xJhmuYhljSJqJhqcEheO0cCRTFshcAJdQou8l+sFqsFyLp1TUmdAijivEg/sU
         nAHGD1n9YLXvPGHUF1r724zpeBkPkwWQK9egEWLaPHv+07yF5UsflJRsJ/noZ7/y/+l7
         DeA+zKZ/XzFM0OJFrZAz2YATlrobJflPYTq+a/2rPf2bwS2i1BiZnM7K6EQ90R6htjSL
         JOpd+k61vEV+fezrY4LtUPFGXyWw+ap4eW5d8d2M2gvLka71MeE3BTy3S+KFq1UrC4GQ
         uzsQ==
X-Gm-Message-State: AB4q+uGQhOBauXhyjZBOiCL3jv9tQx2NNyfRcdGBxwHYmZN9LydGbYFD
	R4kci/W/C+uxKBztnvFYBADFwSW6GKuExbYPSPN/1tqBJjtoeOaRlqfa8sAMZvA8KiasMkFLeH+
	YcjQDhDOltQz7WBqytRulPXR9A0pGYEJesUb1
X-Gm-Gg: AZFdTZe4llA900E3rqLf2wT3aTvumGqAYVv5iYh+MSi3dI1DZB4kNtiubQngYiAmQ8I
	vXJGtORgkS2fI2v7QF4MvFS03qeVP36xnOOy1P5rRrysmdn7+AB7mmash/PAKFE/4gw02rCNMYQ
	FxNzZq/v4TsnHRjlyAMbqqqus5rEEdk66LR3VFVT17GRQQeos7Tuu4JdG4dQ1aKRG2Qf8xzp4c2
	+jhabm5wLznllfnwt4mky4NOMuNSZo4CxVTLlZGkKsa4H9iYCAKj7954aYTT76+W/7hEyaQKdJ5
	v+PTIDIwSRipXPfH58uPYFUYKFjTn406BGVJvDC8yqd8GfOVMgvd+TEAkpR2z0Elnb9il8iqZLr
	6NSjT2NVh+IfduUEKJVhv7NA/AGzzSh/hjgmba3Rao81hlIJVsHEeyGvBI40QxMPF2MyNinxu5P
	48stMj7YH+XDLCuIMNGJEAxZCHk4VHNkUYDiCf7rrbAKiljC9dIi5nZkEGusT9zQzdiTR2cMG9o
	kIBiqNNvDdBAkTtSJCa1JADfURe8V82+pKOHGXmALCJYfViuhBh28cIQgkj0nEK1L0gjcYjD0h+
	Ig==
X-Received: by 2002:a05:6512:6191:b0:5be:3c86:f24a with SMTP id
 2adb3069b0e04-5c55af19dbamr891421e87.53.1797538245261; Thu, 17 Dec 2026
 12:10:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com> <sashiko-outbox-276051@kernel.org>
In-Reply-To: <sashiko-outbox-276051@kernel.org>
From: Shanay Soni <shanaysoni12@gmail.com>
Date: Fri, 18 Dec 2026 01:40:26 +0530
X-Gm-Features: Aa3M54o87lZG2Cw3P22yfrqoWDqaSCXd0egMuo-_7-QXQTYtVlxSimTd_K4tW8k
Message-ID: <CAGzeZ4agYPm2uZL2EVbZxVUknb4oMn6=MWbHnqXdfxKz7HBVvQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Don't prefetch gPTEs that would create
 RWX=0 shadow EPT SPTEs
To: sashiko-reviews@lists.linux.dev, seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 00:57, sashiko-bot@kernel.org wrote:
> - [Low] KVM: x86/mmu: RWX=0 prefetch check always false on CONFIG_X86_32
> - [Low] KVM: x86/mmu: ignored EPT bit 10 bypasses RWX=0 prefetch check
> without MBEC

Thanks for the review. Both points are correct, but they apply equally
to the two existing users of the same expression, FNAME(sync_spte)() and
the WARN in make_spte():

  if ((pte_access | shadow_present_mask) == SHADOW_NONPRESENT_VALUE)

This patch deliberately mirrors what sync_spte() already does.

On 32-bit hosts, SHADOW_NONPRESENT_VALUE is 0 while the EPT
shadow_present_mask is VMX_EPT_SUPPRESS_VE_BIT, so the comparison can
never be true. That holds for sync_spte() and the WARN as well.

On bit 10, FNAME(gpte_access)() sets ACC_USER_EXEC_MASK from bit 10 even
when MBEC is disabled. So an R+XU non-leaf entry over an X+XU leaf
gives pte_access == ACC_USER_EXEC_MASK: the new check is skipped and the
WARN doesn't fire, but the SPTE is still not present from the CPU's
perspective.

I can send a v2 that adds a helper testing for "no hardware permission
bits", which takes MBEC into account and doesn't depend on
SHADOW_NONPRESENT_VALUE, and uses it in prefetch_gpte(), sync_spte() and
make_spte(). Sean, Paolo, would you prefer that, or keep this patch
minimal and do the helper as a follow-up?

Thanks,
Shanay
