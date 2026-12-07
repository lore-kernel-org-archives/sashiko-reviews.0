Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610391;
	b=E0VyTgiftDvzV5jrLbkKpcWhE9rws5ajoM+VyBFDIA1EDH3ypOlVfrmUZ4QWGm50Q1wq
	 GKy7YyOcKeM3DEnc+AzBUBiL5vUAh1gnttr82z5O4AtjMtLOPfjnYHgX4+9Cxa2Vy8w74
	 G9WZrRePFBo+59DxMfxTN+RH16TyXahypkeQW919fdONBh2eViCOB+ihtWVV4zTQqiBfi
	 /KcO4RizdGcE0DRkcYspoceOhVfFI+aABMXBnuRfNfmWnEWsp7xu6fWc/mKg319rKmLcc
	 1aIH0xxX4J6GkCJMKxzOYW2TDKi2dGUoALZAiVKQEczPLjt6U4vXBfRqdpgoacAXQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
	b=4B+LeFlEYWJz3SVTLTYB4WwCEi9vyLHuQHk09YU10UDiVe28mSin2rltk8yzmIqKOsoi
	 yAlhRtKFSjC+bvIkuEk4p9HtvF/OJvAvo9mulj8HYsREZ2LQB4t9uIog0JldRuB48yEUL
	 XuG0tc4ifldsG6VhQnrYPL200GTG5CrJR2cctY15AzjWkIc0adtqq7j/a7j298wPkwP2U
	 vhkOgRdhqS2Zq+/6uYH8b4/+9xTnTagpASwCX1z/iYMw+mk85sbtU6bOQbxR7unwp0263
	 qQZR7Hee5Y9aj6h4+X/c8sUHkImxX27y/8qv8pAVNL8k8rVEJpzhpP7aPtD7ZklRifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YxwEqHen;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338A5606A322
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 02:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YxwEqHen
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1614349a12.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 18:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796610390; x=1797215190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
        b=YxwEqHenRtkt1Nu4UHm/zFhFUCWdEXuGIhL884g1voFHi/VepoSftADmMWYTGYhtpR
         8HmIWzITXRjoybEcDlfPwbu8PHWDSTnVGBnyRXpF97nmu0xClNz6C0JsQnmTuA8sUSxb
         drnHZfnHmndkEL+IfZary7XC0YAeZHyksywVatPrGuVre+IrCabiKt6Ut4FKYObnTrOk
         sy2o+WmjSLAzDJ0B2znSIBE2TS2qZ+H/v8ndAG/cYPkM8QVFiQT+E4qOrYwWJklTIUor
         unhnJ52dMRFSWgXa5h3jDqw4NVYC7C7IcDItDj/NbD1rKakj08NuL84q+taXe7+GCCNH
         K+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610390; x=1797215190;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
        b=FHEYv3b2keGHZrvcjmu11kxteDI8Gmeid10/T/iP+LPkb5xx+1vw4vZq1BhwQXienl
         ORizXIHLgFNGMXNAvk8wfUBHhUUKYlazxNOLdEtqW4NPgWRqPjvQL1Gdh2xPOEhj0y/A
         Bz6Iv86Gzo0TaY2AY+FfbbCmCZd71DOexxfwf04oj7q4FcCdnOYKOZiYztBgIfwud+MV
         t50q1cuPSPrDj2qrVCmNsbQc3/exCI+g6IqVsQ48yzsfJt6dd2vuGSN+rcSBlBwm7twh
         9SU7zUoas9/SVr5zXt2Hh4yNGiNoyw1hsBWCYNs41nhslAUyvYJsk4WUWyrc+8L/E63L
         Cirg==
X-Gm-Message-State: APuU4Z9tOgIwbxlCIv4KoCsSs2QaSyo1C9zy2HkAw+KGvxoE9oAOSaXM
	mZyjK1fvZcbUqGs7hx67Rl5+Lr2fsJeUG4tzuY09EqB+6u5VH1a81JFciScxDQwbZ/j3H962rUr
	SYFbfUHu2oif5tORr5KrTE9G7YZOxf4arBxgHadxmO/15haz/5bAaFUy9EfU+ig8Goxa2p1tMs4
	2TRKmOQw1L4LkSTcS4UnWnaQCOYV3nLtiiU4qrTTEBheS72dXy
X-Received: from pgjk1-n1.prod.google.com ([2002:a05:6a02:81c1:10b0:cc7:5400:3218])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:8983:b0:3e3:37ff:3797
 with SMTP id adf61e73a8af0-41562125abamr7836006637.45.1796610389717; Sun, 06
 Dec 2026 18:26:29 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:29 +0900
In-Reply-To: <sashiko-outbox-251549@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261205124319.2264197-1-kuniyu@google.com> <20261205124319.2264197-2-kuniyu@google.com>
 <sashiko-outbox-251549@kernel.org>
Message-ID: <axYZQ8Khu5n4iiFm@google.com>
Subject: Re: [PATCH v1 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 05 Dec 2026 13:07:57 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] idpf: empty descriptors still count hsplit_buf_ovf in
>   idpf_rx_splitq_clean()
> --
>=20
> commit af024d94ffa2c65eeae02d75ee9e7e6166de24ad
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> idpf: Avoid double recycle on empty packet in idpf_rx_hsplit_wa().
>=20
> This commit guards idpf_rx_hsplit_wa() in idpf_rx_splitq_clean() with a
> non-zero pkt_len check so empty descriptors do not double-recycle the
> payload netmem.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index e3a68b4e97d59..c4fc046b041a7 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -3699,9 +3699,11 @@ static int idpf_rx_splitq_clean(struct idpf_rx_q=
ueue *rxq, int budget)
> >  		hdr =3D &rx_bufq->hdr_buf[buf_id];
> > =20
> >  		if (unlikely(!hdr_len && !xdp->data)) {
> > -			hdr_len =3D idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
> > -			/* If failed, drop both buffers by setting len to 0 */
> > -			pkt_len -=3D hdr_len ? : pkt_len;
> > +			if (pkt_len) {
> > +				hdr_len =3D idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
> > +				/* If failed, drop both buffers by setting len to 0 */
> > +				pkt_len -=3D hdr_len ? : pkt_len;
> > +			}
> > =20
> >  			u64_stats_update_begin(&rxq->stats_sync);
> >  			u64_stats_inc(&rxq->q_stats.hsplit_buf_ovf);
>=20
> [Severity: Low]
> Should empty descriptors still increment rxq->q_stats.hsplit_buf_ovf here=
?
>=20
> When pkt_len is 0, no header buffer overflow occurred and
> idpf_rx_hsplit_wa() is skipped, yet hsplit_buf_ovf is still incremented.
> Moving the pkt_len check into if (unlikely(!hdr_len && pkt_len && !xdp->d=
ata))
> avoids the extra nesting and prevents miscounting empty descriptors.

Indeed, will update in v2.


>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205124319.22=
64197-1-kuniyu@google.com?part=3D1
