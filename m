Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797881107;
	b=MzRM8oxb4qwfSngrHBoLhmU2qb5je+sLl2+PLa+aRyR3v58rE68KP6vbkmjNpaW6f8se
	 d41R/zJE1q06EHk6t2J+fEo4/scEw10hoh0J8ndsgnvChckez/DVE8YWRQO1mJuMigp6i
	 EdpxhWKhZuFmJ3kZAWYZyE+LTf2FY+8G9hnOMMp5pQ7APKlIiNrowYIC9gNK5TNtZ7aDZ
	 pS9ijsvZtlhq7CZrFXUWuPOWzxQz5ZwfZJkB5jHKjYyKMGZd5EoGFZJ85/x70dMh73HQf
	 r+LhZunzP9N49PTp1YFnSxNx/+S0yLFXcD/Wni2eivvR11mWt6TUB4bMMPudDSDwhSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
	b=zVPDRUZ+Eugqltm4MB0ZtEJZ0DFLYGm4SyA2SaQOTdtJpu/UAduyZ7nDrJ1dw0eRiWa8
	 jGWragj3x3WQkdzoQRiHtJ/2Q0w+uyVzEicZDaJyzNJLCnKTlhv0TrI1lpfirPDgLT7tz
	 9TvMjr0YuS3Fn0DpxoSDWJ74dR7+uVI3YkMLIUv77O/NSU1QLEM59YysGg4aqpCTo739A
	 QLHzRO4PRnFMgMXZfh4KmHswG3qCrs8qLkYnCQV2pYXSLSLqZLDRilkn17Vc6Nf5eHvYI
	 dXJ9+ssM2PGlf+rNRVKv4oeXYDpNynKnE0K53n/3Bt2xXv7sLdTGBNEB1c+vPHpyKYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77oaXyM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ABB606A330
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 19:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84ABB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77oaXyM
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59da68672dso16934066b.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 11:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797881106; cv=none;
        d=google.com; s=arc-20260327;
        b=Rl3djxvEmbzdXjCk1pxFkDFPZ0/zyduFEyJj3+yX79vGv/tlSYyNI5vcaNZ7O/NAcm
         KYxBmonZicm1YTtKpEQNapbFkWC9CcbgFyLJrTT6cCUQ1URE7BjHdtMyu3LsShGvdonU
         4cN0EDH0aTM51eu3QYg7Yc2RAkfv6g5bVjjjiS5zGq8QtzL+3i7uNk2ly3c8e4DqQXhC
         hp9kjf0GG0wixdyMY6RjKbC/7U19tRJLtykoD1J4G3Itarj10/46A8RpFsKGtm2okFAg
         lyr8mM/QYxhTdB2Vo4yAiiwk/1P6GwnK7JCFyrERCsDg4R+rbwIZnJBxfgukPOujxi/H
         LtfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        fh=ElechxdgkpwkK+xpamF5MHI9UiK2Zuf2g7dtUA9O1FU=;
        b=RSTKopVYJ2UiounqWQAJa9Ad+gCAuHb2SB3+swiVzO7+XfgkVw3dU9BmvjbVMaiRr/
         M+43pmKbKHD/bdfIFLD/3rU6ziIAxrkGsjLmJhk3xrVQuY0n+2Ty9X+c8q43E/CCWV69
         Ofm+mt4rtBCZ0lB3VjJE4hc92Ana9E64lx1RBmhbqw28dLQdsTayGmAqSeoDdPZBYFVC
         7UCft5DzoQPIX0QtxRjPwNiBLQeWGTDc5Hor/ao2S+uDKUvT167TmH1piWf8lPOedExA
         V4SWe6QHjDCI8mHaolIykHJAr9QT721VeHuH0K3rPhfMnq8ifbrEgNXI40LYpm78IErB
         fuXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881106; x=1798485906; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        b=M77oaXyMSfb6VMmqPNHvOu17Om/hzr5E9B5gQ/u8yQxOKVYz6hXzYY4OzpZzxb4jpm
         ziU1PrzyYpLMQrvamLH6QMWuE0daKWSPZ5Dgr+cnt3jC3gRY0ppt0o/bBdSNnxvgycai
         AhNeplfwx3bliZ/0yaTTZg9/ZxWZOmlAZa9jdAZ3W4qN6h9GEIlSdnPBPBJYhI47tc5u
         zuGchgN8/BWjE1x52pqngTcZ6iOT+RC1P0NOAiLJ36nE9qJjFPP9FeG9JKqsziKdcfu2
         nwzNZjJ/bAtQwuzkHBFrXo0Ezp9UMP7/L6qMJXAb3KePlRH1zmYII1UMs1NucE2PIbTo
         6AzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881106; x=1798485906;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        b=k1Cs/UGj2wgcd+4wmHOl/+jhrbUBrLOjuLTOPj/6ldxAmLW6EkCC+SnrxSWNSx9t3g
         fGdQRbM/6FNpD107fK6hqE1/8HQE8Ep3n4Xu1UWeK7vVA2ail8JoyDQWQ4HgmATRcjsp
         MGgCbs0APrGO8svTnnvqlZMhJ1HPQk8RliWFpwqjFPbAzPJuK2YK/XzXP9YcMqFliQ4f
         haltl/ko1RQqN3fwYKFQh5BIuG2Vf8J8/zD6zjP8IcjZ2EWiBT6vajdMsg5v1NRR31Hx
         jcsYfdCTh83S2Oluv2AIr729NSs3pwAct+j10nkixB4jVxP4zpe+uvAvvwSsj/GZKV8q
         0zeA==
X-Gm-Message-State: AB4q+uEVxEYOhKdgxZTksF23da7SFm0jKLR4qc3Qwu7/KuDh6NTdbc9D
	Dw3pILnT51LdmBLQzb8HJG+QbCEUoR2lABqj1r9ke2/x3zGOAeQ24XRyHdYhkS6FzSyroq6eZNX
	RRtBo5xISzVQ/Uj6yS4GAsYQlOfsYlRHNv9eZ
X-Gm-Gg: AZFdTZf1iaF60wJggczk7sOZdqb2IymlMg6suUPc0fKyMfpikvl4fRTNihCLn5Lrdgy
	52UamYl0P05klNy6vfTdqekNZHHgWBtXxqxwf36N97zJAMTEKmClKP63h/5/qH1nznnWW1yN6XA
	KQmq19wd07LusF83dFmxyU5xL2XXORfaxOteZJOXo/+WCJTMEipx6QwXvomR7kuVTDXcdxRW/zh
	Hf9PUSsCqBhh9Fa97LF/HmXAgznYm/Z5Bau4xuAyAqONXQlgmBTldA142CSk4wbepWhcNe8U95r
	rp8zfq/gk5+aAcka7v/0L0byamIB0jBsyM3Zby7HeWOPmvWsT0dNxqYMltsgseHqfTbpXxgbjAb
	GRVjJRhkVclRUGQVAKEcSrFXorTy3RjpAD0r66zKXcGxBnfT8RpObSqNaNw==
X-Received: by 2002:a17:906:478e:b0:c55:930d:ff34 with SMTP id
 a640c23a62f3a-c599c7749a8mr480593866b.44.1797881105527; Mon, 21 Dec 2026
 11:25:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217121527.17096-1-talelzigni24@gmail.com> <sashiko-outbox-277570@kernel.org>
In-Reply-To: <sashiko-outbox-277570@kernel.org>
From: Talel Zigni <talelzigni24@gmail.com>
Date: Mon, 21 Dec 2026 20:24:54 +0100
X-Gm-Features: Aa3M54qZEpt9I5KC0HsQL6lOqpQ2HNNmN8cNRlX6VyXuF-FwssOI3pSPt96km3c
Message-ID: <CA+J4bNNrrygx4Z_fpyXguyowOy0VBAkcZt-rBnWVxHLcuFHPJQ@mail.gmail.com>
Subject: Re: [PATCH v2] kconfig: menuconfig: add search history
To: sashiko-reviews@lists.linux.dev
Cc: nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, 
	linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ok . I will update the code and I will move existing entries to the
end of the list
Thanks


On Fri, 18 Dec 2026 at 13:16, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kconfig: search_history_add() allows non-consecutive duplicate
>   entries
> --
>
> commit e3f756f4c9499f1ff49d9bb2d7add5836982acd1
> Author: Talel Zighni <talelzigni24@gmail.com>
>
> kconfig: menuconfig: add search history
>
> This commit adds a 32-entry search history to menuconfig so users can
> cycle through previous search queries with the Up and Down arrow keys.
>
> > diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
> > index ebfc5bd09c1c2..a33d30d95bc93 100644
> > --- a/scripts/kconfig/mconf.c
> > +++ b/scripts/kconfig/mconf.c
>
> [ ... ]
>
> > @@ -381,6 +382,23 @@ static void show_help(struct menu *menu)
> >       str_free(&help);
> >  }
> >
> > +static void search_history_add(struct input_history *h, const char *st=
r)
> > +{
> > +     if (!str || !*str)
> > +             return;
> > +     if (h->len > 0 && strcmp(str, h->entries[(h->len)-1]) =3D=3D 0)
> > +             return;
>
> [Severity: Low]
> Should search_history_add() also check earlier entries in h->entries[]
> for duplicates, or should the commit message state that only consecutive
> duplicates are skipped?
>
> The commit message says "Empty and duplicate searched are not added",
> but this check only compares str against the most recent entry.
> Searching for foo, then bar, then foo again still appends a second copy
> of foo to the 32-entry history buffer.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217121527.17=
096-1-talelzigni24@gmail.com?part=3D1
