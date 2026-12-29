Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573102;
	b=nX8iXtzT22yf7b7m758KNO8rPRITWBRLT1cLVcuq2poN+f+OXv1Wq9lVUWupHJjwxk3G
	 7BNrRFrxdHUdD3SKqKuWEBQbUSExsZD1Qa2WldqbigvVL27WjSDaI5pJGk3H6fZihwf24
	 ogwKFqHsN5w7HQOoSrY2Ks94V/4R94Dpp4PPcsM9wcWjHZuf0ly6nTGmhpTRSOuo/ywjv
	 S5LpD+opoPwrfIIn4Jf7/A7wRwt4DbOTDyunQkIv1usIx8kVNa0sdXxnRHorZ1ve3afMR
	 99jRHnnMJI0C8w9PBoLzfmxIfcAIV0dkpYKub0R4qxvVS9AQ03wTcX/57Yqg4xq1zGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573102;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dWQJFPqm0Qq15WSCOgkMk3luqhjzRM2v0zmJy5k0I5U=;
	b=J517xH6Hs0CSehT2PkhUSljHqVRtwLF6t3etnP293V1dz3q7ipnkKNr/4SmJtaNIbmXJ
	 5Uy1yqV2a2x3AcRN3VlWYlJNmWTQgmchlcIJbPqt0t4r2SB/LLH66MTkStrOwd0i5+3rY
	 6sSRSdsFdo/OeuxGFzTxLKEdPtLVj/YKtobW7MgQtMEHFpIrbeqyl8BhqLbuTQHx4l+Pv
	 RMYCMtPJI922iGcGgrvgb+N8AWbgisMCpLCD6aE9HgN2qHWY6Eb2OcKwRaYN6ORr8Ej9R
	 IxZY5vgXSU/X5aOy/iWFE33sgKP3uKlcFdKiB1C0h2x3H+AsFbPijFqVeFRR71VBJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZgQPYmMT;
	arc=none smtp.remote-ip=91.218.175.203
Received: from out-203.mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF980606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF980606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZgQPYmMT
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=5V4KU5/8hxd36/1gGDekTCrO8BhezHdSRl+ifKgExfs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798573098; v=1; x=1799177898;
 b=ZgQPYmMTEPdNmKcOpWS/pW4fYCPO0wNS7mTA9oOZKxy30bYBoXJKV7GGLNu5HpHlifhIyGY5
 OjFh11MMY3G+jA4lPUpkErHR/+qH88Dht/7Qsp0gpOiHxNSHmAFlPHrXjK5tqpdXRWdaanCSrHR
 L0nakvtwQrjKfEi5VHvLGzzg=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id be181b340bc5c756;
	Tue, 29 Dec 2026 19:38:18 +0000
X-Mizu-Trace-ID: be181b340bc5c756
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 20:38:15 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
CC: linux-clk@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_clk=3A_samsung=3A_Skip_root_cl?=
 =?US-ASCII?Q?ock_gating_when_no_register_is_defined?=
In-Reply-To: <sashiko-outbox-291962@kernel.org>
References: <20261229185652.1949184-1-luka.gejak@linux.dev> <sashiko-outbox-291962@kernel.org>
Message-ID: <9A4A82D2-320E-4DD7-A03B-26618DD753AC@linux.dev>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 29, 2026 8:04:28 PM GMT+01:00, sashiko-bot@kernel.org wrote:

[ ... ]

>
>[Severity: Low]
>Should the Fixes tag point to the commit that introduced
>samsung_en_dyn_root_clk_gating() without a drcg_offset check rather than
>the GS101 enablement commit?
>
>Commit eaf9206bf3d6 ("clk: samsung: gs101: Enable auto_clock_gate mode
>for each gs101 CMU") only enabled automatic gating for GS101 CMUs, where
>top_cmu_info validly omits drcg_offset.  The missing zero check in
>samsung_en_dyn_root_clk_gating() came from commit 298fac4f4b96 ("clk:
>samsung: Implement automatic clock gating mode for CMUs"):
>
>  Fixes: 298fac4f4b96 ("clk: samsung: Implement automatic clock gating mode for CMUs")
>

I used eaf9206bf3d6 because that's the first commit where GS101 CMU_TOP
could trigger the warning.

298fac4f4b96 added the helper, but no CMU had auto_clock_gate set yet. So
the helper always returned before the lookup.

if (!ctx->auto_clock_gate)
        return;

The very next commit, eaf9206bf3d6, enabled automatic gating for CMU_TOP.

So I think it makes sense to keep the Fixes tag as is. Krzysztof if you
want Fixes tag changed to sashiko's recommendation, would you mind changing
it on merge?

Best regards,
Luka Gejak
