Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694815;
	b=GKJCeDisFNow2tsyVLl6phkGKnA9cc59b3Y/XDsaBbIObK71QJiInBTMAqRh7Aw5wUla
	 50w/l1WxgDSLMRLc7q+Ji3bJwYRBZ6kS6pD/pnr/h8h0RUT6Mb2BcPIbjwK2u40/m0bK3
	 f9AzQUMrQJFlzeGTnrlqZotTJaTPU0tsLTI7pR8O9KIhiTjDKitko/n3zI+2sPtAJmbEv
	 AhqUqbnWZ589P8GY7Efl5R1ppRMzDZeOhYdYOwpThG4Yu6VaqYFidLyMu+BsW3hWOKpwo
	 f3KJbxs6O65rqVG2SKdngHDjnOIrGv6R8FrjJjDAPJtdiimqmJYoe6DP13ZWQQxkIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694815;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WHoEw+hjDaFiJDMwBiRyG1E/5BZsIYLymXflkwmeCQo=;
	b=HAhbF7/ZEFakosyB6ncp3chagMxr5wNuSNdlvLGM5T30/J4VLLi2+RvVM8tH6p84UgJ5
	 BjA/RYz1Y4iPlbrtnc3pnTqNvUIVeZuR4C0UqxiTKuS/QD8E/DkzOE37z8L4Mir+wa/XF
	 I4F1xai3Aw7LXzS35Oiyj4FReonoPT9TRG/IbrpR+9I0KOCPv2lw8UDttSkj6stzbVZoE
	 0Npfj2TwSieJQtrq4GQKAqqiH1vummBLDOCpPkL0cnfT4J4Wh/RkxFxX+md7wlYfyYR5q
	 Zkkw93Vlri4mnbZEHczBHKAWUueA5zufk+bA4l2h5SYuqyG8F4gHvbUWG0hOdAePZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=vO2a30ZD;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481E1606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 15:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481E1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=vO2a30ZD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797694811; x=1797954011;
	bh=WHoEw+hjDaFiJDMwBiRyG1E/5BZsIYLymXflkwmeCQo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vO2a30ZD9lGoCIb5N3cmVK423ocPzGuyDqmvHE5XfMZN+6zCrVe1tZ/O12NwYPqFi
	 p15kTK2VLMh+ESh8t8OpIBV9/55+qRR7HfmE8mmIhqrbs3T7jLM+IyWvVGBeHktUzc
	 jdpVHdeUzjfnZdyacEG6Mw6bbzpOHJxk6pu+9OqjCI9hqkoTC+tIo5wrG5Bm2Mh6kE
	 /NYgCB4YMSShGTtICARCU4U606gQgksM1e/VrKADabplmN150tpErkU0qd+BTzIeKC
	 JvRt5PTR/a6vJ3XVX9aYCPDfKrDlOR8DnQV7qZ21IMugzt2x1k1Vce/xSCwqTqEY7F
	 jz9pV0YbWIUog==
X-Pm-Submission-Id: 4js7xx1b45z2ScdF
From: "Beat M. Liechti" <beat@softbase.tech>
To: sashiko-reviews@lists.linux.dev
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
Date: Sat, 19 Dec 2026 16:40:03 +0100
Message-ID: <20261219154003.33024-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279606@kernel.org>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech> <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech> <sashiko-outbox-279606@kernel.org>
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

The Sashiko report is valid: with patch 1, a modeset that also clears CTM
and GAMMA_LUT can leave PCC/GC enabled in the DSPP behind the reused
mixer. I will fix this in v5. Zhongyuan, Vladislav: please hold off
testing until then.

Kind regards,
Beat
