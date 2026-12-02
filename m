Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233021;
	b=CClnpvS0EPWpwn8GbuvP4B2TQSlHiFwvX4FCXs+LHYGJWOOelLXeBE7mxYQH1KoIVXQ6
	 jfDMLqQpDm8R9OavdWBYOMar/9HN3pf97giDKBr3ekhTqeaU2OgIg+G9ovmdbyBk6l41S
	 lJi950xiySh/JpVDEUWq73DJlvU0v7KPHcfljN/9rQJfPCOy8PQ5c7OI12kvuzeD8BgVR
	 AuQgQ12eOSqzgsMMvsO0yHa8DsXkY9SsF2PBQ8u3w1CyDbg3bRze6kzJP4eeLZ0bEDhBw
	 RJWDrBkgQLfUCjRltrX6tr2u/ffF81vHf/+y3T0yH4AHl1KLZblGYJe0mqEt3LNPOzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/JDK9p64WnxWWDLmrmNrH6bCKkcxEn2Ua/CneNHI46s=;
	b=Fud/2cnYFOTAb5KV9/d+NxzoMx9Wt3Y1HEbZitfSNcQDUZry7DaDz6Rti28Or+Rg++uL
	 6Ubmta0QeeRZQ8oS9/OuUeFOwzroh6c+kzReZv0deylPCTQxdB1F4XiWNXeektnO4yTNL
	 GpSg7h620XnJS1af6YOpW65/2UM3J1TDXtQYB4Up3AHEWNeUnkUKf6bU/8hjk4Q0Bo9id
	 XKgg5agxUjthVvELn7CpHd4o27nNfUOsPU4c4b8dcGDORWwGlI61nsDcoa2uM05XsHzPC
	 Yl29rgwwGcVpOJF9Imy5mvKDtW4u5fppI2M6ulGarWHOTSp8qsrDZMHifCAIByostaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JTXW77ur;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B50B606A325
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 17:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B50B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=JTXW77ur
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 07D4FE83854;
	Wed, 02 Dec 2026 18:36:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1796233019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/JDK9p64WnxWWDLmrmNrH6bCKkcxEn2Ua/CneNHI46s=;
	b=JTXW77urpqgwEt0cySpRvMU3Z/OC3THsEpdqonCQSZKupLjK4t/OJqrrf4DVr3ZymsHnUi
	fQcpOKjb5G24aO2bzYMtpFbXhtp26zcBIy3vylBx/Idmerv+mcsrmC+loyEyQMQges6Ed8
	uhxSM9x3rZ9c4oBC0dPNwGdOSmJl9JZFkjPBuTMkg+voGdveu6YgOovwFE7ZIxO4noj7C/
	O3MLb2JVHXiVLGue4Da/j952b8YiqVQiWJfG7hi7HMz1Qc5u0FIGmjzX1u0cI+2aJUbdg8
	2E+wdFr9prhYd5XOHQ+XC7S8bmm9BmhRpTPIuCMr8G9e4Q+JtSMq07lPL6HPIA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id CVNW6v7Qo2YV; Wed,  2 Dec 2026 18:36:58 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 02 Dec 2026 18:36:58 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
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
Subject: Re: [PATCH net-next v6 2/2] net: pse-pd: add LED trigger support via notification path
Date: Wed,  2 Dec 2026 18:36:52 +0100
Message-ID: <20261202173652.207763-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239581@kernel.org>
References: <sashiko-outbox-239581@kernel.org>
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

On Sun, 29 Nov 2026 12:15, sashiko-bot@kernel.org wrote:
> In pse_controller_register(), pse_led_triggers_register() runs before
> pse_register_pw_ds() populates pcdev->pi[id].pw_d.  If an LED with a
> matching default_trigger activates during trigger registration,
> pse_pw_d_is_sw_pw_control() sees pw_d == NULL and queries
> ops->pi_get_admin_state() instead of admin_state_enabled.

This is fine. pcdev->pi is zeroed, so pw_d is NULL, and then the core
reads the admin state from the hardware. That is the right state at
this point, as no PHY can get the PI yet.

> Even after pse_register_pw_ds() runs, pcdev->pi[id].admin_state_enabled
> remains zero-initialized until a consumer calls of_pse_control_get() ->
> pse_control_get_internal(), which then initializes admin_state_enabled
> without holding pcdev->lock or calling pse_led_update():

This one is right. If a port is already on when its PHY gets the PI,
the "enabled" LED can stay off until the next event. I'll fix it in
v7: pse_control_get_internal() will set admin_state_enabled under
pcdev->lock and call pse_led_update(). That lock order already exists
through __pse_control_release().

Carlo
