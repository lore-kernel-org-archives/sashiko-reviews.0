Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698748;
	b=nxJkrVmPgZ34OTQQwC0kqFxVGFy9DALk98KwMmHe57sW3LCAeJmAnlZiUkLR4GoOYSmt
	 RBAhsMR+9GF5VoGUaQF6y318jgzWz3k52dRo3Pn7bnGlpS16NS+sGJElbSVXmSBRq8orq
	 Ka2rEDN28doMwIHbUDnKe9cDgxHn8yo8Qn2X+ZRXi7CaaMH9HSZaLUzTugc0PRfhG03JJ
	 Rg6sujo568qM/KyozIdpR9/Ifep60x8bRtAY6pr/6T05X6pScwQpnqm1N1hATR9JAg9YX
	 mAcrlhu1v3fUvWx2Cp6pDwdstGJLA/2n5P6hyy+UCoi3GLHZjKSjyXsT9fzPp5CNWfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
	b=Hg9obCsUkdF+VTJ//t6zZIEDS0iiNMEZoSF5E8OkaMAt0V+jJ2ucmZM2z5IjOZn1UTqG
	 4cJExSPI5ANvnAwoiuWubVTPXc4FrsjnKcYJHdnDzY7hh3vFFpKnCU5qeSunoAGFAm+3V
	 iNnbPGBTeef14H2547utHTJjQY8gp2raGthewSTgwtX4vnd+FJgJaFK6cLO867mQarLsY
	 5wtkcyjotSnglN9R0+MifnQx6hSza11wIFVd3bOkAskceh+fJoQhtJ4UmOz1VUHcy9/go
	 pHKSDa4X5euDu7wvfhfAC3xcLaFulwT1F90RF7Qc/GEjMN1opaAo/tlhz3t1F4aLCyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T0lb/bD4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC84606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 02:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0lb/bD4
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67df3b1ca06so4180435d50.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 18:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698747; cv=none;
        d=google.com; s=arc-20260327;
        b=ZkN+casFc9oxjX9Nf+CVpu1U+XA/HLutgPwuyG50kM2kj435ejGA9Hr+22az4gb3SJ
         DDQoAXz7kvkgzZ6ieYrzRJX8DLlQw3mDjB+4oNUQu46A6cHIZ3hUmBY9jjiw9DyRIv40
         n6vAx/u+bUY7j3TSo2iie4qvj8fJ/23RleVDka11QO9Ix2BiWBjumG0rBqwpWrQs7sH+
         GgNGLo1tvyeME+u/uXyp6DTLTdp92FsoRkr77+pLZKPj/h8/F8n9ed2v85orwd80bQX+
         x9uWibwCSiR9WY3hQ6UC1GSiWwdIcfZm+JNnAMpj6/+dbio1La55V1MKIS7NBq2kZPDv
         NKiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        fh=61pEyRGQWXdvwLxGcvwPuxSBCWmwHbm7ldu48yIiSE0=;
        b=ghyf2ZxIcpHJCHbPdimT8h3jeEYlufVoT3KhDFK1U1oCWIrbcwYlpwWkLBvGska2xY
         gna1w355MAUm7li6jUhLQ2u0VOrPOjaeM/Aaz3pmmruGU1vAvBjp5e4lOWHOAumll2z7
         Gvp04EBaHXyFVoPA0Iigtbrkl+dtTPlawEExFDpdlyyIwI8fS2qXoywszzrUTamYWmVO
         ioPEWeXJ/PtrrLTMLA+ZfeFfLRqUGAZNcAiqjdCatNTkJjhLFj/bYZ2HUlFSafdJJzDJ
         OP7g4kZ7SXZO9gzPAmnaGA75GhDA5dxQR9frqzfWdSzjBDL5dnTkmCIxynoMwOl5ZHDZ
         DrQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698747; x=1797303547; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=T0lb/bD4jphoFOyItvLUPRYMH4CalMaiuuCNeP8iCkkr0qN02B4Qm7YKqdXNsm0i4i
         Qg1WDjDMq1N1NY9TVIssJBYLsE6ZGSAHEO8xs+4LdUgJsK88h3uGPQjBdolpZLWs4U7w
         LcXQX2uOHLyt2i7/6J/TmCr9CHLSWmYqNmIWEr0mQHg0CDV80dDA1tuFiWROb7l9ZnRA
         Yna+jK5HMUbjlY+9Kta4IIEigXpTWzwgNT2tIjr1uiNxS4xglVWiNE0kCUtQN8bZ3l4i
         Z/jZuTJNoMB3QQudR7KVkfo9UyEwlKFlf+MyGBxTVpgzy0VFxYM/xs0pepfCqAuT0p2B
         mT/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698747; x=1797303547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=KvaEIUbpJtGuNImTOaki/E1q3dwJUmPf98F5zlV93a93gkNmTvXeVeElum6LCOg8wX
         c/Cy0w00AgY4AckN6H77nNtE1cvQGcbBKUS9JirruPYX+Bsrmmt7yCVQYeXCgoDKxTsH
         R8OfzcTCfFcWM0aPzqRYA+XmeGrLCBxHH4z+o+OVwujfQ3U9UVc1zft2UDiGHPZxcMDB
         lYhl4AFpCL5s/+xJYIwHMR+lrHZSvyN4zgPCTiVDj2LM7LlY3wS3OjYdEdHZ0GUgO+sL
         MzX/B77+O6wRRCbrDOiDFi6VRzUUjC2x8hcrr9tZnmDBfRH6olvRrXxhn2fOAovkJ9v2
         acJg==
X-Gm-Message-State: AB4q+uE4X5jGHpfDbw33topnpIcPzYU+YVXE01BupXgE7ITNjq8M9xme
	txDkJ68GnS7ssW0VPUlFfchWlgzhsKldRigCDOqc/Jp+lUc94nv8dr97Xj5z0EOxYzkdVS29pkq
	wZjA/9/8lacxED+N1LS3zHQvZekH6KT8UfnE=
X-Gm-Gg: AZFdTZd/MTmMiE4mwXw09aPL1TT9bXRhzG935kpMoxh58O8cw5vsF+crN1IPPsLIbyA
	kMX35EECBNaWu6SEhVnhqvHWZ1yX0iNVs24A+c6XxOhcozMrp54VZaC/jxvChrwMeRqyyYQr8Ep
	MF/mEZRoXXEBu3zuFGJXnaKHaYCszcVXPhpjSUX8QKDcKDf6nxRhNxY8TCr0ZOyQia9x0IIH6Eg
	uH8u8Ixold8aAh9MBxfHav2JD48q0Bc8IrKgPgdYwT0sS/jz0c+j3/odxyNOGPbqIAB2ou5v3eu
	TOz7VqiQBTNX0/t005QE5m+sfIZLTA1AWNdSKH97AO5RAYFboffdC2UiQBzEitYJubX2MhBvQbX
	VKkezanVQQlYmjcYrarv4NMXr5R+Z/3kmw1rUAhPoBD6piq1LVUgjRf1CMzYHUlSTC6bY59lsiC
	aQKigm/2R1XjEWwM4=
X-Received: by 2002:a05:690e:1916:b0:67d:bda2:a517 with SMTP id
 956f58d0204a3-67f7246f7dbmr5843399d50.90.1796698747337; Mon, 07 Dec 2026
 18:59:07 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <sashiko-outbox-255641@kernel.org>
In-Reply-To: <sashiko-outbox-255641@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Mon, 7 Dec 2026 20:58:56 -0600
X-Gm-Features: Aa3M54o4QSeS4gEaYsMPTv2MtH29b1UtZAdPsObsk4lLZKSekbaaV2EmHl3G0Gw
Message-ID: <CANxy8yS4VMuAdN51m85RFm35QaqkVN_rfXbuZPeVfwJEekB_AA@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 02:31:00AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does cpufreq fail to probe on this board when the root compatible only
> lists "allwinner,sun50i-a133"?
>
> Adding "allwinner,sun50i-a133" to sun50i_cpufreq_match_list and blocklist,
> as done for sun50i-h618 and sun50i-h700, would let sun50i-cpufreq-nvmem
> configure the speed-binned OPPs.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
