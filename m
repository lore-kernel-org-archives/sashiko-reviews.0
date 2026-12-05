Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458870;
	b=5QSD+ZGVAT/LUYwvJ0dzSkTnYWiToQTfbKvEKg0CrJGrmwqaifVWK2nBozKvh6RZCf0z
	 CbDfbhALs24NMhMwbVx1F5KYZS+whQBjXPMR3REfuIzWDn3aaWqBc3MADRasPk9Lmchsb
	 FoDN3rptki5qxJbSUeh/EMs5gPnnxYc8dTjMfaAHSg4y5vcwnnjTF9pSmZjmk6cRP1lqK
	 iVdv5mSH0VShbZ7swY3v7j5b3AqCeZXDfib4LjyLEoQw2wYXX5DYFUU9WnX3t3LXQy7Ck
	 /Bg/HDYBi4ZIpMazTJ3t96fKfAHWlIqzEHa6M4B/iJnN/Ua8mYEL+/oUk6/geJRJRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
	b=BBROfOVw9S0738VvJi8XGHLb1ERLnk5TmQTGrBNPhXeUi+Ioq+JJFtyoSDx+xos+VpnK
	 sl2oPu6mj1n9ygegtUX32gF1UEVF/bWhKxYY6CSyL5FVhKEyC8B4HdLLHtX9rTTpRTx5G
	 8RLFaowzVsuyDci9ry0lS15jV5udWM0clWfIVjbMqy1wWrf1Zo7JkgMCeWTnNG32fWVBS
	 7NgjsgVOk5jthnk+td96dn2XxdFZwcL6juRvyfcBHswphWZXwiqojOZwKu8DVqfOgvOv1
	 4ijsEqPeZOh8JX3xeD0g27sODJd8kbvDWm31oiiyYK/1Ky5qthYgHUg2hCBBF1rMgfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf17sIwE;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E0D606A335
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E0D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf17sIwE
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so2823956eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458870; x=1797063670; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=Vf17sIwEYYH8vB7rOagEXWlZ9nFtccOfEb3h6K7mI0muUr1Slbhdm0EUX0JBOGhhhE
         g9Ced50jfJCchMN8XHtFrfJKCcgL9P7O53h3cILnCsiJSv+aRtTp0w987yGBrqIGKctN
         29LHlyJ+6zrf4PEfn2bckC1neNBrrxeq27tueO0oOHydsK15hQDJyT8mZElo+93F5zr0
         EE9ZqZpczaB5MKui0R/fIREZQWYawF2KE869HEUxWZ+oXJRu5BR9rBRbn2u8B4t5LUyc
         wWxwVdXGtXy+PMT4R2CZ/PpQJJ9VQhQ2XhG5eUVu3smvn0KJlSlcQyQ0sdM0/UnLmTnB
         iRYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458870; x=1797063670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=rAHHVdfifGIATLQHMxQjsZ6pqMPSArLrFSpOyHqH41kUAc0vyQzlrOG7udRqeFU+Qd
         RWpAxaOT6b0cgBfw41Yv7kNXoRO22YzIPQJMKHO8AzqIhjCpyhOXnAesEjz6TymA50ay
         FJrQc1a4HGicDImuk6des+noy++xig23pf5xlzEjuvtvAJBNFo8Zgmp9HDJWufUlh8vP
         rMmLS5B8MlyrLQC5fUVoHlfkpYU0y5WQYn1KVcUXh4VihqySQAmnfn8LlDusrsplO8zk
         /oQ6eNmsHxHjabQwN94rncs/KQBselXkKngXOcZUAKKCc4BsYs1+6lZkv9SwhjX25BQz
         XrmA==
X-Gm-Message-State: AB4q+uHqw6z4C/cUhRApuKBHlPLiwCil6KX7SevjmX4P2/42IYikB/Ey
	hdUiGHRjypCrjxSqyd/pwc+Jj24qw5djePNGz26OACaSUH35KScq3BaxES/Z6aNS
X-Gm-Gg: AZFdTZdc/kfqZk9dEmZO3ufLLhDQePX0+gY6biZFZ46dlnUMaapGlRzhKfb9ZeY/TPK
	naOMBRb09ZZkFYI0nRssLjHlnCzXDS+DLsqcUaTh0UG7oZAc6x1L7udfqGk4n5+er8xHkI4l/EU
	TU63tsU8szM3Be+Q+YMhZKwXk+w3NV8RBfPt3obKFkeQN/wztW+pVazvfrPWpYEEHDYHf1NSi6X
	T/5eyZgo1gBJwQu+HZBnAPfwYCzLBAf97JqRoJ7gIQ3f/UXLF//ok0h1ec5ZTty/mHEN4q+Mrth
	Co4x4B8soUkjfAspGlVvQGS+FHsEvey40QW2zVFSyFxvvLpToU+teZzVYn4GyaTgcbOmM0RUd45
	S9W3c5lPjTK4m00jCRMkmX2c9Y5kMvRukWdUxIeB6ytVKJtXgC+CvdEQXGPQYNNzXYY30PdOxKT
	efiien0qnT9VOB3GpeKcBFHNjyezXeYQ1p38xYhozQf/F5tMZiGrsj+NbgGjUsVGiiI9/4caadQ
	EJUZmHhxWdA4mZUumoibzP04s8BCWAexdPZcPmFrAxtQnTUlmEPFazC8YZBRlM0YWZs/Ser1CRu
	o3Mz9SJjtMAm4TDPanfG6Z+gd111lbzuv3uS0ip2mF79h2ObiIyRxZPEOJNCXOojmto=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr5683608eec.14.1796458869570;
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm22511426eec.7.2026.12.05.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Sat,  5 Dec 2026 00:21:07 -0800
Message-Id: <20261205082107.2597142-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251172@kernel.org>
References: <20261205064016.2525825-1-praneethb2002@gmail.com> <sashiko-outbox-251172@kernel.org>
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

On Sat, 05 Dec 2026 06:58:51 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning 0 immediately here let downstream consumers run on an
> unlocked PLL?

Yes. Please do not apply this version. Without the GRF there is no way
to see the lock bit, so v2 does not let Linux gate these PLLs at all.
It adds rk3066 PLL ops with only .recalc_rate and .is_enabled and uses
them when the GRF is missing. The PLL then stays as the bootloader left
it. I did not use a fixed delay, since I could not find a lock time to
base it on.

v2 also fixes the comment above rockchip_pll_wait_lock(), cites
9be83448951a in Fixes, names rockchip_rk3066_pll_enable() and says that
rockchip,grf is optional in the bindings.
