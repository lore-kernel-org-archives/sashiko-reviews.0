Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196798;
	b=Ei3EKTQPCUqKpJ/DsimnaA3Fe8wxGVz75QE5x1KLEZmkoi3ugxs3iIl96pGDZS7Izi2J
	 aio0a4IDL/4Hg/7Av5HnLiT618t9LAtwgWQDc3IVo2wtm5aXYtR8m1fKRQP8sixOVhgLU
	 mnqEjvi31OS12jKHumaGWOhzZpfrqv5GyCLl7gbQ0fLFSeW0RDupz2fXhHvSyhBfukY27
	 UlYehLGbvTpbdCDERhmQ3Prs7Wzg8+5pBAPZg7sjmM74CrdAf1P9BP3uedqVSAkOHSaMD
	 PHujYCEFHlQ06zM9wO7BttfGJjB4kFl7j1dm1u8dtEIdpwFOwazU4cAJiay6XoEzqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=SrC4DLoBEkBSPQgS8AqhutzeiZFKhoWJPl2HfW+lwTw=;
	b=0nmhWEM+JlE9yhCYp052mfIQWayEwrQ7VSuCs2Z64cFPxYtvUjA67r5dHEaZOfsms7Ye
	 0jV21EcBLSKM3Fm46KXiKYOHOs9wqpdMXBo8f1oI3CPs3jfIQpV8CBd1tC5A+poudTeSS
	 o/laWivWE4hVKeKEIiKAzg25796fDZFKuBftSA+w140tw7PC5A6BrAMBwfUbOON4AabYj
	 4CQS2+HzvIwHClMlmWsvHmQ4q6Dx3agAHPzVmDYmMFpl3aKtqYm7bETXB6hN3vENRo+pb
	 OmTtYtt42DfXgdwfP36vin4lESfFLNeW1CJqHjs+VO82/MLQS0P+6QtB0iQSWmmic2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPwPdYgY;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA36606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 07:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPwPdYgY
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so12730839a91.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 23:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796196797; x=1796801597; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SrC4DLoBEkBSPQgS8AqhutzeiZFKhoWJPl2HfW+lwTw=;
        b=FPwPdYgYCrCBkNt0bzVKx83s4Mpp1a+ML/Hg+vU2GXwgITerODurh5+9GFhGdYW5Pd
         xihFPmCu2wIcT4tkbkjpmkTfU3yCDyEzwsP/vpPLjvgPp2gAENSw22rWrvA/3+tiD7Hu
         2zECCQa2hwPnxAmKId5AU+oivbewqF7Wr2KDMpdL1QvwYF0HuOovJEEANqZGWJ7E4Cfb
         6hJy+fbdZfeF81i8/EZsjWNm1stXUlCt+J9B2kvbvJbYw/SATWEiC+JwLYB11rCQINP+
         B67iSjfYfCQHN6iSFMLjKCl4fuhlDA65eQSgDjIRhXThj1LRlY9IuBc2pdTid1FdQYyu
         NUmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196797; x=1796801597;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrC4DLoBEkBSPQgS8AqhutzeiZFKhoWJPl2HfW+lwTw=;
        b=xbobs0c6d25zTALW46c28IGRskM+BjqT1+n2AYgHHlEOGlc9WTAAVkzZdeeuUO2FFz
         p3s2hQMEJs1oHf6BAZxgdDyqC3g3Uqm16Fww2UKGSdPNiIZuhi5I+jD8XLHUgglB6Gzy
         9WI0O5/drZXK38oBux4cyTgIM0oSeGAhP+SlEfsNwWxaoJFByxM5YHxZO9EPBLWgzX6Q
         UM1GKPApTYfh3D+KEDpCRjTypF1HmkDtAv1nOHmchiedLq2xhcTQmYzhoLm3TDtL7tL6
         By5epywI/LtGlWDyF0JJguintGxCFqOiuWfLJUD+3NgktPbZ/d9SmeLTyn7xiXE6Fr+w
         n8fw==
X-Gm-Message-State: APuU4Z9ogqjZO4xk3RC4hS6hdZ3jbin8WyTmJ336NDFq57M6gphWi2yg
	9dMOizE/rz6kiheNCZZAOlDd8MZ+xf4B9xnDFX0t9sdLWpKf2Xsil8U2pVeSKRZsLRJeErZnya/
	UFDIIbjqUkpFvr25rgttquYdRynuel0E6i9sk4+qbjCIA4hytysbhcQ4tNocKJp6kOKeKJMAGSN
	Vx9nlrbIlxrQqxWSh/BcP1wNsoi6UYPB/6GVRKe32hXVp1EJs9
X-Received: from pjkk11.prod.google.com ([2002:a17:90b:57eb:b0:3ac:75d5:7398])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5407:b0:3ac:9ad9:6afe
 with SMTP id 98e67ed59e1d1-3b41c961ed9mr26405029a91.39.1796196796523; Tue, 01
 Dec 2026 23:33:16 -0800 (PST)
Date: Wed, 2 Dec 2026 16:33:16 +0900
In-Reply-To: <sashiko-outbox-245048@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202065737.207610-1-kuniyu@google.com> <20261202065737.207610-3-kuniyu@google.com>
 <sashiko-outbox-245048@kernel.org>
Message-ID: <aw_JpMq63riQGR85@google.com>
Subject: Re: [PATCH v1 iwl-next 2/5] idpf: Use coherent DMA buffer for Rx
 header split without XDP.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 02 Dec 2026 07:19:15 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] idpf: wrong RSC segment count in idpf_rx_rsc() on header
>   buffer overflow
> --
>=20
> commit 3759b354320e7c5e9977e8bab71b077ad23bfb55
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> idpf: Use coherent DMA buffer for Rx header split without XDP.
>=20
> This commit allocates a coherent DMA buffer array per buffer queue for Rx
> header split on DMA-coherent devices under an IOMMU DMA domain without XD=
P,
> copying Rx headers into napi_alloc_skb() to avoid pinning page_pool heade=
r
> pages.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index 7a33ab9130693..78558c16412f3 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>=20
> [ ... ]
>=20
> > @@ -3450,14 +3540,20 @@ static int idpf_rx_rsc(struct idpf_rx_queue *rx=
q, struct sk_buff *skb,
> >  	if (unlikely(!(ipv4 ^ ipv6)))
> >  		return -EINVAL;
> > =20
> > +	if (unlikely(eth_type_vlan(skb->protocol)))
> > +		l3_start =3D VLAN_HLEN;
> > +
> > +	if (unlikely(!pskb_may_pull(skb, l3_start +
> > +					 (ipv4 ? sizeof(struct iphdr) :
> > +						 sizeof(struct ipv6hdr)) +
> > +					 sizeof(struct tcphdr))))
> > +		return -EINVAL;
> > +
> >  	rsc_segments =3D DIV_ROUND_UP(skb->data_len, rsc_seg_len);
>=20
> [Severity: Medium]
> Does idpf_rx_rsc() miscalculate rsc_segments on header buffer overflow wh=
en
> TCP options are present?

Oops, will fix it in v2.


>=20
> When hdr_len is 0 and pkt_len > L1_CACHE_BYTES, idpf_rx_splitq_clean_skb(=
)
> copies only ETH_HLEN bytes into the linear skb area and leaves the L3/L4
> headers and payload in frags[0].  pskb_may_pull() here only pulls the fix=
ed
> L3 header and the 20-byte base struct tcphdr, leaving any TCP options (su=
ch
> as the 12-byte TCP timestamp option) in skb->data_len when
> DIV_ROUND_UP(skb->data_len, rsc_seg_len) runs.  For an RSC packet with N
> full segments of rsc_seg_len bytes plus TCP options, rsc_segments and
> skb_shinfo(skb)->gso_segs become N + 1 instead of N, causing
> tcp_gro_receive() to flush the packet without aggregation (or
> tcp_gso_segment() to drop a 1-MSS RSC packet with -EINVAL).  Also, if
> hdr_len is 0 and pkt_len <=3D L1_CACHE_BYTES, the entire frame is copied =
into
> linear data so skb->data_len is 0, setting rsc_segments and gso_segs to 0=
.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202065737.20=
7610-1-kuniyu@google.com?part=3D2
