Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896768;
	b=V021xL0+ePrKNWAX3X8+YK33bTg/faEPDayo0/kQEDj9+ZpaVN7hhHgTVHF8cIaL9Jzz
	 ULxcIQHGr+FkcSKjukMBmfuoBdKeHAO2rsyO5hgWdQ8DiNGPP4nzOanJqQPxQ/PSFi1DK
	 iMyH4XCTNE2h2eI1LgG6wN0S9byoI0Nk7Ryudvwc5ndJ3YvMshdNYRN53M+fQMbggR1/f
	 PhyrX7A6o7h151skBmupjzXgcqHTjt1ZShZvBCqofxvOoq6xPc8sECMLIimTcBpg677OP
	 4tzPnWEcqXS0eobAucUEHVJtKEcMcV13SRRz9tVh3x8wkWi1CKQ6ukyjQjSp7qC3Lqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
	b=YJaLFH1pYUv707JYQuCl/nRcTVdbv2vSMlR5I1OHFNSajzqRXQ6IUuEM1UgTcrSeTQ9g
	 0Dz5/fRw98ZUO+kSgtXzSc2nFuB/z/hvZAswYMBBIHYiH3Aw1O7OlWPosumGZCHhlx6r4
	 3Elat6NGJKAUOdvGj7FxDSSZwXD3E3zgkwpfp5ELW2PEiQql4lCBzAcvRpD0XF7jdzuht
	 zOX4KWF+ztQXtyBOUyl2Tnm74zvGsBgyQHsFpjnFgtQZNLAc0+38QKli5LK5CIjGP/41r
	 Ahe3PfTVnBgeYQ7I5vHKmWBL8yOZ4d7Lx+b4TWYeNPvTsND469pjXyqMIB1ncTPInww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABxjCo4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7EC606A683
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABxjCo4m
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-5222b1b30b6so5088048fac.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:32:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896767; cv=none;
        d=google.com; s=arc-20260327;
        b=eZDh/WI4AgWWmERYUNCEiQbSEA/f4ZhMeELULBpOnVrcb6kLQNK3XZwZndXaYJT3Qu
         DcgfOYFNnPjWAtmIJ5jqM8Ve3hwCpQGdzra7GVCTlln1QB9SbPvK3+95dctmL/4rkyT4
         ba/6nXMeQ7G40VAMddTLwUUFZaLRAvzI3hBeFFoykLVpoBpmnMaeMZRxNTtloJJBd9i8
         +36sgKrWuypWZH/N2QGpoGP5ZAJdzbGME+a/51p9O6jwzfJb4TbeZVTVu0DgyUuJt4qQ
         Y0RHZ7fG94ktiKS+Ezi8rYo8hgWPCpWk+YL4PiQHdsuPOROi5TOyODdnzuN+m3LxoKE1
         G7Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        fh=tf+uvJJ9edFp5gJc5B63t4xlR0scMQRHMBiqBlbx8X8=;
        b=dHsogrEXmfomRempkDXIy8JpEdmj0VjKH93h8tz34N2WCMRCllLevUukrBRY8qmxhI
         JrJgntPyZPgG0QM7BWDnYnti32DP+FexA5Phx/abwvzpFjsKnL+fzC2DWOp2wwAVS2pl
         3nMI7LYrEfvwgrNarI1mVvhQtA3QfKjPx1rioZBFRiAbRjZtQcaYpxJyk6EPYQqXD4Bi
         M2zyuo79mt+Bg7yqZfgiAqsKcaSp4UiStMJHIllyYtvR+ka9jcgDjJQEEonz73PVkJb2
         uhqimdykfDWGKidSHsJvvwuwmMyYP+LQJFT+DHom+cR+DZB/l/LGRQYNASb3gPCQGInP
         /nxw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896767; x=1799501567; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        b=ABxjCo4mrnMlQNyCQuywyaN7LZgngoPo52z9TmdvCYz7FPK77wuS+c95tZ8huGfu3G
         me5IJ0YUs4zb1t7+ICRfJZo4IqcEA5HUSDCu0No4QON5k491+lvDsL74z66c0nwR2RPc
         qC3W/AI2GxCYdG9vjjVDdGvEAPbinA7lHwtpF44ZvFe84IuarUV9Yf8fF5LO/qUSx2QX
         bmNkUKkQQDc1KwvrlwF+qL46VSfDp8NTDlKcmX1Et5WM2b5fej27AiSHXPrYsA7JzxoW
         d6wwBBhD9/+4j2M8+QAVBQ54UeomkIT2VS5Nf1y9spZ5IB4sE59zuiFGOo6qgvI6ubTv
         nIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896767; x=1799501567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        b=EobeAT4tuCxmb2x7seqTgqHK0o+RZ0alAGkoazGh+gMeiD1wNdi8wl96EHqq3EZrP4
         GaTnxYGoXLKfYq2/Ui3MOES8EXMZG4yY1OaPlA9nIumL+RLMtX70vqMsec8o/roiYO9L
         yXYgtEYvEKs439xOCdBj3g5zjmiz6lFS60X1rClW2x+FgttADAS1rGcpX5dH3ihzavlZ
         qJm0zDZqweJ52bMkFpvNKRil3yV75g5Lrvz8CCEakTXoMu8s0DiytVEs23sJxufi/PJp
         uZdWn+4z1MA5kUEjj5ocj0+ahxaI8T72uzV4gwaLSZ6oP0ytt1mwwcKZz9xb0UgIEVYp
         noog==
X-Gm-Message-State: AB4q+uHEDU/dUS7sJTYoSkylMcrtINfl485O6k6zMVzi89fc0ZC6rG0R
	lif765ajF8TlV/L29DdwtVHMILh4nlRGkAAyrD80eHW3YQemD86ID+02Q0yZnHDbu6l4WQDg9i2
	/RC0ZJdoW4F5KXFTshluSU359sFuC5XMwJQ702hs=
X-Gm-Gg: AZFdTZed6laXt/9ypqrf7O+cArsDvbQ+53b4M0oSvJao3d9SlpNU5YmF0I+osw4QfMm
	Q1TzgX962oDP47zmwgg+dWMivcYZ65TsA+5084hlxDgDPyAjj0SktxGjCpKpPLw2tdJiIaKOKy+
	wqlC4P905NgF8DiOqlsNpQJu7dPJ4ch61+lpXunqZeNTTCJ+mVYQ4CZLS8vPOcygoqmwkC7Bkkd
	yOnR3D3SBH+xkXAHgpSQJhif7l6seWdv8Q0sCqOURqXaswvxnhSHt6oED2XEgzKQ88YIVVWnYZt
	kttttYHkliY3GufQSElMK41cvRllrAIELBVVBqsPpI7djXFaAHzRP00IGy/q24NPp5wMlJE6DAR
	cq0KRJObQoW6YmbSdbPprPORIYaKIVvG4bMdmOhoMnM+objE8KGvXAaG/i5BtAUsaoV8wgYj5aA
	aJ3i8wqBUhzVKkog0lc+uWm0T34KFD2sVT1Urz0kx29yHIvne9znWyDUG/izcmcTANbRm12A0=
X-Received: by 2002:a05:6870:478d:b0:4c8:1104:d1f4 with SMTP id
 586e51a60fabf-51a783e0013mr31192186fac.44.1798896766681; Sat, 02 Jan 2027
 05:32:46 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-4-kerneljasonxing@gmail.com> <sashiko-outbox-295152@kernel.org>
In-Reply-To: <sashiko-outbox-295152@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:32:09 +0800
X-Gm-Features: Aa3M54o32S4cnrDQwuY3udtYBD4HRraAGP-77YtzSSxWehVRpnsMYCRpopgNAXw
Message-ID: <CAL+tcoCGEFfFgb2ex-PS4v_5gyWJC+zrfsWK5g_rer=2Wcsfjw@mail.gmail.com>
Subject: Re: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to
 fix UAF and pointer leaks
To: sashiko-reviews@lists.linux.dev, Willem de Bruijn <willemb@google.com>, 
	David Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, 
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, jacob.e.keller@intel.com, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, dima.ruinskiy@intel.com, 
	Kuniyuki Iwashima <kuniyu@google.com>, Richard Cochran <richardcochran@gmail.com>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ maintainers && netdev ML

On Sat, Jan 2, 2027 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] igc: data race on adapter->link_speed in igc_ptp_rx_hwtstamp()
> --
>
> commit 0432ae97b344cdcba75f38973e7585ff95621835
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> igc: convert RX hardware timestamps in NAPI to fix UAF and pointer leaks
>
> This commit converts inline RX hardware timestamps (timer0 and timer1)
> directly in NAPI via igc_ptp_rx_hwtstamp() instead of storing the raw
> ctx->rx_ts pointer in skb_hwtstamps(skb)->netdev_data, and removes the
> ndo_get_tstamp callback.
>
> > diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/et=
hernet/intel/igc/igc_main.c
> > index a3b153bbb081c..beed42ee0bd5b 100644
> > --- a/drivers/net/ethernet/intel/igc/igc_main.c
> > +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> > @@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_=
ring,
> >       igc_rx_buffer_flip(rx_buffer, truesize);
> >  }
> >
> > +static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
> > +                             struct igc_inline_rx_tstamps *rx_ts,
> > +                             struct sk_buff *skb)
> > +{
> > +     if (!rx_ts)
> > +             return;
> > +
> > +     skb_hwtstamps(skb)->hwtstamp =3D
> > +             igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
> > +     skb_hwtstamp_cycles_set(skb,
> > +                             igc_ptp_rx_pktstamp(adapter, rx_ts->timer=
1));
> > +}
>
> [Severity: Low]
> Can these two igc_ptp_rx_pktstamp() calls race with igc_watchdog_task() o=
n
> adapter->link_speed?
>
> igc_ptp_rx_pktstamp() performs a plain unlocked read of adapter->link_spe=
ed
> to pick the RX latency adjustment.  Concurrently, igc_watchdog_task() upd=
ates
> adapter->link_speed without locks (via hw->mac.ops.get_speed_and_duplex()=
 on
> link up, or setting it to 0 on link down):
>
> CPU0 (NAPI)                       CPU1 (kworker)
> igc_ptp_rx_hwtstamp()
>   igc_ptp_rx_pktstamp(..., timer0)
>     switch (adapter->link_speed)
>                                   igc_watchdog_task()
>                                     adapter->link_speed =3D 0;  <-- data =
race
>   igc_ptp_rx_pktstamp(..., timer1)
>     switch (adapter->link_speed)  <-- different latency adjustment
>
> Besides triggering KCSAN, a link-state transition between the two calls c=
an
> apply different RX latency offsets to hwtstamp and hwcycles for the same
> packet (diverging by up to 6450 ns).
>
> Snapshotting adapter->link_speed once with READ_ONCE() before converting
> timer0 and timer1 (paired with WRITE_ONCE() on the writer side) would kee=
p
> both timestamps consistent.

It's the pre-existing 'data-race issue'. The entire structure should
be protected by WRITE/READ_ONCE pair, which I don't intend to
implement at the current stage because honestly I don't see the real
use/value of this. Unless someone objects (please feel free to do so),
I would cook a series of patch to add that pair for the net-next
branch.

Thanks,
Jason

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D3
