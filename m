Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961624;
	b=g7r8bift0Z4ZNwHFgREyOttHoNayhrIeSSjjknCMS1R3E3KwwBgGOmfuJnxB69cWlupR
	 SUCCQwqPJLMarMN/R2GNlihBYcKz8QfIRfcvudXny193l+kxIKIxGyN2Q3zbH4oOGKcdM
	 Us5ytqp/vR6Gk2fwAQxVmpXEDQQ9DqpmpUJDvYRwwDWW/qr3P3xHCd9/4oEOGgYc/fm6o
	 CdPiE7JuEg7Gg4tHhTAzgH4pmO8eORXVPf5o7TvWprH6Lcazi1mSF23XRx2NJuFXzOQzm
	 BvsLMuN1L5pXa2OKBs82/XVWXhtVD4KkzUuTGNv1kboA0x8HbDhwsRrJx1jsTap9j2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
	b=XMAkBuhH5moWbAHi3WrAqTMvf40T3AmrT55fJwctnSctqTx7C686/7nZW4AfgZC3GSDf
	 wHxioZ54LFOQ/tvckRFdzGVX7K8DchgHhhItU4JXEI8wOeIDZsKiqaPv9uMEPfTPHa+dY
	 9ArHhXKvGk6Jz6P8J7Md4w8jawsKiX/ty9xgYKfNPnAbHpPKaGtVOPUa4OXtFAiwiqsOY
	 Xlx74tzctccf5IV02q4whA4AzBOcTNPIikFqX2C05LLJWzEuL2Jg9no/bFZLOh/UCA8Hi
	 Nqh2lJaz50srGTZinUsE8MzxQTRy/IzET+jJB+NEbr8A7JupM7itQDeDpbxLFCHgyoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iustk91N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC20606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iustk91N
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57e4bd7fb1eso208649b6e.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 20:00:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796961623; cv=none;
        d=google.com; s=arc-20260327;
        b=O2fL8Gx6SVb6ERzENyd4Ja0Qj4xj8YAA5zXpCuVbAzXZJ4dbzjhDFBLPTAj4+nC12m
         WErO7I1Y4T/u26T2O+WQunR4pRyIVGu6oHMqW7/QLf3z5QirubHsGd+pOpd/jTsCcBfe
         sclxI9xoZmmpOSt+G0PRGYEsW76NOcCchEEEvaB+c4Pab56Ai/cBi7pKqZ0lzEW4qZcc
         c5NYRJRQ1kZdKUMxHEuDq8Zo6wpCIDAkSZiQf6WyKeAVZlelEWXpA4+xCboh/w1nA9Xp
         31s0h9pDnZBskBeQV3YiABFUy4xv2HQ7bdIEudfHwYoVWIY6B1JBvLtjnWd7hZO8F0oq
         4vfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        fh=9lL0hF0NMGethsOlsxoDeLBT8jtu7UHbhiekQ8TuZEc=;
        b=Ea6xqUB+u9UVDh6ihV5wCsK197HMPbjs9TtUKxYzhopcUEoAj66EKM+HGxaisWiQcD
         /ikgrRZi3xre1t3j69WOH0flFyeTx0hpV8fKEaMvtbrux8qTcNKcsGqK6XxZ06jOBESS
         KgGtuT9OCxBk1+vWlwvM8fsx4POudSe/gOlrbQmtjbnjkzWgOPE/qTBRsFjoZONRgwfr
         ABQVEVPox8p8Ya/0dJH9I2LnliDXD8HltIczget4ejzId40cI1Phc3K7LyZpvC8UP5Hq
         bAKCLYEyCw9zwIExdGfpfq6r9vMWpXXK/tH93lNwxQa4TZzOaf6mmodC5Ci3I5/xzXvn
         qTDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961623; x=1797566423; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        b=iustk91NZkMXU7a4o3ISxmIvx/gmQ55B4Wfb0fAXqOHrkuvUwAVieeHSBj/m4ai5M4
         tHgO/vNGJLupLPWkxcFMBJnYVklWQ8bl7RKtngXbnZwaq8iPh+SX7hwvfDFUAzY7yLpe
         bbdP6Anq6ImftwpkQWNBkcvyJZjd39qaB5gUKKi6vVtbWci0Xo+Q4RR/gCpPMVbTPs3z
         BJyK+K70iSCTOhYtNEPVD7BZhnfoYykT4fKA3MrTj7BD6fzEIjNaDXzz240Gj+RQC0eF
         NZcovUxlV2O8UJoOADqvIBeilaJaHAVCtiM4Ya7M0JrwgGImdZ24iiTqFsJ7ZxoCx9Bo
         VPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961623; x=1797566423;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        b=gDZVe1g2aq7e3fCu4rlVM5TmcOlJTD2wqV7e9fqGb1D9jMCSVvxD8ZCqji/i/N9dHv
         jYki+4S/L58qMlgm8LNcxYiN1yNBraNbufDrYRwflVSbk87t0XgO5EcghBbNMsabKCA6
         yWTrLAMiwFnkYQpEgz6ZujkRB8lsjlGXlv+3b82ixAR4pu4MLLby9ISKA+Kz7Bz18ncc
         fbMrfOFnpOAU+tR2kPwYzNRaHnpYM6rSdu4afHymtY0IYb2XI5vc8/PckqOpMxv8xhxW
         Q89t9YvppxtglngRWTpOhCiOHL9ke4TW9bXfVsToM5ibFtVIwbamYyYsFaNQFsL3pL7z
         uDEQ==
X-Gm-Message-State: APuU4Z+/WabHveWNBH2VknpMBVDW7TJdiSMPxCsez+sgYimo8SmcUJV6
	JcZGp/9RIZZ3h0S7DANRq32F+6t8asDgcLfyUsPVlusN5KrujZ+Cb0icRA2ZuZawsBdj/1q3qyf
	1S8OanFs86Qce3rLHw0mAuo54CjWTReY=
X-Gm-Gg: AZFdTZfT5frZHMthtDAsTZeVtSQyd0EnycghgIzD1JUB5fgWL/7XQFci/sKlqumv9wH
	LXPHJpeP9qtljUVnpCyzMgY+Ma8SPAc9dQUAa86e3vJUBt9DnpsR98wCbKKQhZV03/RnxSLTsyc
	8Tjtz8S4tbKUMTahEiN6PGLGUW72/aFLhei1a9SGeETK6Vb7OE2h4UZY+bpj7/gsqVLZBJnTtUW
	vdFXVEuYw9gA4mlJroUzVhBEH2/7wbzNT9yZltU2lwKKvbMa5Y78kM8EiQPZVV8I8Wz8tA8Q8ve
	yij2onvcDohKlk3qHJEb2tJEJzRh2ke/L0b/jlAAIJt15DDHq5Yk1MNN2jR+KhqIrwdYRwrs6GM
	Yy3Zxjk/F2KCbhqLZHZpsX/ptdzKpXhhya+mdj69LL2ybRMFoM6tcl9J40I31I5WMB/qS9g==
X-Received: by 2002:a05:6808:4fca:b0:4f5:7723:4c9c with SMTP id
 5614622812f47-57fc62da35dmr1866972b6e.30.1796961623050; Thu, 10 Dec 2026
 20:00:23 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 20:00:22 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org> <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
 <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
Date: Thu, 10 Dec 2026 20:00:22 -0800
X-Gm-Features: Aa3M54qt6R1dgiEYzyTM-bsZfcl5Id_ZCnn3GPa6JPC3RG2izPS73t54RheUado
Message-ID: <CAGKCzNB=rZx+T1Tc=Vv36-_cwcHCBw48zk0LM5eGMGvY-+qyCA@mail.gmail.com>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: Sean Christopherson <seanjc@google.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sean,

I tested your full v6 series by hibernating a guest and resuming it in
a fresh QEMU process. With -cpu host,+invtsc, a three-second busy loop
recorded 2.996 seconds of process CPU time after resume. With -cpu host,
it recorded zero. I ran each case twice. On the unpatched base I got
zero in both configurations.

That leaves the case where the guest uses kvmclock as sched_clock.
Would you prefer a fix on top of your series or a standalone v2 against
mainline?

Thanks,
Brian
