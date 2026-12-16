Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401005;
	b=spHbMx5SUf12CV1guDTS5sHt47CXeZ2F+IwTyCAA+HQ/gOYpzTfGcvUqQW542tdDJ4pL
	 zsJRjgYk3UeSw5lA+mKGjDebeHfF2CJB30YSl+X/ps4TPnXGW9YkScmqrSUT74q8KG92K
	 MEIFq8dYEIM3pgNcWAm7i5h/cLLl5uaCll5qikRb6DagJt24v2Xg3YtmCEsgrr8RbIvKp
	 mmGJrvoJQDkNguyhkigaMZBOreTZfGg3WScgtkNoQKDep2KdiuqKLriuz5K2RV5WA90H9
	 R6NUH4EJNs5zy/se+jtT4UOZwILBD9e9+I66oOegghViiPpANkwnLHSGlm9EMGQ4VxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
	b=Wec2KUHfVq1rB31Xu7gcEkkpfpnnUrqwLyApAYJLr1/bVJqZfl7EYKXc+OFwJ6thLYNE
	 X6cxO0rkK9FjBvbj5T8V8bFjuOioUWW0fuxvsiJFNqlHMNa1zlx1DQ/xXW9Xr5y4wptyC
	 3Ipz8Z5cQb3wEW3wq5brawK1Q2RrmqXsrtUcbGwy0RrnJdloo7cJiGFAw/K9RI7p43sRe
	 tF/1+Zzufvh3dfk32RQme24mxOH6SIHJa9fkp8+dNiF574s4e3yXy3un9eI0T7kZbf/9r
	 6ky+A6h/RyaGCIdZdfyp9PBLThSk7RjbH0wmRASu2iFqoFkTcUcjP2T4TAG8HC/UKew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StGRMQFp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3E8606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 06:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StGRMQFp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so2571415eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797401004; cv=none;
        d=google.com; s=arc-20260327;
        b=S3+McQTu+56lfI9shnAILS6SW5iEvBIhWWUB+lAuwMdGSn+JVo5CrvjS49Bl8R05SW
         TC7z0RAAZVQb5VSFIgdqdziIO2ABXkx7Y3i4ihYXO+x3rpsXpFX3ffGZ3SZ7EHoxTa8c
         AO8zn+pVsNs81mdbxDjoNXpdI0ClOgZVZMfLBUvDKl7yUDQ1dbxhC5Dgb8iqUQ8PXZMv
         J9RlLmY9VBUYTw70cqV8TT+MZJfvp0Jkdd2ziYBMI+AuPEehGAAYUhr9thqPrA74uT71
         2sxohscH+j+EOab1LsKXDsNb3/TA3J3tBGrzBH+74EHaHFLB7BsBHAqAvbU8SbyfLB5g
         0o9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=iUdWsRm93lsaG1fHPggARoGZcC8umGMhJ3BVqnQb3M14IbQDdS5bMFJuBOf+HwXhyL
         S/Use4eUBvBZ9vbukSKfbaKokC806o8phyY0/uovVHzj4IwNeNxy8vYCYQ0BAujRib0s
         D7ESJId9mHVavgYfI1TJ3Xhvpx8V3OUpKldxOpm915qEmnl6JRFRa4PDTy9Z/K+qVRST
         2hd8e5dJLSHfpconbRy2Hh4gyPUbJrFmcOuylbbYgzWYGydBWi0ubB6VtVEHEsBOv6Ki
         mzgS4aCc4mIUa9DarWqk6Du0EhuuQYw0jSR/oPC8VHfchRGDVTdLSOkLfWNMfBMdNZiV
         QTjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797401004; x=1798005804; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        b=StGRMQFpOfMFQAlqZJtBAYXmYKJ621JG7AimhxtBqDZ6nBT7WcCeNYzK9cwVVL1Gh6
         QwUw27jhOJp5ywaWLhprBeDK/nAQxqb5MdnLAiqWwW7lPwLEc/9wMDsUE7+/4vPkBAzT
         Y0dTWPDb+l5TLkCQRmSFmvYHACPI4LTWH93ApXLxxTx0yNbXGVV2qa1+0pOMp7imLaFO
         dwMYoM1VDEot+OfleqfN5ejmSz47Ycv6sjeN7hM8pcfqPxedpUTQplamTIy5oB46DCSr
         uWK5m0WcCT0t4V5BpJZWYURO/RS83LpLunb9Y+pC2S6txMihbpx96voZcitDQSuLvBPZ
         svbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401004; x=1798005804;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        b=rh7n8JPUUzcFZuz0d5YI1F7rU2OKnMTrlQPGg/lQl6KLDHza7IWI+yJ3AJNDuBvO5i
         EjgHNJJykr2NNZNkSDRM0x+WlpdlwYKx8sUdvOBf74OXgJF0ZdC6/UuTWfrCBYdjdpEi
         /QFsOU7X7RuD0Gg3Ron9AmjkhwgRwQlaWXo3CT0UC5PcVJ631jL0onlGem3V/crqshvV
         KZqmcIdXh68RyykFBmKgqqZMpemeG/IFqJM062yvuCSB6X3z6QhFzhRuDPXSgYYQQeFJ
         MybsDKP9jicyG5ITfXAfFPV65Nx/XiUQTIekvftRDOjzgHWzlpP1o8wa6GcNmmz5h7HC
         sMeQ==
X-Gm-Message-State: AB4q+uF9U5ISAl7ufBot/moIkQ1gn/i+7lYxKYdNJRHoLNP4Kp82lEa5
	ROtWxRKrC/Nj3wzeMYicgF4yaVcqRM5xAkSPwZaB3fEWNTJnXHnETVMnf6gvXQYqhcJ+UszW2rL
	z7hg8cz1hGWQG7P9QC0+syp2EHnGDJ1xo03psEGGuahJqFZVkAMhWbPea
X-Gm-Gg: AZFdTZcso5i7OOCMzrI1SBfd6JBmjzQoo/hrCxiNo9pBKyXYgLwPPko4oi0mpWHX9JN
	VQR3XvoWzROsdz9EXpqm9/DhCHNgt/vLMzMcmVTt0miBL3YB5YDPg4G9QIHKM3iZ0hsfhv8Ul0K
	03tslfwiXeLne/+YiOz/dDO7SEmekLE3OcAGx1KXFY7Ifo3dkXSHX3/yCymoCBgSeuzR/8zu3VX
	CSnoUOQF2+32HFPTzHCMov+EDmCl/b84ykJBf642mMyZOXSf1px0+G2KTtCPYdXO+dhVbD7/nKc
	ohPP+TufGTvGsK9m+QqRDKB3westkPh2GF6kX4Q/CnUL+8SCJjdU6w/ZqIuYLmc3RgJ8hQ0pyrv
	NUe5U3384WHeImjiN9G8N2MZqHfvzFc+LeuVtSyBC8c2dE/ud2peV7eZEA4F02+Z5oOQvO5kGWI
	uDzQnEP/fYTCYdLqgDe6NKTyWWfoisMKSkDsAxbXhSe0H6tAS4z/XDakmZXzTsmRJJMV49jZTck
	gwpflPga1L6aao2ItGS+b11okDe
X-Received: by 2002:a05:7300:d13:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38a54445c54mr2232484eec.27.1797401003199; Tue, 15 Dec 2026
 22:03:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-3-kuniyu@google.com>
 <sashiko-outbox-272232@kernel.org>
In-Reply-To: <sashiko-outbox-272232@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 22:03:11 -0800
X-Gm-Features: Aa3M54rzmtnt70mgk6PZeoOFDyPZBFyE6ztQlUyTMHVDaCw66XGZkgfoEG0PE-g
Message-ID: <CAAVpQUCQ9hBiJ6eKDAAa8r7+i=4Q8Jq0yMUAWYONwD==m0xj6Q@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr()
 for 3WHS ACK of Passive TFO.
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:59=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: tcp: parse_hdr() runs before tcp_ack() on passive TFO
> --
>
> commit cb58dd1832564d7dfc5293e8d70dd3c51cdf58b0
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>
> bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive TFO.
>
> This commit updates bpf_tcp_ops_parse_hdr() so that it does not return
> early in TCP_SYN_RECV when tp->fastopen_rsk is set, allowing the
> parse_hdr hook to run for Passive TFO connections.
>
> > diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> > index 1c6dfd73d9ec0..1041f6bbee2da 100644
> > --- a/net/ipv4/tcp_input.c
> > +++ b/net/ipv4/tcp_input.c
> > @@ -224,15 +224,18 @@ static void bpf_tcp_ops_parse_hdr(struct sock *sk=
, struct sk_buff *skb)
> >       if (!cgroup_bpf_enabled(CGROUP_TCP_SOCK_OPS))
> >               return;
> >
> > +     tp =3D tcp_sk(sk);
> > +
> >       switch (sk->sk_state) {
> >       case TCP_SYN_RECV:
> > +             if (rcu_access_pointer(tp->fastopen_rsk))
> > +                     break;
> > +             fallthrough;
> >       case TCP_SYN_SENT:
> >       case TCP_LISTEN:
> >               return;
> >       }
>
> [Severity: Medium]
> Can this invoke bpf_tcp_ops.parse_hdr on an ACK with an invalid ack_seq
> before the 3WHS completes?

Same comment from the previous patch applies here.


>
> For a Passive TFO socket in TCP_SYN_RECV, tcp_check_req() skips ack_seq
> validation when fastopen is true and returns sk for any in-window ACK.
> tcp_rcv_state_process() then calls tcp_validate_incoming(), which runs
> bpf_tcp_ops_parse_hdr(), before calling tcp_ack().
>
> If tcp_ack() then rejects that packet with an RST, the socket stays in
> TCP_SYN_RECV after parse_hdr has already run.  A BPF program that clears
> WRITE_HDR_OPT or PARSE_HDR_OPT_ALL in parse_hdr will stop writing
> options on SYN-ACK retransmissions and miss the real 3WHS ACK.
>
> Calling bpf_tcp_ops_parse_hdr() only after tcp_ack() succeeds in the
> TCP_SYN_RECV fastopen path (around tcp_rcv_synrecv_state_fastopen())
> would avoid running it on rejected packets.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.16=
97307-1-kuniyu@google.com?part=3D2
