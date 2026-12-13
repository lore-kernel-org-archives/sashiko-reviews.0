Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206048;
	b=ByNRFfF4IrMKYclOg3UCl2rVn7oudvvxadcR7tmkT0tt3Ner374NKZnhMabDqQ4VP6TZ
	 QNtOhh9Jx7c4qRh7jPpS024jhFB3lwcyK3bUWZT84NkISAxvr7ua4sDRz45/DHcYr4/1/
	 hxwfTtzWI5v6lzgE4+7fPftWqzR1fs6kANf0PYrFR+efYXPGa1pG+sSrEqgWGExB4F8nf
	 Po5tGVZqrtf4ZWYbEwWFFRBW17JwViZN2rs/S2sYjJwolq+n95zqRHM1eL3s9Ev49JYb7
	 l6HQOncQqLINqkhkyTSOmVMvAeOTW4/qjhKG+VIBn+vFe3mQzkNIQ5mtKv5UCfVy/1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
	b=y+IwWFU3qkgpU0F2QOV4tSbN6w7Gp4SFGcbsE5qNGE17Rg7UQYKkLsWSkPlp0cswwtLu
	 fqa26ZcaopNeb5pNbAAO/csKl68EVsMyk0ODPkjQnu+q8iFpnnwidZ+OyVAUReNHs6vL+
	 jiED4V7jhH7g8AxQMHVtMIyuCy/rHtuZ2xaJYobx6NVf/VMj0rnwIwkpvXRQGN3suOFOx
	 sJnnC0wIE2SqyQCzldiZrF4+j/Tf7XTTXcZvOE2mCk5MnfR8vS6wpWpRTswjZgOGxOOZM
	 XPUjGRrpnUYdm3up2bicVMEVb+Lzbcv1uzT0T2d+9mYmeaHExObzT1u+WWYI/Ql/TmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yc/DuWQ2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6870E606A338
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 23:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6870E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yc/DuWQ2
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db23d8892so2214252d50.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206047; cv=none;
        d=google.com; s=arc-20260327;
        b=QFoZ/9EakEygagafD0GdMxigxjXYe/SAJ0dRNIiIO7yheWx3nNATEgrNt+40SNFl43
         HKFg99uxmAdpKZCpbPq5zILwkPu1rDuiCEnB5tf1GX6SwmzcChwzhSal3lXsni0MJof8
         SfUr04V1hhLHx4NlVRU7zwUUdLw92ogo5xwtx0gGRkfNRymxceXQwZQZVnLu9cRBHlkJ
         flBT9X7EQh8RwOYKh49NuVqZ0OcG2vwEGIb7ndSl8ijrIeOX9QOOiQ6Sfx5Qsf/gD0Yj
         FfnViAYu87l5EdrWJug3h17EkFRVrzO7wbV88rAB052imW744nZLnTpYfD6Awx9B0jNR
         FxhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Jz3jfwWkQQkjcE54OhLTNeZR9dVngsj/FJSsu/r/08FBWhoi9diX1rh7fSge3nX+4Z
         MucFpcWRqGxKiRUMzHbWBotErytUSheR/Hz4MCG8uPN8OcZrzeBB9fJ3Q+gvtROjsd6V
         wKno2gd08EHzJ3tQBcgJ+ENnaWH1+IgkzSgCfJ75MnxObXSNzk/jb5yESC140zOTdJB6
         8Ryb8SYe3hmLgP2FRI4kkv6kgIxyPE4mVx3KMTMSuy0bHFkZOgB9RmNX4KqJc2AvgYJX
         WYEdvOSf5WdqGrztspc/FAwU3wHiOVAeiEzS6nZh2B81rf/Fpm7moTXh2ukfy/uw8m94
         zo2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206047; x=1797810847; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=Yc/DuWQ226ux/82LwSh3bV4fndbiq6AGNc1P3dRE7OstBN4+FESa5GY4hD22MZ9FcE
         bsxDDOye6oImnTS89MEf/5UAtc3KGekAcTmmYGOG3f7WxHPBgipYr3GwDGfx9a53nfo8
         FNMRRCk6ZrLULdAlVvOZ8QTDl7ZztEG5rfZp/BndMKEXj2NoFoOyuUAm0I219gvc/p2M
         29dyFuBuHHATA8nQRkka/EjemokA9WQ2b0g5HnTIXtDFabUxrLetOVaJX637THsM+Bpv
         Q5cd8+ZMukkkk5DBewg77WhA7V+hpCHN9/7fdbpH5Ol8bpbdser3DaTFch+UqYqu4dRp
         pCQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206047; x=1797810847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=t07Etb8dPf1RmaSvUucgJTV+mq8uiTbwLE0SBkXQqwAOABiGGD4z9VMHZeqd6q2LgK
         kBkTZnHiqu3Ta59WzfpZWFWzUCpM3YB82sJbmNfgiOGZAfUjnwfQ6czxzjrJnrCDJVRV
         7HTLhMMJgKvMtKbuCOjTnUxGmRx05sobZxy/xW4FRdfpm8BRfsLFRYaPgOL/BGsdxmCl
         w50mN8qWqAydvSbJd14djtN+SWZPH7tqihZlYmmcT0lB2+m3zpQFgt38PnpLHXpeeLQm
         lXUI9q7f5IAFOfC1CLgnZdwx2qa7LPrCH3daFw34nDYzdR+Jx+IqxSNoyT0CGUdtj+Is
         dRlw==
X-Gm-Message-State: APuU4Z8T0qic+ND9FqOGFhFcjvzPoRrXSy5jwRXRtxhr/tmcqvGBxLhM
	wJeMnKRml8R2DbJ4qIuD+yjc1GVfAbN734ZctwZW99d6m0fNYF+v9v0Mojb2m+kvYxVSHgL0DZU
	H2irSl6ZTNYLLYQtw5LMgmf5QrGSSPFp0ykV7
X-Gm-Gg: AZFdTZfw3XHk+kWxs1STTRvKBruKppqdmIFzTbMJpGuk7ofsW9Q0Xy28f2ukHX9ijNm
	veX8PslWJVNwGV2oOO7hJWzeu6P71U3FBXtEnEKAkb3NgSyJ5xK09PXXXVaSwG03ripCHcRHXq2
	5KuqODyjGo0ZvB93Swx5CiTGd88YKAAuumS5dDLUFNyCZrEMwrkgkjIj/7ZrZms+j6Eook7NQnU
	1jBV7hf+aCRMQIT043EiLZgghDTLDnLRwI7en1R4otj0h9GHtbqmjp3wfVIEtPTno+ewA3xfdpF
	I/NBZijaj3MOs4Ye9Zb6uin0BjRNao7wimClmi0ErQCIbIAnqTXGoCbetW8Et+dgyR5ZYrU+8rd
	+n96W2hcQvxOb0o4z/0ljTBdoKRV3B+tkDn8t4P/+fXt9Adgi8IDbZJ3kKw+zG5DJl0fUev8g9n
	Llk1QQRx5lY1toU0aTsN+KLQPuc7PZTq/oVshfZMsF5SvZh9KGFW5t4xsXQ5b9a3ZQP5u24Ooj4
	e7IRrSyyd2Jr9hQA1syyinWqWCbIVK90deekhz+Mieb5XArm3zdtv4ICgp0ukUZ
X-Received: by 2002:a05:690e:1244:b0:67b:fe7e:3795 with SMTP id
 956f58d0204a3-680644e9e3bmr2072877d50.74.1797206047481; Sun, 13 Dec 2026
 15:54:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:54:06 -0800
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
In-Reply-To: <sashiko-outbox-267297@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com> <sashiko-outbox-267297@kernel.org>
Date: Sun, 13 Dec 2026 15:54:06 -0800
X-Gm-Features: Aa3M54rrFmQ7CK-oJhmHUKDLNe2rpLoVT1snXsgJvsy_lN4_3BdQClm62nK2sHo
Message-ID: <CAKb52USw8mL6ktziFVGVDkGEDM_5SFZ_NKLVzDDDcw_4EJDMFw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called
> from mtk_tx_map() or mtk_poll_rx()?

The second lookup had no RTNL protection. I removed it in v5. On
TX the driver checks for METADATA_HW_PORT_MUX, verifies that
lower_dev matches the fixed conduit and limits the port ID to 0-4.
On RX it uses ETH_P_XDSA from eth_type_trans().

Sequential unbind and rebind passed on the WE826-T2. I haven't
reproduced a concurrent NULL dereference.

> Does calling netif_keep_dst() unconditionally here add per-packet
> TX dst refcounting on MT7620 systems that do not use mtk-oob DSA?

skb_dst_force() takes a reference only for a no-ref dst. In v5
both netif_keep_dst() on MT7620 and RX metadata allocation are
guarded by IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB).

The conduit can already be up when the switch binds, so I still
set the flag before registration. With the tagger configured, the
extra cost for a no-ref dst remains even if no switch attaches.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: mtk_eth_soc: unlocked dev->dsa_ptr double read in
>   mtk_uses_mtk_oob()
> - [Medium] net: mtk_eth_soc: unconditional netif_keep_dst() adds TX dst
>   atomics on MT7620
> --
>
> commit ee5f265b40b3059ffb2f7aa07d3c722125e361b6
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors
>
> This commit wires MT7620 DMA descriptors to the mtk-oob DSA tagger by
> writing the destination port bitmap to TXD4 and attaching per-port
> METADATA_HW_PORT_MUX destinations from RXD4 on receive.  It also
> allocates the metadata destinations in a shared helper and calls
> netif_keep_dst() on MT7620 netdevs.
>
> > diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/=
ethernet/mediatek/mtk_eth_soc.c
> > index 28873d398cbdc..ca513af1df3d0 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
>
> [ ... ]
>
> > @@ -3733,6 +3764,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
> >  #endif
> >  }
> >
> > +static bool mtk_uses_mtk_oob(struct net_device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_NET_DSA)
> > +	return netdev_uses_dsa(dev) &&
> > +	       dev->dsa_ptr->tag_ops->proto =3D=3D DSA_TAG_PROTO_MTK_OOB;
> > +#else
> > +	return false;
> > +#endif
> > +}
> > +
> >  static int mtk_device_event(struct notifier_block *n, unsigned long ev=
ent, void *ptr)
> >  {
> >  	struct mtk_mac *mac =3D container_of(n, struct mtk_mac, device_notifi=
er);
>
> [Severity: Medium]
> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called from
> mtk_tx_map() or mtk_poll_rx()?
>
> Unlike mtk_uses_dsa(), which is only called from mtk_open() under
> rtnl_lock(), mtk_uses_mtk_oob() runs on the TX and NAPI RX paths without
> rtnl_lock() and reads dev->dsa_ptr twice without a READ_ONCE() snapshot.
> Unbinding the DSA switch while the conduit is up clears dev->dsa_ptr
> without closing the conduit:
>
> CPU0                              CPU1
> mtk_tx_map()                      dsa_tree_teardown_conduit()
>   mtk_uses_mtk_oob()                dsa_conduit_teardown()
>     netdev_uses_dsa(dev)
>                                       dev->dsa_ptr =3D NULL;
>     dev->dsa_ptr->tag_ops->proto  <-- NULL pointer dereference
>
> Separately, mtk_poll_rx() reads dev->dsa_ptr in eth_type_trans() and
> again in mtk_uses_mtk_oob(); if dsa_conduit_setup() installs
> dev->dsa_ptr between those reads, skb_dst_set_noref() attaches the
> port-mux destination to an skb whose skb->protocol is not ETH_P_XDSA.
>
> Snapshotting dev->dsa_ptr once with READ_ONCE() avoids the NULL
> dereference, and checking skb->protocol =3D=3D htons(ETH_P_XDSA) in
> mtk_poll_rx() avoids the RX protocol/metadata mismatch.
>
> [ ... ]
>
> > @@ -5295,6 +5350,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struc=
t device_node *np)
> >  	eth->netdev[id]->netdev_ops =3D &mtk_netdev_ops;
> >  	eth->netdev[id]->base_addr =3D (unsigned long)eth->base;
> >
> > +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> > +		netif_keep_dst(eth->netdev[id]);
> > +
> >  	eth->netdev[id]->hw_features =3D eth->soc->hw_features;
> >  	if (eth->hwlro)
> >  		eth->netdev[id]->hw_features |=3D NETIF_F_LRO;
>
> [Severity: Medium]
> Does calling netif_keep_dst() unconditionally here add per-packet TX dst
> refcounting on MT7620 systems that do not use mtk-oob DSA?
>
> Clearing IFF_XMIT_DST_RELEASE switches __dev_queue_xmit() from the
> lockless skb_dst_drop() path to skb_dst_force(), adding an atomic
> dst_hold_safe() and deferred dst_release() on every transmitted packet
> even when CONFIG_NET_DSA is disabled or DSA is not attached.  VLAN and
> master upper devices stacked on the MT7620 netdev also inherit the
> cleared flag.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D3
