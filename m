Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348345;
	b=3nKUbZEdg6cotjJoVDAQ+c2Ilk0CTpRLxwhZGexm7lKbqMGCRHFyyHKRsXn1jqWmTg/q
	 gR3JD/8cUk5zeGK+UywE5dEoT6lEFunpj4ONeaIG/I8z0ALmR2HafAjjFELOrq4HpogRX
	 YEwr4njUPVRo43rQnrGa8mu76o8WjzCarXg8F3Cz0rtV8ff0y0uG1cF7MQN8+F2PSmd1a
	 g/yHm24q8MKlPjYWi/bFtS9/gRV6pzQvkeMlLOLbmlYFRF57mzfH7EjuKmmNYND2M58Iu
	 k8aS1rb+BJ/VHyb5qbiuASr3wEbjWi2Jc0G19wr2wC2Wv3rZSJtXQxfnTFBksM61ZcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
	b=si0fGDhaL5vd7KfpD87K4qHbsAOI8jJKQu+uSV0FBj8yaubOac3XXAcn0S4A8RrkmUro
	 ouMmqY3NxCQB23YMCJacv4/n4YYY9+VkLAdMfhTcHIegIIHxJMCINM1YgTD2apm9oVxEg
	 yodU1fMvT/J6E4sb8tTjCCFSZY0k2Kn0dt8N+6gAnHq3RBWDknfludUYgwrokTaX08Tlh
	 PbxwCZ2O51y8zNoB7brza5wEt4dh54hHETYN+XEWWsUOg5idNOW+/9ZqA2juVGCLOoKY8
	 ExrnQUS5mSwJk6aeXyyAGMlxqZ0k02OGE4W3WOmD/tqwFMoKfVARmVdfi8N9YTi3PvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMRPAykV;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D5B606A332
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D5B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMRPAykV
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c71ef500aso63027485a.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348344; x=1797953144; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
        b=NMRPAykVjBk8OeIwLyJ54GTon3+x1ruVGAPBKgjVKWtKbeovzWy3i+plwVz0YgIoQI
         0P+tinMQHqjR9b1okMYmxiDyWWhE+FHxqVgsF4KATzJcRrOzMoAiyRg3d6CyIJKdEURM
         RXO1usU7VsgXrj/ZDUv56gIfSJ/1UZdMaRgSOYKRIFpKrB0/SDSXKge4VaycF37ZtGWa
         Tkjh1/1Txgh9ErIELrph2VjRhfx8zg4OfAU31BcLve9JUu0BdYLbMwzpilt/0Wdufvdg
         Me1/HRJbFD8/ZIZm7mv/HDqFxFLSdGd3suFRi6oIK7j9tVExY8v0xIrd9k5wg6wj4n2p
         rrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348344; x=1797953144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
        b=yGkaRWKMRJK4q6a+NKBFeB/jEsktVNjAdCWw5wrjUsHLFJWhGOz30L290THQipc5wq
         JVixtZEU8Z7rHvKxv4AN9aVkRRIw92l215cmYWWwQz3d7HXcYEEz9UdXOwkID45KtoxD
         ZI4YMwf4SYNUr9KkmDNeJ/VAZGSx+dFY8V2/t71ih2tAyL/mKOiUqgpCxT2tlOG2fV5h
         PkNjm3w5U8jluqpFBfVKv3Q87jjNgqg6jv1cKhkQDZewAqirTGUescoCBB6Wfeq4NAdP
         bRHtIwAYbsvoV7B13swyixLr5+2dJb1EfrL7YPrZ5KmaGwkQvZxeYJ8+3BCYXzkcdJPU
         AkRQ==
X-Forwarded-Encrypted: i=1; AL+hErEMaVoQYJrH5YLFiaOddpTDA6d895DlcbM/kxmM3t7QPGp89DnW3qqAGk59Or06sk0f/QAyD7zRLn9Zf9gaVfA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEq5PqJtlOwqtYz8WjuIkkqx6uLShaGFO5UQr2wkTCAhEHwYwJO
	ch8NReuGohCkv3vcKSJm8EL4G3d6lfItIDhBV28K8UU2SyNL9BzVrJGP
X-Gm-Gg: AZFdTZcXF8T4wpg5wdWs3sh7tX1G8iWCyBxRIi6jYOdakSbZQq/y4yhZ7AFf5MRFp+M
	kVxpM/ruCi8/6iy2jbJbqVnjWN7DPqiyH7A2aTnCJQ+kfoyzO1gCbhANa5fg6DpmxFbTdGeJsJ7
	KvzjSKmV/IfoXX2xKaN9n/AAnFfmU+JPJM24Hb7NPishrYKOLViAL2iyvuwRU7BmkUZwF2GtaJX
	lPue9R2lIJ2PU9YRdZl3MM2iIHKWaql7IydrbcSFpbRbw5e2IyQ5swadl0/y/KM4AosMMKPdY7D
	KYh4ump2pUqWHcmXzr4LwO4gJZiOGscKr3vORH8BeZtqujMS7YoLCRVzoAi4yMCNQAQMESAGQE4
	mq3kg7Se+i6AVNPt12SwXRiB/OGP4IuAb35T7RMgfksLy59aTieEsNP+Symg6altIN51i71cIpw
	EsXFxOw45cN6+NOp4VyEtlnoAfoAWA1y1n/aSYgePsjkWdAvHotWDQha3L0oPHtE+aIevy4wTm3
	bguGaLng9CxOWajS4g3oAiyZt5HJjMqjPi0YtVJoziyvOhnw+TlB0DrQCQfd8PdrfeOl0PHTNx7
	FwfyGEgQ9Ngbq6saLb2cr15fBOuy/CmEUihm9F/xEKf3uDYU3kCXrwodRckxhqA2Qh+iwLip6gT
	2NkRMoExsnYGl3mhuFVukkxnNGUOl1hb4mttoOfBJ89QyxZYSa40/AYwMOprs3g==
X-Received: by 2002:a05:620a:4096:b0:94c:94f1:8448 with SMTP id af79cd13be357-94c94f19757mr1284624385a.19.1797348343779;
        Tue, 15 Dec 2026 07:25:43 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net. [24.101.237.33])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:25:43 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 10:25:39 -0500
Message-ID: <20261215152539.1736889-3-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269990@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com> <20261215012727.785000-4-alexandre.bury@gmail.com> <sashiko-outbox-269990@kernel.org>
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

> Is toggling VIDEO_DIP_ENABLE_GCP_HSW on a live transcoder in
> hsw_update_gcp() actually supported at 8 bpc across all HAS_DDI platforms?

I haven't found anything that says so. The VIDEO_DIP_CTL bit 16 text is
the same in the SKL, KBL, ICL, DG1, TGL and ACM PRMs: "GCP is only
supported with HDMI when the bits per color is not equal to 8. GCP must
be enabled prior to enabling TRANS_DDI_FUNC_CTL for HDMI with bits per
color not equal to 8 and disabled after disabling TRANS_DDI_FUNC_CTL".
The BDW PRM limits it to "HDMI 12 BPC mode", and I couldn't find the HSW
one. So the ordering rule doesn't cover 8 bpc, but neither does the
support statement, even though i915 already enables GCP at 8 bpc, with
empty data, on every DDI HDMI modeset. 8fc0aa6eaa56 also reads bit 16
more broadly ("The only requirement by BSpec for setting the HDMI
infoframes is on DDI platforms to do that before enabling the HDMI
transcoder function"), and hsw_set_infoframes() checks that at any
depth. The HDR infoframe and the DP SDPs are already rewritten on a live
transcoder, though.

The ACM PRM (also display 13) marks bit 16 and the GCP data as double
buffered, so if they latch at the delayed vblank like the other
double-buffered registers, they change with the rest of the fastset.
I've only tested the live change on Alder Lake-N.

Not sending GCP at 8 bpc would also work on my machine, where the
firmware leaves it off. It would change what every DDI HDMI output
sends at 8 bpc, and with firmware that does send GCP at 8 bpc the first
commit would stay a full modeset. I can do that instead, limit the live
change to DISPLAY_VER >= 13, or drop patch 3. Patches 1 and 2 don't
depend on it, but without it the boot commit on my machine stays a full
modeset.
