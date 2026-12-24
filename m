Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103599;
	b=1K8HHKi0qDYM5HQWyrOGWfI5wqYJqMU4aDz537CWr38dMyCzCstXrQjckssJPrzVCBaL
	 2xHlYkjsF2SSXH9N4Y4Ks1c+Y18dPlFhENGsIij/zP0rglW92iYMKAsrb9RWQdmN8rbsm
	 LnJ66Dg1iKcJju+8HOFTP6PoiNkK+jryZWQU00BDl/OYBw7lYbRffuu3CwCsUH1Aiiq6L
	 A1GmgVIXPXqlFUpy0tL9XHkW2UL5uhBfNnMmqwEfR+C9bfw+HrdRjqKNBW5lvH7MQqF24
	 tRPS0xwiuw+2cYQMgUDwIss2PtolEdnQ5J/SAtGCQ8tqieSH/ngSAv++b0IVFkwiicw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
	b=kthJFkVWAeGhFUFg323M0rB1Alv+KVM1c+AWJzGMQ9n7pZqu4edqk9vD/W66P3Oq6QJb
	 gFmZNshDtmEVeB/E1Z0pcfFYQtBnIF79ggEkg8Pa+j2+QYvjNKbCuhYKsBHetfr9YCHS/
	 NZM+8Sv3i2IWmdPzCSmabPI89BfU4TjvCedHp7qQyjTVOY2Fdm8BKyRVm9KH/2ONscGxj
	 LZ3/gjw1n3DONCebFtknkuK53bEHZ3BAlvj6W/5RdBq2NOSCmR4cXqlILC4g7EfA1dnt8
	 +CQnG/CuRYvOKaY9K4aZk8meJZyduEEkDt0PZuhPqkYGwFdjQIqECwTFcHqzg00nwHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZMRgJ4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB1D606A320
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB1D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZMRgJ4m
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9264d6f5122so18993826d6.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 01:13:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798103598; cv=none;
        d=google.com; s=arc-20260327;
        b=Kww9QRtluN4xO3h9Hx4NjKtXePD5dbH/FcdWUdYo+aius6M851Ml0LMsPHfnitkJBg
         X93RBxX5NBUhzXVVC1udClpCs2in5V70BhoXMgYQplr0pnFZ1Xzs8BkYwTMLcYM8uS7+
         M4Kj5E1W1ImhB2kaMpG7VNR/J+87bgMH4futt3X8cWvsNOZdWh3+fdL3FariT3QQzRPi
         1908KC8lBZpfd6u0rp3CoAbLCiqOBtu02OnHwDeVxuINw7FnB2KsdN4aRepd7qZBm3px
         0umx00mORZLHAeWNdzwDkod6KPy5G+v9G1nGnh4DRXlGbqchtguNSbcbBo5RVi6Hzq9j
         U56w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        fh=SKlRGCwKdtdyEF8Kb5l+vwcMyvzCcNyahRdpojZj6w8=;
        b=OVYHdtxonf14WKJKNR6Q8BCPXfjWZxRwqHpVk2yB3H+NYCZqqBSnmh/9WMZia9/0p7
         309qzjdSVG/Sg/g8RH50aClldfvcpeZWYtRQhOh3lboLSboFsI4cREpokDYOO8TRIivJ
         i+YWY8yeL5jI++r3yO2D1NfszDaxJ4DLUqx6qkkbPYGGi7LahkowM3iRLlASiOCX3q+Y
         1BPB3yrU8ZVqhBtZFmMz5zeoyuezohYY467sQ40agS6pOj9SNV262uSdjxPs9nBtGEp7
         vF5ghDzDSwOPJ/LphM3j6hLjRxfmPmi2DigVE9itjk6+bqPnC4Oun6lYUgksoze6ouaU
         qIJQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103598; x=1798708398; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        b=LZMRgJ4mwUlBa8dglFtU8Wiy1zNtVbALLoX2iPN69QiLyWo9voGcOnkfr7ExZ+UYJ+
         9Ua5uvAKfrCgFyNvRJSRownUoIgwrd5iNvQLAoggWJ1CHnYLxlU7Yfpt7fX/khSO8yco
         XQVhXm+1isHv8cDwVcpLewtO+5FLdu9cRHLK+8Rv+blE0YpzpTmikVgmOfOqwzW57VoV
         hG2x8u8xHR6YTJ8GnqI53j1IqlmiQ346hp8us/jy7QsT9+4T8s/sqb7+N5jgFdOkzk6B
         /jc1l6FoeOdCaIibs7/fGKCoc542mU+pc32lHbf6fVN0l+93cllsY9ybDsl+smqvV++N
         wrRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103598; x=1798708398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/b23TwAcDRhXSmgV3gic6saB7B5Da76KuziD8gtFJI=;
        b=ODr39QUxApY/DCK6ikfj6dAh/AMHBLptRiu2yFjxfn8oAvgcUOv2XygMzP8g4rjKnU
         83qDK5OFlNhOlPiso28u/aH0VoPKF7cvb2VK4qqg60cXvuSWpdQSHVJ5IumUxd+muZ4B
         T6ki0I7ePPZQtxPnqEqKTuEFrwQRKezQjX+yTaOst3kfts2w5Loclb/Jj1r+YABfQS/l
         bcKGJCbryXKyYj0S/YRg0sw+gKPlzwGMNlXCuVMCM/OfR/5XhcOgSIjwDnOV/Gz/ZV1x
         EwopD9bKbHSkMWKhwUlO4/NV+c5pUbWEcN/QXFhYEvOOZbfSK2aIlkF71g1o09qWpB36
         2y+w==
X-Gm-Message-State: AB4q+uFl5ZxkypHm5f7VlPW0IhnKbXjBHvGXF94GX/3vBnzu/LbwS3V3
	D4FxgWAcD2TKHEf+scle9syTarw7OY8wg8T/uupWSaM6/iMaBh4nSmDpQDGy7AD9GJA/TG3lJsW
	cEskwI50FI0ZwbV00CK6pZszt0LCsazWOs8wQ
X-Gm-Gg: AZFdTZfCX4xrYaYNgsV7dY5Q8cFUl52uFqp84QQQnB6BsUtNSRyRhXI0JxsWoJBRGG+
	jz9AgF1MTSAi/xAg+YLFlljQaG1Exc3y1Yjowl3hPboXtt0+MAEipX6mQRTh2nwbsfUJ2DfHylp
	4mbBWqLGuHsGJDwocm/KXgiRwVrkSzeK8IdM5k0mKWr2h8QhSDFXVtGjz87U5XZ8bkEatTGpoC1
	htii31v58ZLUXsTrfuJ3SMPz26Dxe7jhoqBrck1+szZJMNUHBPcRjAREAIlYlBFt/NT26lZ1SyK
	3V2xASGl30rvjWxbhgQbUIflY+RHVffKPeyCad7i8+eBIvl1HI+1hkmpeSAELl9KbZYqSI9ur2A
	ePZF2e21qAvuHN5C+G2dKn5TqAmsjN9mHUeWKJUi/wmfqSCmbScJ5XildGQY=
X-Received: by 2002:a05:6214:5284:b0:924:91d8:be61 with SMTP id
 6a1803df08f44-9249fc380fdmr156805846d6.6.1798103597961; Thu, 24 Dec 2026
 01:13:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-2-a0282524688@gmail.com> <sashiko-outbox-260690@kernel.org>
In-Reply-To: <sashiko-outbox-260690@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:13:06 +0800
X-Gm-Features: Aa3M54o69YFUZnT17mEBnOeLxWnxwJXGuhei45wKmpBMJcnWlloRcGY_O6bhUqY
Message-ID: <CAOoeyxX77jPWvT=mqKbypVCBAsUSoCVC4LBjMuG_OMVC3V4qPQ@mail.gmail.com>
Subject: Re: [PATCH v11 01/13] mfd: nct6694: Validate the USB endpoints
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:37=E5=AF=AB=E9=81=93=EF=BC=9A
>
...
>
> > @@ -318,17 +330,10 @@ static int nct6694_usb_probe(struct usb_interface=
 *iface,
> >       if (ret)
> >               goto err_ida;
> >
> > -     interface =3D iface->cur_altsetting;
> > -
> > -     int_endpoint =3D &interface->endpoint[0].desc;
> > -     if (!usb_endpoint_is_int_in(int_endpoint)) {
> > -             ret =3D -ENODEV;
> > -             goto err_ida;
> > -     }
> > -
> > -     usb_fill_int_urb(nct6694->int_in_urb, udev, usb_rcvintpipe(udev, =
NCT6694_INT_IN_EP),
> > +     int_pipe =3D usb_rcvintpipe(udev, NCT6694_INT_IN_EP);
> > +     usb_fill_int_urb(nct6694->int_in_urb, udev, int_pipe,
> >                        nct6694->int_buffer, sizeof(*nct6694->int_buffer=
), usb_int_callback,
> > -                      nct6694, int_endpoint->bInterval);
> > +                      nct6694, usb_pipe_endpoint(udev, int_pipe)->desc=
.bInterval);
>
> [Severity: Medium]
> Can usb_pipe_endpoint() return NULL here and cause a NULL pointer
> dereference?
>
> usb_check_int_endpoints() only inspects the static descriptors in
> iface->cur_altsetting->endpoint[], whereas usb_pipe_endpoint() reads the
> active endpoint table in udev->ep_in[].
>
> If usb_reset_configuration() fails after usb_disable_device_endpoints()
> clears udev->ep_in[] (via USBDEVFS_SETCONFIGURATION), cur_altsetting stay=
s
> intact with udev->ep_in[NCT6694_INT_IN_EP] still NULL.  A subsequent bind
> passes usb_check_int_endpoints() and oopses here instead of returning -EN=
OENT.
>
> Checking the pointer returned by usb_pipe_endpoint() for NULL before
> dereferencing it (and jumping to err_ida with -ENODEV) would avoid this.
>

Will fix in v12.
