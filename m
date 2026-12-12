Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079775;
	b=XjLOURM7sp4k/3AcY8VEY8JxAXAxGMH8MO8hbQRjB8L+kfcADqsUyuILuzHUcq0QsVcM
	 jOCN1lp7Pqh12lp1tbbjUrbloT5ShZp6m50nti51ZyHyoGaJeNJHBsDrKLSDoAaXM1yfa
	 cYexAc7hSYb3kx4yUXTYpXK3/1/6BK2HhV0iY73vR99NXyIaul8pHEKnn/wTI0m7DE3Ld
	 t6cETDz24sZYMGXVbK/2CA4jl6YACvfkTYO5C8hyucu19+YmC1jPRGEGep/XPJcGAsFAw
	 NYysFpEjI/m2sg/ukm20NSyJOpREwxLMc1GwHQwAydruCXouOVNi9XeuZ2Og+wuGImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
	b=h8yW4rbF79xOBKwFDB4bNVAUugJXrEhHttWI+HMa7R4g4zGAv2j77l0ctoZvRvWNRBbm
	 16YZBfrA9BSElq59xqYoEmGe4eLq5EeqZO/4rAmZcQHanHMONT2LWS7/x7lcjQQfDhmGX
	 Gpqkyt35KmtdeQ40T/xVAc6sVl+UWVccaBzq0ArNGt37OpA9Jdyjv+3rL7SfTfYmHZ6DP
	 yJzcsIlBdibZS1jlFMETJiLgPwO8aP5aC2Hx+7hoIRTvsNnwMyfDvgBY9Og7OKVZE1mQ4
	 aU5TKY/2awOk3aav2eBlAuqkFjRTZ1arIz3siQk2n8i/dQ9jvqbPPd9izE9BjHOFddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lsjq3bVc;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4E8606A335
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4E8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lsjq3bVc
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559930c761so267820166b.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079773; x=1797684573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=Lsjq3bVc6ppPOB/wW5oASa3RvhpRENaa/F7Q7y4LVTubR917u4yhJPww/DwAxAwLpT
         G8z0r9y4QNQIafL5m6M8XDwO8a+jRo1KIDXIJw+cyBzlcPUGEnU9663JLOZUl7Tr9EqW
         KVWi9DTS5eSQEScoz4zKhyBCaCMjZ2YFz+thqaJbW5MQy8R83VTg82j97lrQ5DG+nA+j
         OpdSqZp6sfRDKFFOuPJy2c/Hn5IHz7oqOSygM6E4HXl56O028aUIGAaaXb+5DzhyHJpi
         5a+xuFks0gv1Xb3SpdrtXOAChInK9mau4vh5mRBMT2SC4QB2ilLqMYo3ssHslO/mHO5x
         PEEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079773; x=1797684573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=rVfobL6DRZge7cDs8wQCqcsbTjti5szW8oRzGHUGcTCApmiOXneF4m/LzbTXL+a9VQ
         nHuwDvj0pZ8FPo2kf2gZJj22rrSxfdl6Ga4wGlMe2LdqtyCXAmU/Z1XPjordoFdVPbjh
         3G6GIhO1fO8VH5gWdk+KzhXv/uI6XIRM21gVdKLPkswU7KTGKkakTcnoPWMFJ7biWOWZ
         RAEPFeimx15xwyMHg8ByHxvd+EeuDXrYkYwKF5m4hlQYHVdYHNa+cW8auxzOio1zucp9
         KL54A7hwGJcdd9noUjtwfcin3DKIPBFV+vphD0svmMxBSKheHcVq56/swVFaRjRogokI
         DPGQ==
X-Gm-Message-State: AB4q+uHUn6D+BR2pstqjab3T+6nqXMEyaO86c84GIJ/7cIcS6s7CVE9E
	luMa8RRBlG2r0zQPkbn7pwD91FtMWzA9DL1vaNhJfrokMkT3iUXrB3f7oNrtNgv4
X-Gm-Gg: AZFdTZchxJebtKmUHZIlyEzhaMvafwzthZHcf6vBMKtlAqvG3pZ8sXGxZYnhwATFLzu
	2jCJyfSwJrB1R1gEpwBWhwqs7OI8iS9HHXKwC+I7Mgpw1/bp+z7RRz6WRX7qFYUUctC2FeCtznh
	Wr+OvuU1lIIfkAZQfxfKbE1IdY8j8OZccFoKdOfpiov77NCxzS2KbsuMbD/j0OECcRou7/crUXS
	NCp0SNdHkMRa4rLUTqVTN5IDdy8XW2ta19I/8mG4v5sd3LamCA2scm3DKLHHz3WZ7I1Bf2IQ1h5
	qVdRKkAInB/jAONtBm51AEo/toYazcWKNrjbgpuc9f/IQSvSvErH9Mx0DhxRY/VrP3C/HVfVrDl
	GpLpsK5NNtOyWQCjx2S+Q6Ou1fANHKW8XCiE8z31d5nAMK+pp2JL9tCZuSvWEDlwfOeWfSsaeBL
	hgWORLtIfNmWWIvxKsOyMG6SBouwK/W7tzomnLrBc3WouVWQU4jNJ27RuRDkieYHAnANZwMc62+
	BDytXMvysb0MBVphnEFeEaPPd69EIzKa0PgmC99mzftZ1N7NUuYFKfleJ92WWHp19Wvg9qFea3+
	vFDM2MrXMo9cyKY3PMEFoY/UQRI=
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr56917066b.19.1797079773036;
        Sat, 12 Dec 2026 04:49:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950064sm194601366b.27.2026.12.12.04.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v3 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Sat, 12 Dec 2026 13:49:30 +0100
Message-ID: <20261212124931.1492703-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-260479@kernel.org>
References: <20261209080642.24787-1-wafgo01@gmail.com> <20261209080642.24787-3-wafgo01@gmail.com> <sashiko-outbox-260479@kernel.org>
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

Thanks, I took all 7 points for v4:

- sysport_dma_stop() returns -ETIMEDOUT. If the DMA does not stop, open
  and stop do not free the rings and leak them. hw_init() and probe
  return the error.
- RX: if no new buffer can be allocated, the old buffer is posted again
  with sysport_rx_post(), so the descriptor status is cleared.
- RDMA_PINDEX is read with readl(), dma_rmb() is gone.
- sysport_umac_reset() masks CMD_SW_RESET and reads UMAC_CMD back before
  the delay. The TOPCTRL flush is read back too.
- sysport_stop() calls netif_tx_disable() after napi_disable() of the TX
  NAPI, and probe stops the queue before register_netdev().
- The stats use u64_stats_t.
- Kconfig help names the SYSTEMPORT driver.

Wadim
