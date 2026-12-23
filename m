Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798021607;
	b=fxkIDCYo+hQcFmsGvQW66ZTC50CPlPoPZQmUEv3gFlz050XlpY02URABq3ilc/HZ3jwW
	 HDNXGiLBuQXSJT87QWbZQuuYnuaGrbGoxcG3h+m8P2LIYnKr+9xRjbgtlDMAzsINRPea/
	 EK3wRLQq+o7RmaJMrYWN1eiMmZxwC3JnXKQLv+EMyyGpubrUUUsWYLBhmvjXTPD+IxSXI
	 9tbZeXQFxJeIwU/x5ClDPRys4/Yf20N/K15CWmbzVjxdO3Khk1M1r1hTjNvbVn/Uohd3Y
	 phMI7I8ovhmICWez4HYR/PB2+gwgXr5qzhmPDWrg4fIzQIJI5WOKlllbBVK1FbXkpZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
	b=MEtQRZdBHoZ2I23TOTIi+lEEsqi08F1m/PWWU4BAd0jNqyPE5/z9r5PeuSDvuaxA40u1
	 8zwiZLPmeiEOCjeLLqatHALmRIchVfKgisbb1IuUCih4ywoynbMvmdqtD5YBHKCm66AHl
	 xaWfO+S705Prj83+sQxLLJeKWVkAizI3Kuk298aqaUAAH2BA2FfbpBvXEUgAbBYID4OVR
	 UQC1XhGAdL7bQvPbx1flDPn/Rfm9maCuCM8fUZZvmJF4zYFZ5+dPf4OpstAxaOrXT4ZQ2
	 jjDBWLysq79sQERLscvfZZy/BWVfeO9NOl78ajWypj8/l5XVAQ7xJIe1e2OM0s3bteg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PP7P/zzt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70196606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 10:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PP7P/zzt
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681d486e02cso1260519d50.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:26:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021606; cv=none;
        d=google.com; s=arc-20260327;
        b=Q4biMrr9jCxkCAFvSpohHtJQAS7wutFxn3IoqabvLScUGvzmVKk8XLZwcP14YAU0y3
         9qkrFgTyQ/dGQF98D/n8AuhPM9Kz/zhbdwtROrpbDgg5JTyyPPtxcXAsfm6RtSAbjrqj
         AXLAhe8ZU+m7IQGfEQssvpZti0mjTTAzkcl8GCYo26zLfcUn2T3Fc6AIxtkcuE+4lwqF
         Oka73R8NzESgx8QWhRgcdW6AFvhTULmqmaftEU6Z7YhYBu3O2B2v8e4GjleTUC86Ljs1
         n66yxi+ELpDLonkyy+/nZD4QgB2fl3AqMBKfSO9cYGxL0FbtOsqATW3uQT7VcTa3ekzk
         lfQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=C6ouzXSWcpm183DgUcILE7GjBPTmCtegLYwx31pWeADZqb0WrjyeLkNMtFjZ79IRkn
         n2X3W5AfQcP8asnK4ZEOOaKMXaosM2T/kPb5fSSXnpSSKWLkC3OfjyJi2m8zkOF7sfJo
         8gwJJloSEFrw6uRokXChFanEmrJKlAOArUmUKFmCuzXN6xnMMiimhhEFCZyqS1YoIGxh
         mo4rts8S6VW01+4UFLhc7QU7GE26D3+BNjfhSc2rkH7kybzsV/qJw5TOd/Wn27jPgkul
         BiBjJC8B3fHi5KLaSa/6z4Dg1wxMKJAshXd2BZ5+I36APPE/I7fWW8m1WKLw3Noa145r
         V0RA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021606; x=1798626406; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        b=PP7P/zzt1czLRx5ASanKMUMArQaUqZw1jAoB8/i46rOzi2v1CSlRif0ld4v0/k99wf
         fq6zi2igmJDZvdYTrh3a/17h9zaexolQNGgctjyJqgT198xvpwdwdL5ZXm+/as6QiPS6
         kG7xGAtmXqHLCVpgF753am8B5DvJ40JiBHhi/pSFj1NmPU+GdqFxfpNucZAIr0xvnolM
         PZKpgaFHkmQh4HQzYCZIyjye75R8awJ2MYhKWMr5F62gn6KmsOSD4UiIZxP+7tJqb9iA
         wskWppItETmdUKghanHP5p0t9PtMDJrLTblwTVK/so/c/zYZrAjX6u/n53XN8E5770xo
         fxkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021606; x=1798626406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        b=KxazQb/Jhl3vgvhb43KZu+mSlE5o9p+GcR/CVqTsnXJpbOhgJEQ1VKOnjq/1Jpb//y
         PTMaKkK/97YYgpeKkBGtzK2KoquW4I8eoEa3z8olQ7lW6/02XzIpZ1KKZ79a/gDWYtBf
         fY/sX96uuEz1Ufcf43ORBi4R4omR/kVdazi8IDBjU2Ri5pIqvUe1X8hSRHmQO0m0Aw/a
         rytbujl6/WH2MjtdtPA711k+ZVxge4bq5/oG8tcOxN73DTfHEqY7hGGecAH4nkMskNTR
         KWLdFum/qc+6IGR1UGY0yYjdwuJaN643VSip+37jW5iRSOeUXsHdFOQxgn5LXyPKyI7N
         6StQ==
X-Gm-Message-State: AB4q+uGUGzdSUiyzou80DSYaOFFVVHBYWRoftOnYcZC6qBRBXesFIZRj
	sUQD9WiwMuO+OZd517Ef8I139RTe1nv4aXGM7+2XjIz8SC+S8xknkk1FjkuzPK1sH9xx8e9K21b
	egtLuo5CdWYr5SZunL2OswJmOTWQPgGQHHGDlOnI=
X-Gm-Gg: AZFdTZcodqtu3EiseyKQHz5QjenyhpoYdrl7zcnG4pyTIEWpQjc0XQxsDKu9Heof4Jk
	rc43Zs3Sx/T3N7/IHaD4BAQ5Av8nMlkPgGEEDKBRiVW39VPYLWMK2KdSjlOAB8mmDB6sy8paaKA
	y+QwYyQhdd0Zu/GUedBhgbVYAWS23AEX0QUpwFo0kAt2ODX4x5V3LK8DJLumUPORraYBESAE+Gr
	3B/0vKRCVo+gvnS/tp/VQe3jgVn4qdoxpJnfbixSFJjdjN/hUGLzkMTplPytwk1ux+iBqPl5lNN
	F6tD+iRCO8nDc5zTrE6A8RE6BSN8aDgauXXGAk2LwyPi/zd4f6UAetprC3yVRea3YTW9aSE3MRL
	ifLCg+bhNvOnSXfacawTmgpPMxmyi0Dvwz0EOravgeA1rBwC5LXv99ZLgci+z1dcuEZ1V1AUmry
	ga+BmFfETeIfgveuRcQlusXv17e7cmICsmepKCaTU=
X-Received: by 2002:a05:690e:408c:b0:682:27f4:a806 with SMTP id
 956f58d0204a3-68227f4b01bmr86604d50.33.1798021606373; Wed, 23 Dec 2026
 02:26:46 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223092938.134632-1-gunther.muller2008@gmail.com> <sashiko-outbox-285876@kernel.org>
In-Reply-To: <sashiko-outbox-285876@kernel.org>
From: Gunther Muller <gunther.muller2008@gmail.com>
Date: Wed, 23 Dec 2026 12:26:35 +0200
X-Gm-Features: Aa3M54o0AHP8vBS2y_5gJQOsXYNqb33efcG7MeZvqM_kmsBvLXKD5c6eVCDBFMw
Message-ID: <CAGtMPRGm70pbfm5UFT8mjfQicy0rZhgiXBM6L7VDQZ-sOtqZUA@mail.gmail.com>
Subject: Re: [PATCH] slimbus: messaging: validate response length before copying
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 at 11:43, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] slimbus: msg->num_bytes check conflates TX length with RX
>   buffer size in NGD
> - [Low] slimbus: data race on msg->num_bytes between NGD setup and
>   slim_msg_response()
> - [Low] slimbus: unratelimited dev_err() in slim_msg_response() RX
>   callback path
> --
>
> commit 44d45b406e34b25636f357a1b0f80419c31ee706
> Author: G=C3=BCnther Muller <gunther.muller2008@gmail.com>
>
> slimbus: messaging: validate response length before copying
>
> This commit adds a length check in slim_msg_response() to reject replies
> whose length exceeds msg->num_bytes before copying them into msg->rbuf.
>
> > diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
> > index 28a029623059c..cc9eef7a4dbfd 100644
> > --- a/drivers/slimbus/messaging.c
> > +++ b/drivers/slimbus/messaging.c
> > @@ -42,6 +42,14 @@ void slim_msg_response(struct slim_controller *ctrl,=
 u8 *reply, u8 tid, u8 len)
> >               return;
> >       }
> >
> > +     if (len > msg->num_bytes) {
>
> [Severity: Medium]
> Can this reject valid replies from the Qualcomm NGD controller?
>
> In drivers/slimbus/qcom-ngd-ctrl.c, qcom_slim_ngd_xfer_msg() uses
> txn->msg->num_bytes as the outgoing TX payload length copied from
> txn->msg->wbuf, while callers allocate a larger RX buffer (such as a
> 40-byte rbuf in qcom_slim_ngd_enable_stream() with num_bytes set to 2 for
> SLIM_USR_MC_RECONFIG_NOW).  qcom_slim_ngd_rx() delivers the resulting
> SLIM_USR_MC_GENERIC_ACK and SLIM_USR_MC_ADDR_REPLY messages through
> slim_msg_response().
>
> Because callers cannot increase num_bytes to match sizeof(rbuf) without
> corrupting the TX payload, any valid firmware reply longer than the TX
> request will be dropped and cause stream setup or address queries to time
> out with -ETIMEDOUT.

qcom_slim_ngd_rx() strips the 4-byte header/TID (len - 4) before calling
slim_msg_response(), leaving 1 byte of payload for GENERIC_ACK (<=3D 2)
and 7 bytes for ADDR_REPLY (<=3D 7), so no valid Qualcomm NGD replies
exceed msg->num_bytes.

>
> [Severity: Low]
> Does reading msg->num_bytes here race with unlocked updates in
> qcom-ngd-ctrl.c?
>
> qcom_slim_ngd_enable_stream(), qcom_slim_ngd_disable_stream(), and
> qcom_slim_ngd_xfer_msg() publish txn into ctrl->tid_idr via
> slim_alloc_txn_tid() and then update txn->msg->num_bytes without holding
> ctrl->txn_lock:
>
> CPU0                              CPU1
> qcom_slim_ngd_enable_stream()
>   slim_alloc_txn_tid(ctrl, &txn)
>                                   qcom_slim_ngd_rx_msgq_cb()
>                                     slim_msg_response()
>                                       spin_lock_irqsave(&ctrl->txn_lock)
>   wbuf[txn.msg->num_bytes++] =3D ...
>                                       if (len > msg->num_bytes)
>                                         <-- data race
>
> If a delayed or spurious RX response arrives for that TID before the TX
> setup finishes, slim_msg_response() can read a stale num_bytes value and
> trigger a KCSAN data race.  Finalizing num_bytes before calling
> slim_alloc_txn_tid() (or updating it under ctrl->txn_lock) would avoid
> this.
>
> > +             spin_unlock_irqrestore(&ctrl->txn_lock, flags);
> > +             dev_err(ctrl->dev,
> > +                     "Got response with invalid length:%d for TID:%d\n=
",
> > +                     len, tid);
> > +             return;
> > +     }
>
> [Severity: Low]
> Should this use dev_err_ratelimited()?
>
> slim_msg_response() runs from the RX DMA completion callback
> (qcom_slim_ngd_rx_msgq_cb() -> qcom_slim_ngd_rx()), and this path leaves
> the TID in ctrl->tid_idr until the transaction times out.  Repeated
> oversized replies for that TID can flood the kernel log while the
> transaction is pending.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223092938.13=
4632-1-gunther.muller2008@gmail.com?part=3D1
