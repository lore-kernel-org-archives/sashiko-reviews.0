Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079772;
	b=qzI03I2zZnq8+mUUJFNCOEgnO9DkS4ywhcwSGuy6eZWbeKEzlyW6eKx0h3H2V4GRJYir
	 kY1/FayE6EIAgDqRwdK3JxFsMHhN9lWv7WBCr6Z13jNoAasJ9H7y8G0Opax8vu2r7WIsx
	 BOPxIYAe1OU7jn8tRb/aMZZSYXThiB5JM/vzMjBf9z1Ln59qb5G2VetALgYMHdkvnd3SV
	 oosTI8j9JpeMPNY0gKIO5GMCGcTgxIk3f2YRWpRg0GyQwpWL3COw/zLNsiGnYgjLJjrIW
	 U52VtqZgcYxAEgy49uC+g1ODH+eKBxLiqnliLkLvAOTIJwxgbfSSFZ7eRJmEfxtJPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
	b=B2eEykH6j2ubrK7Ean6CdmfsJ20tElTGndy3rkHa7UwUog6nc7u0EY8wWacj7LNjAwWk
	 HD2rIttpNJdB2EiXwxdwbrCGWA7fmAHnd+/PuoSLyv7uo6fEjKk8XMcYOR+7I20C9cxLB
	 QeSj/eqsQA+IZj+Nq/4b0TVKNmK9Q+qEXJ1BjM5eK1VAm2gH1NZiFUflJszOMCdUfV6yu
	 OddDVVss5o4ujCPCE0q2T6C1q2RaY3jGzWbmlf7EI7OMIM/Om7S105y8qtHs4r1JW87sC
	 HNEKruSa+Sl0dEu/s0tp4TRUFuP18XSwKui53SbomQHa6mVnSWC+V7wV69/lw+BRTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJ7JPmn;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F93606A330
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F93606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJ7JPmn
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso586761a12.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079770; x=1797684570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=bXJ7JPmnVLkxzhJy9SXpOxP8Wqhxak2EdUYBLT5Sj12xZpxi3pSx0eYjzJxCtfs/EP
         ZcuzRzIPA+m1T3t8crnoTFkSOssPE/sKSMwG8bSxekAOh3IS29R6jN8xWlZY6iQPwKyv
         UXjDsfC/mcL0X+OvgH6fmlojG2+1inb83o/j+qkSuYkVZIRN8t0oTIrrLI2tkcS52s0J
         ZNTOK/llOCQAxon8QYoZuMGpkJ2Wrs7BNYEg8G/JnCGkTGoAafGXO0cCSY8ezF40hJQO
         txSlLxXBTOfN/zjcOxpMi+aokxIUOpUYi4NC5PdC9SYu9VP6dnd7aObMZUuchfU7Sx2P
         WSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079770; x=1797684570;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=PmkcrtVInSsa/gA7o/LC2M6pjEZIka4wNU0A7/4YkAkUViNfy+vW7Tp4xprSAEw1tx
         hoVL0kVfYrRTD4VIEgQkX/AlCyK8Ix8Wyy84/F6jYbQ14v+hc0KCHKAr7QxiFY2M5Bkq
         dmz2vwpC1mdSo8GECzWcxklnZjw4jiIFwEcFsGQRTRBKypZRWz6YJKGSDeJvZ+znjb8F
         VapSHFi12X0l/6tROJND/l7CMZP9mKb9xlWsJFvWTC3/8REYUK2kTxmzUTM1bW43UUVZ
         GLqR8Q14anseZBKti0CCJjfS4Hq+ZVK0uOHA6oTkZggr2PgIf3DGyxrO2MrwH56dOtxO
         wenw==
X-Gm-Message-State: APuU4Z8ExiUBrT45pn1OLCOVQ/LgXsCLyAfO86tqUq4nzgEbiyEZKjnw
	e3ZslplVWz7/Btg7aL+/sMinGwiwfnFCeAXtCsl9rXO4t/9rQbACWgY2wF5IX7mo
X-Gm-Gg: AZFdTZeo16lvJj08mV1Z06QvPqO4Gtu/xMAoJTSE9brK2p9rN6lYDFFMyJFsA+DPCe3
	ZhO4qgnuM4ieg2APp95BgxONEV6EDrHpDOyxbU9L79uIANkpDT9vqNj0xXEiAhdVLQjiGCmg5JA
	6sZU8HgB4V2D78gt0xjIOYmeB5/A/ejWOvqm4T+k6aNZSjlHhqA0ZLN37/YYQPW8A+SmoG+D+mb
	vEG4gZ0hY2Fq7ix1/RfjH0Gc5B60m6BNHOSi/D2vvQN679U0yfgv2LBSgsc9PMeVmn2BFjlv15S
	LEDCeX1n9cGxdzqntnm3l85dado7Qy/2htz2gaj7iwiF/ZLjzMf5EGyxq+WoU9JESWXrT9TgHRK
	ofhKRsOweE81IYrLZnthwN/JA9qk8tbEQzRqv6BWe5MyLv6UQftfLMfiJ7wsax5F/4pticVhlcM
	vnQRt103LWb4tKDj9EbILlaB4xlIkUY9Kp2jxyr9NqlfjD3iuqOw9VjNSV9UBHu/WrLoXKvYcx4
	Q7fNzPc7Tfhv/ZDo63WI6zrSibTho9cPeUivstmSWLBxksooCeXxbiQK2RlEZRozPUYJnGd8WW9
	D3UavwQPmUlm7FymYXdXAS2dDTGuCIgO2EwIPXI/lsuB1dd/7jzYR5O26uzQme8MVdIhqdIwew=
	=
X-Received: by 2002:a17:907:394d:b0:c55:9a54:405a with SMTP id a640c23a62f3a-c55f39d70e3mr55266366b.40.1797079770034;
        Sat, 12 Dec 2026 04:49:30 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aad925sm185712366b.53.2026.12.12.04.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:25 +0100
Message-ID: <20261212124926.1492672-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262109@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <sashiko-outbox-262109@kernel.org>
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
Content-Transfer-Encoding: 8bit

> Can reg and sts be used uninitialized here if b53_read32() or b53_read16()
> fails?

Yes. In v3 b53_serdes_53134_config() checks the return value of the
DETECT2P5_CTRL read/write and of the status read in the PLL lock loop
and returns the error.

Wadim
