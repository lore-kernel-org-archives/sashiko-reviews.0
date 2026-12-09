Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814188;
	b=2IC7HfmuYukH5pPX34NnPdZgMKqzMcj+ldu2VUc2pWDPDbVrTFKr+umlyxCTlrvy5Uv/
	 gJky4fDha4LtW/5dlM0N+/fbKp9C9/cbuBeOxuD1cNnLTe00ot5k9xNUVyoedJOtngCmy
	 UJ8I6xT/3E68ZmgT02H+h/XB1WDFe/IcIXVsViYiaHsRPeG3Tm3ph4yFzwek91NaaPvkM
	 brPqC3BG+/qwMcdYsf9l0RES7lpZTmIEnhdKBSwaTkc72p8w2JCxw5hNw3DkougHsoTFZ
	 0Sy82k53oeloNrBEl3otaNu0xYgZWa+nxZoKYKsPk4L4IylejLPiPCJe1pswqpgCcDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
	b=SRsn/BbwvGv2w+ZAYWK8yBPfekQexRzTzt8Rlf3l1JIkWY46fG3/Vls6sNUiPZC+8SCZ
	 XQ4Y/uLAW8w/GPahZyByrFYCPMDx1tsvLcvlFjFINMGnnlVaKB9iJvbKeYLAzX4T1749K
	 SGSLK+5Ij6iH85O+vPUxKjkUzzvbY3vuoLtm/hZuWXYUtPfYqVf4bxQI7ASYqJfaG6k0+
	 DP5Q+0OcI0731o9CUuXDtNjKjK/cpklbBRHobBWeII5ZmZXyOzf8+PLyp1o9yVasy4F/w
	 CkUBhwkqNrVfYSwo+0Wb9YpvEQ+iVjUKBM87vluyE/M2x/HA4EC+lMOZ3Mn07oCqQ3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBjNxjDZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E776606A339
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E776606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBjNxjDZ
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9215934a14cso8514396d6.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814187; cv=none;
        d=google.com; s=arc-20260327;
        b=AgZadOYBosHZVyovd5maEPS2u79Qn8IU+qVOviPbxHW6RQYDjD16XraWq730LIe47a
         oj69m17oqvyZSRud7PKQi5M3T5bI67f99ll9r9Jm8QIQczhLqDphC5oiLA9pjRHzjXaD
         ey0TCwvXgr9CAnS/tACUGsVqAzOy40pL2/EnN//279sSvJeODFy+fIDNJO0NfekXDpYy
         5MLRxooy97VMMqveR05+M32MrLqx8/m9IadTnxQdMuVZYlIR4blJP0fRGrGBZ7l8vIv3
         XXBMActlHdgI5wrsrBTVGvO9eumTGsOsLB6e2Dnw44mZ2ewYE07nT2TX7C7ajlk50atR
         ZXaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        fh=pCaQ91n9+0xLXOBRkl3FiHd/nbs9bJBcEM6dNw/Vz9w=;
        b=XQv2zfGJw5WuUvpq+605zAUqSObqq4bKCguA51dkYiSXa8BQeKIi6QU6AKQcVhTNTP
         HJ0pzhPnFamOykEgkvloZ82rtf8KRcmM8m+apQemFOVYR+4xCX7Z/dtAzKg0574xpxc6
         F5YeBOuPZIAOBORZ41dKUZKUoWn2iNBbDMP6faZntSogobB26F3knSSnmrPwaIlcNadT
         nF5YuUqSQUDqXOr19YHUe8zyvFNYk4+Ng4x0/CDFz7PRmX3//DQZ5iKdPYS8G8p6FslA
         qrnSEdrOotcw1auUMArsVCIpKrB/lVquiu6Obp7w/sga0CsZSByRoB4jFcT++qtJfPm1
         egZw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814187; x=1797418987; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=KBjNxjDZ6rg4ebm2u4x+0YItDM3MeSKUHSB7EZr9nNQHlOocjxE1dYIAFMIoPLt7O3
         +ZBGa5wL6097h8grmL8Xt5e4JURs5GYMzIVjoZXSx0HI2SLcqFot5qHMphl0zjquFWkp
         V+IuELY9QWxkAJA0zjJZy6GE/xTksCU0gSYW7UMt0xndVcnZPBvWM3nq9iv9klDLln/5
         UFtmdwwAJzc2EFxqC5EMBVBGPbZ6YbKhsahIJXv5v97vhehhMF26M1JATxDCcAdg/Suc
         HllZPywDxVm8xGMx6RYq9JSRz1cOOtVafh0pn8L0v9F+/sXPiVvQXpN1ivUxTd0vjlQl
         8u6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=wpHPtCk18VfphEMsuujMOjxyo4y5CG1gXcG/XDj4kUi8GQNyKtO8aK1rVaqgH0yL1P
         pXgSb2ImIFNSwrKJFdtaO0uTCxGdoAO5Nw3OqlYBMlSxmzNYdofNELJ/H+0wI0y3xQIo
         B7Ie3p2J9qm8EvocUgj5M4c3ShH4m6mJoKW1e2AoVb9uO769ami/NCtgjO0wQvrE2tsc
         qZeXjdD7P8VuktSdTT9ZMVDmafXEEz+qnO1GX0zScDBS+CeaoICUrlBUNW8oe7tcOs6+
         SYuH4tDaqX5PUK622CKOr9OV+n+kTLTKaWPCQMsQiUbZBjMuRfykiWiN8JpMPrnhytG7
         53XA==
X-Gm-Message-State: AB4q+uGwPNi9JEeNNSCS403ODguY5ZN5QVUWZmB6ax2CyYZZ9vzGP7ov
	F4O7pHTnhbMfSHK6F+3SrlftQKQpFtJ51/RqGwTkPUzAp+CBl0DgTKe4G//48nnUy9LKuzXTSgE
	fTvR3qohdtn0w6ZlHteI7cQewN7i0Zlc=
X-Gm-Gg: AZFdTZch38+M6ezbKiTNAkLB8ofCiPw4iOExTtYrYnulbTZohJ5mQ5sGJo+icW+/xES
	2Sc9ZYOo3cGuA2uKkFMXg5QLs109RrrqWvjskr3+qQGUBN+or3EkNR/e5ZmAVfG0tByUVKrZo+5
	qmO6ifZp0s1tBkIAb5AsXm8HK5gLT9mg+3S0zDOueVY/e8LhGwnwdI7KhLUR3A9V6SJ4nVpTDC4
	0MOlC1oJI61ddg1UB5wpbEBWBB5xKqDIyWN/CFJkZyAwEX3fQ3+K1kJKlCVqoDk93/Lm+dXvDDg
	QvFAf3J39g6YmYHf3C0/e1In0L8cuOIQnx26Vasa5RGnoXC7DDIADhvTGuJoji3IGE2f8+s4aYR
	PWpl8yhC+D3VdCizzScyh+wIeQL4Y1PhG8IheqvbOs0G+q2tsVLml38ibV7UE/GPXqUMNtulQD5
	A3Qr6aE4r2gKf4P1QPOZTKBhFKQ0t1DPTjkpq2kADuLfbG5FblopXJ+XLvpTwACcDFuqAmrHMqf
	FuTW7RO6lCy3eafbYlGgK3ZaTnAGIZ2uAYk
X-Received: by 2002:a05:6214:27eb:b0:921:1e23:3e9c with SMTP id
 6a1803df08f44-923c36f315amr33663636d6.18.1796814187062; Wed, 09 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <sashiko-outbox-257026@kernel.org> <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
In-Reply-To: <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 12:02:56 +0100
X-Gm-Features: Aa3M54rnDUMAROF47dh-Vi_PTONUcacDxFWmSfo4_srQgjfoJmF5Tv4-RSOWZH8
Message-ID: <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 11:33:47AM +0100, Oliver Neukum wrote:
> On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
> > Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
> > usb_hcd_unlink_urb() work already done by the first two loops?
>
> Yes, but it also waits for the completion handlers to finish. Hence it
> cannot be left out.

The wait on use_count covers that as well: __usb_hcd_giveback_urb()
decrements use_count only after urb->complete() has returned, which is
what usb_kill_urb() relies on too.

> > Since all URBs are already blocked and unlinked, could this loop wait
> > directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
> > = 0) for each URB with non-NULL urb->dev and urb->ep?
>
> Yes, but that would be a layering violation. A device driver for an
> interface is not allowed to touch the use_count member of struct urb.
>
> If we really wanted to do that it would take a new API provided
> by usbcore.

The helper is in drivers/usb/core/urb.c, next to usb_kill_urb(), which
waits in the same way, so no driver would touch use_count. But the
second unlink only costs a lock round trip per urb when stopping them,
so I'm happy to keep usb_kill_urb() there if you prefer.

Mateusz
