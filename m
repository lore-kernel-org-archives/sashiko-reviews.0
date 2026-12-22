Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971280;
	b=hRKybN5hb1kxTTUbfMSOAKZTB2H6GYLZ/1W0G9HZz0LeGg8dFZCxnjWNiru3cvGrpQ2r
	 tlPOlmh5V5WU1VooIkoewiVM1/cnbfDn2ya2PdmGs7a8rlH1tedgmEBNrvmnu0o5BoZKI
	 IOESaugfpjqMPO1co0uiZcSjDRogebQF6MLWTTG58Ngsnd8JdWZFZKcrIJPd4mUu4js3P
	 jubG1YtVg77B8nJLWvOJeFwZItn77lxNpZFauAaa+KES/fmc5OtMxGbE9rZilHH9QQ0mx
	 TH+wKXt2GeKzO/pFU/kWoQjXR4YMziLvbgHQ6hfxGMoXlZLgy85loGGYweSTtNBCBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YtvLp4DobTlN+Ux6HZU/+jX/OZXJ4uYn3fgedwjsfKA=;
	b=h6NPtrRcNHSlDsp0g6og/rfpt4htkd+sYWeLgBybtfgXki3vsKSG12H2We94Qt86XF3s
	 MPXqkzxPS26D0ghQyx1TxIki/iFZZE4h8tKmweh3d1RohPS/sEIsyKqW2Vu5SR/s7VGZe
	 RzIh4dspNc3oHbKuD8w1JKcDJ+IBnVZi8WnsdYVCpr3Dmd2bghn3iDjm+JnQyG49taehM
	 5g534v5CnHyvYrVmmDw7TBi7CBaRKbzGQxRTBa/CHlW5Tlaf1tNT7qKUZz24P3WFXinUP
	 uGF8XZsbEJyQQd4sPuko5qmXrewkoxA+/qxfHmeB6imym8vKpfMvfHTqNBqZnZGvFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ndscwdZQ;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89296606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89296606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ndscwdZQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797971277; x=1798230477;
	bh=YtvLp4DobTlN+Ux6HZU/+jX/OZXJ4uYn3fgedwjsfKA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ndscwdZQy5mLnj5Z5SZolmXYwIYDQIR4eLAiIBdNUVh82BaOYRXU4eXTDVvEudA4y
	 hCUqzuNjeAHbSpF39UloWfpld9WUVqMVa9bUYQop/iLiR7CjUnRCy9Pnttr5s5qR1f
	 7I5vKWe6Ree8cn11rUcoMM6BNz5dIraQ8yilNJiB37UCe+Wd6x9kM9zrIqjZ3nkCbn
	 9TMpVBQ1pzN4sFAmPoZ8V+oyUpnKfTzk4+zmqRPR45S6RdNgwLJL/O4ej1BACxHgQf
	 5niXpfSn4lTnfhR7M9OFgWSS02FQxtpcDzmOXmJVBJ/2RgpSs77SCetmokohGSH+am
	 fhtPMGKN5I6AQ==
Date: Tue, 22 Dec 2026 20:27:52 +0000
To: sashiko-reviews@lists.linux.dev
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 3/4] drm/dp: Reject SMBus block reads on the DP and MST I2C adapters
Message-ID: <wnLo4JThmi8JiGav7U8k9NpkfVJUuTHifjQpHAwZOK3x72_189UbweczAQdsNbf_de7pC3MthSWhgE-RdAxhlTcr3Mkou-9BjvLmFvXj-GI=@protonmail.com>
In-Reply-To: <sashiko-outbox-284856@kernel.org>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com> <20261222-dp-i2c-10bit-v1-3-f08a46b7f6ee@protonmail.com> <sashiko-outbox-284856@kernel.org>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 299cd7e2e0aae8e87b58a698d56f785fbbfe49bc
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This one isn't from this patch. It's in the no_zero_sized path, which
only nouveau uses, and the code was like that before the series. I'll
look at it separately and send a fix if it holds up.

