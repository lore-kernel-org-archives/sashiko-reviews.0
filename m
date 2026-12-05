Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497901;
	b=4VAlgdBQjEgiA2xrb/QL7c1fRHUxbV1nEMwAvZXyq76FgTal5nQcX4mx510dIx/U2W5a
	 Tkhw5olVjcgTlFN0+aa11pl4d31E9YnrMpnripXckHOv/dEBkN1nl1m4R9xunqalkBtF1
	 SgM7+7UMMzaWdGdwUghUIM2vEY4suwddOZrbVR/zr4rY6enDI53jbBYpmP1yaq4r5z8q8
	 o3y3+R+Z5Plk2ILjZ/FEWbCrkl31Bc+nnakUTbWj8sP/cLArWwX3SgYcYPRx7w4LSwi2G
	 rsuU9LFV5pA8hIxZn2NdSBHlpBsrtXl9a61CyLhVL6DIJxzo+lAkFpElIVUeV3g7Eqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2borCEqucDpcE4fxPbDDcBKW5UlkD7KjQb357DMl8/8=;
	b=r65++1d7nYnr6Xogma8VuPRaSkoYr3+bN/VeX2D+Sk5WNyUSXl5pPk1XJ36hFGXPsVh7
	 +OBPVJkaqvzjYli3II0a7G2gyG0blZCSPkrkIw+wvwKPkDqhjC5n9wDt0eWM5rB6KBHZp
	 p1Swe+uR6sAr6e/Rtq5WaqW1Dspz/P2zYODLWI6/4+CDehziz3zRmw4izkWW6g3P3SUQ5
	 Ey7eGfCzg1hWVT9DXhdBBcasTt7QzHKU/zQ7xFQZ/fy04FZxqxTfOWTh845XVvVAsIDjF
	 Vj6fTtm+322Xwf8s9Mkc6OAFpH2VzXTw1KaEEg+fCLJrl984D7H7RSHX76f0gO7xJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MryOcZSY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmHDGMFj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ACB606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 19:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7ACB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MryOcZSY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmHDGMFj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmsmY2277555
	for <sashiko-reviews@lists.linux.dev>; Sat, 5 Dec 2026 19:11:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2borCEqucDpcE4fxPbDDcBKW
	5UlkD7KjQb357DMl8/8=; b=MryOcZSYh5d7m4S1L78RxlNG0rkM5ceowMH66o6U
	Yj9g1aZTtAtmStfeAbAcMY6Y+vhZRxqdgFrWz6zXaE5k5qzvR8M+3q73i4qh60hL
	d7Daf5yT4C1Nieq6ZbZ3fHUtfGGe0tSDHzUHsyPMACZ35sV5mG6bDpqNvyTfGswA
	cBZWa50ejQgkJ6SJo2AmiQ2lB8LNn0FPHkkwn8VKrEZ2oucQL7//4qZPlr8zOJz0
	ZisFHOcqCJ+wlPTuK1ZisF4o2hnjiKWjqex2ItaJBhkjUAKuHHgMgchZ2BjKASRw
	w97NvAwjcJq+cBU1RL0NiMCc417hWo/Dj1nLjU74Swq/+Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk51vbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 19:11:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so358410885a.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 11:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796497899; x=1797102699; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2borCEqucDpcE4fxPbDDcBKW5UlkD7KjQb357DMl8/8=;
        b=HmHDGMFjVtrEENGjfGfWT+b/1PELSH+2mAu7SAddl+YEjZxblzgyhIU0wKjsyxiO3c
         dgvs0kybjIsjfKxLWVnfomQ5B9cz228MF2QYuGQgamhlrYpWZFsNGGSK4JlSVjMAJ52H
         jzRODHRbsCn8NM8arBFuvSuXyOj7pN+rnv5MG+Wv+IH63Ah50bH4mmFaDqIwCccKCczA
         CIUD4gHbtHxOwlqb8XWxlxsqpkNkZsEwVViSsNW7wo6GjbWUAX/HHuap4Oeu5I00Jr73
         kKAGEuI3g+JhArMXboT26vBJagNkzikUPwTYpeXx75oox/pfthgkydnf3tM2lDUWMPdX
         UvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796497899; x=1797102699;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2borCEqucDpcE4fxPbDDcBKW5UlkD7KjQb357DMl8/8=;
        b=xRQprH9Zp0zUjyg1aeGnLQwqaqmnsJMuAiFA84vAJ5a3ztHI0BftwnJS1UFRLyao0h
         +NzW/8olMI/u39MpVGhnvKgPmQWeuUdxyQynWhw1xyu8mj0Az7AKYZR9oHDjxqKo89Bl
         QJn/bdJhOydpWOFnETXb7wlspE0sMSlaBCiohaZR1/RSzjPaUd7gfxjKz8DQUXdjX7oG
         hjd0fA+qRtOKv1xBtZQNDIHsoe40c8d7xzV5i/gJUcow+JaFKy09pejykf/PzD4VUaOt
         /014rfcxkmPTzBrXVfZ5yOkyxUjM12ekg1eLpo2BHjHp9dmJJVW0jdr4ns3Ha5SRQUsW
         OVZQ==
X-Gm-Message-State: APuU4Z+60wgdehJaNTudjp8hlNVEmmueMP0WEBG5ZtE9oLSbIf4nUd/P
	HOlGxiMWzQO0blgn33AsBeSPYyTP0RHM4xJTLLqFxQ/2aWdvE6fYbB+zmJCC2GpI+R7ZO7pDzgr
	t2mvzxlXScKcT3uV7GhRsKb6yfiqjYNHPQIMAkR1635yyUoNnj1cXsTEHIc/OJ9VQvf3Jxr5tj/
	nf1Oo=
X-Gm-Gg: AZFdTZcnHaAT4V55+rxhN4WUDPCl2p8yQeVSNptkVsQ/xdByYpng1FRttYhULyx8kaM
	kBEZfBoSxRXiIL7rYWWAbr7fANI8FnQNBt3qo0EljUfxV9lKRaK5Tg3NeU531aCtNFmFPeG/9XT
	Cedi5oXIU4gF2fVVdPAzpcS4HaLtJJIUI7uK4eiJ2fBvi7D4Kp9kEbB0V6kOOs1GjnXHImUgOsN
	4mCRls9bhF8Jaym4mdv4/b8ug9v9O6JqGzFZb2vjhC7cFmC/OXWoFqpn4G9KM1TiMdhvXLmpZC2
	RVybHxutGABpuv7ZWlgyH+WX4Oh1oQdD0KQ9MhKtY/4L17YPtxOmDywVN6fRwuIWW/jOeSl2l5o
	zuaZ7DuAAuCOJQyNIFrx3YR0ZPlN6XMjxN0A6m6lXeC+FuGyDdqNrXjzou92ahg==
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr940577385a.69.1796497898617;
        Sat, 05 Dec 2026 11:11:38 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr940573785a.69.1796497898107;
        Sat, 05 Dec 2026 11:11:38 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm143429845e9.10.2026.12.05.11.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:11:36 -0800 (PST)
Date: Sat, 5 Dec 2026 20:11:36 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <axRh6CuU7xg-aXnr@lore-desk>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
 <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <sashiko-outbox-251407@kernel.org>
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
	protocol="application/pgp-signature"; boundary="1roVU9ceIENsVKQe"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251407@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NiBTYWx0ZWRfX381CDnQOP+JW
 MoARTfdseFxMG/4/ASKM9byBT6pr8W/QZP2YHxZtkR2A2qvAAE6fC2QUIGKzj7qVquBaXPGiHNR
 sB0jAMEi+IC4U6uX+n+ZI6HRQI0t1i4=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b1461ec cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=lw54HGXspM6MOpuECR0A:9 a=wPNLvfGTeEIA:10
 a=hrFYEkL8BzONqRuN580A:9 a=IoWCM6iH3mJn3m4BftBB:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: gurQtkBlfvt-UkwBIIbL_hbKiE3Rhv42
X-Proofpoint-ORIG-GUID: gurQtkBlfvt-UkwBIIbL_hbKiE3Rhv42
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NiBTYWx0ZWRfX8b4x290sHmct
 FFRx24+/gIeGmZXLF5Gw4NhzAZVcFzhIuPLr24OE423ktRKLnm09c+zmlAlGMuicH1S4PwtUfpZ
 0qy3sRXC+cODB5KfG5KG75eTICSAGdNB0wGIV9q2q5gz+f9u8LWrvXbvkJECVmUojrZoWoSuTDw
 VX/o0TkgtaVzsLDVIhI6KVpzvXatkLGrkG9TaPDYzkhgS1q0tAUvVi1lCSjWUrfNezM4mPSm1LZ
 P72UV41bFfWvGFQgGWoMC5BK0iWRuY7VMSwZVokQoMgtE/Auc9tjq7qrNXAIAhEAdXBa3olhu0y
 TYCMQAlY9uj4y1GRwhKF5zjfnDkk0hNx7OhGOXvPcwe8QX7IRm8pLZcTQn6o4xVYMtqVMXPamqn
 5RQNABJzchJyButg9CfaUftJicfXdq1sxRIgh8Us6nh7e3h81EMKZljN6pUG34UQ9h+cH+qBf9T
 SaJDFdq1ABwGpHR8LOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050076

--1roVU9ceIENsVKQe
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: stmmac: stmmac_rx() copies uninitialized ctx.xdp to
>   state.xdp
> - [Low] net: stmmac: stale xdp_frags_truesize after
>   xdp_buff_shrink_tail()
> --
>=20
> commit 60febdab2a5f659e2de10ff9559c6cfd968ef63a
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: rework stmmac_rx to support XDP rx multi-buff
>=20
> This commit reworks stmmac_rx() to accumulate multi-descriptor and
> second-buffer frames into an xdp_buff before running the XDP program and
> building the skb with xdp_build_skb_from_buff().  It also stores the
> in-progress xdp_buff in rx_q->state across NAPI poll boundaries.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index c429cb9e1ccbe..0edc92d5fb306 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -5879,6 +5883,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv=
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
> Can passing xdp->frame_sz to xdp_buff_add_frag() leave skb->truesize
> overstated after FCS stripping?
>=20
> xdp_buff_add_frag() accumulates xdp->frame_sz into sinfo->xdp_frags_trues=
ize
> for every attached fragment.  When a frame with two or more fragments has=
 1
> to 4 trailing FCS bytes in its final fragment, stmmac_rx() calls
> xdp_buff_shrink_tail(&ctx.xdp, ETH_FCS_LEN) -> xdp_frags_shrink_tail(),
> which frees that fragment and updates sinfo->nr_frags and
> sinfo->xdp_frags_size, but leaves sinfo->xdp_frags_truesize unchanged.
>=20
> xdp_build_skb_from_buff() then prefers the stale non-zero
> sinfo->xdp_frags_truesize over nr_frags * xdp->frame_sz, overcharging
> skb->truesize by a full xdp->frame_sz allocation and slightly reducing
> effective socket receive buffer accounting.  Passing 0 for truesize here
> would let xdp_build_skb_from_buff() compute nr_frags * xdp->frame_sz from
> the post-shrink fragment count, or xdp_frags_shrink_tail() could adjust
> sinfo->xdp_frags_truesize.

As pointed out before, this is a latent issue for bpf_xdp_adjust_tail() and=
 we
should have a dedicated fix for it.

>=20
> [ ... ]
>=20
> > @@ -6138,21 +6110,28 @@ static int stmmac_rx(struct stmmac_priv *priv, =
int limit, u32 queue)
> >  		if (!stmmac_get_rx_hash(priv, p, &hash, &hash_type))
> >  			skb_set_hash(skb, hash, hash_type);
> > =20
> > -		skb_record_rx_queue(skb, queue);
> >  		napi_gro_receive(&ch->rx_napi, skb);
> >  		rx_packets++;
> >  		rx_bytes +=3D len;
> >  next:
> >  		in_progress =3D false;
> > -		skb =3D NULL;
> > +		n_descs =3D 0;
> > +		count++;
> > +		continue;
> > +error_free_frag:
> > +		if (n_descs)
> > +			__xdp_return_buff(&ctx.xdp, true);
> > +		in_progress =3D false;
> > +		n_descs =3D 0;
> >  		count++;
> >  	}
> > =20
> > -	if (in_progress || skb) {
> > -		rx_q->state_saved =3D true;
> > -		rx_q->state.skb =3D skb;
> > +	if (in_progress || n_descs) {
> > +		rx_q->state.xdp =3D ctx.xdp;
> > +		rx_q->state.n_descs =3D n_descs;
> >  		rx_q->state.error =3D error;
> >  		rx_q->state.len =3D len;
> > +		rx_q->state_saved =3D true;
> >  	}
>=20
> [Severity: Low]
> Can this copy uninitialized stack memory from ctx.xdp into rx_q->state.xd=
p?
>=20
> ctx is declared uninitialized on the stack in stmmac_rx().  On cores using
> enh_desc_get_rx_status() or ndesc_get_rx_status(), a first descriptor
> without RDES0_LAST_DESCRIPTOR returns discard_frame | rx_not_ls, so
> stmmac_rx() sets in_progress and error and jumps to read_again without
> initializing ctx.xdp, leaving n_descs at 0.  If the next descriptor is st=
ill
> owned by DMA and the loop breaks, rx_q->state.xdp =3D ctx.xdp copies the
> uninitialized struct (and the next poll copies it back).
>=20
> Even when n_descs is non-zero, xdp_init_buff() and xdp_prepare_buff() lea=
ve
> ctx.xdp.txq uninitialized, so copying ctx.xdp by value still reads an
> uninitialized field.  This can trigger KMSAN uninit-value reports or
> -Wmaybe-uninitialized warnings.  Guarding the xdp save and restore with
> n_descs and zero-initializing ctx (or ctx.xdp.txq) would avoid both.

I do not think this is harmful since ndesc is 0 between two different
stmmac_rx() runs and we do not use the uninitialized memory.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261204-stmmac-rx-m=
b-v14-0-5506796fd39e@oss.qualcomm.com?part=3D5

--1roVU9ceIENsVKQe
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRh6AAKCRA6cBh0uS2t
rDC8AP9gPdDFgoB3X8Pfy+j/wY9nScXqMz8y3SZvXVsedGn3XAD/ein92M1iaO+o
sKVK05B3sC2Bsp2f13IIxsicukI1aQs=
=3NPU
-----END PGP SIGNATURE-----

--1roVU9ceIENsVKQe--
