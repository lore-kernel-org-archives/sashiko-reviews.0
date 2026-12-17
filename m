Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516285;
	b=Fc9QyO58rZ7U0bHsyatreI34S/ZPRng//qBFWjCTvdIC994uNqqg8rNlOHaNC8qzpQ5J
	 svSfbAyYvCLg7ihj0MOHR3JxpMEpO8ozZdSzadwiGfPqJ3eYprPJnG2q7xoeUwTWia9QR
	 91CCx+O0VrIGeJ8krjGf6VlAkVA2EoPVlmI834VdOOwihs98ICwFbQa7pFCuNjCdXvzef
	 7nqIrtPoh81+ApcAAP1mrrEhuloX06RPYB20gXUfJarXykFuvRO8rPZnb/yVGxAHXq/nM
	 9mgbek/H7+W/3KO8F0rAHE0wjCWUYwzJ61+CresR4wh3nxlUU2ZhkK4FS37eBJg8O1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516285;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Sq5j9bbw0xbXm61zE3XPfvkP6zoO7WtUX+H3RDREQOE=;
	b=zMhwXbzjP3FUMxvXNUzFRGtx7epEq+JPyqcQwODOvzMODpMHh3a3PnfbbN3IEZPZ8Hk8
	 vER7o9bAgb1yzcqaYAvqhkKgLoXr1Iwzjvl8KgZtjiNVHbi/EhZ1hexhS+5Ht1BUE9cO6
	 tUaiSbIXvDh3Rk6fQ2xnotaFm8h1ZqjELPlq/Y+HNGH+giOv8pLs9S1NtvT73WeRRDHCQ
	 DKpMgAkh94OZvOi3IsRM8TXFoaJ3B6Oh9iEM4dcCJNLxb5mA/A+sAgfDcleZean0bbkIZ
	 cKL8SrAVxTZcy0AYelAXFSneYxJVZov0EbFivdpoEN7yIiNzuCRY3L5fvni46UkjDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FDh2u4mz;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E30606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FDh2u4mz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqswf5K6LzNlMK;
	Thu, 17 Dec 2026 15:04:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797516274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sq5j9bbw0xbXm61zE3XPfvkP6zoO7WtUX+H3RDREQOE=;
	b=FDh2u4mzlXpRKzLCRJCSpaoOu7ZahG/klJLNOfNsiccwNHX0OQIq1zQzYw27Kl9kubPO9f
	VNSkQYv4Y1rCqTB1x/vaL0VkcRvj6sXYIKT1I6So5sVad8FBScOQEe2mtQv4hS8DaBgBVM
	TaGUgwdyCyf95hcK+TCyObhpJBlpU8+d2Ina/7g250ch014N8qWfWE+9XdXVNHVE1lJQVL
	fhNRkTmfvqai0KYls/VyHkrY++4BYteJjPn2wqdHLpmikDq6csbEDHhx0d7Gd8+/8ZAf7u
	4iAAR/A6upqfj+2H9hty2kwq8RoKMmDf1w9S1NNY/+vaBmlAecE8yui55W7nPQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from runtime suspend
Date: Thu, 17 Dec 2026 15:04:27 +0100
Message-ID: <20261217140428.2215580-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-275042@kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com> <20261216102346.2580138-5-antonio@mandelbit.com> <sashiko-outbox-275042@kernel.org>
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
X-Rspamd-Queue-Id: 4jqswf5K6LzNlMK

> Can igb_link_queue_napis() leave dangling rxq->napi and txq->napi pointers
> when __IGB_DOWN is set?

Right, fixed in v10 as you suggest: the counts are still set, but the
queues are only linked to the NAPIs if __IGB_DOWN is clear.

pw-bot: cr
