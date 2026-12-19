Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705330;
	b=NxeFdfgDffswjyEyAcKK1hWn+Kn70s/PZEwfMhmD2Mr02CFxklXXXJxGHsMYH24cj2Le
	 43pN2U9ywxreH/qMhZobq7R9i116Bqj7o+1n6Kd9ii5hqGdozMbcrGbs8KXJKEIsIvRfT
	 e2mwt9cc3gdW19Cgs4bKKT3CoTURON9Crz9CuD4w/VAbPkmiNNfPfrYdHxRIco103L1k/
	 VTR0hCLr5p01/Z6OvjNB/B3zCsqNLT/HFNaKtyI9vIil/CxXdUVOe38H83KnhfxkbDvjI
	 qvsVGeXykgZM3+Pr1IPImsMs7Ceq6QzYcfRoKCNo5ZPzb/T8Lo2SI779bVpNo73y7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705330;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=XKNpH5avt7pb8E9LZpl1l9SVW69Fe54cKdiWyL9dS8E=;
	b=W/ghcKUEd9tuaCzDJpTSwTp7OJTw4nfaAeduwWlY5BpRt2FGo5OJc4YMRXZZ1zUDrfri
	 KmOQWqSrHvsCw5QS1va8Cf+aWFq4zYX7UXBuzgOHgLJZEX4ASkVdCyjZ7SxG0LOIDGL8s
	 FvsOUiu3/zKCuULVG1BFyqJHr4m/N9g7qUcUwO3gGlH89Itgn7lqVZ8t24k9lT174hhj3
	 lVMtcztneBCko75Qj/plHhkBhFAfFJ775aCDat6m5KCOCFb7EunQiP1DQof/xv5/CIKy3
	 f1nju4SCU/cSlNj+2iewME/6ZTTVpDRENHNB964qbW52CWMAL4eShFop3f/cntb6r9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FDD606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 18:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Received: by mail.gandi.net (Postfix) with ESMTPSA id 3927322004;
	Sat, 19 Dec 2026 18:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797705318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XKNpH5avt7pb8E9LZpl1l9SVW69Fe54cKdiWyL9dS8E=;
	b=Fcn4rVKRLrpyyZtOecDJnFTaguvR8P13ScVBHWR7NUiifF0RL4rTYiS04VKqpkrLMoGaZQ
	Y5aAQHgQxaVS1Vmo8xgamXduREASCJzW75edkesFshU/phJywFMQN+pIN4dPyo0+aVV2A7
	/aeqGjJ+otCb3ovu1i5jlModCAcoiFGJNcBoVnKAkjjQfKDsHwqDiJSV67RdLah0bLq1ei
	r9GuOe2kGT3O9DefCh/QSE7yYg66cRGmAJV8PJ98H3fkxbd7t4VZV/TwOUoSse0RKU7uOe
	iGhhgr0JWtkZIzgKzK+TlYOLEgapCOxmb0O/yIRUiEpPQNX0/FrmZrJK28oJMg==
Date: Sat, 19 Dec 2026 19:35:17 +0100
From: Patrick Boettcher <p@yai.se>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2 2/2] xfs: attach dquots before joining repair
 temporary files
Message-ID: <20261219193517.7cb59f2a@lappi5>
In-Reply-To: <sashiko-outbox-279766@kernel.org>
References: <20261215231734.1290225-1-p@yai.se>
	<cover.1797702462.git.p@yai.se>
	<30e0b6302a09338bf72f260f69e465a0bdb37955.1797702462.git.p@yai.se>
	<sashiko-outbox-279766@kernel.org>
Organization: YAISE SASU
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-GND-Sasl: p@yai.se
X-GND-Score: 0
X-GND-Cause: dmFkZTFwOaGK96NqhIzcy6YO216KXbqm1mIz5JLrMkHyBluSE+ojDOwT4B2RzlW+xFgmpMdby9IpsDskG0NdtNyCW/Y+XDMSgnU0DpP74a0FTkQvjJY0t227yriqatft1ZXGVctAqC/iDOz988dlNgs5EVWvXvtOZvHi6kiJ/M1Rw/4veEckj1PJ6XR5d5rzChl+ilJAT3A44648lysZlTFz97VstBX2uvdZ1X8qOfJUAtPmpc0cREXR1/G6KMZpwEKtTGqHrGJAbC+8dkL3f0zy1KuAZvULqE8F1yLW9NDCRO46uFF7X82SBLap4VEgxkdDj1y9B3iOOljyIWFs2MFO9azxkQ53rv25WWPb1Uk7WHebrAA8IcjpHjdH3dFvcDmDMlHcSzuzSKk0KPGmfio5gHaq4KxYq96aW6XjxnpX4pZAjP5s4id7wTRP94sBD9n3pUvnfj2Z4UYi9g46hVjQxzdjaQJV6m+SNpvHDzPCGmWAn9wWwJBo39uueN7XNDxOQfIyqTBd28jI4scfSFLfVLxs+Weumtxw9trGLhT8iPTYMDbWyCLCD6VahNVio4z5vFDv3cCM4VSGKBWDjk29w1FhS+jngA6+it9ZEa9NMXCVTvXkfw8B5Nt5s9ByNZN3n2ElXcl9IpkDhPL8KbY+CN/ZlYM7rLpDIdZEqWzlFIXAww
X-GND-State: clean

On ..., sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can xfs_qm_vop_create_dqattach() overwrite already-attached dquots on
> sc->tempip and leak their references?

Yes.  The review is right, patch 2 is wrong.

xfs_qm_dqdetach() returns early for a metadir inode, and
xrep_tempfile_adjust_directory_tree() calls it after it has set the
metadata flag.  The temporary file therefore keeps its dquots attached.
I had read that call as detaching them and did not check it.

Carlos, please drop patch 2.  Patch 1 does not depend on it and was
tested on its own. 

I will not send another version of patch 2: I could not test that code
:( .

If you prefer a v3 with patch 1 only, tell me and I'll send it.

--
Patrick
