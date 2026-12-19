Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657945;
	b=wbo0aNamMwqrloNEZ5VkspUCayDRxOqmvAM3dOeSVWx4KJ9/WFWg+3vgxqtmfpl0WsgL
	 RQGkAM0/s819efsIeAgjxMYRL0sJbaN03LrddDK0AspgheiQs+jbNkXkSP5Y1a7FmB2U8
	 PNBHxZMKg/4A6k/cjoavEalma7n+j0jxKypkVpezI+g9d8JGAHkU++ZXB7oaS6g5hAcV+
	 ek/1Szr9ahBMmFdqdUsz3H51py+ZDC4Zsxq5g+ZdLwaGob8531UmcSW0xGngz/GvZ/dfP
	 NbDkwMOcXufLlImg+/jG9gxZ+mj9cU8PmQJYRgoYzo/CWC4pMHmY3c0Cr8Fp7mfZazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657945;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=;
	b=1cNawJkJ3gtP5N2NhiRaga4qFtnCczpvRyulCXF33kgP6fB1lAaD2h7TD8RPpHqh/U80
	 Zw0SxkNTf9HxLBCjufddeU/ASi3wGyfIRSERQF/r20ePxx3BURVDNHKlLcmv+yAEyOD6H
	 biaYgwru/I8n/YnH9RWjJDEilnUfeG2ssk3JvEOIfxPxVzcuOX16c6qNaQoYnEUYSnlO1
	 Pzp1jV9PqlrkzAXgAgkUdl14OqV2ebCJjPcyf8fVvVOX+oz/+JDgh/OoP6JbyeSdko5IA
	 Ob1U+CcKpG57u6fSpNAgIz7hKWQJ59gIBtxXuw/vTF6xxbBfD8I6wXoHLbJ7qdgaHzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=ulr6tlcc;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qyp2i7FW;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2D0606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=ulr6tlcc;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qyp2i7FW
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailflow.stl.internal (Postfix) with ESMTP id EC1281300641
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 00:25:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Sat, 19 Dec 2026 00:25:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797657938; x=
	1797661538; bh=jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=; b=u
	lr6tlccQn8T1oWFfCFe2eatIuQVRNRGZtarYJEncFMmsMFWqI2goUca/RfLPPj/M
	nJKC1H0tnPvTGSXM5wMIzkx1k0/eVB+UUk9Fl8mZITVwX1o/E2yjXyaKAi7+0hKT
	ZDAPJVxLUsz8eD1NX4wKtWxk4Gd6z/oIu6sYwvVB63z2TDxFYEOrdwoCSrO8R9Wl
	7NB9thpn4RiEmvNA2BoeU/9feLNzbn2KWBEXNUMGm7X2CFW/Ms5hPrmiIqXXMPnH
	gmjOCOn/HD5m6Ogj4ywroZEs59zCcHYskKF8N1B/Nyp67RUMLfMo+6Wjymb8UQhS
	0+YNjBLUFxx2bh4xDFKWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797657938; x=1797661538; bh=j
	DavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=; b=Qyp2i7FWUq+2WHtAh
	lNhP+8sNzxl1aWBxEZeWHLhi1F5BxPPnIFVHiIOy1guTcnRKry/3qy+hT+SOvdTD
	H677sQvh+tnXM3YUISItR56834doQVykPLfI7PoCE/xXq/lqyCS9eUdlgHgpmOok
	ferj5Mp1wYhK5yK3BIVfy7krj7XRidurv3bpO4g9eSTRP82OF/T1opUzTu3H/Z+X
	LUUc2d1ANgCJ7un3tg0501zNRUjVyNPIWPthCyMkPfjuUty/EJVdl4Xm8gBnk1/Z
	l4RmEoIhjGBItmJVy1Ga6oQMsSdd36R7z7eIXSIt1BDqRCeybDgCLj1fsy8OFEPm
	7Eh8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797657938; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:hctKYCICT4J0DptI+awtIYOtJk1J680sPbq0flmIkoF+Te8
	Qru1JSKLgaEpWH4US+rfq4jYzjnV+3IHLVmtXvTg9Nefei72535mb3KH8HueOsqh
	Ehu96JlS1WwDMR6Tn9rXl+5mtflsbzExTE30eQDcBq3of1MbQNCABFN/UXs0xhNW
	4OE9MSnk8NXK3wELSUe/mbOCaYkjHzfRanN8ubR5xGVWky6D/pMTI1Na530p6G3M
	+ZSznZR9uZrTWH2WKGNWVAocQHyx/4mmWVpfD+7pcd6iM1HG70oujGUoBIu85IMt
	OwheYY4Lngl2+4tovHTs1wv9r9caw5cqwzPXEYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P9bAiFdXQJ2ZmEL2aAfOuNdOik8uKxaQZ7TCpcmHMNQ=:jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=;
X-ME-Sender: <xms:UhUmaxq0Svya_juzWZasHvPvnxtT9Q3lG7xi0ovekbrrALEyW86tcw>
    <xme:UhUma1I1N6PfLMukoMGWst1VChdfrkChqpssK1U6iUN_gxRJbKNXXF4ZtBi5mjuDV
    v941ZPQC-5vvLZ6HvWFogHSVDgt_VZSNASk6gF-hBSzLTyoBKtVMQ>
X-ME-Received: <xmr:UhUma-QcF5HF0LEgyrlGJCst4gqecAn37uP57yw6M7mUUuSpCDec_CewveNWbQvuDsegcDtGdUOb8W_duRpIvnP7SVHSdRgV>
X-ME-Proxy-Cause: dmFkZTGKXgxfEGuSByy4REcPMxyB7fR0uYqCq6/ywzV0BapYXAfAw38c5O1CjmzYs1eUQA
    oij6Xa3GIGqmZhvV+O3asZjRylgKx5RDBbWsJwpc6xbUamw84+TV4eNju51buyiJOPEXsE
    Oh5NubI3I4dbDlFNc59imyO85QSg1Qi21Y+s9QQrAuCJoVkYrie/H9zB9WER9Nl+R8Z07h
    Bc+bHpE3hxhgo/Z/MrG9QyXlD4cpRF7Z5TjXDHzPiqNaqJmaM2a2yVi7HhxJukzB2F6WZu
    +9hIGRFcXYR7sFWkZjfX/kRHIUAHPYg7VFH6Qxd6TE5zb32IV8+gbi2BV2ixl0RyGk1HTb
    Or4VOD1lCyyRNuG2InrJB0KhAyBh6ZIbDa6YMtrPaBRZHB1noKoSfZrZqwexHxH2QTFj+B
    aoknBl9fyrASArBwJV10qYolmWyf87y80KZlWd1Nkys5rmntv7syn3k5xpfuslYDGg60i4
    We5CqDcscl6blBfD9vqpYI5tGnElmkaebnQAyB8Mtear2cyOJk6LdcUFkzbejIQyfVli9N
    vAd9sZwjxXeYhTV56a4bHHi7ZA/HScMPv6rhekP61GLO1vDSCk448KSZuBAFq2sDT8+YbS
    4NppGoe5NXLcC/eGiyMmfYR82EGAKg3kDGLc/Dq1ebCv7Mr9uONYe6kN1Mcw
X-ME-Proxy: <xmx:UhUma8t--OgkUjhkbbe3qwuRa8m_sGH_2yUKNWj0MhaHqQ08hlCoCQ>
    <xmx:UhUma3amFbfgFWdlCiGhG6WBnQcWGzQ5EpNkr1Fk2jkYeqi8450qdg>
    <xmx:UhUma6El_yfVDpH1KRn1zOHCFfyLvm_hI5Wb2M36Nqnv0EOk_wgC5Q>
    <xmx:UhUmazwGodrBitmvig8ukOh5wpccqtBMiAAMztlz_1PgHYjVdbBFGw>
    <xmx:UhUma-Uw6eueLU3skdAhWvNabR4i2SA62_3RANhw_if1u4uvGOvMyeCa>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 00:25:37 -0500 (EST)
From: =?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: Re: [PATCH v2 2/2] arm64: dts: exynos: add initial support for Samsung Galaxy A6
Date: Sat, 19 Dec 2026 06:25:17 +0100
Message-ID: <20261219052517.166108-1-kernel@lvkasz.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279005@kernel.org>
References: <sashiko-outbox-279005@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ldo25 powers the audio codec and ldo33 is the sensor supply. Neither
is described in this DT yet, so nothing consumes them. I saw that the
other Exynos7870 boards mark them boot-on and always-on, but the
vendor DT for the A6 doesn't, and the phone runs fine without it after
late cleanup runs. I can add them for consistency if that's preferred.
