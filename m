Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145580;
	b=Q6KiFXEsRrFVF/84Lnefs17HKgD8zZQ+NC9gFs1X9b39lbH9FGRWHpqRiPkpcZOKvJo3
	 odHQXo1or2fUeKLKGq9xHCgH6rza5TwTY4zrd1/hJ2Bj6YqhwLqA5pjxRMRr5RXjP+Du9
	 S3NDUHWhxjpCXJ5momXcGU2b+LVu2PSVHSOCNMVvNQxr5CNF9/flOW5hXTDIfkxNnr3dD
	 9flhPY9FA6AZPjJ4+mrYMY59JRHtmG16wZdSYFCOl38fqL6py8EeUAbimCkB2GJ0yYAk0
	 pBTNNyvFuuOiSEmSXu0gCqxFoXq5yBZQBzvLTHNRQdY7gb29wk5eXk5hlLQm1XRCusw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
	b=nuoEK/oiyVVIgrUXhGX0tA5kcmectFtT+GkYW0oL3/2SHezCHbgCjts93OU5w+NO3hyb
	 5PJbGNNCa28lHjsP9q28K8xSmRpqjNpMI8HcmzUR/rYPx+5/qg+/mTw/lh6XL4sVpzA4T
	 ySlLqGy3+RRqBOlths5W92XzgZDlkA0dcwoC+t0YSQc815jLapCEwLYPsL0i4/kacnP2e
	 +yNa8L6tR/5vRRcb6ni/jAJ/V6dzEFzwvdeM17CFwjTXoDA9BtHzrfo/2UpdIR2xWy76i
	 SreDC8hV5jwJvOXcIhkjpRImpxT3SYdCT/Z/PyCA5aA1/9QRsLInIW1dB69s22xUQrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=UKXqt37O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E5C606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 17:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E5C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=UKXqt37O
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdec7d572bdso357447a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 09:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145579; cv=none;
        d=google.com; s=arc-20260327;
        b=je6pn/iLYYFH1uXWtkCA/TcL6VX9mvxWvJ8xRbPBes+GeSVVArRnj8xaNw8muIh8Kb
         VsQZbFMBoGzgeNHapew8G27kA+uwpKMYVvG3rap0ZzThgwkh9bJdCmdj9J6H7ENprsGQ
         ZSkrSgzcz1S8/uazmkt5yDmRGtNiODdHlmAV4NKjJnW0DzVKx2f9Q1JmEkjEZP4U8w/T
         JOAl/lecyYtxB24BHtp+Q5iB2XlwuqyvfyK9ExuOW/ZyJHox39vWxP+SiOGnXMtr/av4
         2hCPssMpDJdVnXxeiony1YiYECywxMGU833jaDuXKwbX6GqHhblnwvsDU4k4IyYkXGPY
         Cz5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        fh=BL7lPV8yXaGWDkMNwiI+SLZRqh4KLFVwwed/PLfyrZs=;
        b=l4nr7COrkieNXrTJWzmQWDqClq0sxV0s1RlAhNacgMI2SDM39ftX6sXUISPqVGRh6i
         nwHC8TdhWPlx6Be3iS4aYEC1K5SfcT1ucnrQyeeyKYVseT2b5z9d61KnsLS2S/h0txhN
         5pXKkdiPZi9kbD188xTITUmX7TM8vlgb4nyozdwRPfC0RzSiRv1lfLCZjT5FCh6ESM0l
         L7LuIBkSnv1euKOjec9bJjLuQF8Zq3qqoAMqWknyn5P9Sj+0ReNkxs3B/buAhiX1gUm0
         y0PGBWeLRkHSK56C2Ww7Ug5Vh+gbGu2AyUWilkQSSk6deHMjqoOlD3zJR/NshRf8Fd7S
         DFqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1796145579; x=1796750379; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=UKXqt37Oi9KdMqHwd4I6JEUrNKb5Jb8iCu0StNZDwvr1+beYb88IpAF/Ud1V0DvWIo
         vqou3aMwDgU1VDyFJJ7idHu09XYu8NHL9vKYlHJ8rnTfcnJy8pCzf4jDUVkDwlatsOEI
         zndXftEWVfZDBhZd0D7t/03uZ+kXYI3x47gTgfP+hy61OKsg5pQtPBxblB+O+HBxet7p
         sOP0/62zUgoQXyAa+ZgS+knB03VgOm6ggAcydWFvjCbm9OMdDP/CfjI+GStn3DqjvFf3
         SA1HaGU8brZPfjz8oo0wiRQ1aqE6w6Imp79S+Xv9Z6+MFewEeiybhT5L0zmQUTqbN9W4
         Ys/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145579; x=1796750379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=klHM56vFZGfOLHZysE8GZi3QikLIshws5IfrMede+jI6s6ks5ExPpY6FrIvQAg5ux9
         X6ObiSlUMhKw08sxT80T2ZT1eIAKM+lm4XXZsHWh5jozHRfbD1jsS15aL9cSvsq6PC9p
         ROdeM0KqnACgM0piq5Vk029aJLYW1E01oVNblaqLX98vlQqKo3vZ/9JbHqtHlilLFOgL
         H7KW3HMC2S4v27Pp8d+odwEfpVRWO+BwAYuKPuc6mtffiLVyAAwst9ct0yKiRVqDxepI
         VC8AUahGr/nX1cz/ElhxIaLUDrFsp4nYDTRfMk8C7mK/vBX60RLKVVI/y4khx+qZubA6
         VLFA==
X-Gm-Message-State: APuU4Z8b+eMJNRPr1Y/BWVy0Iktl6t1uZZoCPBBGzEahNIHT4JQHn04i
	2GUYknbmOzWXk9C0TwhTdDTSHGlCP/e3FpK0zXabDgk7vIl951isDIfbw/rIwD+MHbzv5juVKpo
	3Jahc3KsAM1FEjYyQ1a93s/r6ptwREpfq3l8neLRRKADtz/H3r18sFJ4=
X-Gm-Gg: AZFdTZdHi1iE9oWN7iAmlqvNPWomlQfJH8GAK0BAnzkp8C9HQl69mwEa0eBV2K7daRz
	YPi1c6U4dO1BBOgLREPUqdENIHHNxnlDrhh2IgFFyPu+4fRKkORJ6gI4/NDv+v28dV2qha3yGaf
	MVL4MP702y/YT3rAJ51M+fakxC5T8T8AJsDPEmdb9oUa1tpYrr1vcxccKBxBvmpWKKUcCaV5pQh
	348Wj/LupPZ5DkEsg4GcF8dno48KTjJuJ/ypMNPTWLeLLzCH7upzowAuU48njjcofvz6r/ZLozi
	16SLfhEO/0DoMIFazIRzztC1Yt5Epk4BbugCXSJS6fK6rriJkj5tqlqm7vvZN/2AVLYrQsPpu6C
	PzM8NfQp13wc0jkw+LURutCOZsHu4uxNfzGQ=
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9a3e:bf8b with SMTP id
 98e67ed59e1d1-3b41c98a1f8mr59450990a91.6.1796145578984; Tue, 01 Dec 2026
 09:19:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
 <20261201-bpf-preempt-v2-r2-v5-3-a6bb30daae35@sentinelone.com> <sashiko-outbox-243640@kernel.org>
In-Reply-To: <sashiko-outbox-243640@kernel.org>
From: Mike Bazov <mikeba@sentinelone.com>
Date: Tue, 1 Dec 2026 19:19:40 +0200
X-Gm-Features: Aa3M54rQafCWps7WV7_dZaOCrH9LJ6kZewxw03mjzFpE9dKCkAeQwdZLlj0bmnU
Message-ID: <CAPnbwjo6i7UTtUW1txAT=4ZVcUvOfP-kO0bYgHY7Vp5SEDWTkQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 3/5] bpf: Check program recursion per task via bpf_ctx
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Can a tail-called struct_ops program run on its per-CPU private stack
> without preemption disabled or recursion tracking, allowing two runs on
> the same CPU to overwrite prog->aux->priv_stack_ptr?

This is the case in bpf-next, and wasn't introduced by this series.

A struct_ops prog that tail-calls gets no private stack
(check_max_stack_depth() sets NO_PRIV_STACK for the whole prog when
any subprog has a tail call), so bpf_prog_check_recur() is false for
it and it runs through __bpf_prog_enter(), which has no recursion
check: no prog->active in bpf-next, no per-task check with the series.
A tail call jumps into the target's body without going through a
trampoline, so the target's own check never covered this case either.
The mark only disables preemption in bpf_prog_enter_run_ctx(), which
this prog's runner doesn't call, so the path is unchanged by the
series.
