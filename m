Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747706;
	b=u3MlNpPkywSawWARdRcTAwcaol3ricWvosltrrQJMYPnrT5nxj1U7gVdFkYCa9S5BoSF
	 ZP/BthBnYNTU6sAL8+iKeIFQa/kywIyptvgQzpudyRUUzvV2LTKKwA3Wvyabh9+8rc+5l
	 c42/w61vkmpjzXOHZCQ9DOVXN/vnTbPqWK8Fmpg6+HmKl8zlJNLuBo5l0dfls2Z8kkXmA
	 LZv7gs/HDuYKRMLoeTKq+A0oNTeS9hIUXH4R+Ogxf/fZPm6ndLejuBn55Iu1fcQI1PAx3
	 M6/rxMjK22lpvsNnfpkdrOetLWjaOUMmPLK4N66N3riLPy7em9MfTGT/lv7Fhkaxg9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
	b=vBv1NFwM5a0Y+aaNDBJGiZ3+UGlwCDtTAQu8gYVGse9G8v4ACJ/INgzVZT404EDp2FwP
	 EWM16ogihgBUXSZOhxaaFWpup+Vi+anhWnsbLpliF90qywMkr9+1xHXgmo5VGPsCcgcKt
	 NetcYr0peFH1tjb1BDEI97BQ70hdk3rl3vudqIxvyQGr8kL8KtJyJ4tIhEKDKUiMQzOnN
	 23SK/dq+1ukSUOUJQURKDrjr3kNtqHChilV5yK3RuVJlt5j0OFaLpIho/ZqAJNrPcD0QP
	 g/NSX3PBSCrNkmyPFOvcQ/QeVKaayYC7ka/G5N6dABAsAzHxvCMZnjJqjXb0lKSdl1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="Sis/XCM0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB4F606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Sis/XCM0
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1940523a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 08:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747704; cv=none;
        d=google.com; s=arc-20260327;
        b=sAuPg/EHXl0vIbtapHOerbPzSVAirkZMZUoFLnpToJ7epRiKg3D2On+0+0C639O5CZ
         cJFMDRrUBmsAdTbdgm1VCFp0uMeg7b2wc5H9mPcIJbnApP0rViYYKlXKh7pfT1MoTUli
         C2zrJmmDS5X3piIhIk7byReQvOBwveOWrL7CQFbgyG0kujyAoXP8yyeYQiMkRK+lbaWV
         aCp5YhiQo/8UIU2M0mcENYXdXXtR7KFW28RZ9mO4WvXcY5SNVEO1KN0kwXG60JrL3tM0
         BRMjGBO+vu4v9aVpSXhrZRkKILAAxnLJq6IZ87nYoXCbfqoDSTDUjWgfdZI19LUF2Nx/
         +ONQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=hpeWw3L9JlvRIxmp74tdbhGa5WGOqjMhFmPXLSyqK71JZd5LWkC+GqS5YLFuLmj++d
         HgKZJM1ts6+qE/1dt9N/WJL0gL07d40Irv08HJuemr07dGoeEbBqeYD0B9aWyLXCTmII
         orKAEAbikXo+91NaXIlxgpGoXGPA9dDB+mfhNQWvBdTECxLG8y17UfzXm2tGVDQc7opt
         DC90rY8r+vrB8Joud9fKMnVG5noaTY6ZgNFDHILQ1C/GxPJk8sUiyVYcJ54l1S33qOBF
         3MIoOfAdgDC7KSUr9ouUb8K8nbO0uKOEFWJ77q2PV3K5xqvR48vsS/eFklVwCecbqVu/
         RSSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796747704; x=1797352504; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        b=Sis/XCM0oc8Nsk5zAOQo37IDd31h/XG2j1nFNEHP6HZKxhlyDxIteknyo/g2V+fm6S
         iy9TN/KNjsDR3p47cjxIF2zzlmFhzUNcOYGXwMcQx7QhuYMQAK5NruVgQNIr/1GE4iOa
         0mIxIEF3ayRgkVCTLNLX6yauZhf3TZwRzdjLk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747704; x=1797352504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        b=xgnK9pGMSFrk4z5h6waPtpdFzN57kyoPYq5Z0v+TVDSOMwgKeB0QjG9wqbkcc1rjVB
         Z7Ksyj9H0fJRn3u58WP0siKanb87oHDUip8o02Heyp9fZoEwXKEq2HLyNDQVrviMFUxn
         L6mr7D1nY6WrfknS4gW5xXnrlqpAGeml9+YQoq3/b+y8G4hXtXzsGDou2/8HbBAP3YUG
         rF1YGio5a0uAHpntbUN8RFyMz2Q7eXYEavLl52Av7Yn143CYu6KXCQegozArJWAfD6Dh
         a/2AgkTT/NDNQHeeONqIn6CQPa3XHKmJ+wYUkPi7ft4g/289eYHJ0rGWrwgH7mWI3g/R
         EBDw==
X-Gm-Message-State: AB4q+uFkqG6cR7gGc7pGiu8ldd7GphrnKFwMAFQTYlKmoVsZbWYM2Db2
	oTDLJpIqB/f2rAXbK1DtOvaVbr99lnlEOarp8VIZTjND8DM3LNdtZWwWH36SuQCkK4ovyZ2U09g
	xrjCSbylEZqAUcJWbmCMV3XtooovXrs0jA5RJskTXVkNkBTBcPVjF4BF5+cab
X-Gm-Gg: AZFdTZduE6QqKl0EUesShhoSd9t51W/EFVElwYTNv2U7Rd+wpfAL8sc3ciFEg6M0j0R
	PtSck8E/Pab/G7AjY4H/Lxkwz7ggpHI6a5AG/ezF5vVwgZZvcNR31P7fgurJHhBNRpX3F54mheO
	S0ik8p5uaPoerjufh5DhfoZRsHgF9W/ekGg2zUC/S21mcaWO0MOvSU/WTc2jIG2lua21vqNleKK
	tktm8HjZ6H4ne71oB/yyP1UPoFognNXOViPCrKccrN01MgVJLar7YQqbU51D/rl6Qk4JCAURiGy
	5h2mXkQSxXgukvZLfWVbuVoRjsbTBu/ZdeVOlZ+PoJaeMMbvWlwS2OSzEpOp4PToW1td0LOG2go
	lCtnRR7dvFY1j2yBdmHhdeS/0vYbpSAf0LLP23BuAfp87c+xuqKlZk+IM4j4Vz1erMAcGfL1O1Y
	E2FYePv63yXYrO+/kA1xzqScMDiHsqeOe7Js1KorMyogUvZpRusFyrgmg=
X-Received: by 2002:a05:6402:c9ec:b0:6b7:fc6b:a041 with SMTP id
 4fb4d7f45d1cf-6bd6971e5c7mr2443676a12.0.1796747703641; Tue, 08 Dec 2026
 08:35:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207121006.2416725-1-piyus@iiitd.ac.in> <sashiko-outbox-256411@kernel.org>
In-Reply-To: <sashiko-outbox-256411@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 22:04:51 +0530
X-Gm-Features: Aa3M54oOM6s9YJBwl9haOe_TY2t0QJ_Nb0UHtmGzIUr3D0nnB2nUPtDgcWPzGQI
Message-ID: <CADq=QSx4WqgQQdRfGXoayCuFRjHK4ndxFKnNUNse+0D9x+_oZA@mail.gmail.com>
Subject: Re: [PATCH net v3] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, the double problem is real. We sent another version in which we
exported a new routine rdma_destroy_id_and_clear, that clears i_cm_id
under a lock, which prevents the race mentioned in the review.

https://lore.kernel.org/all/20261208162436.291968-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Tue, Dec 8, 2026 at 5:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net/rds: clearing i_cm_id before rdma_destroy_id() can
>   double-destroy cm_id
> --
>
> commit 2e28b8f4506924eb0b169e18052c9c407ebf81c2
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
>
> This commit clears ic->i_cm_id with WRITE_ONCE() before calling
> rdma_destroy_id() in rds_ib_conn_path_shutdown() and on failure paths in
> rds_ib_conn_path_connect(), and updates the FRMR paths to read ic->i_cm_i=
d
> once with READ_ONCE() and check for NULL.
>
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b974..7a79fc1b87aaa 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
>
> [ ... ]
>
> > @@ -1178,7 +1187,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at, so=
 a
> > +              * reader that loads it from here on sees NULL instead of=
 a
> > +              * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_fr=
mr()
> > +              * and rds_ib_post_inv() read ic->i_cm_id without holding
> > +              * anything that excludes this teardown, so a reader that
> > +              * loaded it just before can still use it after the free.
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> > +             rdma_destroy_id(cm_id);
>
> [Severity: Medium]
> Can clearing ic->i_cm_id before rdma_destroy_id() cause a double destroy =
of
> cm_id or a NULL pointer dereference in an in-flight RDMA CM event callbac=
k?
>
> rds_conn_shutdown() drops cp->cp_cm_lock after setting cp->cp_state to
> RDS_CONN_DISCONNECTING.  During module unload, rds_ib_exit() ->
> rds_ib_destroy_nodev_conns() -> rds_conn_path_drop() overwrites cp->cp_st=
ate
> to RDS_CONN_ERROR without holding cp->cp_cm_lock.
>
> Because rds_rdma_cm_event_handler_cmn() only bails out on
> RDS_CONN_DISCONNECTING, a pending RDMA_CM_EVENT_ROUTE_RESOLVED callback c=
an
> still enter rds_ib_cm_initiate_connect() while rds_ib_conn_path_shutdown(=
)
> is running.
>
> rds_ib_cm_initiate_connect() relies on ic->i_cm_id =3D=3D cm_id to force =
its
> return value to 0 so that rdma_cm does not destroy a cm_id owned by RDS.
> Clearing ic->i_cm_id before rdma_destroy_id() acquires handler_mutex brea=
ks
> that check:
>
> CPU0                                    CPU1
> rds_ib_conn_path_shutdown()             cma_work_handler()
>   ...                                     mutex_lock(&id_priv->handler_mu=
tex)
>                                           rds_rdma_cm_event_handler_cmn()
>                                             ibic->i_cm_id =3D=3D cm_id
>                                             rds_ib_cm_initiate_connect()
>                                               rds_ib_setup_qp() -> -EOPNO=
TSUPP
>   WRITE_ONCE(ic->i_cm_id, NULL)
>   rdma_destroy_id(cm_id)
>     mutex_lock(&id_priv->handler_mutex)
>     (blocks)
>                                               ic->i_cm_id =3D=3D cm_id is=
 false
>                                               return -EOPNOTSUPP
>                                           destroy_id_handler_unlock(id_pr=
iv)
>                                             kfree(id_priv)
>     destroy_id_handler_unlock(id_priv)  <-- use-after-free / double free
>
> Because rds_ib_cm_initiate_connect() now returns non-zero, cma_work_handl=
er()
> destroys and frees id_priv and releases handler_mutex, unblocking
> rdma_destroy_id() on CPU0 to destroy the freed id_priv a second time.
>
> If WRITE_ONCE(ic->i_cm_id, NULL) runs before rds_ib_setup_qp() reads
> ic->i_cm_id->device, rds_ib_setup_qp() hits a NULL pointer dereference.  =
On
> the same RDS_CONN_ERROR race, an RDMA_CM_EVENT_ESTABLISHED callback in
> rds_ib_cm_connect_complete() also dereferences a NULL ic->i_cm_id.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121006.24=
16725-1-piyus@iiitd.ac.in?part=3D1
