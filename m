Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818287;
	b=u7nDqfBi0bedSffkmqBBOdRnaaOiygsvddtkE2MYv3I51QZFec6jn0vYg3tYOoazpWHf
	 dQ84bkANR9qnLUHsTHkmrA/8nnq9UKoM3kkoHF7RU77rYSPPFrMA/ysf9/to0uxzR5JMH
	 9qjvsgUbWKMcxLJP0155SiWsSlbnkrJF1+7lOaHfZSmhqx++i0hkmh080BwxeaDizXz0V
	 Piz4H42YbHGzlISSis7w0YAJNmXcXMo3p6BtPaUYavYX9upZjQKobvm46HaVoX2TbpYv/
	 y9DOqHcY8ICBZSUrL3YNC0BiGPVG2LmSejXwSgBySsc3cFagZk/CC7y9WeppxUWrCLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
	b=0Kusj819WyK0BENBAkDFZdXdF2bupDF/ILZhtXVM4jWXz2xi0/iuefIIL87iQWKEsNnd
	 GK8XHQR+YiXDsP+f845YXYOI4nhegH68OX0MF2S+30Xo6hTNXkOG4LfHr+jXwmRj6eN8E
	 gHwjn9hGkDxJSlRuIZiT/FXR/YC6Vmce9sohlnXkaz8Owr/G3+pslc+2QSI+hrD9l5fSC
	 UqivOExmdHP0KXqql3Nkfdo2TexS5SyqrmvIxlNfUVGq7bKVb6q0mhDBidW86DzzZmgxQ
	 q/ab6Q8jR8BBM41hri3w2Se3Hc5k4pmUXBuMxUVO6Ff8pyUWc8mPLyXo6jER/B9XHaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q77hIJ78;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C12606A336
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 12:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C12606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q77hIJ78
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2f5f1e26so8087221cf.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 04:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818286; cv=none;
        d=google.com; s=arc-20260327;
        b=jMddQvO2eby8V7Q1v95nSTbLBceP7jPFLk/1vzwgKMGdn13SpXf8v+3oCLeHW6YRSq
         RA1TkFZ3ww09xN99OrcPiTPNyIDY7av/P6p/89xrfac/8tGaYRii7uyIc1JKVeP7cZRX
         duxA6n2YGTT31ePuCLvTU8kKj2pYNwpIxU0Cy1Q8d9Ppo9KfGw7OdEbMXyV2oYzZAaTP
         ttnoHJOuOiWU92nWBA6jrEOq8YkFFpJKALWGVztlE/anc6GX+XzkZF/1BX/DnvLLDM5o
         ggkUVpUXVsxiDGBmsbdKB1H9AoeLKnLv/up0dvjg3bQ6dTcossJy3+gavsMjHODGKlgT
         nCfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        fh=pCaQ91n9+0xLXOBRkl3FiHd/nbs9bJBcEM6dNw/Vz9w=;
        b=NbJKv7Ov8sxi+aW2e1vFG6kKTMeA5d8F80xA8YA4zVS4oMv1i5F8g6chnTHMuZRq3Y
         Nx1T6pCDNJEqwKtQknhu8nO281Ln4F/rMyJeyGZXkJuFHSpxPOdiBrWLD+nl7yWIxmpe
         ARm6YSPvtcA97DYc6XJ5g8nPTdi2B8GuxaUowCcgxq5ukBWsTOPsO7d6J3tP213WcrIV
         97Zv53Enl3Z7eDdpRqDCnOLE1bJP4wQaxjyBqyHKCfnX2XHjwOhqXi8bS+ALb64sHx42
         HCVdadMNCSZUNH8Ud7/BBrhlV63jQK5DhlFt3nF6iQclXUny8WO3h1dQYApjdVkE96hd
         MHSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818286; x=1797423086; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=Q77hIJ78Z+evRh+dakDN6XXistsqevCqSzQqwQlgZ9rasVLIv0w1l+3f55N4J6U8NK
         npzX4Vuso5KjwazhfebUkMhgHvGIkBlSR00blEbF8vRfbsHz7mJOpiFer85dJg5YjX/H
         tPbp+1Bf9zPOfyJ+0VflAmE4lOL3xcHBWCSgngI1/SOeIF0ZCYFhyiLXJuerVj71Mhe/
         Qnchbq1ITmSTPfvEt+jvU+BeTf67P9EllgSKoMkiLwoOZYULrJg9Oi4Q4yTBaHcKckdb
         5FJwktJYmOMXPZ2/2mftRw3kfr932rB3+YlTlpsS/XuehtrRdY2oNNDSc605BlAYGXib
         Joxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818286; x=1797423086;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=fB9rSb7Ib7k4uGj0yuVXsXq1RFcE8MkGC/q8HTGdpQ00OSZdR78YBlIZUczAuBZuK9
         LJ9a3b0teFLEQLV/iFQ3cwWm5SZMQVhnK4HRq1pYYWEnQp9aiUD/Fl04Sk5g2iwwSgvJ
         Jkasb4kslBt7Nu02nxNhTKWN5kjYd8yYktJpmtJ6H/27LrJnWR2fhYM0+sldtudufVIo
         eAmT5/TL5P5P/c+NnStFdg01Tj4scVlCNx6lpdcqzg5oDhW6YeMZqt4ij4PBcCPqFsaq
         4Rd/CMOFLJgO2JoN9YpkfQPkiUYyonrMPV3uU1P1rNZAYr+Ndf7iFbd6wlYHYomTKZTG
         iHkg==
X-Gm-Message-State: AB4q+uFuzDrMGAITN6oyMSmnuXxuvDzWmSW9cgIiMoZpB0Sp7OvCtZke
	47evndf1UAFv23np61nUq1q0QKASLBqYZCp3pAf+PJP5J7lBtSI9GMqPNXTsGp4LF2nb6Z/xe/3
	MRptnRd0SFFRCQM72DRyzLdt4Dd9F0cI=
X-Gm-Gg: AZFdTZcdin/uKh/CJr65XcFgw573SP04CB3Ha/nrRzRQ1gu/go+sqD+YjJSx1z0sgRu
	6IDcb0ad/lDFXprILprdnul120QrmAN5pP6OtnsFt9P06JLdHAXz3AKM1yMlHFZ93h4CWkd6D5m
	LbZBPKgIZAqfbVVovbgbyWIEoRSi3XE1Y8LTSQednoLP+6byC9u2HPF6fk48URfIgg78wTuAY41
	ZieZTQj2j2gOcztkn28wATcdSFwfWeIuCsFP7f1cBzB06sT48k5K47+JUMzLYB1//IchWT4tyoy
	FLA+N1uguuec+QW/+uoXV7qFv2ZyJ3xeckkGPRFqP1Ca2jwgLYE9PMEMN0Ue+i15L574LzLNNI7
	jAUIUjjERUAFIsHnRrZoql4rgywSFuIZcZ9iOkQkJX6aHv2eF0KB2LhvUEqjZgbz2CQ6q4DWxKp
	eJ9N7T4zQ3iJHNhTDuQ2Ob1MNb18rYCrRu4tTd4rvffPrQNpMfUL7+Jet0YdB/qfUMUiCSrusPo
	CCfGZuvGPQAJK9bic1c9j0ZOhNoBLYib2rn
X-Received: by 2002:a05:622a:1ccd:b0:536:6378:c806 with SMTP id
 d75a77b69052e-55e7da3b860mr25553701cf.26.1796818285530; Wed, 09 Dec 2026
 04:11:25 -0800 (PST)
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
 <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com> <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
In-Reply-To: <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 13:11:14 +0100
X-Gm-Features: Aa3M54q24afvesFf8XbYziARBJw-szUunfVOjrf4wYygqvIvXo4cu1oXJbFHi_w
Message-ID: <CAJVRaEWBEmfiOjz-W=ZAxqNBrs5ijy=+uG31f0kqdHF4XazBNg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:39:29PM +0100, Oliver Neukum wrote:
> Well, we have a helper for an aggregate operation. That should
> not rely on interna. Now, you could write a helper for that wait as well.
> In fact, probably you should. If we centralize an operation, it should
> be as good as we can make it.

OK. In v4 a first patch will move the wait into a helper in urb.c and
use it in usb_kill_urb() and usb_poison_urb(), and usb_kill_urbs() and
usb_poison_urbs() will then block all urbs, unlink them in reverse
order and only wait. I'd keep the wait helper static, as drivers have
usb_kill_urb() for that; tell me if you'd rather have it exported.

Mateusz
