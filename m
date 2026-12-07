Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613501;
	b=uOeANQSrBU+ald99aF0UXIEw/MnvnbXhH944H2S/5S+I0CIxnvc1dWd+vYBxxAr19dLP
	 KvQ3B2mJpPe4bnLRZEgkjAdOkVg+yhfOH1ddQ2v7wrJYDB12WCNY//C/ipexYc7kZxJVz
	 YZ5b7+X2V3Z9BgFkD3gGclN8nVwhf2BGHH4Fys+uPqSm1yZjds2dw6QAMDxSHXegPZCDV
	 m4HCJE9JPXsitCC450YLAB+oRPeIr8Ejnrg6VFRT50IfIKZ7ZtTrr/lFkxw25IDLVBhK2
	 /gCujSVPy1TKvLFDRyZZEhye/LreYm7oO5u53pR5oQ8ffLR4INNlSgFGDtR4TIqr7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
	b=gQyhGhPAt7QPLcrYhMQs1jg0U/5QvZ9dH5uc2QQe/kgDzGnTXENOv/AEiedF0aXqN7q9
	 llzQya+AkNrXVn1j1fSs2SooW2F7z4EHOLn3srvL4zEbDwbsSzXw5ByCeQ2rqz4MyXN3T
	 AOfLXDO9TpsibrV1GbkfEUPssl7hT3v6Ygb3bbbH1HVlrbivwQEoh8eojIRzZd5hW/yKD
	 LfhlBk0dZRZzMqKcu4mTIf+3aujDOk63l0dH764FF+oFq1MbdyWdBzCjRVS2NBMu2HWT7
	 SclzBr+nOnTI3g6jonJBUp565rr2d8jvPVfRPvzHxnuLGhRGZxe+EX6WlmLx7Pby4QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X2XgPYWw;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58286606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 03:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X2XgPYWw
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso26450255ad.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 19:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613500; x=1797218300; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
        b=X2XgPYWwfzVTlfg/CH4+1gUWOQCXCyhx0QpceXEai9aHDerLedAZAu2F73MR4xCdEl
         DlsN1To4+rb5wMRVqIHXrItFO9l6PuCctlALFjRWS7CgaTcGffbzqqHmai7EEJaHVjYt
         m9AoUyT6mgfaJwrBVZgpyZhoN93qD0lecIAhOjXM6Ao8U0mUW1MHYhLc/uUwDj9r5zy7
         xeErECYCFAXFy0xkYK6aiLpMgYja0INI4XgI8GRzUustZpvFcEIPkMYwgC53GVhmZoyX
         CNABrervUm1jTekWncXZnDBIP67zoB8jtcB4/MJ5ahg1PXtJ8XW20Ex3EDSqWgYejncQ
         WjRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613500; x=1797218300;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
        b=Wfvp2fhdDgilBcAQqcrRlsiN75b8+s46g1hKEoNxqdWvn7ri6J5v7/S1uwZ4xFmcFZ
         uQVWZ1zkSkGGjR/mXdDoTA9vEZQw7DSp8+4Co03jV4azzXDsO6US4qJOZ178ef2W0j4k
         UGwS2aQp935RujQefuCbGyR9VB4BTQjD76VEiX+vSFC64MA+VmrHF38Snb6Q9untSker
         ntLCbaVs8lwB8lzldlcyU+sfcTFJkvHl8h8djy2M1IuOqcxpySTlCyvdRGe/dGg05SDa
         ZkPaOxqFOftJuhPjPqnKePbOBB8MyUcNaBUHP/PejNl0wmcckAxu1kDMt0fSlOHPw2C4
         R1ug==
X-Gm-Message-State: AB4q+uEYC+2AgVLwgDiH3BTsZGRp3+IC0w3d9DUq+qCwqRg79UCyVEHE
	C4JNG3ZwZ4Z2vwWwuk7qw+L1krjc6waSPEaoLtroFmvvTt7PR1NFQATP9xJbFFlUzi/GTGgmqcf
	Svd81GNdqhP7oImdjQixByt/qvu5WUmtg9X++smv9NaHh1TDcSNdaJNtQfT3TVxU0OfoUedlS4f
	rNCyetmU6NbAMi2JDSgi6In33qEYnlk22rZZnFpoLguibOs/uo
X-Received: from plbmg6.prod.google.com ([2002:a17:903:3486:b0:2ef:b30a:ec66])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2f04:b0:2ed:294c:2b9c
 with SMTP id d9443c01a7336-2f1ba169eddmr75595425ad.51.1796613500128; Sun, 06
 Dec 2026 19:18:20 -0800 (PST)
Date: Mon, 7 Dec 2026 12:18:19 +0900
In-Reply-To: <sashiko-outbox-251556@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261205125237.2290932-1-kuniyu@google.com> <20261205125237.2290932-6-kuniyu@google.com>
 <sashiko-outbox-251556@kernel.org>
Message-ID: <axYlNcjk1Z5mg8zi@google.com>
Subject: Re: [PATCH v2 iwl-next 5/5] idpf: Unmap Rx payload pages above mapped
 threshold under DMA-FQ IOMMU.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 05 Dec 2026 13:16:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] idpf: use-after-free iterating adapter->vports in
>   idpf_rx_bufs_init()
> - [Medium] idpf: early DMA unmap before sync in idpf_rx_splitq_clean()
> --
>=20
> commit 7eb204337944ee9347e5afd898d0150f3523d291
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> idpf: Unmap Rx payload pages above mapped threshold under DMA-FQ IOMMU.
>=20
> This commit adds threshold-based early DMA unmapping for splitq Rx payloa=
d
> pages in idpf when XDP is disabled on DMA-coherent devices under an
> IOMMU_DOMAIN_DMA_FQ domain.  It tracks active descriptor references per p=
age
> in a per-bufq ring and calls page_pool_dma_unmap_netmem() once all
> descriptors referencing a tracked page complete.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index fb6a2ea25dc5d..a21f21cf66ec7 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>=20
> [ ... ]
>=20
> > @@ -869,6 +997,59 @@ static int idpf_rx_bufs_init(struct idpf_buf_queue=
 *bufq,
> >  	if (ret)
> >  		return ret;
> > =20
> > +	if (PP_DMA_INDEX_BITS && !fq.xdp &&
> > +	    !dma_dev_need_sync(&vport->adapter->pdev->dev)) {
> > +		struct iommu_domain *domain;
> > +
> > +		domain =3D iommu_get_domain_for_dev(&vport->adapter->pdev->dev);
> > +		if (domain && domain->type =3D=3D IOMMU_DOMAIN_DMA_FQ) {
>=20
> [ ... ]
>=20
> > +				idpf_for_each_vport(vport->adapter, v)
> > +					num_bufqs +=3D
> > +						v->dflt_qv_rsrc.num_rxq_grp *
> > +						v->dflt_qv_rsrc.num_bufqs_per_qgrp;
> > +				num_bufqs =3D max_t(u32, 1, num_bufqs);
>=20
> [Severity: Medium]
> Can iterating adapter->vports here race with vport teardown on a multi-vp=
ort
> adapter and trigger a use-after-free?

I'll stop iterating adapter->vports and use num_alloc_vports
instead in v3.

>=20
> idpf_open() reaches idpf_rx_bufs_init() holding rtnl_lock and
> adapter->vport_ctrl_lock.  On device removal, idpf_remove() ->
> idpf_vc_core_deinit() -> idpf_deinit_task() tears down vports sequentiall=
y
> via idpf_vport_dealloc() without holding either lock across vport
> destruction, while sibling netdevs are still registered.
>=20
> In idpf_vport_dealloc(), idpf_vport_rel() calls kfree(vport) before
> adapter->vports[i] is cleared to NULL:
>=20
> CPU0                              CPU1
> idpf_remove()
>   idpf_vc_core_deinit()
>     idpf_deinit_task()
>       idpf_vport_dealloc(...)
>         idpf_vport_rel(vports[0])
>           kfree(vports[0])
>                                   idpf_open(netdevs[1])
>                                     ...
>                                       idpf_rx_bufs_init()
>                                         v->dflt_qv_rsrc...
>                                           <-- use-after-free
>         adapter->vports[0] =3D NULL
>=20
> Dereferencing v->dflt_qv_rsrc on the freed sibling vport causes a slab
> use-after-free read.
>=20
> [ ... ]
>=20
> > @@ -3948,6 +4129,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_qu=
eue *rxq, int budget)
> >  		buf_id =3D le16_to_cpu(rx_desc->buf_id);
> > =20
> >  		rx_buf =3D &rx_bufq->buf[buf_id];
> > +		idpf_rx_buf_dma_unmap(rx_bufq, buf_id);
> > =20
> >  		if (!coherent_hdr && !rx_bufq->hdr_pp)
> >  			goto payload;
>=20
> [Severity: Medium]
> Should idpf_rx_buf_dma_unmap() run after libeth_rx_sync_for_cpu() instead=
 of
> before it?

It could touch a recycled page, so I'll check !pdev->untrusted
in idpf_rx_bufs_init().



>=20
> When entry->refs reaches 0, page_pool_dma_unmap_netmem() unmaps the page =
and
> clears netmem->dma_addr to 0.  On an untrusted DMA-coherent PCIe device
> switched to IOMMU_DOMAIN_DMA_FQ via sysfs, dma_dev_need_sync() starts fal=
se
> and flips to true on the first unaligned streaming mapping that uses
> swiotlb:
>=20
> CPU0                              CPU1
> idpf_rx_splitq_clean()
>   idpf_rx_buf_dma_unmap()
>     page_pool_dma_unmap_netmem()
>       dma_dev_need_sync() =3D=3D false
>       dma_addr =3D 0
>                                   idpf_tx_splitq_map()
>                                     dma_map_single()
>                                       swiotlb_tbl_map_single()
>                                         dma_reset_need_sync(dev)
>   idpf_rx_splitq_clean_skb()
>     libeth_rx_sync_for_cpu()
>       iommu_dma_sync_single_for_cpu(0 + offset)
>         swiotlb_bounce()  <-- corrupts unrelated memory
>=20
> When host PAGE_SIZE exceeds the IOMMU granule (for example, 64K pages wit=
h a
> 4K granule), sub-page offsets >=3D 4K land in allocatable IOVA PFNs rathe=
r
> than the reserved PFN 0.  If that PFN holds an active swiotlb bounce buff=
er,
> swiotlb_bounce() overwrites unrelated kernel memory.
>=20
> Moving idpf_rx_buf_dma_unmap() after libeth_rx_sync_for_cpu() and before
> rx_buf->netmem is cleared avoids syncing a cleared DMA address.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205125237.22=
90932-1-kuniyu@google.com?part=3D5
