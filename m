Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325868;
	b=4hulaef+M+aXhRHn5tOUjp1bLlXmMWN8GK7RV+2nbUEWLzgmJPeS+iuLbFAK8VdTGJkD
	 wnr3EgRdXn8mqlgYJdEGT2bdnMtS7OgPNU0XkRQCy7yRkDuwHsVZGOj7WK57Enk7MY0vN
	 Wrg+mdBCrLWP4inRHNTiv9m6WSic2g3+dC2NUYpozyZ2y8VxBUUd/tQaFEO0s6Rwvcc3W
	 EQpSapOeiG6hFt7SS0hIyiRxVDO3tglKBd5uermAW9MUJOOYZFli2JYxr4nX/aS9POPyt
	 NGLWWrCO200YgXGzp497eL3anE0luhM7zO8AqYCVJIJZQ4TkbSG3A2bDuagUnzr9EjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
	b=KEqUVtAapEGi7YoLnBpEtquenq3lNhlKzApL46PjY8B9RBD49OBmMC7GzntF5bevlNQP
	 Pqy8y+gU2UtPA3/6Ib431nJRC9g6OXd4tCU/iWzDszdr4ib7AsazVQvEYnfwE8+wdKcqG
	 ph9uzs4ouq4PUHopBZIQXTqoQPHCTDZNJGWZrqLg9iKNAeGy/IICG1y+YBKKdAnd7dX5F
	 ikVd7/kO20V1PDb0aHyIt9yoUpvSp2khqnOGD+p5x5WbZsNJp1OAIBth33CRPbDhYfq19
	 qYXCCQ1VJSlWypvQuB8nlMSVQ7oLlFrxEr3wv40s36TIrKFP/mBqPlF+SI41aTNtNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEtJLiLt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7PmXXj1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB78606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB78606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEtJLiLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7PmXXj1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tw9l1465479
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:11:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=MkgvYmZQvRRKbVzqvksY0TF7
	nSZW1eJF1i3QNw28Rec=; b=HEtJLiLthLa83nc1zWOidM4MENGs73eK7DxdzjRU
	GynTS97v+lBRyAwL1djxzT7nQrTEaBn9TAQV77nX8/vUOpgl0vtjTRqG3x5b2p7O
	VZF21fkTV1RAPLeHOkFnHVWQMcQug2JDuLqWmwyiCnH3xfZRNRHqLoCS+muuFG51
	sNP0+Vr020dJAIsC8CAtqA5uzR7OqtF77hhfoIUZQeMGPjNBUMGdDGy6AWlNHeFQ
	RgaW6AH4Ob4WBTt4BYK6bnxx8opGoxWe6pC1Hmprz4gKjlceLa5qyvlG2a170Yx4
	wGlo5CLGS3vtgluek61SkrrUPMwivxbflkNPRhE31Chwbw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40xnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:11:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so7004641cf.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 01:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325866; x=1797930666; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
        b=X7PmXXj1G+/p6Z3YcxDfnQK6YfE4kUSgod3CbIx5At9GdEzuG96IKexEiZuGqmJfec
         T3PsTQzmx7g+Bb2zcT6zqqBqOUpyEpYeOulg+Tz02G7pn7Ou6bPcClsZWW5nG3B77fc3
         pdXa8xfGb2vDHzcBMltEg029oB253mcaZTIla3Ahk6wXTK7BX6EaYfP+g/jTnNRZMURH
         Cj9eefgbgLjkSV+jRXRFP/0JN7/h5p8kosz8yEdLUzDa7ph8O77cZiVnRHIH1FRgPOIr
         Ota6gvCnAcmS7e//3SzkwdEULVzGwZlonHYTcZtMs7jTSsIxgKmiVAkYWMMZebPYuBF0
         cdEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325866; x=1797930666;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
        b=R1nBdwfGaQ8dIg7uUiLVGZ5g6/r90HWBCEAufHQUezsQLg1b7OhLNHq1tF5v4PeGVa
         F/fedp+Vy1CeCdV9H/Y6kozcSFmnYhv6GO2ZRpBJQQWEJBjDzifrVrQCtykwPeqyKX41
         ez2OcOZF4c5vCdgnfl0C5YSSNrG5xHzRWmtkdV8xj4UcZMw6oyoHEHMQwpmlbqQCu9Bs
         Xt2KyAc9ztAjYDgC9r7uogHNRRF2ztwmXMkqBDWYtOcqZk2Ag1heo+3BAl93/w48wMNw
         Er/yYF8Pi4bRHQj5ArahOppn+mtsE0kCjnFG5F+T4m5MKsqap8pSey7qY+w9kh+KqojO
         bm5g==
X-Gm-Message-State: APuU4Z/z5b+0IGCVIP9pKHdSEVJqr1AuzUTyQS64P4kYg3o6T9GA/dJH
	LieCtT74eD0UozQiL3X3CM4erEMy7vdzBwHsMlE/TyBemT+tp4z+VP7cRjDD4O53Ct5kkfvDGoA
	yNpba8BNHjOc2OabV8NYuAW4UKm/yd2aI8mG7DC6mEljhM75AOQUAFbKQJDiCzuRylqonND0Nti
	yNRHc=
X-Gm-Gg: AZFdTZeynBVKprqbPuUgwBugJOTvYmI3jP33A6miRvccS+Bquu7qXwv9v+pNktR2+hw
	BDqJGF3aneY0FFtJUHtDWPBLz8Y71Y3h7/Wcj5hqi82poBmhrH8/BQO3l9kzRCKmotwkqLh1fyQ
	/LXP3DmNAz8RpdnX7dvV2XDIEaOiMVeiZnYRWVacxtj9dK6otVOl7fBZ2nSRO2+lrQkXn9CS5yW
	0sqthvKdUyJbnntnEFbiIJOKC58+z+/QZQqeQrG/6ESntq33YLPHw5lxHkAeCjtdE03A/WdL342
	BYQggaN5biuVtnEC6PZ07xxLEz6CWAfxBICNSA9Dt+CPiUP5HMyEoFDzvjNY/+6W9Ad8C8gexHc
	AGXV+wnSk5QQHtqg4OEgKY3dSsEpo3HoHcQqZ4xx6eMtZ/8ab0833vdq4C9tjncZ3Mh07G8ddm6
	U=
X-Received: by 2002:ac8:5d09:0:b0:536:6902:daea with SMTP id d75a77b69052e-5602fdffa87mr35783421cf.23.1797325862995;
        Tue, 15 Dec 2026 01:11:02 -0800 (PST)
X-Received: by 2002:ac8:5d09:0:b0:536:6902:daea with SMTP id d75a77b69052e-5602fdffa87mr35782911cf.23.1797325862278;
        Tue, 15 Dec 2026 01:11:02 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm2006341f8f.50.2026.12.15.01.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:01 -0800 (PST)
Date: Tue, 15 Dec 2026 10:11:00 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net-next v15 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <ayEEJM1cU01N3Cod@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
 <sashiko-outbox-265383@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rOTWE3xz8SYRLVBR"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265383@kernel.org>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21042b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=c92rfblmAAAA:8 a=9-oL1CDOUuLdG9KjWioA:9
 a=wPNLvfGTeEIA:10 a=g3VtOdpvn6sPgSsHZeEA:9 a=uxP6HrT_eTzRwkO_Te1X:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: ObMM6BATMyidfTZmDhjulPPGxur-ZOqp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX0Tki6JNI7f1e
 Tm028whHvQWuO75VkVJZHBLf1G0/iemGm7f57tLsw908Dazn9N7xkCYPVrRc68qmvOXz6jD6T2+
 cW8G3OxRqZwRclj9bnp3FKY1P5GUIJ7gSaTT88tK7sCUCvZTKHWZlbI535KDyWEnlaaPcCJk1r9
 lvfuTRKneLCUVZVLWMoDjssex/ToBiQkaeOq0Iy6zbAVQJc70aa++lQatX8zert/tZEB0fZF3xU
 hlZDn1exnVEweKCm+mgCx18MqQaIXWDCVD+WIQPVSygg3aYA0mrPqtjnB6INepNFdWWhTlZFjtl
 oWN/iDH6Sq8xW24YCE5AHxoobuaq4vLML/1UWnVty7L+jHGOgioHB+G3W9l3nPY5DaZrvxd8cFO
 Uca4Cm9xc8blGodZu6xfH+9eZsb7ZVb3oOLPKYnlXWxznRLvb3BWKfWI28vX8L7axtizAX9zcgH
 wUnc6eg+i5qGY4hFdDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX+q0UbeNxjYA+
 NqHQQGBpbq/97EMKJompXBdCaFWhhblZjjI/ByO3wHo57wpopEP7w+4VzZmjEuxoB/bhxBi9eSR
 T8z3mHV9KWnh5jTEuRz5u+sB8GSSJkw=
X-Proofpoint-GUID: ObMM6BATMyidfTZmDhjulPPGxur-ZOqp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

--rOTWE3xz8SYRLVBR
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: TX descriptor length overflow in
>   stmmac_xdp_xmit_xdpf()
> - [Low] net: stmmac: stale xdp_frags_truesize after
>   xdp_buff_shrink_tail()
> --
>=20
> commit 044f810601a0470c044579244ba47600cb00338b
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: rework stmmac_rx to support XDP rx multi-buff
>=20
> This commit reworks stmmac_rx() to accumulate multi-descriptor and
> multi-buffer RX frames in an xdp_buff before running the XDP program and
> building the skb with xdp_build_skb_from_buff(), and registers the page
> pool fragment size via __xdp_rxq_info_reg().
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 69eb78a7fcc77..d6c9bfa25338b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -2353,6 +2351,10 @@ static int __alloc_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  		goto err_free_buf_pool;
> >  	}
> > =20
> > +	rx_q->queue_index =3D queue;
> > +	rx_q->priv_data =3D priv;
> > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > +
> >  	if (priv->extend_desc)
> >  		rx_q->dma_erx =3D addr;
> >  	else
> > @@ -2364,7 +2366,8 @@ static int __alloc_dma_rx_desc_resources(struct s=
tmmac_priv *priv,
> >  	else
> >  		napi_id =3D ch->rx_napi.napi_id;
> > =20
> > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> > +				 rx_q->napi_skb_frag_size);
>=20
> [Severity: Medium]
> As reported by Willem de Bruijn on v14 [1], can registering
> rx_q->napi_skb_frag_size with __xdp_rxq_info_reg() let an XDP program grow
> a fragment past what a TX descriptor can describe?
>=20
> On 16K-page (or 64K-page) kernels, rxq->frag_size is 16384 (or 65536), so
> bpf_xdp_frags_increase_tail() can grow an offset-0 secondary buffer
> fragment to that size.  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment
> and total lengths to stmmac_prepare_tx_desc() without bounds checks.
>=20
> On GMAC4 and XGMAC, dwmac4_rd_prepare_tx_desc() and
> dwxgmac2_prepare_tx_desc() mask buffer length to 14 bits (wrapping 16384
> to 0) and total frame length to 15 bits, causing malformed frames or TX
> DMA errors.
>=20
> On legacy ring-mode descriptors, lengths above 2047 or 4096 bytes also
> program BUFFER2_SIZE even though stmmac_xdp_xmit_xdpf() never sets a
> buffer-2 DMA address.

This issue is already fixed in the following patch:
https://lore.kernel.org/netdev/20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc45=
6967ff@oss.qualcomm.com/

Regards,
Lorenzo

>=20
> [ ... ]
>=20
> > @@ -5885,6 +5889,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv=
, int limit, u32 queue)
> >  	return failure ? limit : (int)count;
> >  }
> > =20
> > +static bool stmmac_build_xdp_frags(struct stmmac_priv *priv,
> > +				   struct stmmac_rx_queue *rx_q,
> > +				   unsigned int len, struct page *page,
> > +				   unsigned int offset,
> > +				   enum dma_data_direction dma_dir,
> > +				   struct xdp_buff *xdp)
> > +{
> > +	dma_addr_t dma_addr =3D page_pool_get_dma_addr(page) + offset;
> > +
> > +	dma_sync_single_for_cpu(priv->device, dma_addr, len, dma_dir);
> > +	if (!xdp_buff_add_frag(xdp, page_to_netmem(page), offset, len,
> > +			       xdp->frame_sz)) {
> > +		page_pool_put_full_page(rx_q->page_pool, page, true);
> > +		return false;
> > +	}
> > +
> > +	return true;
> > +}
>=20
> [Severity: Low]
> Does passing xdp->frame_sz to xdp_buff_add_frag() leave
> sinfo->xdp_frags_truesize overstated after FCS stripping?
>=20
> When a multi-fragment frame spills 1 to 4 FCS bytes into a trailing
> fragment, xdp_buff_shrink_tail() in stmmac_rx() frees that fragment via
> xdp_frags_shrink_tail() and decrements sinfo->nr_frags without adjusting
> sinfo->xdp_frags_truesize.
>=20
> Because xdp_build_skb_from_buff() uses sinfo->xdp_frags_truesize when
> non-zero instead of nr_frags * xdp->frame_sz, skb->truesize is overcharged
> by one page_pool allocation whenever at least one fragment remains.
> Passing 0 here avoids this since all stmmac fragments share xdp->frame_sz.
>=20
> [1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261211-stmmac-rx-m=
b-v15-0-ab1c157583c7@oss.qualcomm.com?part=3D5

--rOTWE3xz8SYRLVBR
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEEJAAKCRA6cBh0uS2t
rEURAP0dFgcRNVgobRg2DD2Yr1o/X3lIvzMabYMkmLYVbifbYwD+M/2R9Dl/oz9+
Zydt2Bu373YTjykOAhzUorSyEiVe/Q4=
=lx9T
-----END PGP SIGNATURE-----

--rOTWE3xz8SYRLVBR--
