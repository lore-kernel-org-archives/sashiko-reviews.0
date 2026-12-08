Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733072;
	b=WWv7IGeU0JwvBtoV0nLOlo+Im36qpho1sSuU/PUksaxhxFGIBWXAgEKpcAGo+AzqL7/1
	 nppFIib+HIx+o2ioOtLcOiG6LoGqVKHbzDN1iSE4GjZREflSMSF5lmP0BnJu8CeXos2fy
	 x/6Dg4gkkbQuoOYf6L59N5g/EgnugrSEU8Gh55lovVDPZllkCoZrVycDH6mRxKT9PCo9x
	 0VOxwxo9xXeJav8fcIIi4+d9BPLlv2A2b6NuWgAr1lIfx79Ns95Z+F4Hk3DCbjQRz0eb6
	 yzGNdURHK4C95zVOIgJa2Elc6ApvOg9vnz+jqCKhCcfZoGbpMh67qQIReXpy53f4UQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733072;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=;
	b=qGFgui4B4W0ideIfXJT1Qh9AirrGuxQ0B7THYva4ozUsP1U/vs2PAL24oIWl8DqsbuSN
	 ZfSSxmu6nk1kVFKT+hfMY/2m0a3cDk23FBsxINDdk28zVdIpleIbIck/Kbkw1hD9sSmzM
	 95m4inI879Hs9Xc+0/GmiZzkEGtpecT0tf+22ij91ZlvI734Jg6nx6CrjqKn8vw6HC7/c
	 jvX9kE4x82msJ5oemMMW17TK++j3Nd7F82ZZupDOcx1ZUSAHNsDfXivs8PieAb7KvjVp4
	 iKlQ1+R7lRJRCjLBAFJ4aV0i1m863f5fwfX7s03qh0p2pDRWWJB2oCDSgoWKde0a7SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GSyDvCEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2356F606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 12:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2356F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GSyDvCEN
ARC-Seal: i=1; a=rsa-sha256; t=1796733064; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SzM8+gQmHQtwraIKgfsMCF7123UU/nXMzO/Nfb+72yo33h50kkk/2fpW9Yx4IBq5ewYWjRiIcyHaPn3vPSSC2uFthww+15U8QAkMRjY/3kPec4ufijHX12lIXv2vcyGqyN7gYk+JV8nfaNGOTSveLBf5ZihnG1ak1aNY2IKb/yk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796733064; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=; 
	b=mCMRLSPk5xcFGMcZXC2D7E7p8Se3BlVrscDsCMJIsFGOVD6MVzfHD/gY9U5BQkvtdT1a7Ir6fgOYPpvjgbepguEVWOSLcwR7ujdqmmefB3KHymug6s3SOXhO1MYELsqiU1FaT6YWuc/e8wwsywPj4Vn5RT9pxF+9aiqs3NjgepA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=GSyDvCENclOMyPBk/hc0rBcaN/X1+TVZC09OCGJAqe58tuhdwCuxJIo1lN+3oQfSA5wlHjxrMWuhOyBfyc3vQDfZO3bKr/N6ENUiI3RUqByzDk/kJovQfpG6mQn/3CgVGZo43AsDMFLEBgEC5wndBkgBcJsMcIoMfd7V5HyTdrABd4RO6wJ8dbu1ziJrADaRR1X9649FB6LjPdYGH6YKs1xEG/+oQreM1IFCtw6boPRqtNC4vsFGQSmbiWgyt5Zwq24Rsw1Sj3oL3ELLosRrEIOUBsdYNS82H/qEX8lrlY103qtAa9TMNk6YtnlaY8hrteovZIRLjAkRaryGaCkWMQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179673306070643.15377352535779;
	Tue, 8 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <5b83cbc277691ce9c317caa25f9d0d9c46135b89.camel@rong.moe>
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once
 unregistration has started
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, Jiri
 Kosina <jikos@kernel.org>,  Benjamin Tissoires	 <bentiss@kernel.org>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>, James Ye <jye836@gmail.com>, Armin Wolf	
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207210156.3639516-5-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
	 <fe88a6272ccc455e74f957fda74ba1e0fcaf70f3.camel@rong.moe>
	 <20261207210156.3639516-5-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 20:25:50 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Adrian,

On Mon, 2026-12-07 at 22:01 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> On Tue, Dec 08, 2026 at 12:20:49AM +0800, Rong Zhang wrote:
> > This can be simplified with scoped_guard(), i.e.,
> >=20
> > =09scoped_guard(mutex, &led_cdev->led_access) {
> > #ifdef CONFIG_LEDS_TRIGGERS
> > =09=09scoped_guard(rwsem_write, &led_cdev->trigger_lock)
> > #endif
> > =09=09=09led_cdev->flags |=3D LED_UNREGISTERING;
> > =09}
>=20
> Thanks, that is much shorter. For v2 I plan to use a close variant:
>=20
> =09scoped_guard(mutex, &led_cdev->led_access) {
> #ifdef CONFIG_LEDS_TRIGGERS
> =09=09guard(rwsem_write)(&led_cdev->trigger_lock);
> #endif
> =09=09led_cdev->flags |=3D LED_UNREGISTERING;
> =09}
>=20
> so that the #ifdef wraps a whole statement rather than the head of one,
> as the scoped_guard() calls under an #ifdef elsewhere in the tree do
> (e.g. sound/core/ump.c).

Yeah, your variant is indeed neater than mine.

With this:

   Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong

>=20
> Adrian
