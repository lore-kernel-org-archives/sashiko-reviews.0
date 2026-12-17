Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474332;
	b=rxZJYoUycXCQvtJrMx/aAtDMQ4ic0yi+tt3B6UNmsFHq3GA2ILuq/GTt1r54ZPYGuGDK
	 fh7KjfInplAwm5SqVy1mcoXbGZM3/poUNvUMVlv70bCSnZRsK6iXayHBDdLCWG2pLrWEu
	 vClZH71dONDzAmtbHnDySek+DrZeTg/82s4gYvIfS1B/KVk8Bd5xBBziOJK5MZ/A+/1f2
	 vGgYT3o00e4AkX60F7Ce1yeVlRvAN8BM9ORuQNOQf8o9m3v0B3cmulJEvcRsoe4HRqmNR
	 oBXvEbpYiUcdtHOd7jQtN+A7+UhsaUq5lfYwuazYoKRzG3Dgt98dUSFxHy6Ae/qBh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474332;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wCyrGRaUtcx4xGPnAB8IoT8tGXv/rzmFPqQZ0E3/1tM=;
	b=FffF9iG7WxR4ZwtBtlTJggqu82ZSIcioEEm7jLBl92dCsbWbYtLethvpIT6sigzAW77a
	 iK+0uS4ifAv/Uq1c7QLwksPGTkTxKo/0njO44V/Odgc87dg21D2d8g8QG+3omJXyhtKWm
	 i0dPc/Y6pMcrNVX6bmbsNWD5Gxte/Yi5tag1JgWsYiue3AVA+z+JVxWUC59jckylLOZfN
	 NyG/+CJph/I2cgjK+d5iLMa2RZtYgJwxVrG+NR2AHFsEDq5xQN6G7HBXwSbVpOByPo5Hs
	 u8Op2tpR3X8bJZfsY0VSobDG8uG9hwpSuubHMWpxewlZQvQ06zqgGM41FpugOa1dbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E08606A320
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 02:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E08606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdzaT-000000000GC-2H0d;
	Thu, 17 Dec 2026 02:25:29 +0000
Date: Thu, 17 Dec 2026 02:25:27 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 7/7] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Message-ID: <ayNIF1PdpykrS44p@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
 <dc415c474bff756e1814429949d0fe990e2a71a1.1797469863.git.daniel@makrotopia.org>
 <sashiko-outbox-274338@kernel.org>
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
In-Reply-To: <sashiko-outbox-274338@kernel.org>

On Thu, Dec 17, 2026 at 01:58:30AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] x86/dts: cgu node cannot probe with clk-lgm
>   syscon_node_to_regmap()

As mentioned in the cover letter, the fix for that has been merged via
another tree and has arrived on linux-next:

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?id=978632bef98818346c802bc75109b40a183c5c24
