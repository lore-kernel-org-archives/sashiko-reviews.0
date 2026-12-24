Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103665;
	b=4f5VFe0WhygiyRxLIonjEXrXAActFu3b7m1f3zgLxy9x2/FkXojI0dsfrD2x+HKNiQIh
	 bzSqptPNs+k6NCm+sx+dCdskMnMK9SFblfgG6rfk7AC2ev3TJGBibn4+jPZB6gNzHwIUD
	 RsW4dZIGsvz+zihLRZXOO4O7IAN72vT9jPQaV6F5H+WPRLYg4FSBdKzMtP1gJJmXQs4Mu
	 hZUVdOO6sZZLKnXjMW6cJ9Jml5BRNWOVXrfb7hr07Z2XhfO6T2UyrWcdjSlViawOXs/Zu
	 JKl8ztq9ksd32AbrLqXJ6UxFIohSDdXwhEuQTQdFD++uLtU5PHeO1Ghc/z8d/jR/2/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8d4D6rDkSkO720sDHdO/X9zMYx4tbLh2Uoub9axaOzM=;
	b=Al6ymA5n2m9bjGVE6eUlLoWJsgY6G1tXXx+fPjVaPEnnKpDaVlj5il+YUqoUX5xj2l4H
	 s+Lr1DJM7RJant8PWAl26A4ZufQVWW6uobZvOazAn7H6kPoaaePoKyVnC7SRrcN4Fnrie
	 ItCjoxAaV5TGsSEXihGf4qzPpQN2v0hP1Ad3L7SOt1VmYFWS6REvUwiTNjLEcuL7dquLw
	 /YfVkxrnY/jB7zZrt5gEaoTKzksfmyaO+f5eeciuUZ/Thd3OB8Wp591CUHlfowGk+i4YQ
	 aqGLcBxI2wteFpGu4H0TNu2H27BR0YF1Sx+0XSsOYkGqOUvO2MBSJyIW8eG8dWmJ7uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRQjUCUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC3606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRQjUCUe
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560203069c7so24801341cf.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 01:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798103664; cv=none;
        d=google.com; s=arc-20260327;
        b=YvRoY2D1zd0wUsgnd5aohmqtMUJJ5iZNjDzJOeBYupRvb+R5UMTtllsZizoifUJhJ7
         0ThPw/6tiNVYw5WY7pMXWy+yQ4TrB0XIdAptXv+2cYZGjbh8YQgpuoNMWL/8Xdc1X+7J
         7HbcqbYd+wOf+cEVy5/bpHTB01sdZdpo8yO8u6hE2U80bXH4aTx/jfStJTnKqZtotHFM
         t4gkD0qmvfxdH4gx0HJFV4T8oF9EJ8fjYO/k3uUuydBKI7TQ3Ct9l4XekxLmKMhKUC3r
         jejWpDnEQkmai0EMP9x7gbdr98XMRlXDEax2/8dDl9IMFMvQeVt6nacBcBN5BLwqX652
         IGiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8d4D6rDkSkO720sDHdO/X9zMYx4tbLh2Uoub9axaOzM=;
        fh=SKlRGCwKdtdyEF8Kb5l+vwcMyvzCcNyahRdpojZj6w8=;
        b=dzehhkhmjNngL6AvegsZMaM5SHAoA4TFnludG4m6QZndZmtCcVT2UAC85K+pCA4zQK
         sBwsfQuSwIrJ/hXxLoFwiNEpx0ARQID3WL2GWg/cvF4vTGLzHAluCGbWhpvNplmjxF8m
         1wbmPDTj5aF1n3bbUyNOrQ9Cu1vbVEiUvzHc6+r4x3ZkkELHVVheSw+JUGefYS4GgLAD
         RjRUQCyb62LRihdKmWAQVglCLyOFZkwnCBSKCMyT7hkhoYZlEMlF+SMoESoQEdHpddEJ
         3NNtMDusGpxYELrj9aOuPPIkvRR1iICpLQ7IxpMpNKe3L+ARzHeMS3F58lMiTEsWp0Ek
         Bmow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103664; x=1798708464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8d4D6rDkSkO720sDHdO/X9zMYx4tbLh2Uoub9axaOzM=;
        b=HRQjUCUecx8aYKG1Vke7HLzcLjpLBIz4ZRFuLRJgKS2Icw57CeZ3jyYiio0sX8R/lK
         RPLVqrwIQ/j/SDdMl3fuqOm2qEIpX58cHmIpdNTqZoIuiQXCfPGkOS6TqrpC8FvRTlWG
         OSOsVOAAyOGKi2NLOaV3DHxl6kxbfaMY56U6stwmHvCNydojq45mT7HlxoO8LD1TXLa+
         O38e8vak/9eLFVmo6Hgbtyl0MYGS8MAMBOk0z1CiKh2xEYm/hM0z4nH0sAiOJmKp5/Ab
         vX1w/U1/nREbP24b/6XMenn2g28tSjrsGGPyMrAh1mZlzj11t+OiA3UP8HiSJppT0MVg
         vbQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103664; x=1798708464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8d4D6rDkSkO720sDHdO/X9zMYx4tbLh2Uoub9axaOzM=;
        b=vnIbCMHT7YfRN6+fyyn8itjsHVLWOrg6IMkPjirYEuPNWBun4Svpw8ta9witxVXEmS
         fvV8nUXMIco/FehoXzHsB13I+PXKB4Y9kyPmwzlKplHTXRREm2h5GQPVnlYPXh6Mxsom
         YGJg7ozH6wSVHObIIKj5PvbJOSnwO1FPQ8SYEKHV2ZsF4sr4lqi4nT3iEVgyWOZLsdsM
         +iRauw3UHWxLLkIm+Rd4s8JYSNDF7tJZ+mtYJtjh50adJIKsVNFUCWbFqwXNeKLCVdSI
         QhR+bxK6kQiyZvKu32dGp08vsu2PQaEPKDC4p4AkgXML4NsBsYwasGP8fTh5FXJYrrHY
         ldkQ==
X-Gm-Message-State: AB4q+uGR4zjhc384aiY+amq9HQDMBajjOWzBwTrQoNFxiu5DmtfruaCk
	uuIfK/yz1hQLJ5h/tv4mxMZ1S65+yRqsnsn+XcazLN8WjB6/y21vHjoWcXe1ipiuB4/S10lzM3j
	HwcI/tZDTXN4Be+aArNUA2oAJGrWSbNwteQrG
X-Gm-Gg: AZFdTZcyJuMaRV7Jo5DGAvewhpJHcyrojIO9f4B/e9zhvw8oLLgUXyNPGfAbsX40kPv
	KygVaLZc+ZmxBtkPh8IdiwoCsURGg7T4H2A2IELfQL0e8/jqNgDkv2lnwoncAi3xK+XXuMtiFd3
	FaHAm9uEFO9OKusyqIzRuJFwlzwKBcvlSGttpMEqPbmwqNKcwb4/JcpMs8IfqWKBzM7YoPuf1Jq
	HETD4ZdI7B+eEo250O6/CyVCamjFi6o2iB/6CiBsSsX5ujwHW26ImZU+GaM+eYMHoN548cy1UQ/
	pn40galSSW/6RL5MIkrv4x3vOOoH/px98xM61RkEEJ3r/7QKc8bb5FLXNBy+jb5/IN2sTKKZgAb
	YD66PF7YOVqfNEg0JtgFRo8731A9sDnMiBbj0U6J50iCVdJtGxr8nsX87/E5YqNlWCklPAX0GMY
	+LsAsf
X-Received: by 2002:a05:622a:446:b0:53e:82eb:c111 with SMTP id
 d75a77b69052e-5608f47172dmr151182081cf.36.1798103664346; Thu, 24 Dec 2026
 01:14:24 -0800 (PST)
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
 <20261210091813.2572606-11-a0282524688@gmail.com> <sashiko-outbox-260677@kernel.org>
In-Reply-To: <sashiko-outbox-260677@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:14:12 +0800
X-Gm-Features: Aa3M54rQLkOZT7IdJnho18OjWMve7OuW8_oJqTMo4SF_fsDXKy01y8r2jVVx99E
Message-ID: <CAOoeyxXeZOpR_b=gdtjWQ9Eg6Memys91CdMW6FZ=aJh_CTKNhQ@mail.gmail.com>
Subject: Re: [PATCH v11 10/13] mfd: nct6694: Extract core device management
 into a separate module
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:33=E5=AF=AB=E9=81=93=EF=BC=9A
>
...
> mfd: nct6694: Extract core device management into a separate module
>
> This commit moves the transport-independent IRQ domain and IDA management
> from drivers/mfd/nct6694-usb.c into a new drivers/mfd/nct6694-core.c
> module, exporting nct6694_device_init() and nct6694_device_exit().
>
> > The USB driver now creates the IRQ domain before submitting the
> > interrupt URB, and kills the URB before the domain is removed.
> >
> > No functional change.
>
> [Severity: Low]
> Are these two claims in the commit message accurate?
>
> Before this patch, nct6694_usb_probe() already created ddata->domain via
> irq_domain_create_simple() before calling usb_submit_urb(), and both the
> probe error path and nct6694_usb_disconnect() already called
> usb_kill_urb() before irq_domain_remove().
>
> Also, nct6694_device_init() now returns -ENOMEM when
> irq_domain_create_simple() fails instead of the previous -ENODEV from
> nct6694_usb_probe(), so this is not strictly a no-functional-change
> refactoring.
>

Will fix in v12.
