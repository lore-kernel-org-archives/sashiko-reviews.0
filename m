Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042836;
	b=TJimVZpkvLrEr1N4QJ6Kgr9uDm9pR4Il4SzaZQ49Q5xAy7jSAUkQ5COSRWWq7uDel5bq
	 2Wez3sGDF/uKp5HPwZkXw+NNFUCfPeO1iJPcEvmXEyFOXvQ5b7Vq0qvtMi3KtjQnAszU6
	 /cIow0UA+hSHBYLOTtlhqwkQewB8Vncji5Aha7vTHfw85ytWabnLAWTxeCGtxItezVxAc
	 se5h0eI8WmLApXQ99Fb3H9NHTp93WwvraBNutcp+8fKiNlTXurCJK7BY2GvLMsobQm+p2
	 Q7FXeZTdsUOcslEi5SUlsVaVFeq9vpuFCmxB14ZTe78EBB8psxKqwE+SNkNZ5ULtsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042836;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zmX0H74gvq/a28s8ukq7Gpo5HzKeftXV/s1F+I7FMgE=;
	b=A3ufaVewlORPQPphiV3GiosuL0M/4EuwfA4oednBn5FpnJezQpm96Tvpz8nLCuJtfeSL
	 hSJD2ey0sPVoDGKMyx9bOFcv9U5/XXX7tgT/mpIfnc4TjVEE6gwIBVZs1QLycHDVehh1P
	 nE/yfJn7FOFNfBdy4qeOLTzQLy1RpbO+vEmtJuxy9YSrlJA4w7Ldu37GMBztCvwTQNtIA
	 /LcHt5heiE9p0MxORzIoJuXGKqn2o0eZP6K4b0zLk3AKVzgLB3JHZ75rIVFXDKv2/a1jT
	 el59PqRvjjWkgVBKkonMDFcLXMH2Y9oLKvnEK+/KwxY4lI+PAzdDJNya8ocjv0Uls2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ZpDLonuC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WwDHwPPP;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9877E606A68B
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 16:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9877E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ZpDLonuC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WwDHwPPP
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 2851B1D0023F
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 11:20:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 11:20:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798042829; x=1798129229; bh=zmX0H74gvq
	/a28s8ukq7Gpo5HzKeftXV/s1F+I7FMgE=; b=ZpDLonuCPiI0h5Zc1cChF2lPZD
	GD6+pjnOjnG8SGmpmbPkAwyp8MhxwI5DC0bkkBczp8JiSjt53uo5RBuWPdbnRN+i
	XcIX0Q1pVtN+bweTwSHpFhfUB7FR1eRoSFa9No8zJ7upmnpUW0NFb1ST1h/FtHVo
	SjJla8hV3Tjy9uQIy6cUUmpgh/KNojajkpzn8j3fbu8e6QgTalb4Oobea0/io/oO
	0p7qkRA7JzHdwo+VmANHpctZa7kfQWPnfLpDwbEVruFUDnPRUNW4Go7BmedKL5vY
	Q81xUi7uZmylykBsmKCKVlNq3ydva1LjVVkhqwU3HoXzPfGXpCkPZHtOajEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798042829; x=1798129229; bh=zmX0H74gvq/a28s8ukq7Gpo5HzKeftXV/s1
	F+I7FMgE=; b=WwDHwPPPgRkqgZijZL5Y4tkoN/esRgn+0+zWa+fUafTKMDL08Ex
	o9CdjcpHX53JPAtO9gEHmPn0UR/c+DvtVRdLH0TrPop7KUxebnMzVYNhRQpYDkLI
	jozKELp1WM9v4cJjjj5erRpWylUqJQ8apk8PdycJI0VKq80bKJK9I7Ts1UnDjFrR
	1MWC9jkQYSJoAgZMuosRaGxOS42nMwblEye8FKoKBK69dxL/jq//wIkxLJO3ej6B
	KQdrME1HixfFv/v0nbqBP98ShBZHjjqU84XLw+/OMnSyAlPxzi2mX6U6A02D21zt
	u1SUC1xnyv6KcxxkJ5sNCaYHFpuXCFTEy1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798042829; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:iDPD0Ljcl6E01r5H6u3rCb3W6VGwzKySPFZpaKjmw9E7oCO
	VC93iMdyCe+Y9iqlt8hjiwMAtvYDGPCi5lqjtuCmNFCONFngwR7bHefcQBt5fxBQ
	FLdI+BOepbXcb9EbrPdhwrEZ0q0gbTYBKu5Dbz+Ccg9alkrBU0mb6djoukiJLk56
	F8Tle0xXe157rD9TAgb26T4ynQHMMHWLBIanwOqP4YJTH7O5Hksb5plNe0LFFYsi
	XeT9QQjZp9VFSOHnT9sRG22mQ+LZytwEoMN7PakJmgmDFMTbLFpC5yhAeOCgFzSD
	rb1zSmwoz0lusYVgfIthJuTJVmLWg+8cte7VvrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Is+zeB1cB+tbZHQpQNaA2t48l53JE4/XTinNszrw3sw=:HEMrYxYT9txrhRqhcEF0Atc4T0RPIm9msaHGl80dnGk=;
X-ME-Sender: <xms:zfQra4euHEVvlSh0IJQyHV5I7CPyJjmdo-bUdcZm6WuqqV5vLy3bcQ>
    <xme:zfQra6pPGToMEzuLnCslGVp0plAAx_L698ueCyxJejXlQdcj6kj6XE17mFA2zT4pH
    IVsMauLMF4cCeTu5bd3hnMs6gM6anPIerC-9h6WBGxYkXk>
X-ME-Received: <xmr:zfQra6OjGCB42u8qSOA8ZeChQxp-TlcRFDQtKjxLamWWimzC7C1oiZizNpjHpf8B2wMZPHL0ziOyVO-jFzwto02ZzNhdyGU>
X-ME-Proxy-Cause: dmFkZTFIQtMC+M1U9cpl8mwGQiirQsDMH9g56J1CNDyNn8A0w3I9+pbsDQwHjG2Lmam3nV
    r0kgIgEjCTIpyVln8Fgeq7/ZYD/wKEHw7prkZHUNaHsjn8dBfyJqjoVmOcrnfpphIL1SRK
    +5I1ntsHMKgfSHw7QNosYPWYEQ8PHZKnQGCs4sVMGIDCo7KorxLnv3Bj/r0dWXxX2snwdr
    1+RCFl8sYMCzNg9FSJAVFVfXZoY2u3WpMksLaBmGrdxdRBIn1soH7ijIX6nvXM9Cec8Mna
    IN7BuL5JfTNXcMazaaI1/uWuBiQBV2UNIbmCKX9iZgPmFvbXYPWM/dALPf3tQU2cMKvUnx
    GI2I56LTiopiTGoPuB4kTKZtzYgH5wySVvaCBhdUCHuigNaXG8xMAMhC1UPW3h8GJKkwW8
    7E7sbBFcvj97qpObt4PiWzI+vuXT1eA6w+/UKsBOXfcoWSxvBZozXXNqNMDbK5/8gqdjND
    J9gypQ2KK4rVR4l5s9pGK6TZ7Z4fDKbfGuoS3Kw5lsIO6EcJytD6Gy1eTXYZ64YOsVtJxj
    gpdTHo6Kamj6D3ca2hRQ2tlNP/6O+Cz/lPrNCA+UF28v4j86AXrJL4ozlqmRn4Wwzmvji2
    UplvkEaTMz7VR+j3vqU1WgwP9DdyfhXuaYZFOPLsdd4uIhfvZCYWaxB0Mb9Q
X-ME-Proxy: <xmx:zfQra1gFknlLpfiA-wYXRw-n4zFf1y1PaavphvSkaFQVSOBQKCYemA>
    <xmx:zfQra1uPv6RY3X5o0LDyClvgAv-ujBKmo9qZSK7e5m_kGkCYpTadCA>
    <xmx:zfQraxjNtIKzT1-IZCLpWX_Zoquyh8VVOA-bFpJ_TVG5loS4yAeHZA>
    <xmx:zfQraza7fFUcBBvcjk1xVRpG708_5aB6_ZxCP6U1NlNpy4HQpziCbg>
    <xmx:zfQra17yjOoUdlPPEA0sZE-F3V725bvSo2e8l0YH9InDppw3IIq-vTDu>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 11:20:28 -0500 (EST)
Date: Wed, 23 Dec 2026 17:21:05 +0100
From: Greg KH <greg@kroah.com>
To: sashiko-reviews@lists.linux.dev
Cc: Wencong Xu <xuwencong2003@foxmail.com>, linux-sound@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: shut down chip on unbind of unused
 interface
Message-ID: <2026122330-overload-mystified-311b@gregkh>
References: <tencent_A28549421819D87CED4049CF88A17A825505@qq.com>
 <sashiko-outbox-286360@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-286360@kernel.org>

On Wed, Dec 23, 2026 at 04:11:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ALSA: usb-audio: binary chip->autopm_active flag leaks
>   runtime PM refs
> - [Medium] ALSA: usb-audio: partial disconnect leaks autopm refs in
>   chip->intf[]
> - [Medium] ALSA: usb-audio: unused disconnect races with offload
>   snd_usb_autoresume()

Please slow down, there is no rush here, take at least a few days
between versions.

thanks,

greg k-h
