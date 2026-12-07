Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657483;
	b=xjzQfgUwYgzZScHIWoWwszjMkxFMNiqV32yooF1+gnHk128rKxy0DEi2M9v2hoM8hTDM
	 ljhC8WfHjpungELmwH2Uy9rZf+xtFS3iVtCtbkJcYFkd18CEuGo5/qqJl84Zzb/Jq2ZTZ
	 gmgqiGb7wdRy0PVjQIeTrh8RClBQfVj1ioRLBEDa59EvNOYM70lFZSYGdmnbHCx6qAWvb
	 09p/FHD96RzsNFQOmkXJlyGErgW6nEdEZ77BRqXzqwheGCAHK2roJt5bKLPTWfUMbDvh0
	 G6jPsLe9pI7gt/jtSFdwdbbNGX71eP81ltGHYFAoC7Wy7CGrzWAyztMvrPlnfboikew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657483;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WVciyT4NvrjmmF9dAvgnaNEPUd0pB9fexVlxaJLEMhs=;
	b=hugrI99GqGibuvRU9VG5tHJRtjL6KTlWilR55Pkdv/Qg0IxPL2b6TudrV2Pvz/Hi9FEo
	 gNhXt60qw8S3FMomXi32ejh/sws2HQ8mI8J/N+c6bMWYG+92pmPpzqYXzWvayohLkOsBf
	 7YS2EMoldOSK3C/BWQhfW/X6O0RakQ/RJvCBMbQ7hQKPicXtLNgcDOI3Q0J+bEAfft6NJ
	 hS1mQZtVWC6nXoE+1alTCDNXkjB87WR1PuU1OHiqa1pXCD39O8kJlINfQgvBhD8RogdEi
	 vR0q5leVe6e5+Cb5eLZQ0OdpoIvpvhXWJuLF7Awdj1u1ixhDUnZXNKDNStLpgts/wHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=rkkmxcIT;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF6B606A326
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 15:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF6B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=rkkmxcIT
Received: from stf-desktop.peak-system.com (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 26E36780589;
	Mon,  7 Dec 2026 16:31:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796657480;
	bh=WVciyT4NvrjmmF9dAvgnaNEPUd0pB9fexVlxaJLEMhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rkkmxcITmvrMZAxBPoxWIWGpobJRgiqyh2C920Eu7URfNGrlooU7HdUPpZPyZYb47
	 hkwgFIWBAg0Om5e5ApLwR/AyyTt0X8LErq/DOWWwieCpxNKGrbJ6jPwAmEN8wRb3b4
	 0uLt2quLusO6tG1rJwE7lVvDp++dY2TdDXezQ5aEOibxzZB89T6czcf9M2qBP1qlG5
	 hE2MC3J9hwbqcVN+yiS5vVzOCz2H7ra8sfSI7nUJVxDjvGVTFeb1bgKBx+NN0VIAUe
	 jo7WYsMRHeRqyrQ1Z7xwPQobAUY46H6VvJINnNixaZdBlgQVOGmwgbI500CxNrE/T1
	 i0BFZmJSpbGIA==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only once all channels are set up
Date: Mon,  7 Dec 2026 16:30:51 +0100
Message-ID: <20261207153054.1586123-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207144535.1551729-1-stephane.grosjean@free.fr>
References: <20261206173931.2992820-1-mkl@pengutronix.de> <20261206173931.2992820-18-mkl@pengutronix.de> <sashiko-outbox-252922@kernel.org> <20261207144535.1551729-1-stephane.grosjean@free.fr>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/12/2026 15:45, St=C3=A9phane Grosjean wrote:=0D
[...]=0D
> It needs a device that sends records for a channel nobody has opened.=0D
> Besides a misbehaving device, a channel left bus-on by a previous user of=
=0D
> the adapter does that: I see it on hardware with the records of a=0D
> channel left active by another driver unbound while the channel was=0D
> open.=0D
=0D
A correction: this is wrong. I drew it from another test, where all the=0D
channels were opened. Tested since: once peak_usb has probed the device,=0D
the channels left bus-on by another driver send nothing until they are=0D
opened. So this case needs a misbehaving device, while the close case=0D
reported on 15/23 does not.=0D
=0D
The fix will be posted soon; it also makes ndo_stop() wait for the=0D
decoders still handling a record for the channel being closed.=0D
=0D
Sorry for the noise,=0D
=0D
Regards,=0D
=0D
St=C3=A9phane=0D
