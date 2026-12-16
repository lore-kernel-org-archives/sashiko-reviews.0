Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400952;
	b=aD0N9orXVE3SyxmMaVLPXGzCIfzp6gY3mRW0jhZw4UefVDYIGbcPTd6ZzMuwkz8TDden
	 5+pTLo6sepE6PZ3MmoslfdGpHNuTxuRoeEhLM4ObHL6vN5aqcbTTi0l3/5aqcaj2YY37c
	 8FPSjDIwfBmPQfmXevbL5S4GW0wF6nBlhwFrytaZ3RKwT5fIwrH6KosTzwdsD8lZfPvht
	 K0TA8tC9TzFCYqzf2M4JvMkT70mxJbSlCXPNKkZ+PlH6chOe1EMiyjnYV8+nyeZuKUq6k
	 rkTYNWhMEohmGmfn0xAjqj/1X2HDTv/zmDv7PlyOWZpwYclbZQVcJnG+Ju3NHnMzgqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
	b=SbAEFK05tC4hLSUMZ4mqlQstqNWwr7f3/KzI1Tk5UpXhR00oqPjRyRH3r8oq62+0BEej
	 WNsSm71zXqgKNqxSIvxV9RZI7DMBEBi7+syl3JnsVXlWJDkSFwRReHEKFjA7gbJuysI+5
	 fxb44PZuPTQ6cHEX0FqzdY29Qup96uBmhClVMDu5hmEs/J5aXklxywLfN69dN16XjMi5y
	 Ah5aQvol7gOpfPkdI4qq5PHNNlaq8wceCJTEj7+4ef0ZyXs1c4sgRvfRgpvNon0dp1cUK
	 N+RdXKWUqG0TwSxolkAKn5dNPEVpp8bJ1XZIMm+mlAgYiy+T54quBXKP85mk2ZbvN3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lniHdbYT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B60F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B60F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lniHdbYT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so2426231c88.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:02:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400951; cv=none;
        d=google.com; s=arc-20260327;
        b=jsl4c9hkOtPCB7Gt0B+L60V9SRq0QrKL8+FzgJZ93dneq7wYyO98Y1Qe/pRemb4TWg
         JE+FqkbzYdTEKk4iNMyOJvRJeg7NnvJLtjycmiKmw+cUmYupnJ4hS6625bdW5+Yuu0RU
         mesJYF/SOuuIWeCnnRBdXKOWiZUiAqJp3fTsZmDj7GBOgNSfT41idseUvc1rShBvgPya
         O61TVizpkLO8J57Nyv9C5KqKiY6Jk422C1qeSGUeGIN8pljUg2jMeegPX/eEUBcfS7wc
         qzEHhoUk4YuUF8i/dhfRVHteh5NlyN5N5UIClULNNvVL9pOu88E7bbAtgOK6OikhUXlM
         GlGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=oM6Im6lM9wryCw/Ns8uWN0+UFetrgGxlf28CSPBUOYIzMCi1wAtVxie93z4XTioTwc
         h8rk/S6yOKg4h+vU5pv6yIhu4/Y1k/DOzTYb9osoRIDQTMBMcQOaZeRI3J5vIwzoe4zm
         J32tj0RgmDsUK+UERhLG/QOA39eg1ltF8qADIobtt3qMzt7PwLtn3TnAsAG66RYIE57b
         TGdv9Y2kvLcWiWFhvHvPm/XM0EALFkvuQ+3vnVU4iyaVj1vuHs4CbEYPo1Rv6ZACIrtV
         f1KYQGCtKeOB53WCyAYOimDL2Iq6qkqzPW07Y2s8wzyqAcaKn1ecXvUQXHDQ496w/idq
         3XhQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400951; x=1798005751; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        b=lniHdbYTmpMA+hK8+Wk1ITIC0Ue9qtW5d850OwbpozuB/EUG6v/C/2vCq8kUebJEHj
         xmWk7Wl3X2fjtbzu9cvMI74fAzbw3+jhiE95Syi/8DsckxFb0Z/KU+I8Axn1TR/5E3bn
         h4azCqic2vL8aIFeGTjHR+q3C/au6e7ZEwTnU9wl7HtNNR0dLBjv4U3/Efm8DC+09+Wi
         lUNoedO6x/pD4Gtq5rN/3rH2dhq73hN3IxtaJGUvgj5GjjESiKeBFoxKz/8roKtJoJKX
         hd/jsRnKwc7yW6QDd8hi6ccOQVaRDbWLTwL7v4Ba7x/HrMOVpWnR0EflpiIXHgNxacw1
         6+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400951; x=1798005751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        b=Wpm3c/Gs28hlfZbAF1aTy2bKd1o3Ktcjy0y1lYX2S8xiqkWY520RQpAk9dGpv/l7Ue
         397LSZ9HU+j02aylE4rifMYF67PjtFjIw4Oy2PczD4pwfggTXnwQGkBgsflRz7Xn/xgf
         r/88Eh+tw/O2PJigPHJe0Bl7d598YS0ojQgL4IuDy9k2py3m+/rbz3oLRxpXnwZxXIRt
         Px/t/PtJ//xFe1svm1+SEwvme1z+mqvEGK/9NogGs5xmbTSEOfssoQjUfZx1Pm94Mgv0
         L2szGHchD2AA5EgXH+sF0h31hWKmfpxtfyhQJdqkMqAb5yE3po9/un+LYtPd2jg8K0Dg
         GtFQ==
X-Gm-Message-State: AB4q+uGRVNPC6bRtCWt6sPoLADh4X7x3D1X/spIVN8fa9Y+Km/tKknzz
	5T7bUPUqap7hz5k+kYexeILDWaZ92D0wr3sXJ67hyhZuSke/xSZsMlEflVMZLq0uq+2WGBJcVPE
	nbggVhDCYqVYJXBxkYrxkZQ3ZhqwuMdzO3NMiMU6r9uXC+ozn/2yk+Ag7
X-Gm-Gg: AZFdTZdbyr6kq04xpylzDzjSp1HsA13P34OjgCKharGOV92H6NFgz9x/nsH2go0SoFj
	ZnYVeaOswq0dF3VinR0HwR9gjbkdXTL6IMQziU8QhyZZHLIqEGMO9hGCbMqdWN60de2MHL2P2Q4
	IttYd4o8jt/SCvGWR+vEWhqCyddI/MGxPvtpxZi9cdySbQDWMXG5beFLksoLWFewHMwQPXz5IyM
	SxeFd4uBKMBk+9ZF/8IRL/bZxmSH7YX0HMuYbVMLlDGqTKzatmKMJXEQ/EIrR24ndGRBEqw7u8m
	u61/+/lZ3BVmizvvYkHZBN7TZ67sn1IHTbh598w+wQMsLDLCtfwplCH6FmRY3Q8Vy5c6Kolqvst
	K13UaEESvHPSq3hd9nefqcVTWvaQiZVMqdDR+I5k02E1RAtjNpgrt+wBuaM4XWi7fMJK/w5dwnB
	KRi4H06fsMEZ7U7U6HZGVDsJgVTU2XVSCUyCpbKAc/oRiBtSKVgVBDfn3ynBogeSOceGAnViob+
	UytcD9GdsZN8//xQhKJJI9MomyG
X-Received: by 2002:a05:701a:695e:20b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1b8fd6caae2mr1089994c88.6.1797400950477; Tue, 15 Dec 2026
 22:02:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-2-kuniyu@google.com>
 <sashiko-outbox-272231@kernel.org>
In-Reply-To: <sashiko-outbox-272231@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 22:02:17 -0800
X-Gm-Features: Aa3M54r2Ywt-3Fo_UMB3sTN2KdYeKUP_oiOraqtNGvTDB-Poa56CGF10044R4pg
Message-ID: <CAAVpQUBO6ZTA87qoJOP4fNLUX4mZ8uEVCutPY9iZqxwP_q9atw@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 1/3] bpf: tcp: Don't skip bpf_skops_parse_hdr() for
 3WHS ACK of Passive TFO.
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:59=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: tcp: bpf_skops_parse_hdr() runs before tcp_ack()
>   validates TFO ACK
> --
>
> commit fb9615dc425d4343a99b172d0e40c7250cffc5b7
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>
> bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive TFO.
>
> This commit stops skipping bpf_skops_parse_hdr() in TCP_SYN_RECV when
> tp->fastopen_rsk is set so that the 3WHS ACK on a passive TFO socket can =
be
> parsed by BPF sock_ops programs.
>
> > diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> > index 61f42203dd296..1c6dfd73d9ec0 100644
> > --- a/net/ipv4/tcp_input.c
> > +++ b/net/ipv4/tcp_input.c
> > @@ -165,6 +165,9 @@ static void bpf_skops_parse_hdr(struct sock *sk, st=
ruct sk_buff *skb)
> >        */
> >       switch (sk->sk_state) {
> >       case TCP_SYN_RECV:
> > +             if (rcu_access_pointer(tp->fastopen_rsk))
> > +                     break;
> > +             fallthrough;
> >       case TCP_SYN_SENT:
> >       case TCP_LISTEN:
> >               return;
>
> [Severity: Medium]
> Can this invoke BPF_SOCK_OPS_PARSE_HDR_OPT_CB on an unvalidated ACK befor=
e
> tcp_ack() rejects it?

This is already the case for other states as well.

We can move hooks in tcp_validate_incoming() after tcp_ack(),
but this is a separate thing.


>
> For passive TFO, tcp_check_req() skips ack_seq validation, and
> tcp_rcv_state_process() calls tcp_validate_incoming() ->
> bpf_skops_parse_hdr() before tcp_ack().  An in-window segment with a bad
> ack_seq runs the callback before tcp_ack() rejects it with an RST.
>
> Programs following test_tcp_hdr_options.c treat BPF_SOCK_OPS_PARSE_HDR_OP=
T_CB
> as proof that the SYN-ACK reached the peer and clear their header-option
> callback flags.  A bogus ACK can then cause retransmitted SYN-ACKs to omi=
t
> BPF options and the real 3WHS ACK to go unparsed.
>
> Could bpf_skops_parse_hdr() be called after tcp_ack() validates the ACK,
> such as in tcp_rcv_synrecv_state_fastopen(), instead?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.16=
97307-1-kuniyu@google.com?part=3D1
