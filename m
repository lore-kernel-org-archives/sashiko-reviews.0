Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645652;
	b=MYYJF2T5Uv9I9r5ZFmS1Jt7b04BfzG/A47Bn/ZWJ2jn1DO5D6Md8QGyjYW+Ohkopkzcf
	 LGPBuILIWFWzl12zz4NccJrUTs63ig+MhcJimj+Js6X7e8cmvKSrNhtg1Fuc4of6lMoN0
	 InDiuMDolns7l3L/mYiZkT2XdjRxvZU/d4UCvrzknwa5OBnoxOT62mXHinYg1zz/3+Mpi
	 IVBkpiJo57zkqC04V7e9CQDxUW5a3ntyIwyeqrj2lCNQwTZWTgd3qulnoHryBHP8JWqwM
	 8hhI6OvLZrLqhZc3BYJK6YpLLk+hJUU5SMMQ2quSsFGJcJW8cysJcx7VhKSyCxIOCOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
	b=JWevfRZr5NSpkA6m+rkIIQVxtVyqgpKGM6D3XY6j4lEGmNEVSjn5jwxqg2KNgBo7vHZW
	 fpE1lTiB3cPEeryiV8x0Vf0mEIhxMGzk1TTBGxRewBTiVOWXwT+VHNY2Wjq1cSfmF+Tpt
	 kWS59ImYO5yf9hRNBJ/Al3QoVrkVMK2kMIBr0q38wdQLpM2jS4iqUuvNiZ7e0ED0TGT8g
	 iAaZiv0GFsYPZc7BJX8cpKrP0czksedWBUwxcKu2Qx4/QaQTegjEGAnCL2vaYXmjr81s5
	 MyIEMDqI3SManC9FNEn+Rk+fGwydEf/Y6JQHgLhdcwR4lXjHSMc/dYJEefymE8d394Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZszPEMO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209D9606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 15:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209D9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZszPEMO
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f6f6b224so67156287b3.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 07:47:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645651; cv=none;
        d=google.com; s=arc-20260327;
        b=cePT6ZskCbdXnJUssj1IzTvsNmkfNJafW8p3g2gbAd71ORygMMYhzZPdpUKu916bLm
         1EdpXMupWRyDzMsP1yR0Jg466pRKks6mH+UP/kDgqbPaqBcVlHovDK7uA8u4mLQka6Qq
         a2CWYje8ypXCTRtOTTif+7VeQ+mhVGmB7SALkXuv58E9cuNbBJG4JbIT1Vn1q7Qd6oh1
         4vIFEXT5DVnP95WqYlxtBxur8pPHeECAHCE2XrTRT0K02Nmge7PFqtXMKqMLiW6D17+T
         AbzJ828gYAa/xwd+NRlxG5A73OQxz6pYEc0ENxtg9vG46W0TTVvCQO/9vsdZAjCj6/FO
         gUjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=CaHID7g8g6OHK/1mWKGgV/ckcaVj8/CyI2CBM4eLAKIwjxC0VG8CaC5TcZ/TDuPGNo
         bypvsPCmtEllOg5DZX1enXRo/tQobAvr8QAzkzJ+VYLWuaAHQMkSf6CocEzn2aTlGMQ0
         m3L13Ajat3qrCVuQ4f+uTN9sui6QeG4VLVh2lrynlIgC3HUi+o7P0BgJqlyUPLxpMNqt
         Jucszobf1ncov5ogWQIcNWWQFzSzRA6xcuFHFpLacvjTicC09yspT4bPsYRb3dy8A/A2
         LE4r3W/bu/N+8urog2gA9j2/mu4Iuf1d+3n8zv7g7gjyLTW/29zLHWJvL3F7S64rhM5q
         +RDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645651; x=1799250451; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        b=bZszPEMOY1Adx4QHUlLVDkDeG+8jDUonfxt3qdlc51ucsS46q8OwriCxM2L05kPyMW
         XzPkoOzaWcOLzzseP4fiEqnMlGmu3GdfN+ZE1qVnrrIDGdnJ9yOBWQrgy5OzZC0kZIyy
         uQl7Q65jbxfv/UG0o6xPIX15KQvO2SyVcR9zEwel3ctyW04NMd3MbGlLRTtcw3mTYJhQ
         8QszJq1rhINWGsj1c+vMo6cA5HDZvKwHZwfBkN9qNMZVX3oQ43WnBeffsaHjXCTyRqsY
         E9yipNw3QWLh1jH9hAo71zSBAmPZJb2na7rD34WIbqMdtCW0p6bXJ5vLMcCVyk3ksgXd
         871w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645651; x=1799250451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        b=gEbMc1avZQRPxE6mTtS7S/WiJsLHu0TnZh2HmTSQ7zHDqphyOIe+R2o8xyJ+kojbDR
         teTlx4H3brZ9PF7BfER5v6P28oInXKiUzfJiGHiKl6igEMicE6+AtTa/KBMIHVxCvCwT
         cIW16jImSd1YHWoEYvScb9rIqx2VbAQelWnuoIdfpO5rOX13JFCjFyDS15duFvkPxH74
         iiDA2pQV64IUP3TWZCl5I+A2Xz4OP6KlHpa/U/dyoU76kdGfaUa9q8bbxswOpD5EA9pP
         4F2eI6PFKatFtGbG30zajMbnghGzYYS+Kh0vFjQTRxn/ETATdX+pQQ4PSH1rTJPBCu80
         HM8g==
X-Gm-Message-State: AB4q+uEafXnmmhrP98YsnYDiJAY4HLKMBoQbAN7Gr/GiwyXbKeVANYn8
	gMFTnvCUyosc74Tl0XZe7S7SpVOm0PtYle+u9LELlpTNYMlvVpCLh42bg3HeV7hSmXn5gWxhzrg
	t/RT48i+CEHSWN4Af1NofJyMXFImRzIKP3rH/
X-Gm-Gg: AZFdTZeBsels++q1QHxfNs6QEc9fySf3xnibD7krHi6HjsfzAVWcyzF5B7bepFyrf+C
	oDrK0u8imNC5mt+8n4rO4e5J/ztTbbhCvs0foI49AowqX9gSAcdVCRapTU5yFivC2jmRUSW9H4J
	qtuIHqFXxTUzxZx21COC+7G/JqrHmNHg4ZPHvX6HGWBXXPGXcpvy4tqWmDPPiisGbWbqwl9VvDI
	+r8fahQOluTL39gCqp0HAuKUWYszQuBgEOUJPQImIkbRLg9JArToUw9WAsiH8wpVSnCawNX1oY4
	/V7leeKp6k50eL1oxwKX1Bm1NpRPlGdwjFrvVAu4Al2SNYRBtleYMegpa9RlNOXPG97mukweczu
	1QnTOvVlFos+eHB6phPC+y2zqqYgGQNt7mqkQEb5w0lOZrLqQWJfz27vGDhlneHkxsWydAte97U
	Pi9pZ+
X-Received: by 2002:a05:690c:dd3:b0:8b9:3ed7:ed35 with SMTP id
 00721157ae682-8b93ed7efb5mr51208267b3.93.1798645650967; Wed, 30 Dec 2026
 07:47:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230154516.153997-1-a.s.protopopov@gmail.com> <sashiko-outbox-292992@kernel.org>
In-Reply-To: <sashiko-outbox-292992@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Wed, 30 Dec 2026 16:47:18 +0100
X-Gm-Features: Aa3M54ode9QVPlv1JlxfIk8XUikxER13YXpYJAUiHKuzHoDTS1vOQubzM-RrO3k
Message-ID: <CAGn_itw3krUPRV8P2df3PrL2rrhAx+AABwj6i-hgpaqnYycogA@mail.gmail.com>
Subject: Re: [PATCH bpf-next] selftests/bpf: Skip bpf_gotox if the kernel has
 no indirect jumps
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 4:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: missing Fixes trailer for bpf_gotox skip bug fix
> --
>
> commit 0f68335cec008ab549b1a92badc4e3326f82ec4b
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> > selftests/bpf: Skip bpf_gotox if the kernel has no indirect jumps
> >
> > The bpf_gotox test is skipped if the compiler doesn't support
> > indirect jumps. This is the case for clang 21, which the BPF CI uses
> > now. But clang 22 and later with -mcpu=3Dv4 emits indirect jumps for
> > any arch, while only the x86, arm64, powerpc64 and riscv64 JITs
> > support them, and the interpreter doesn't. So, with a newer clang, on
> > s390x or with the JIT disabled, the skeleton will fail to load with
> > -ENOTSUPP, and the test will fail instead of being skipped.
> >
> > Add a helper, is_gotox_supported(), which checks the arch and that
> > the JIT is enabled, and skip the test if it returns false. The helper
> > is in testing_helpers.c, so that other tests which use indirect jumps
> > can use it too.
> >
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
>
> [Severity: Low]
> This fixes test_bpf_gotox() failing instead of skipping when the kernel
> does not support indirect jumps.  Should this include:
>
>   Fixes: ac4d838ce122 ("selftests/bpf: add C-level selftests for indirect=
 jumps")

Yeah, kinda, because in reality this was never ran in CI. I also doubt
it needs to be backported. I will add it in v2, if there's one.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230154516.15=
3997-1-a.s.protopopov@gmail.com?part=3D1
