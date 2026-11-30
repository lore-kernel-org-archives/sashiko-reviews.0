Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036472;
	b=v01SaJ7b+ShRAE0vPIryxl0ihRkN2A5cTWP8oqGbiJ09HEUnkkrufY+T4/2gSxeYraGX
	 65UE1/ZAcTFUVyHIUL1hqmUwsc2vME59Mt0yTPFgOP02rMZh73etxE2TjKuC/DSzoO9BI
	 Ts6TM4HAigjMIB1KdMLhRYnN/R95FsfdobXS9669QRehQXpWcQGQCIk6Ap207nvxRJFL8
	 loz046kKXrB7ENh9flC5GaK35BvNDO7v9uZ7DNYb2V4I80iv0Q0VkqHR/m4cqHNTurt/5
	 bywExvpYXxftI0kYLizAsiGNlQMHEce/O7ooQd/u7nxqegRWJknLuJ+486kfPYbi5KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
	b=NO9b/+mEFyKz6MvYnt7m2bWJpwNm6s9OL4ut8G+ySV34tp2do0jotyP+Piv43bMlHy0T
	 sW3J+zTyuzt8CaKyWSHWPJPsxdP4b82w3OPsdSfhZu16FuQWRt6n76tdGHeI2xfdVR5QB
	 dIlohgJp8eG59fl6jOCF0g43gY5M+OF8S18jg5bVHwSKyrjQjHi7Kf3TKZydXGMiGF9zs
	 d+nU9LMsqUPvxUoZsJ/s6imoW16rOAlD3be1Ev1UVChfx641JbPHDm5aVvpc5H3ej1dn8
	 escLwCmXJAkiWaMRiwECtIM72HWERBPdb9+z50MClKCjL8Q38RIXe+OQIJNC+INlsXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hrEIjSL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4270E606A335
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 11:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4270E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hrEIjSL1
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so15581491a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 03:01:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036470; cv=none;
        d=google.com; s=arc-20260327;
        b=Vp8yVbdA4ooioULIdJebtKdNN2F1ElKBU3ZliFH4ZxIEI9SfmuC7UEw78JNVMOon1A
         D4eIg2IcgDD8NdZ8bVt62RNxw0/ThM9zuta1FDJOlmSxVe4Nw+XwwhyU/NRUOyKkZ5sU
         JI+CAHdUKc/B2fvvhyEaewZdVi5rTImTI4HXLNI+tDZ9LQ7Td2my1d7Nnme9UTz5YXzi
         Ae8y7DxB2I6HXQAbzOjOs+ZB/jwS1aJpNZ/PPftXokDPym7IsAk+B0P6uL6sti6z32+C
         hQivUuLS77clhQ6coxDrUJnFqFhWhs3jdXXqVwWEfUuLlLLA/uKJN+PVkzC08V36gsWP
         BDBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        fh=EYppPWqt0ve+8FrjsPNSlr404kKNTZB/OLr5frGKqEQ=;
        b=omBHiZdOUso3IleENDsgl6NU/wu03Cxb04WuCg8Es51a+qWMk4tjtAHwIyRztG2hJe
         O4/eYz2r/9jIuhHtwzKYHJpLuI48icgU/BAqTXep/FyXY157s5g3cv91fph060SICgjI
         p1yetsf+KuHK82v9RU0rQNuxxW2S6bW4QkSBF0A4iD2voBPSr9NL6OfjsJEzfegh213+
         75MLvg2x5r14Jmf/4p7AUpAu8mglvpEi78Gop9sY6cHnSQPTsaZ47O/Jga/f1AlKW3Xw
         ZC8tJNgomm4PeQABy5mS2iZPvQ4Dw85TSQaoPDGmcXWSZ5fmx/ToRqpVzlEWabXbZAn6
         jOGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796036470; x=1796641270; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        b=hrEIjSL1pZ5KqVGe1gb3DupMBnvi7xepLvK8/VRR0C/Bqdx+kbpYAiJ0Z8/+GQNccb
         ZhJtm9+4fqahny1VKjRlFsoH6+f9oAhccZXN8lJeHdHl3fQ9Vad46VT25tGSjer9RlWQ
         OW70VHVCrq/J2KWkkFyfDbsYJab7BOUZltKps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036470; x=1796641270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        b=S7bFZbZqRMhRDuDK4reKTmez0WsVU2nOIW3ZDmTCCxy7iD3kB5Xu6OxNhCcHwzNd9p
         VaHijLfJ2gLYQJi2WNkZdplcAmjcx/1gh6r1LR5aTtF/UNauizb3b2b15o6Oiguz1td2
         sAj7zGH5Hb9L5gdCqF3U72yTl6LWCqkve0tcX2ZNxwkPup9aMAMRJnwMn9QK1Mu8gtwZ
         SV+rk7HRaXt6G482Tagv3soJoRhXn5QbSo/PWK45/9ztkMyj+jBjs5XhjtonY/QN/Q5I
         +2tVutD5vuC2wcRswz8CUMWSNntnj+m6EMys+kYFXr4vsUK4iX7bOBVgTuHJxXtMZbl0
         s2fw==
X-Gm-Message-State: APuU4Z8yXApSwgKna3Ydesgp0hfaL2f1a1ACgYK2Gwllwt+If80WO3XH
	t88yCSMRgD/C6k2Xw7lf6QWFBDQfSw9rtseagPULrpJg4SP15gEE/rDUMJpLZb0fZlsBlmvoMq9
	SAUp/KZOqGFZhpX2ciZ9hZcOXNc4PN/USxyTJ2pSQtoXGytY1FcIjzB6qj4b/
X-Gm-Gg: AZFdTZfSCFQtcJjjAMtwW5iEes1Njuf9F+oopOzutKGmoGmNVA8jZQKJH6XWUoEXMk7
	VgMBSLF/crERS5Ey3NRVYzsMWnGN0l9ueWMPNGyOSxSVMzdcpCAE67Py190ud4PEmO6hvgg4wuY
	AnG/ARIaxpIxngPnwUMArLLWrDd8NBXao64i8gQzS+MQPElvcewgJmSi03r8n+gjqkKJDAW9EnS
	MbajEbrbPEMDti7Mu5hWDC/PjEfYKBGZOxUSy2bL0AwwLaTsiwoQhT1EgcQw8aFbaBB040+RZQc
	S9qv0D07clElBTU5zG/5OH15MjqZYUo1s1E+pU2pCR7ZXE3hGeYhpnu2L6/odqWDt7dGd95rUrR
	3DTS8XjNThRWlOnV6bgIzFJa8YwAsqmb8tvxpouCn8popS9CT/QePmBfDlITKOQ1xTDHJjm+TI5
	FCi5pNJS10LbrX3X794xCRZ001P4AwNMVRwlMCKwCjoVOk5IzB3aQ3l4g=
X-Received: by 2002:a05:6402:795:b0:6b8:b0d6:53e4 with SMTP id
 4fb4d7f45d1cf-6ba37d3e0e2mr16913944a12.3.1796036469059; Mon, 30 Nov 2026
 03:01:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130033422.2143435-1-piyus@iiitd.ac.in> <20261130033422.2143435-3-piyus@iiitd.ac.in>
 <sashiko-outbox-240339@kernel.org>
In-Reply-To: <sashiko-outbox-240339@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 30 Nov 2026 16:30:55 +0530
X-Gm-Features: Aa3M54rPZg7eS9ciK8Hg92LBM7pVdmFmzadJmcqjfHqRJuf6DdeaMWSEIOBOZsI
Message-ID: <CADq=QSwGCYq+B7XTG_F1Ne3RCFbaEKLznAc5c17nhxdeNBQT6Q@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] can: j1939: reject an out-of-range data packet offset
To: sashiko-reviews@lists.linux.dev
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Oliver Hartkopp <socketcan@hartkopp.net>, Vincent Mailhol <mailhol@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Thanks for the review! We tried to fix these issues in another
version: https://lore.kernel.org/all/20261130105233.2512536-1-piyus@iiitd.a=
c.in/

Best,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 9:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] can: j1939: session and netdev leak in j1939_xtp_rx_dat_one()
>   after bad DPO
> - [Medium] can: j1939: j1939_xtp_rx_dpo_one() processes DPO on
>   WAITING_ABORT session
> - [Medium] can: j1939: TOCTOU race on was_dying in
>   j1939_xtp_rx_dpo_one() leaks session
> - [Medium] can: j1939: wrong abort code used for bad DPO in
>   j1939_xtp_rx_dpo_one()
> --
>
> commit 133f5c5fbbb6cfa752a4d3f573aecb398ca549b9
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> can: j1939: reject an out-of-range data packet offset
>
> This commit validates the ETP data packet offset against
> session->pkt.total in j1939_xtp_rx_dpo_one(), ignores EOMA frames on
> cancelled sessions, and fetches the completed receive skb from offset 0.
>
> > diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> > index fa30273df3263..187a7e6849eb6 100644
> > --- a/net/can/j1939/transport.c
> > +++ b/net/can/j1939/transport.c
>
> [ ... ]
>
> > @@ -1831,14 +1846,36 @@ static void j1939_xtp_rx_dpo_one(struct j1939_s=
ession *session,
> >                                struct sk_buff *skb)
> >  {
> >       const u8 *dat =3D skb->data;
> > +     unsigned int dpo;
> >
> >       if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
> >               return;
> >
> >       netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
> >
> > +     dpo =3D j1939_etp_ctl_to_packet(dat);
> > +     if (dpo >=3D session->pkt.total) {
> > +             bool was_dying =3D session->state >=3D J1939_SESSION_WAIT=
ING_ABORT;
> > +
> > +             netdev_info(session->priv->ndev,
> > +                         "%s: 0x%p: data packet offset %u is not below=
 the %u packet(s) of this session\n",
> > +                         __func__, session, dpo, session->pkt.total);
> > +             j1939_session_timers_cancel(session);
>
> [Severity: Medium]
> Can reading session->state into was_dying before cancelling the timers ra=
ce
> with j1939_tp_rxtimer() and leak the session?
>
> CPU0                                  CPU1
> j1939_xtp_rx_dpo_one()
>   was_dying =3D session->state >=3D ...
>     (false)
>   netdev_info(...)
>                                       j1939_tp_rxtimer()
>                                         j1939_session_list_lock()
>                                         hrtimer_start(&session->rxtimer, =
...)
>                                         __j1939_session_cancel()
>                                           session->state =3D
>                                             J1939_SESSION_WAITING_ABORT
>                                         j1939_session_list_unlock()
>   j1939_session_timers_cancel()
>   j1939_session_cancel() (no-op)
>   if (was_dying) (false)              <-- session stranded with no timers
>
> j1939_session_timers_cancel() cancels the abort rxtimer started by CPU1,
> j1939_session_cancel() sees J1939_SESSION_WAITING_ABORT and does not
> restart it, and was_dying is stale so
> j1939_session_deactivate_activate_next() is skipped, leaving the session =
on
> active_session_list with its skb and netdev references held forever.
>
> > +             j1939_session_cancel(session, J1939_XTP_ABORT_FAULT);
>
> [Severity: Medium]
> Should this pass J1939_XTP_ABORT_BAD_EDPO_OFFSET instead of
> J1939_XTP_ABORT_FAULT?
>
> transport.c defines J1939_XTP_ABORT_BAD_EDPO_OFFSET (reason 12, mapped to
> EPROTO) specifically for a bad EDPO offset, whereas J1939_XTP_ABORT_FAULT
> sends SAE J1939-21 abort reason 5 (retransmit limit reached) on the bus a=
nd
> reports ENOTRECOVERABLE to local sockets.
>
> > +             if (was_dying)
> > +                     /* j1939_session_cancel() is a no-op once the sta=
te is
> > +                      * WAITING_ABORT, so it does not restart the time=
out
> > +                      * cancelled just above.  Deactivate instead, as
> > +                      * j1939_xtp_rx_rts_session_active() does, or the=
 session
> > +                      * stays on the active list with no timers and ho=
lds its
> > +                      * skb and netdev references for good.
> > +                      */
> > +                     j1939_session_deactivate_activate_next(session);
> > +             return;
> > +     }
>
> [Severity: High]
> Does rejecting an out-of-range DPO still leak the session and its netdev
> reference when the ETP.DT data packet that follows it arrives?
>
> In ETP, the sender transmits ETP.DT frames right after ETP.CM_DPO without
> waiting for an acknowledgment.  When the first out-of-range DPO is reject=
ed
> here, session->state becomes J1939_SESSION_WAITING_ABORT with a 500 ms
> abort rxtimer and session->last_cmd remains at RTS or CTS.  When the
> following ETP.DT frame reaches j1939_xtp_rx_dat_one(), the last_cmd check
> fails and jumps to out_session_cancel:
>
> net/can/j1939/transport.c:j1939_xtp_rx_dat_one() {
>         ...
>  out_session_cancel:
>         kfree_skb(se_skb);
>         j1939_session_timers_cancel(session);
>         j1939_session_cancel(session, abort);
>         j1939_session_put(session);
> }
>
> j1939_session_timers_cancel() cancels the 500 ms abort rxtimer and
> j1939_session_cancel() is a no-op because session->state is already
> J1939_SESSION_WAITING_ABORT, stranding the session on active_session_list
> with no timers and leaking its queued skb and netdev reference.  Also, if=
 a
> prior block had left session->last_cmd at 0xff, j1939_xtp_rx_dat_one() do=
es
> not check for J1939_SESSION_WAITING_ABORT and continues copying ETP.DT
> payload into the previous DPO window and rearming txtimer on the cancelle=
d
> session.
>
> > +
> >       /* transmitted without problems */
> > -     session->pkt.dpo =3D j1939_etp_ctl_to_packet(skb->data);
> > +     session->pkt.dpo =3D dpo;
> >       session->last_cmd =3D dat[0];
> >       j1939_tp_set_rxtimeout(session, 750);
>
> [Severity: Medium]
> Does j1939_xtp_rx_dpo_one() still accept in-range DPOs and queue duplicat=
e
> abort notifications when session->state is already
> J1939_SESSION_WAITING_ABORT?
>
> Because session->state >=3D J1939_SESSION_WAITING_ABORT is only checked
> inside the dpo >=3D session->pkt.total branch, an in-range DPO on a cance=
lled
> session still updates session->pkt.dpo and session->last_cmd, resets
> rxtimer to 750 ms, queues J1939_ERRQUEUE_RX_DPO after
> J1939_ERRQUEUE_RX_ABORT, and lets subsequent ETP.DT frames write into the
> session skb and schedule txtimer.  Even when dpo >=3D session->pkt.total =
on
> an already-cancelled session, calling j1939_session_cancel() still reache=
s
> j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT) outside the state gua=
rd
> and queues a duplicate RX_ABORT on the socket error queue.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130033422.21=
43435-1-piyus@iiitd.ac.in?part=3D2
