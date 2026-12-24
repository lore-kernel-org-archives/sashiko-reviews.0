Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113709;
	b=qUNujKqzPj1nzcj2rZpW8uvzR6bzEvzpyax/IJRhKbdKzX6/wPjaOj8TuUYIXTOsQRYv
	 zRH07KgfnlEJs0tVlzXG3jrpcyRP18C45RVQR6a6yo+ABdYAPY2k0ZO8fiiT16FEsZfiE
	 Uxo0N5MByoi8c3MRUmDdG9ABkto/BNMvsmIo/tB0E5kKJgTiOWbVd4U6dKa+uHwBoJsaF
	 tJKYMfd2vZI6mExArvjvI+p0voTd77QBk7rYvkbCyDls/DIsyaNkBWhmgxE4SEkMtToBc
	 A0To7GP3fWnsXHAgg0QbXD8TbEsk4OnoyRuMBYefwWaoAQEKw8GvaS1cFBF6UFQBaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113709;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=j9k+K+2heisflUBVPupZ8/223JxXLVDQrdwEBs+e7QI=;
	b=Um+ftP+9iwc+4xGz4ayEuVR27rBshKkyThvpJ0aucCYHAkj1e7QYxK5AGORn+9GMqgV7
	 Ul+hNe1hvYwWPLeoZp8BhhraGOIcqQeinXtq2hizlXmaO1Sw8mNseTFVlezRoKrgbLWCm
	 47DtrZpRrA99+Y6JXOkv5rLiOuinEUepIT3519BZHVg2+O9gNAE9AERzditEb3gXzz//n
	 mPwLjjWxcjMlSw354Ak+by5dbD7QHUrSaxMo+G9eInBrNHBrBAbEPhtKmQSjLAShRl7jV
	 irRpTtX5d1zZWCu2bVxULiMEHj5W8FANHAV+QidzlkJw0IJWRNzvbW8CrWKMtZO+4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IQc4Erl5;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AC0606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 12:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IQc4Erl5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7FAC4C0D619;
	Thu, 24 Dec 2026 12:01:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3C423604ED;
	Thu, 24 Dec 2026 12:01:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FC67103C114E;
	Thu, 24 Dec 2026 13:01:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798113704; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=j9k+K+2heisflUBVPupZ8/223JxXLVDQrdwEBs+e7QI=;
	b=IQc4Erl5vcxfdwK4wuyGeIczDUdqVuegzYKn+ItjQFNMVMMU91PShzzGHRcP9ukj3HzdRG
	erTj2hCw5kpgjdf3DGKuWo7b3jK9tWChWutkJWjL/Wa+1YWb6Jkgsq6iAf3mpkW4RW7TQ0
	EPOtj4QmwZbxUfH1bDTRRwmBgIsjqGOc5zqQ+jGR65FpClykza34dELkkQiJc9kJ69J5hc
	SqLsuQNX8355miPU+TT8jkxz0Xb5GGawDE6YdNlmLZEqeEyk+W15lCB1pdJW0BHxchhQy6
	EMJkjsrptw39HPmoAt0bvbFKQksIvC1rHoJgpm6A2QpUsEelnF5zmCal3DYC6A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Ziheng Wei" <zihengw03@163.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,
  sashiko-reviews@lists.linux.dev,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v5] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <sashiko-outbox-287173@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 24 Dec 2026 10:07:02 +0000")
References: <20261224095619.262635-1-zihengw03@163.com>
	<sashiko-outbox-287173@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 13:01:38 +0100
Message-ID: <87y09e51lp.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3


> [Severity: Medium]
> Can this overflow status_buf and buf when chip->ecc.steps exceeds
> TOSHIBA_NAND_MAX_ECC_STEPS?

I didn't say to drop it off entirely, but do check it only once, if
that was needed. Seems like my comment has not been addressed correctly.
