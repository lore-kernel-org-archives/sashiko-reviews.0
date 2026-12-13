Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206046;
	b=TEoPEC4nQrFkwRggwAgw6TAOAREDK/c1QPKEknVjMsdF2XVkc6ZgbwcyN8YnMq60tvGh
	 HifiPEl0YKzFVpZY9V9bIUBwYmeH0diMOEcwSIXWodJYVH/8lekVxH/2TM5jiAtyoS9w+
	 3SKoplRJ2WBbHEMY4JRr+u1lFZ07LFkDlxZDOeHZqk9OkbqUbTWAg0/dDxFVSzUjvl1N9
	 dS6AMf5I00MHSmt25faRMbuyXAATUNRWMagixkTzwu2WpQcZs7Mw2SolcVAimiLb8Ge3d
	 yzqfYTJV2CVwVsoLLPHaEQPCwl5MmpRa84bKdAYKjnPNqkIUA+OzjEvqvFB5fWenaHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
	b=iqQ6aNmDPfKjuw8Elr0x/Yk5uFxxJZXxvmT+mEDD2uUBmYs2ayT/lF33PXluHBj/hWsb
	 gjt1oBIF1UxFqt7ZvM3gvQF4PII/CLfctNDXiva2J+ZD0u63IuONeIkAP4/6XN5R6mJv5
	 QX0ti0j8WOKfwqO+ZdBhq1rsjyu4j4s+Ch4ekD2LfzzP9WTetcU2wGPAF4vWn/CRPBcL2
	 LhElP+BB8SOLVcZV1TgMCXowm7z8nlYkXoHPyB8rTyaztRxYH5e7xjJFPEMswn4s1uENz
	 OjX/oOAmvilQsywfeXGknFVeEWLpaeX8Enjeuvu7rDKJzIVt2ZfnmdP0ABz9EPCJ7ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVZ6t8ib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E65D606A32D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 23:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E65D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVZ6t8ib
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4cd576f2aso20933107b3.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206045; cv=none;
        d=google.com; s=arc-20260327;
        b=SdK4k0spMpLbWbDLokuQRBQCiDb2WajSdOxMRcow9WdranTafVKwJUMGzFi8ggs719
         Wu14xeZWeDnlR7aN3QLlPVDXsTA/r6ZWIgqhDpkC/PUHnwF0Dp0Diw0zM9I3aooEh4pA
         +XUEO8g4uDEJoB5Tl4Mct/fMvcvdE5cSbi4VVAfkd3+4RGoEBfL/S+us+QQyANi5HuDo
         eBnrskQVq076WJz3Joa/cWrCsInuFe+JqLlL6lNc/Nc8MbT2ig/g9qzJqDZX+EBefFTT
         u8+INbT6AWkA2E/IIr6M3Pm2h+uzfjLuAL4WI7Yl4z8/bA7F1zSp9qOjLTYRiYwbe490
         gJhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=f7tudp3Ne1tKw8svtjFBWhle35m2WJB3zEcNry/RQJUmHOQbX/UAXQ6O0gmNTTBzk+
         KRBp/F4o/slDVDFQ6gxNXGdAZeTQwXx+V4w9/cOPMUwjpk8RQb/Tndm+TKNiw65uHFaG
         3+9J9NHeb83knR3u341EF2RCyzGC8aa9Zp+/Cp4QnEzAnhGyVWctuQvz6Pr8oPG3h44X
         xTQkbNyM7LFKa8rAjNr5ZxMnQyEa14LhUvJcBdWmHsWcyQA7X5DC2fJFLFOgJKS7wJH4
         eBbXld/yEbWoiCyv5w43+vPn9w2BC5pTU04f3C6v4EdI9274KVMYARILw8OFaAcn/7nQ
         p7ig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206045; x=1797810845; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=iVZ6t8ib5pvHGhKTD6PuXgD8hAYwBgyruM4/wMcOyWbuP9AZ+TYXXjDMb5A3Jcstoo
         cOvyzlCu9zF5TzKVstTJQqSu7a2pvoT9EgBvmo+V+Ca+JHuAzP5B7BwiUu9caJ66XfDK
         ytoXyLBUr37r4ApfHzIscGPFNdMmr5es43KM4XF2Dzmvi1Wp1FEmJR88y1f7KTYJB4Od
         6TXS8QAMrqn7ffC8ClcfqYB6UCIYW3LosKZ5p6/djCvIq8yQmGKMMbwV/Wzj9+/YGKIz
         Sw+67RxTxjJNIRch+rvxtjIpxsFYVYJBSrIVsLzu81uQ1xFP8y1ajpnfvpeVkAV0D3ov
         o+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206045; x=1797810845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=QOOJH8o7uwOkeyL6/XTlcnphzj/5GGJezlbuGo+Ugb1aGtpwdqGy4zA7K2oj7B0aLP
         ZWehqjk/rp7LOx55GRmTMlgettemtscN98Ck0+kgdj5v3ndUsoDKohcXz3z6i0M+o/1I
         ATZvi0U9iIeOQclduueIkA/tOgQmc+w28mVGveXEJGGmnwPXB4E7LRHjMz7tWY7Xb/wd
         LRfAYoXx1sWO/QllOG8hcUw1fJTnt81Dk+2hPa9AEpzxMWE3HuV5fVdjGBe5TeyIiVpZ
         CGx3s0iija9V2Cz8qhLKLTNxV5KFYnJZWO/R9EFjWdVDMCRdymV/QASvC09gBYw5y9YD
         VSLw==
X-Gm-Message-State: AB4q+uG0BlHkE3qHZaRlO5bJVpfivuDE/jz2hY9TWfKJkEKLcqA9AJlh
	+IHp83GTsVxcBUat8GioKjXh2GVf7XAynZXsVnYvvcXqmfEnJp4FBTG79Jy60eNeOCeGqIo3Zos
	VNQfql9JFWrHpX+X19S61ysonTES2tSSB9XBW
X-Gm-Gg: AZFdTZeEOMDXJtIxDaEpE8ziZsmIiydF1+1YnkqRieU8fFgM7enPRoSW2EUOBBrxNay
	IT5ErGNGyFFNJfKh9uEGP4iZY8sRD/OGOeTgTBNSGTtp+monbAIJ/bWcrJrgW3Blk/6h43neyKM
	fKezhSdSX8i8dD8sD9pAO5veZGpC0bJtAO1fjRe/k2u+wbfnaVdr1TGKo1usC1o0X+I/1tZTFt6
	lVp+LSYOcL8FEZ9ShpCOEv0PwRiE7Wi229fnsBCoYdNMMR2ZuYJ07iScMy4Jaglpc+UoH0ZArp6
	yN9QMsr0FB48aG0GYjH7I2tj+xwqrnnZbhj3lfeH3gk1Q3ybAacoU6+d2pc5p2Zw0dU/vgCqswb
	fCiFKjzAmhxoZOMYhaTkxDPiIKmeCyFxNLom8NkJNKafVab5VPK1IFbgYYxr/LNCHPpRiY+4BJH
	2Pcr9uY7LC0tFYPRAKIPBJw0Edl/N3wa4GP43nY56i/KkrNgzXZ9DhNS+9nQm1hhSp+CHPJ4pO8
	xlEU8SOdG92z/pKGtMh/OWFDt2NeJAttaA4R/msJA==
X-Received: by 2002:a05:690e:d82:b0:67c:8ea:be13 with SMTP id
 956f58d0204a3-68067df6966mr1758050d50.52.1797206045309; Sun, 13 Dec 2026
 15:54:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:05 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267296@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com> <sashiko-outbox-267296@kernel.org>
Date: Sun, 13 Dec 2026 18:54:05 -0500
X-Gm-Features: Aa3M54qVeRXo1hw2Kf3vHDbZECwrg2mWZtpL_lAODvjRkomiPCP91PCCXUE7KeE
Message-ID: <CAKb52UQ-jpN6wSgyG+FMLSwgUE9oa9EXf=9mBNiasWdUQ+mxrQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?

Yes. In v5 the tagger calls skb_share_check(skb, GFP_ATOMIC) before
dropping the old dst. This gives it a private skb header. If cloning
fails, the helper has already consumed our reference, so the tagger
returns NULL without freeing the skb again.

I verified the ownership rules in the code. I haven't reproduced
the shared-skb case on hardware.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-2-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: dsa: tag_mtk_oob: in-place dst mutation on shared skb in
>   mtk_oob_xmit()
> --
>
> commit d772e032de66793dfb527314f8605f6629907979
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: dsa: add a tagger for MediaTek DMA descriptor metadata
>
> This commit adds the mtk-oob DSA tag driver for MediaTek switches that pa=
ss
> the switch port in DMA descriptor metadata rather than an in-band tag.  O=
n
> transmit it attaches a per-port METADATA_HW_PORT_MUX dst to each skb, and=
 on
> receive it drops frames that arrive without hardware-port metadata.
>
> > diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> > new file mode 100644
> > index 0000000000000..93d8f3ad3a010
> > --- /dev/null
> > +++ b/net/dsa/tag_mtk_oob.c
> > @@ -0,0 +1,96 @@
>
> [ ... ]
>
> > +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> > +				    struct net_device *dev)
> > +{
> > +	struct dsa_port *dp =3D dsa_user_to_port(dev);
> > +	struct mtk_oob_tagger_data *data =3D dp->ds->tagger_data;
> > +
> > +	skb_dst_drop(skb);
> > +	/* Take a reference: netpoll may hold the skb beyond the RCU section.=
 */
> > +	dst_hold(&data->meta[dp->index]->dst);
> > +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> > +
> > +	return skb;
> > +}
>
> [Severity: Medium]
> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?
>
> DSA user devices are set up with ether_setup(), which leaves
> IFF_TX_SKB_SHARING enabled, so pktgen can pass shared skbs (skb->users > =
1)
> to dsa_user_xmit().  Because mtk_oob_ops has zero needed_headroom and
> needed_tailroom, skb_ensure_writable_head_tail() does not unshare them.
>
> While a shared skb is still in flight on a qdisc-backed conduit on anothe=
r
> CPU, mtk_oob_xmit() clears and replaces skb->_skb_refdst in place:
>
> CPU0                                CPU1
> pktgen_xmit() (shared skb)
>   dsa_user_xmit()
>     mtk_oob_xmit()
>       skb_dst_drop(skb)
>                                     conduit TX (qdisc)
>                                       skb_metadata_dst(skb)  <-- NULL dst
>       dst_hold(&meta->dst)
>       skb_dst_set(skb, &meta->dst)
>
> The conduit then transmits without the destination port map.  If an
> asynchronous conduit TX path also calls skb_dst_drop(skb), concurrent
> non-atomic drops can double-release the metadata_dst and cause a
> use-after-free on subsequent transmits.
>
> Calling skb_share_check(skb, GFP_ATOMIC) before updating the dst would av=
oid
> mutating a shared skb.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D2
