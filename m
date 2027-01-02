Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896308;
	b=jWErH7Ivd0fGz1j5D92Qbb+ljIt24LhTD1DG1vuLuHYwEO8TAEtq/Azq3jmtc3ZzrHVY
	 nrmXoiQkh2sx8DZfgq4/MWBFz0jiHePBgky24x/JEdsTxgxEyAPDSQpl7Qfe5/ROR9qFQ
	 +IlWO51CsqCZi+7Z6+b4YUQsky/qhMoWr//wmE1KESh1qQizrfVKY60cJ56D1TXMfaJTg
	 XnjA7BLXohJ2jdq91K9iOzL/jrTf4d0IafmEQuXr6GkdBtRfV+lSP07OzCkfjsqE0YNtP
	 I1HFBCA+E1EnG1lZ2VWeHAxiJQboVsghfjH55wvTpNIpbMkd/mNgFzgtEzmvPckS8aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
	b=27dofhrIRsDbn+9ncO5VNNW2XLLSGhV+2cJJEOxNyGlSfGnTZKEeGB4hsriQvmOUqBNk
	 06CJBNdebHR2+ZJiszYmd3Gs0rUybeTRwBNL5LBPXT0W8kcsyoB1tKWabZcOY7WRnwHSW
	 uOJbE8RlbFl3Jzo74p58UbBZnhGGtQqZg6bgU0YEAv5W+BnI0wJF1XzI7qq9EuSPSec/V
	 YSWJqnosK2RhI/nBNSQRn5C5mU8/ui5GvEcr5OojJ5WJGCTBJqwgKFWvE8WoE4xqCvwbT
	 Bnrk2y97pybEIL92mw+ky+6/02VdA8sMVCeQOUafvOu0vqaelEKUkMi5xoDCKMFKXwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W755fvGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1CD606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W755fvGK
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so4954966eaf.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896307; cv=none;
        d=google.com; s=arc-20260327;
        b=lXrXmPaFozLYWG1iMDofDK/3qLtI16QwWVYEOPEO5DnzTrGGOubCoPzVopG/ddmcoN
         j4JqDxBNcGDJCf1d50Ur068HKHtTru8KXMCfT8y0HUhKCVkkq4hW1m5EFUBRPIGndnLm
         kGJJ/mHfB2uVlup0cMUYU4CQZAzwbbqmO7lpNpi5PT3bRQi4G0aJ/GgfxkOkx3pPGLmp
         SJk2XBLyZ0Fg/IJ/Uhgl8cJnpU84AA5IPeQGABGENVagdCHh0zOJgDwDC5URklfoAxv0
         pdDxZ8kvqRzJjoRVmanmPyQvqRfR4eirc12hjc0FjjFLFPdMlhojWnmc7/d8SP4c8FQq
         9xRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        fh=tf+uvJJ9edFp5gJc5B63t4xlR0scMQRHMBiqBlbx8X8=;
        b=PPXtDeQlVMg1ecgRVJ4pPqK820z4tf2YJ0yDjIx2sfdrsMIpqfp7UvWhH45//EedQu
         Rs7pmsNZI70pG4p5W0eGY7/Ehv/DcmZf51jLqB0pZZOsjBrWXH+5t00vdBm+/8fC+DFK
         50P8/Fe9l8Px00sKcI8C23gqM4UTX8y6p+R/ZxM9yO92xjURpNDkOokwbNCFVYYfBmBz
         J/5OovJXl1LKGDtKIZp/CWsVl3sCPANMWBxmwu1CtigdOztz8IsQ7uop6OjjRneP/lir
         +zI2Y3UyTPcHecZBIKPKMeWMdUMiMb79g3p0pWv7/uaMXWn0rvPuONlKFKYUWzaELjr7
         5d2w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896307; x=1799501107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        b=W755fvGK7M1rax2GnLPtMrkBRdrou5KNRoEH/iT2JasqW8jlEL1O6DyLyFw7jPwz32
         IP0wPJLNte+0KYo2qrSBRe+bstGBXRMD8ReQX8SNA3yyVgipRr54cTmXUfG4dI1dPFb2
         uVevidvRnVlBDQ4p7fy0vpbIfwoBSZ38NfZqrMtegtKFWDFkicsLjPh53D23CmQdBOrk
         fFoWCAKIDiqJyNO2mHaNJ7sD2o2GOt5WUgkr1lSjiOuia/QyVf/t91slQVJveiqsblFB
         k1XumbxBbWA6PyoI4rtt9xXV0khtXsv90xTMsyMZmJFGjUrygGx71nUDuJ+4BOySlbBQ
         fv0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896307; x=1799501107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        b=dSAJLeW40P3eUVZTN5M673HLL6YNlVGJyrUG4eOGzktN/2cjFFQSTAsbzenUTUDX7F
         2neaIGu0w4pZF62cRZGbCp6CXHD/hQs98bFMv0A1xEuvqBgeeerVGtc+rKrXL4auA7px
         Ul4oMSh3fKUo9n6tr/IIKwvOD6Bu/fssZF2AORq0Kgt0G+pxX1dSMUaNeYDuRU+47qbz
         eL+QmNI0QhkcmaiHPrPgWHJsxkMIWbrmEoSrY8ZKGWrbHAB1okWJTiiaAVl0zurMS+bs
         v46XuC8p3iHeG8DQcA4HxtdSOjHC3NeCPu7I5olMuNlldlVH45Xs4V6oIygIauhDMdWM
         X2UA==
X-Gm-Message-State: AB4q+uEot42tjoEb5drUNsaZq8mtLa273c0Vrd8d4U3ZEQ4/7aAX7fbA
	MEo+CD2FXf+1WY5TtDYmR250E0mmn3jj1Ce7g3dzerEZH4FKSjDWfGzofdp3Af4v9EiEeDUlylB
	8jewAKqBcqdMBlJ7mAPBnRWZV7I5SchWjthl3lj9FwQ==
X-Gm-Gg: AZFdTZd+gqSlq80TzqecrvAM6E6gXG2U5HZZ93dg6SQzIqwyz5dsKgtpSyGKukuTNVu
	nhWVYCZLDF6mlDAVaSHkf4+7mM8zIufc7jCJG88SHEcRAu/69mk57SKFKyNTkn+sbRbc1DFafMI
	7ji9fTVtne1ZXPi7+StrZykvvWrGEzWy+GZhlYaTo5XSS0nEDmeJhqko8rDB9HMB+G2WvyA/ZC4
	7F0WJLPXx83oAWh4uAFCDC3c4JfEuLMeZRmnbG7P/I5bys6xt43C2wpcY4+Has9/rElP4IyNd3g
	onxYjl6s+p1Z8LO2uIPPgsQwiLyLxF0XqxaeJIYcGY+NvHIqyhUzWGd32yt30vdOa5L6e9rqOEP
	aN10rDXQHbF4HLOca17+zxU+K/Y1aEyxFs5jIeIn27I/47NimRUDnrg073dXw2gIt8L49NBaDDu
	D1XUeMCFgqtQYgS1cFkOblc/tvJAD9UxEqIj5ZwcF5Oaog8K63HLFlhDq2Rs65SwyzPFpQFxs=
X-Received: by 2002:a05:6820:a182:b0:71d:fe7a:623a with SMTP id
 006d021491bc7-73ac667b8f5mr23824359eaf.57.1798896306720; Sat, 02 Jan 2027
 05:25:06 -0800 (PST)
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
 <20270101032431.31469-2-kerneljasonxing@gmail.com> <sashiko-outbox-295150@kernel.org>
In-Reply-To: <sashiko-outbox-295150@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:24:29 +0800
X-Gm-Features: Aa3M54oNI4f7AAvPGNrP3MWR6HHf236wc-5v3mBC-BrGzOBPCRc-lsPdK2_EgXI
Message-ID: <CAL+tcoAz_fCTyi7Q6F85KVDGSc3jzY6N9kGxNaahOZdhBXnLgQ@mail.gmail.com>
Subject: Re: [PATCH net 1/4] net: store RX hardware cycle timestamps in skb_shared_info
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
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: sock_recv_timestamp() drops RX cycle timestamps when
>   hwtstamp is zero
> - [Low] net: napi_reuse_skb() leaves SKBTX_HW_TSTAMP_NETDEV and hwcycles
>   stale
> --
>
> commit 68a1ea553b53c354021a53bcfbaf048a2b39fb0a
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> net: store RX hardware cycle timestamps in skb_shared_info
>
> This commit stores RX free-running hardware cycle timestamps in
> skb_shared_info->hwcycles (unioned with tskey) and updates get_timestamp(=
)
> to read them via skb_hwtstamp_cycles() instead of netdev_get_tstamp().
>
> > diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> > index 4ad79de78f03b..93c3759afdb57 100644
> > --- a/include/linux/skbuff.h
> > +++ b/include/linux/skbuff.h
> [ ... ]
> > @@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_h=
wtstamps(struct sk_buff *skb)
> >       return &skb_shinfo(skb)->hwtstamps;
> >  }
> >
> > +static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
> > +                                        ktime_t hwcycles)
> > +{
> > +     struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     shinfo->hwcycles =3D (u32)ktime_to_ns(hwcycles);
> > +     shinfo->tx_flags |=3D SKBTX_HW_TSTAMP_NETDEV;
> > +}
>
> [Severity: Low]
> Does napi_reuse_skb() leave SKBTX_HW_TSTAMP_NETDEV and shinfo->hwcycles
> stale on recycled GRO skbs?
>
> In net/core/gro.c, napi_reuse_skb() clears shinfo->hwtstamps.hwtstamp but
> leaves shinfo->tx_flags and shinfo->hwcycles untouched.  A recycled skb
> reused by a napi_gro_frags() driver for an untimestamped packet then stil=
l
> has SKBTX_HW_TSTAMP_NETDEV set, fabricating a stale cycle timestamp.

My take on this is that if we really need to touch this, this belongs
to the net-next material which should be working like [1], because:
1. it's the pre-existing behavior.
2. igc/tsnep drivers so far don't call napi_reuse_skb().

[1]:
commit d0d3e9c2867b32c9c70e39e74b9425871cf0042a
Author: Eric Dumazet <edumazet@kernel.org>
Date:   Wed Oct 15 06:32:21 2025 +0000

    net: gro: clear skb_shinfo(skb)->hwtstamps in napi_reuse_skb()

I will try it after net-next opens.

>
> [ ... ]
>
> > diff --git a/net/socket.c b/net/socket.c
> > index 2f2c89abd23df..7c4856c1b029d 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buf=
f *skb, int false_tstamp)
> >       return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
> >  }
> >
> > +static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cyc=
les)
> > +{
> > +     const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     /* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 val=
id. */
> > +     if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
> > +             return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
> > +
> > +     return shinfo->hwtstamps.hwtstamp;
> > +}
>
> [Severity: Low]
> Can sock_recv_timestamp() drop valid RX cycle timestamps when
> hwtstamps->hwtstamp is 0?

I don't think we can see a valid hwtstamp that is actually zero.
Drivers only set it to zero during initialization or reset phases.

Thanks,
Jason

>
> Previously, netdev_data shared a union with hwtstamps->hwtstamp, so
> SKBTX_HW_TSTAMP_NETDEV implied a non-zero hwtstamps->hwtstamp.  Now that
> hwcycles is stored separately, sock_recv_timestamp() still gates
> __sock_recv_timestamp() on hwtstamps->hwtstamp alone:
>
> include/net/sock.h:sock_recv_timestamp() {
>         ...
>         if (sock_flag(sk, SOCK_RCVTSTAMP) ||
>             (tsflags & SOF_TIMESTAMPING_RX_SOFTWARE) ||
>             (kt && tsflags & SOF_TIMESTAMPING_SOFTWARE) ||
>             (hwtstamps->hwtstamp &&
>              (tsflags & SOF_TIMESTAMPING_RAW_HARDWARE)))
>                 __sock_recv_timestamp(msg, sk, skb);
>         ...
> }
>
> When a socket enables SOF_TIMESTAMPING_BIND_PHC with
> SOF_TIMESTAMPING_RAW_HARDWARE and no software timestamping, a packet whos=
e
> adjustable PHC timestamp is 0 skips __sock_recv_timestamp() and silently
> drops its vclock timestamp even though SKBTX_HW_TSTAMP_NETDEV is set.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D1
