Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798703594;
	b=nRgMNMvnzpYliFIUY6blg/yZQ2JU4D3LGinIQNhGTa/kX4GT4b/9nqOTnH1U2I34BJih
	 2ux1d8KgXBoL6OAmXnC58WnPyYS5OZv0xZbfO8G0bh91Ex8iyx5kAAKCSOynt7bk6jjXS
	 Figb/M6WawBXcY8SxyUneoJPryhIj/sbsxMBfiAVsPtRfiacLDPVi7gyWNyeMToMuOiUV
	 LkJs03es+ILSmUNLpNSEClzKb/Y5dBrAIZoMFFt4QGdDtgtu92+BJ5HcSx7r59MNNtSFB
	 L7EOOdBC8Ov1Zi1aosIdjAehUojGZZLcLfDgp8nW2/FTb3LVNFfOYRXzLiejV5JUT1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
	b=y9GB1OlMYqNR8i6QD40KieueMUMuOrZn88F6rPtz3j5CgEWMHMpvSEpximUSi9fH2Ekr
	 e/uJRtKLeYCVSc1T3d7L2318ha5sXKH2wCHzR35dDN7YYOzHVluMAEWpMsNPzFO9YJd1P
	 I0YWg0rVd4HPyo+5w6bXxe/NfkPbxLFN9nqYjjhKAlm9GXqLESbvO/ECfNhYFYmF4S6JV
	 WxR78dR4jOfFRYXBeZmpyMgX44IdVFAkC/UV/7FTWMMdlGMVRJKSl2Dc+oscLGiUMZSjI
	 IVb/Ws8CcGRYwAINHt/k3LVXK/vh013miOIzAs/M5NnpswcGvrmMVB6lHG5Ez2Fu0Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDeFRqO9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2084606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 07:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2084606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDeFRqO9
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5607159eb85so96718221cf.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 23:53:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798703593; cv=none;
        d=google.com; s=arc-20260327;
        b=NFCFjgg5XumExbjVCKQr/nrSRG7b8Sc/9n4Wx6WXX82+NwlajJ3g/cFCV89XQiLzm9
         t4tQVOoQKgeOPcGKb06w/2JWU1EoRc0zYlPdUVI96KwwG1AWBWsqUh7sY3N9eLTVgd5y
         yatztOg2ZBQ3abDLhapLuJVGXZpEWCZNh4FNRBsv4TlpwqCFNFmh8fMMCYUeUeUc7F/P
         O9ok8MxRT12AvMQ7D7A5O5rCDRYQpjkH54aeub7yRz/Rs0iDeeVUeiS6+Z37VsZEoBOo
         4UOcumKOyQ62NKciUX/cfJ8t5z1flW7bC2aMXxiGGbRjrJjmM/2ZOffphXOACRJRF/gv
         XHPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        fh=d7cfnV0/qjDX7MN45c9gyxtLrjBkywXJNuBPrevr0L0=;
        b=hT2ZhGDcZ/1w+CZTfzmaNujFQIkQGB6hDIXEuK8PWv8cHbowpa/tKZ3sYnwtRlAFIv
         aBtAKXgEp/FliToAdKsLenCfp4dQYteHi808NkBpD8dr8jnrFy2ckX8tqVFi6wBhLiLD
         vfQk+dcbHgWfb5oOMlXXgs9cm3V6Z0b6fG/SgRLuUNBGomlAgx2gV0vdMuISRMIrzdb3
         +XaVQzWyJvMkU4bGXat4qjhVWWGz0tfgLhTVacIjHHXTRdi32YSLqwrVWWqX1/epMzBw
         YvAri/zSP9i0gJqzJ4mfzjiFye1uQ0mind+nxx6X8e4zHLtuPtIuoK9Xsy7ZoLQh2+bg
         Vf/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703593; x=1799308393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        b=YDeFRqO97oIz7e6mx8lllDgsLT3kDedMwet8fJ86MUgORNXXip4IHRXJFTt/rGcouP
         LhrG2a7Zt8+65AAyWbKQHt19bsOnek/0DpFz1xZhH18JFPxgiEJp5iG4eNKdEFnFVW9W
         DN0VvXJNAx3T6JGJzb3kMZduDXrN+jDXH6+SZUVFS6gtsmAxwFzHYl4f2p5MYBEKlFYa
         +CO93TxLACM5jCg6o7n4/hllXHK2RcbaiFxm33RqKclR5EZnOG9x+TQWPXCJTfXvlN/d
         cBwKLqslAaS5hmkTQg02M1pfvGepjlpFEoNUsyC4KPEIzDTuCCjxrjxAz6qcwn0nYEqs
         jUXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703593; x=1799308393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        b=ao4boLz5olMsMwYVXsRv6+dJvN/bCpBMAo5qwu8ffMtWEvs4fuv/EOHITBYx/iRf8O
         19wGQxBbZNsDYUMM0IIaYac0OtZygwFvUY1GWBmTAWv+daWv3opeA2r59aUxx6X6j7ON
         1qoiRl+yzROa3v4VGoXUGiABP37jAFM9bZVuR0Xe9FTQ4DqKQ6SuBqu8ncLScMmnf54e
         GjogDRYU2qnKZtxC8tpohqHdblOCVX7qGD4BH8y0h35CuEvwsgmNdJZLVFUZZuuOhrai
         fNFJU04/EsvDLKBEoCtH9UoxIxdtXaCYJFxp8IL7hEL2Q1aywUTt+OGTP4eEG2P2EhEw
         oBzg==
X-Gm-Message-State: AB4q+uE2ud2tm2XPgVyi756d+mp3dYxeYZvumN1pc0V1jdr5l7SBQGXN
	5XD1zMsdKFcKcYHTF+pE/ILxZc+nhwi50wzugNYyPPuIn3xwgyWNlzdUdKziGXu/7eqfuQ9mkX1
	L6S2J1ko7LOKNnCL5ab4phSXN4OKRRjl/CVxfIRLmrQ==
X-Gm-Gg: AZFdTZd7+jGDRp/Nz+NNj69LZSHQ3H6i8S1Lqxm62sHJcVbz0GHpCXUIdd4Hp6EHr7g
	929ps+VAupvCQAbuSvQNk5MuPIAyuGpCTZd5Mt1BKzn7JZYY2p/J3DlHhm8Te8sBePa6GzSZdRD
	yr2xW7KkLMT+HdwG08kqjIyT9sQbpZgMg9ujqZQPQ2dxuHgl//m8/a3VJjUcaXiEhB4B82Bc1aO
	ObWvwcQNcyvZtPcZuuaAS7atViTqBGDvmGwrfZYvZRK/6lOxPxy4ahbVBcuSOd/dLW8XjFM+gkp
	mcILIWegZC78ONGJxeqpzE3aJpHb3w8Wlh5ke9jClXDtZz3YawJO+Iq2Fycvcxcl2+CpYQ0Ehw/
	oSj7yeiDYLinGHBv7GSXBadJZDRMMMot0FYMZ6bC13Hm7QM85zu72rbLxbz4=
X-Received: by 2002:a05:622a:305:b0:562:4f80:cce6 with SMTP id
 d75a77b69052e-5624f80cef2mr122184731cf.16.1798703592724; Wed, 30 Dec 2026
 23:53:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230132311.3226013-1-r772577952@gmail.com> <sashiko-outbox-292887@kernel.org>
In-Reply-To: <sashiko-outbox-292887@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Thu, 31 Dec 2026 15:52:30 +0800
X-Gm-Features: Aa3M54rF7xmh1FOagXXwgxsdkFNSNV0WbiIM3gekxiPGQp4VbAsYcAHDWUOvGLA
Message-ID: <CANypQFbCnvTv2YAyUQCUTN4sQzNVJbHtW-m2SXBvFkcfrkd_Lw@mail.gmail.com>
Subject: Re: [PATCH] printk: ringbuffer: annotate speculative reads in desc_read()
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev, 
	Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8830=E6=97=A5=E5=91=
=A8=E4=B8=89 21:36=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] printk: data_race() in desc_read() masks reopened descriptor
>   ABA race
> --
>
> commit 1356d403c213c9ca810d78ffcff87714da3a1592
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> printk: ringbuffer: annotate speculative reads in desc_read()
>
> This commit wraps the reads of desc->text_blk_lpos, info->seq, and
> info->caller_id in desc_read() with data_race() to silence KCSAN data-rac=
e
> reports.
>
> > diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_r=
ingbuffer.c
> > index 46a79ec0940a7..8f109b7b271ac 100644
> > --- a/kernel/printk/printk_ringbuffer.c
> > +++ b/kernel/printk/printk_ringbuffer.c
> > @@ -492,13 +492,13 @@ static enum desc_state desc_read(struct prb_desc_=
ring *desc_ring,
> >        * cannot be used because of the atomic_t @state_var field.
> >        */
> >       if (desc_out) {
> > -             memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
> > -                    sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read=
:C) */
> > +             data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_bl=
k_lpos,
> > +                              sizeof(desc_out->text_blk_lpos))); /* LM=
M(desc_read:C) */
> >       }
>
> [Severity: Medium]
> Does wrapping the memcpy() of desc->text_blk_lpos in data_race() mask a r=
eal
> ABA and torn-read race on reopened descriptors rather than a benign KCSAN
> report?
>
> The commit message assumes a concurrent writer always changes the descrip=
tor
> ID so desc_read() will return desc_miss on the second state_var check.  T=
hat
> does not hold for desc_committed descriptors: desc_read() only exits earl=
y
> for desc_miss and desc_reserved, and does not remember that it started in
> desc_committed.
>
> CPU0 (reader)                     CPU1 (writer)
> prb_read() -> desc_read()
>   read state_var: desc_committed
>   smp_rmb()
>                                   vprintk_store() -> prb_reserve_in_last(=
)
>                                     desc_reopen_last()
>                                       state_var =3D desc_reserved (same i=
d)
>                                     data_alloc()
>   memcpy(..., &desc->text_blk_lpos,   writes d->text_blk_lpos  <-- torn r=
ead
>          ...)
>                                     prb_final_commit()
>                                       state_var =3D desc_finalized (same =
id)
>   smp_rmb()
>   read state_var: desc_finalized
>   return desc_finalized  <-- stale/torn lpos accepted
>
> When prb_read() passes that torn or stale desc.text_blk_lpos to copy_data=
()
> -> get_data(), get_data() can fire WARN_ON_ONCE() and return NULL (-ENOEN=
T),
> causing _prb_read_valid() to permanently skip the valid finalized record.=
  If
> data_realloc() wrapped the block, prb_read() can also return stale text.
>
> Rather than hiding this race with data_race(), should desc_read() bail ou=
t
> early on desc_committed when desc_out is non-NULL, since every caller pas=
sing
> desc_out already rejects desc_committed?
>

Thanks for the review.  I have already sent the v2 patch.
