Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854698;
	b=vrWWUQPUkLay0mOcHZcHzOJtN4PqtTLg+9rxOqqs5eH9TFumyad6wy/Gtrt6rcvFunF+
	 738haRiMx1XGtRMEZMOHgqMPEOn+bOfa+gubYtWIu6n2o4UV23iVHQv5QqemSayqheW7J
	 x/M7OWS8Gchq5dojzCZFkO48d7gmYIRynTQ64NBPKtzjNiWOE3Ikf+TfqELs4R1HH2Go8
	 QBkCnzXFKcHRH5AEuPwCnbe46V9b0GafiUOXRPBIaR0dahSCC+1bpxx7Qg3Ofl9Cc1tyk
	 LJfL7oaZB+ncHxhWyuOYGntjLjYUb4BizhZRozl6hVrSYYqUJU9eqOxfOFUnKjREFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SjrITBw9K5HMsEED2iCjCM49w31ZiQixyQShjQlOKM8=;
	b=1f9Vn+5KyOkQjuI+tSOyDCc79FjtKwg5+fg8LwVpFKYA01jkRFccxziGCysBZKmnsaEY
	 6lnTSiGL5bYDCcSoy2VmGzM9eukZ4lIjUTKtgSZ8Zez07seqwiJFPRsg1LYvUTqNFp7qe
	 mgjcWAYTNc9SKUZbicE6pyK2OqleVxN3J7+cGOIav+BOx4ES6xNUi7DSD+AYbi6ZkVTGi
	 Gxm9k9a2mxRcXZ+GcbTLQCvRbifQkzOqbthFVX0PYWjcIBnHrAKKaKiapcWJRq/F87Mds
	 eCTqCP/Gggn5b/+d4pTc99OZUepk+LA0TQKGHclgnaTt1ZSpVoYFzLv829ghYW5KrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=N1ydBwG+;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4242606A329
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4242606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=N1ydBwG+
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 132BBE831AD;
	Wed, 09 Dec 2026 23:18:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796854696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SjrITBw9K5HMsEED2iCjCM49w31ZiQixyQShjQlOKM8=;
	b=N1ydBwG+SPm+++eyHwWcKM276CmuuhmaKBxd1SHNmzsdm0IVv1kH9v/7wGeSBMSGfgxZ/A
	3oEi/W6/2Q0SyTLCbzQYvhHyoVQUeYoOvCl0nFTl9u1QfOacokAQX9MU82oTqaX27vTXOY
	OtVcVoefG8XxX8quEjpCJohFdfIvNqfbEzRGd1toxQ7+jmCBG2ExCR6igx8ALXOmQYxlPT
	R/Se5RwbnA+zGZV8BB3CBsw7CJOvemJ+IuwUQqrR+wYmVOfjoyVQrpR2XWH/qO46gTTHrJ
	SxIw9IlHY6KqjdlS1qoEOnzUkRG/n9a/2xc5cwwSl/rW17GnoktrlIqRPsqsVQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 92Tn2oSqZJeX; Wed,  9 Dec 2026 23:18:16 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 09 Dec 2026 23:18:15 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 1/2] net: pse-pd: add devm_pse_poll_helper()
Date: Wed,  9 Dec 2026 23:18:11 +0100
Message-ID: <20261209221812.2048269-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-252452@kernel.org>
References: <sashiko-outbox-252452@kernel.org>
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

On Sun, 06 Dec 2026 13:38:21 +0000, sashiko-bot@kernel.org wrote:
> Should devm_pse_poll_helper() be callable after
> devm_pse_controller_register(), matching devm_pse_irq_helper()?

Both orders can work. With yours, the helper needs its own devm action
to stop the poll. I keep this order: register starts the poll when all
is set up, and unregister stops the IRQ, the poll and the LED work in
one place, before it frees anything. Both drivers I will post use it
this way.

> Starting pse_poll_worker() inside pse_controller_register() also runs
> before the driver can finish post-registration event configuration or
> clear stale latches.

A polled driver can set up its events and read the start state before
register, or in setup_pi_matrix(). Both run before the first poll. It
can also clear old events in its first map_event() call.

Carlo
