Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211467;
	b=uNb4vaqyN0KFHjkV2TGyaFCGiHYbMjEgwWyePZ5y8tz/MQ6TO49yud90aVn546jfEs+N
	 P7M2c99A4Oue7XPETJZYsI1zDhYooG9j5ewaUYee1I3MxEFSIIzP20QW4ePp0F7Md2QiD
	 NEKsvwZ/YaQFWba2ib6gZy2zy07BtCdHNrpNam9xjxReyphQRKxx7Uzz6yPNUejDcI5t+
	 Z9eiR8xph38Knb5Ykwoo0B/rX1gaY4GPKj7TZfyRYIZ1zrUSYg69OdMXx1gEkwmev1sKz
	 zCl9p7KUaQFtrP98Qh7UAs21vbmrnrXgyCSzUWQWLuVcytRJJzae89dSk/0gRMxt9Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
	b=TUALv44N9/1KbR2yFCUMqJeOi4gvPPj611IWs7TVcSTrC3IA07gRK9QZ7/8voYfF3RDM
	 kAKIPmK8Smbm6vd4IcUCsb+CFq7vskTrtWAsqAA6mkrbYatN5A72TWw1HuYFu4AhfwQHG
	 ySp4Ue43eCwiQRjX+vHFnug4ZQDMxMOtoK+S1VcuBoeqfLUroweJ61z4elkWCr7XFxoO2
	 d0vGUAqbB/2KDRuwdyoTUU0IrGC/njaw3EJMMED+W17ynTy6yt8yHqm79AwEQY/3quUoV
	 2cPRoPDv9zHM7fLLUDhWV9pZj2F0yya2Q29+rvLRR27FxAgKU7birrJtk82Y/ym7YXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6r7Ol3K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F611606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 11:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F611606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6r7Ol3K
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso10553348e87.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 03:37:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211465; cv=none;
        d=google.com; s=arc-20260327;
        b=fZfzA5uaqrNiBCA8Jvjp4R52TSkD8n900X2mlSewB9wNxPORuUxvwKGwZyak20g2x8
         qJ53imBF813VYc3fuziGSdp/cEWotHpS6ORqLptVzXbbO6HiFIJxFOXTNLQiQ3BPgs3L
         aj8u7Zqewvy49vB06hcd1s7Pj2OQJFL3ggtyaDaj1bwB3N0umfMONTsINSIx8unHjYbU
         PTbNqKKUWfoqQzgExaLepjw2aZoeIfC4SVAQeiu5WGHBCFVQKkcUUczOBfkPdEAmC01h
         eMNpBa5wQ9Oau8vvUQ+GO492lUsDzFwj8hy+3jSpbUFNk+o4PcRJ/cXC99x/QeJGjHtu
         YJ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=bsgaAEwc3EmHlkM65hXfQtw+fFE0Fujcu45T7obvpCzh07e4yTUsFD7sMYHY5piUSq
         avynADg5Y+R7yeYXo//8+ZtqpJfrRDnoUHuT95uh4XEuqePXRBOOugq+//puql10Xv+y
         Yu4r4mfxgE8NemQ3rd8icptUpmer0AwFTVv4CDdb74Ld/Sd3EUQMSVszX7VpU5WkKiNg
         9KLiS4c8VtBqylXSt19TaR+CY3IJ9U+ORG4qQbJaOYB+7RxUjdKFcbiLXiILJetijyLa
         3vdW4CiwQJuf25HCmWsC8t3W2VuWuhknD3eMMWLozhWY198ZBd1bdWET5tArSkj/jA8g
         57Kw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211465; x=1796816265; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=q6r7Ol3KLFht9+cmBQEMejOc5Udsyr1zU+ibj9ouuW2v7jgrYJf8b25pIXiMYpbDUh
         E7hT159lEhziTNZxJMZ5/QhEEHp9NDln5wqR5bQTpD17iGfs+/1ujjit4cT8JoOk5fL0
         4B9hvGrYTltZkW2k+/8GFnYESn8/A6jfepxBE566EPR+DbBMvfi+Nthnc35G3sogAjO5
         hpLZys2ySASWXm/lp+V8fImSbe0cFIAQtYhkZNBf4E2uxK2xLlHCZXuOf0oN6almAqWs
         hoC5O5MYquDeqZLHBuwmLiTN99GZm6HlJHAEhoxQewdD7D5BvUL2iuZG7eXIu+E7sn+6
         SLmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211465; x=1796816265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=pGIBlW3ehR5XAUx0HgCgoaDait0FytITXH6tcRPi1xFIK/5PuOZqydFnnEsowa+3C5
         kEgM/Q6qKoaV7ykLqkqC0vHXusWTmuPKx+pgsxMUS25bKpuOluzRVQER7vcbncAIirHJ
         BqY4SJkDdQH4sSRAAobLa8ibVqm8z1Ab/pZbslNh+iU5Xw1LMMQxw5pPUGGgcHvXFuL/
         apsVL7VvNwjslDF7DWDHv2DPoS2GUWyB7SFtUOuw/p44k7wOPD0L4DGMLLB1H+hDnVF5
         Kt/zeV+88HyUPYw5w+PBYlKCL2rz8nZjWSTwyrLicVCK+OnlzBaQR3xEH5cm4AwgO+Pz
         rWXg==
X-Gm-Message-State: APuU4Z/wbEVnZD3p4VjK4HoI6ZJGgLDFk0hTfYU7ZghIARnbsf66DgVN
	WIsLtsG+2U8mb6T+wxPSRFPDp65p9pjbVGMa3jiiTu9lVY3IqQVOIJdoMSYdjU7btW2oiuVxDVj
	0PkCZ4KMCKWMlKgOmKekF9glPRZO8/e8eQIHu
X-Gm-Gg: AZFdTZdXMU8CKPWxJIMsK8EW93GgVoh+L3BZmSfKRvGqXaH+kte31Vl5ykNnd8NKzBW
	6bNKsklsbxXwNHsNwqQ5iSI3Z/nuG/Thf6S+LSn2yShEHjgPQAw4RRKhRQAd4vIAvGoMM/d5YCf
	tMKDehLFKRXkG4YtfuvG2PG+1FwXsOJgFpKtsgj4q09+94bENGdXE4N9ZuKDr8ZxtPJ2jG2czmx
	lRxQzswfR4/lBTPiVTTzIXvPE4LNYSo02HCRX1d8MLH7WERBiooU/NhY2ZKg6O7jMJWlkULYwL7
	57VnooLFXaTFyGPSVtcumJlhrZyXE1mskRok52fWC/xnj/QaqVlleWSOkx7HrjnfLc1/lOoCBUK
	SATJ4L787SCOkjVBv5LcuFk5Cd+ei9NXJ5dA0ryZ00eJ/Vlb15WvdsWj/PgXvBGg+deeTFyoGz4
	to0spjYnzuhY+5rnv/i4De2QBEd8ECmkaMRLbRmJIh+cRsjLz5gcbyPls/SD9/aii4/bKKSHyrP
	9HiOjX+quEeMvncI39mVUguquzLo+/auUatgY/TKr0kiqtJ9vcj+V7epBOmaSR9nZ2qWKuZw25D
	DFeu3Bl1
X-Received: by 2002:a05:6512:318d:b0:5c1:4e30:7632 with SMTP id
 2adb3069b0e04-5c1bc864f53mr12210988e87.26.1796211465135; Wed, 02 Dec 2026
 03:37:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 06:37:44 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-215433@kernel.org>
References: <cover.1794739041.git.danjwade95@gmail.com> <35c3a401f78f153f5f36cec7072c83da11902664.1794739041.git.danjwade95@gmail.com>
 <sashiko-outbox-215433@kernel.org>
From: Daniel Wade <danjwade95@gmail.com>
Date: Wed, 2 Dec 2026 06:37:44 -0500
X-Gm-Features: Aa3M54pse25CwexZGUQPQdMQ_mmvVdDgv3ieOAo94VFpNyjbQCRThgf6W3cdvUk
Message-ID: <CAMn7ay9TYHNhxOoGHSYS5dJwXiMZ7zhgx10g+ozv+Ocff2neJg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] scsi: target: iscsi: don't attach a connection to
 a closing session
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ended up checking this. Both leak the session. I was wrong about the
timer, it doesn't re-arm in this case.

On Sun, 15 Nov 2026 10:59:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: iscsi: session leak when login fails on
>   ISCSI_TF_EXPIRED
> --
>
> commit 2ec69a848adc6f1dace5f53e352fe2730d42d6f2
> Author: Daniel Wade <danjwade95@gmail.com>
>
> scsi: target: iscsi: don't attach a connection to a closing session
>
> This commit prevents a non-leading iSCSI login from attaching a connectio=
n
> to a session that began closing while the login was negotiating.
>
> > diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target=
/iscsi/iscsi_target_login.c
> > index f4df551817116..556ae5d2d501b 100644
> > --- a/drivers/target/iscsi/iscsi_target_login.c
> > +++ b/drivers/target/iscsi/iscsi_target_login.c
>
> [ ... ]
>
> > @@ -689,7 +713,28 @@ void iscsi_post_login_handler(
> >  		iscsi_release_param_list(conn->param_list);
> >  		conn->param_list =3D NULL;
> >
> > +		spin_lock_bh(&se_tpg->session_lock);
> >  		spin_lock_bh(&sess->conn_lock);
> > +		/*
> > +		 * iscsi_login_non_zero_tsih_s2() sampled these before the
> > +		 * negotiation and never looked again.  Re-test all of them under
> > +		 * the lock that serialises against the ->nconn test in
> > +		 * iscsit_close_connection(), and before this connection reaches
> > +		 * sess_conn_list or TARG_CONN_STATE_LOGGED_IN.
> > +		 */
> > +		if (atomic_read(&sess->session_close) ||
> > +		    atomic_read(&sess->session_fall_back_to_erl0) ||
> > +		    atomic_read(&sess->session_logout) ||
> > +		    (sess->time2retain_timer_flags & ISCSI_TF_EXPIRED)) {
> > +			spin_unlock_bh(&sess->conn_lock);
> > +			spin_unlock_bh(&se_tpg->session_lock);
> > +			pr_err("iSCSI session is closing, failing login on CID: %u\n",
> > +			       conn->cid);
> > +			iscsi_post_login_fail_conn(conn);
> > +			/* Last access to @sess: this lets close_session() free it. */
> > +			iscsit_dec_session_usage_count(sess);
> > +			return;
> > +		}
>
> [Severity: Medium]
> Does this leak sess when the login is refused because ISCSI_TF_EXPIRED is
> set?
>
> When the Time2Retain timer expires while the negotiating login holds
> sess->session_usage_count, iscsit_handle_time2retain_timeout() sets
> ISCSI_TF_EXPIRED without clearing ISCSI_TF_RUNNING and calls
> iscsit_close_session(sess, false) in timer context.  Because can_sleep is
> false, iscsit_check_session_usage_count() does not wait for the login to
> drop its reference:
>
> drivers/target/iscsi/iscsi_target.c:iscsit_close_session() {
>     ...
> 	if (iscsit_check_session_usage_count(sess, can_sleep)) {
> 		atomic_set(&sess->session_logout, 0);
> 		iscsit_start_time2retain_handler(sess);
> 		return 0;
> 	}
>     ...
> }
>
> iscsit_start_time2retain_handler() then returns early without re-arming
> the timer because ISCSI_TF_RUNNING is still set
> (iscsit_stop_time2retain_timer() bails out when ISCSI_TF_EXPIRED is set),
> and sess->session_reinstatement also remains set.  When
> iscsi_post_login_handler() later sees ISCSI_TF_EXPIRED and drops
> sess->session_usage_count, iscsit_close_session() has already returned an=
d
> nothing ever closes or frees sess.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794739041.=
git.danjwade95@gmail.com?part=3D2
