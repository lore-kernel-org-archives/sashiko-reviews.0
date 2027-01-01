Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811873;
	b=DAqc7q0WAynI28fqsxu+vFhoEYRMIqWDj553EqUhAr1pSID5aEmUM/oBuzPLxdIk5sYH
	 OeOCwWJzAJ/Ny5zdU6UV1bejAWLyR1U6EF2m7IaglAH9d8NE9b/xiFl/V8LaHunPihDfa
	 2ymvHGwf9wjKS6AS+W8O2W+RgHYGfM6PJTC5smesUO9hvpObFODiPbr3iH4jH1idCLOSv
	 RcF6D9xkJryrPlxjMyvaJOAeOacw6He/UGSMaEqYP9+Frd0B9rt+DsS4YcSy2rDGuP0uO
	 lol6UOSUO06B4vHPHSTfwrP67PzFTN1uUvGiqRiO/lJhjEIt68zBrD6XnYWIXnZeICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PwIbLfS3qGtsNi4QXbSjGEVuY79b6bJxrWMEl5SXcQw=;
	b=YrdZSKLX4rDPv8LE8yuKbLxCS9WEP8CzI7VWESGQaEL2cFQ8qoWri4UjKmUtyGlu7aCe
	 BBpjUBvroKwj3AjhW++KTvqvR8xLvbAcWPEkfIwssfg/pRwjYiBbVdesh5y41EfQRMIbR
	 wIlooK7WWrFzYS3EVH/YzP5k0PB7LZUGzt09vKEApMaRf92X3UF3bXbePraSqAXA2+8hT
	 NGKiO6KjChRkknmnJz8zS/GAz/og/+kn+wKXzsUjWo8Bppq9CCj/urIwz9WXGES0BkmmY
	 fiWGQa/z6Ri/uSpV4GioOm1oK1VDNE6tbvpjJ260WsgOXPupsfG7wGcyrEslzgueeiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdvmuA9M;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D981B606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 13:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D981B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdvmuA9M
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16402743eec.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 05:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811872; x=1799416672; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwIbLfS3qGtsNi4QXbSjGEVuY79b6bJxrWMEl5SXcQw=;
        b=HdvmuA9MqDQCmGrnlISyBPbAf3UsakIEJsTFxBXaDz2zYJE/Z8r5lt3evPnKvc3bdS
         z1SODIeWFta4FoFabilitpKK5UHszZyoTr1DByiCJDWKeLyCjkmVtY/nzje6bTXwVBp4
         oOkvUQBUNC5FX/wvN6Wr49ekvOwcWKpmFye8BewiQrrZDA6xHKxWnYaQK9BzVNS/iz4J
         rp0agCHnxXZd0zTJcr7t4cw6/2I05etlLL3J0W63MHePHlkswFw5yyB+969CwP3JEPBI
         FxBGt98X2iRYwVVgMIEp4I8Snp+Owyto7r+RoBYKgD2YtT1A8pDUTSTkn23FT8XJnnbs
         lbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811872; x=1799416672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PwIbLfS3qGtsNi4QXbSjGEVuY79b6bJxrWMEl5SXcQw=;
        b=Mu4V//4w19nRXXC3zqUwitLTz+eLU3/zkT/ZS4bKo04gejJp+nhK1Z3bbxrVk7aMYF
         mAJV4pmRGi3qIcw64U1hBr09nL5tPzbA5049GG/zLzNlsiWDsQ1t1ZfZfsAy9BQo4rQR
         Mbhrxc8zsDSEYUsKG32gJtL+aM8i8xUbMGXzyzbmcHh+GMZLQRRU3Xi7Zp0qWP2qv/zp
         a892yqfdFgWHrkSxM6mZeM7ruVB9AyA+BZxak2x6aU7vu640V5varIK7EPelHAvVqdoe
         j+2eGq2Wm7ODYRL1dVxLHYfqx4nw+HXmGOMMrjGi7pWExVbE07paBM5EYEVAcd+s2r/k
         nFyg==
X-Gm-Message-State: AB4q+uEUSLHsjxFyFxjMjVseB38MLBm5mQalBQDTeiwoezOy1pcnCxVB
	LzaZVNMEHAnGivdkQe6F1UjpWqx2xeBtLF7xM+hlK8bSQb6dIv5Ow7wA/50f
X-Gm-Gg: AZFdTZfhlfyPPiNdvjw9F/RW6mqHV7tddccNN5m98+ZBhpfcqxc8O8c/cnmB76rVONd
	+wkkhvQ6D2G+SrVUNFRwvqwCjd6owrfkb2XBm3NmmXrxxmZQs5Wr/Ga67elp2CEI8AmTJwKwms8
	AWTR6JEUH2FkfJnJL62RCdVNqgmV5xNX6TrQ13NtBMFd5ieS8iutgW7CdrD+0oTDC0lTbaAweNt
	zWQUcMf8TTVC5lHZ7r/ECZ/oa/HYyrp6Y9CuJqIK20hBWwIDACRbESNW2L7FA4VjIUk0llRNTCy
	t0tA6I6ZqkR6XVDL2DABqTFpxXqKYlm1/uVssLPBXxzfntxrZ7ZC+BsBsrSMcrwZBjoreKnZOa/
	kllXyekgDpxypnVFBLt4Oog9UUtsxWcWiKwN515dZoiJlZV9qEzGO4Fk9s/lG3zDkWBjiHpX1wI
	QujT3fYeDSk7vWckXp86O7QkKCNBz0MXnmxCr7hJE7oUiCX55pbC1JevXMrR6cyU5Jz+faw2RbU
	2CNoGh0iD+gy239L6ka8t5wKk1ypLtWb5QAxGRraJoP9VoCIPOePly3SPoaTxfhpqRpG9Ak8zBB
	v0Qmhp86uckfBbTR36j+PTplikqSsRpyswvha8qQfHvTl7JYTZ6I7WKkmDv7Og==
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr48242272eec.10.1798811871890;
        Fri, 01 Jan 2027 05:57:51 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm105372053c88.2.2027.01.01.05.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:57:51 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 20:57:44 +0700
Message-ID: <20270101135744.637440-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294712@kernel.org>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com> <20270101122322.637080-3-congthanh.ml.2509@gmail.com> <sashiko-outbox-294712@kernel.org>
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

On Fri, 01 Jan 2027 12:42:07 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can ethosu_reset() race with concurrent pmu_regs MMIO from perfmon
> ioctls?

This race is not new. The current code power cycles the NPU without taking
perfmon_state.lock either. I'd rather fix it in a separate patch.
