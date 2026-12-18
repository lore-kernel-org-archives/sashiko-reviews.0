Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602609;
	b=BTuNMCyg5RzzgMdIaGzUfnqkudlSJ5/nyjqNDFopuYJ7S4xttSao/py29HGp1TTDHZf8
	 UPDDCxZIVn2X/nkRRDSkGf0+tKYyk5rO7R/Q1xiCuKhq4fh1HmeZ8YI6lGSxh9r3jEV+X
	 XuuLhwN58KC/Pn0XN+4Vs1b5A4YiCcYKp00QnBTEicABOD5gE3PryLrgd4rR+y88iD3Fa
	 j1v9+mYNRTCtcACZEEyeohP9iWvKCbuf29QVCk/7uvCcE8gqCIYoWFhUYCGFuGgIaT4QN
	 h35X4SQvaoPH0eKQ5FmCisJAN1RZK+J/CEA5YLZ0Sjpcc8IJ7fbffd0KAk3RzKYTKQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
	b=T2r1vxB1K2F5oEFS0mJJIrUo1JGg1mX3uZ2YgfBVTNESZ7MS8tWG+CsoeANv9q2sjfSq
	 HNzcKo5JW6s8TT6TQwn7bPzmEZSPTc/1nu58vyBbNMDKpsBQFtDlUklnlIROOjhPEmy3h
	 J/fMza3JC0O0/HEkPtEqT8u9PjUCyT58RaQpd+hZVf7xznoL/akbjhdXx5vCPFPcp6tYr
	 4O1E2t79Fitatwch4Z01wEjfTTF2M6K0Feqdf9RU5wZtrgxl+dhOWUjur1cSknSKpQAx/
	 I/KFUricN8VLOlGSXSYCd9rKE9p3/n0DYs1i6oMIMsO4qnytcfYYW8az1CY8bx1XkAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeLq+0yF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C1A606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeLq+0yF
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55ece5e9717so8170931cf.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602608; cv=none;
        d=google.com; s=arc-20260327;
        b=SN8T0HctLsoR/PFjjUW8MKN4OtrGf7MlfsOou8YvgOjDN2v5mymmTKq04egnmkxYkF
         BF66SsfWTKibpRjFR8frRvzMtEfbtv0MLOmUNiNblioVzMJ6oDcFqP++WMllfU9ao25h
         XLfepqRjK+RusQpHp0Dgfo5ATaFF94O0gViywdjHAAT2J6RLpjq1qRGue6Cvqm726KAz
         ib7HPDG3lGfkmshQfYKFj+TdAm1HYYSO7lxwk/RcgkBgwUSKqnIUi8bhq1kjbzD1sRQC
         C1ILpDJsxMVAKm7Ax+8180shi+qxNXsObtGBczAafHDQzcq/EPicXUAkQ6i/GVrIeULk
         Pung==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        fh=q3ugtF0PqR+b/pHCqH52pCyE2qvjZ4k4fk8SsB2Lx9U=;
        b=HI2s1l8hDwfRVmuah0lb8m4VZNRp1SD1Q2GaffK8vwoo936MxIkTvxrmzpOSCyiytO
         /Bn09GCrl7FFJw0DVOigpv8tMTrCd6CwG1l8Em640URX/fW72eabLWLJclL76MIrKOEl
         xMJE/hJx1dTAuXyO4JY8iz2W0/aFaYsfbD5LKuB9hWKWYdlHjeFAHrxNrpNthI41FMto
         wFc0ou3qkfmpD+vdWI21gkMzSzRWzMiwECjd2bEBpwzEuV1pT9PskgsQKrdacjKZtnEz
         GHTkpGkEDFSXYVndrD8X+tAEvswwWk34WxBpnVCk1lXlvtVNzmIt63ysaKfTxcJRf2rA
         pepQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602608; x=1798207408; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=qeLq+0yF1HLxVimQ/AMlGnFLc6sK/vVNLzExTWwZnrmEUAHeHPdQhvWvUaBDq1aHLy
         N6vLyaKiPHNqJkyjBS4CDde5Y1Gr1SuZEidSLvTmqk7PyhLfFevqCQGK3ripDwzf2uPo
         OElbWqc0bwr5OxaSu+rPM8aVol3v6z+ZY+5xoYx1wYHURzAizYj4HlX1Be+UqCTCJPrx
         BkKAgCVlto84vYN2IQGz1KhKt2ubKL+6yAqeVSX6DHbAcSMICYjNb03ycDOkuUi3MPfh
         KnytGwLP7xoUSBUQlTx+dXndM2L5ur+3TMgtQdSwc5QMB0xa1MRrINIARLCe1mQBCR2M
         XC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602608; x=1798207408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=2wrJI3rvYPQGuNZ2EqqcLN0N6vYi9CbT4BckUP2UTbEmznX3AyJ3wVCuCPsdVN+4O8
         Xg7/x1QnfVm63wozl4+qHMFyycKQs+MprJmMMfVboxeodx8/v4Z6Y64jhwoACtQDjo2L
         3L/YIeQu52CZvml8oqe5RCMjwB6dC9NMpKn/WrwYCyuR/6yt4L1axrubeOWRu9z15GPf
         sn6+i8b3qjD9wxJVrlcqEZPF/D78qq6OvY8HEPFPwOLYpQ3Q5coYzMxE8aK6iah69kCc
         ndsD6dRKUie4ZiugYaJItT+NNKCKXELjLZyFqG2xQ7YaPGEuJzWgOC6eKmHgokwwzbgz
         uOmA==
X-Gm-Message-State: AB4q+uEJf264XwmI3tZWHmmCnSPct+T4h+TMjWDv/Ax7Sdxi+dctYUwi
	Y+wwddkO3fUfYc2bhAMGOimE7WiiMzE4LK4fuy5FuRvuSFdMMehUFx+8k2i6ReYb90XAxywPR3s
	BjzDii34nqquglzf6YMTYRAxV8CCfKbOH2HjO
X-Gm-Gg: AZFdTZfvQgEvoEfUWZa2eDmGxF4zhzw345Ms39GhOcqR19upOHFsmsTebyiqlOFgNi+
	z8PeiK7zM1WAWn0uR+rj0YlamW6+xijTQyN0QcQZWEuoLG+2OYwUBH2845UlPTnkM/eb3mg7RAY
	xhVo4dXkR8ir23opRerPdz46ODXs3vVelWS6W+Ezxx6TqislUPWsURoTDIRY7usKNoo926s12/0
	153BifiLfArSXRz+RqDfMBMM1nCAATIaxkx3MYoM580gukIw+sR8tY3qgy83PYHbdg1sO4E6Is8
	lv0zGefuzeaYnhwXj3iCxe/AcTw9h5/hhuiBn+XX/KRHVojHy1h3viRkJBuS/YijTIS9jWwLZ5b
	IkuvOCBfBs27G2bQnhrSNZGoTm1yB5oCcVzIA9eIjGos5Ccb9gyb4ss8FVBRmvySdfty4vITZgF
	hS1w==
X-Received: by 2002:a05:622a:44b:b0:560:2965:172 with SMTP id
 d75a77b69052e-560508e1fc0mr81442191cf.10.1797602607573; Fri, 18 Dec 2026
 06:03:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com> <sashiko-outbox-277820@kernel.org>
In-Reply-To: <sashiko-outbox-277820@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 14:03:16 +0000
X-Gm-Features: Aa3M54oMPl1Fb4gcbdTtrj_5QttjQBG84O6PjYwwhMvIZpeH3Xm6HELALkW-ar0
Message-ID: <CADT+UeAVyMH-Vu9dN=Q-Bt3SwKto2JROcKPXiaKB+F=pH51-7Q@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:49=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: serial: commit message contradicts cover note on
>   PCLKSCIn mux
> --
>
> commit c5d9e4538fbc485911079f0672d0e1829373cecd
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible for the Renesas
> RZ/T2N SoC to the RSCI serial binding with renesas,r9a09g077-rsci as a
> fallback.
>
> > The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) an=
d
> > RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
> > source mux has an external clock input. Hence use the RZ/T2H compatible
> > (renesas,r9a09g077-rsci) as a fallback.
>
> [Severity: Low]
> Does the RZ/T2N PCLKSCIn clock source mux have or lack an external clock
> input?
>
> The commit message says it has an external clock input, while the note
> below --- says the CPG mux lacks one and is handled by the CPG driver.
> Clarifying both that point and that the difference is in the CPG would
> make the fallback rationale accurate in the permanent commit log.

It is a typo in cover letter. RZ/T2H SoC lacks an  external clock
input to CPG mux for serial clk(PCLKSCIn).

Cheers,
Biju
