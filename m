Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494863;
	b=3ytopm22aSJvfpkwy309Rx3ysNL22de7wmDdReopncywS72jm7EtoW0Hi7hO5II7hYJu
	 BODpEOKFw/SKyx1pFNnKDt+s+spp7azkTKtrv8js9Cf2GcqRC5XCHW64YzsmNh29E95ip
	 yl2JwphKPMRexfOel2GO6okV+9BuCJ74zTwm0rM77LlSzVdt8cBJrMH8XktGqUB1aQHVR
	 cUMFYwGnoO1YLmPIxmKdOslP44bTZtY42iLZLFm3m4pCfUZ1hJcFkKUJvTys93Dm1wXVa
	 t9zF4dgQgyM4sihfNoO9XBZiPg3Ok49jPJQQcSoOJTqCdAkWq1G9vocE8T3uLnxwZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494863;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HHNacLNpz+6Vgia+yPNolognabBbaX2af0VfdIdnpy0=;
	b=GLm8Y+pjkK9KM1B6qxlNh9dkdCyd2gz3Eqc1JBzt3REJwGbG/asy0KCXdvqF9Y+qOR1e
	 8CPlpiNJPLuimt7gf9AHtez6nn4W5eFERjRAhGcQoyg8/pQlWt5u8v4wXYPwfY/sItrpR
	 PKr2QJ/WsDjQ372y6TNvD327UoF/VVebhk/g8mHzL39thz/m6pUsJrRiwyQeuTP5ol+Ef
	 /CiILlGjpd1435gvbqNCc/VlGnTZz+0gfP/TnKuv6OjuhhyOomGYCncw3a7V7jw73Gh0H
	 cEvNjgDBxMS0FoF2H1znxJqzrVmZr8thfyjKlWhTWSGP8s+CN+4rPbJQDKRrQCSHmVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=EVBVcLuO;
	arc=none smtp.remote-ip=115.124.28.172
Received: from out28-172.mail.aliyun.com (out28-172.mail.aliyun.com [115.124.28.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE33606A33C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE33606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=EVBVcLuO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797494854; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=HHNacLNpz+6Vgia+yPNolognabBbaX2af0VfdIdnpy0=;
	b=EVBVcLuO9R/8gwSRCIltblyvSSXACtAYSMLKzYWNM5zwtPk6vk+w6/lhJMkRDjx6GHiYUy7YFf7IiD8q71pgi4d+wp5RN5Sjg9N+iaZ5jLgMOXBX87Pys6nm9u6YwBBoOt60vRc/r6OJZ8VAwz1juC2wLmmLwpzSkV9tlLHfzys=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2605285|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.000526483-4.1177e-05-0.999432;FP=14874116499331818935|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kQ3s.GK_1797494852;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQ3s.GK_1797494852 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:07:33 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH] pinctrl: rzn1: count a group only when it has pins
Date: Thu, 17 Dec 2026 16:07:32 +0800
Message-ID: <179749485270.2814839.6809265415818065538@xiaopeng.com>
In-Reply-To: <sashiko-outbox-274686@kernel.org>
References: <20261217072123.2323163-1-guozh23@xiaopeng.com>
 <sashiko-outbox-274686@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

Thanks for the review.

A function child node without a pinmux property is not a valid device
tree: the binding (renesas,rzn1-pinctrl.yaml) requires pinmux on every
group sub-node.

Before this change, such a node made the probe fail: the filling loop in
rzn1_pinctrl_parse_functions() stored the name of the child past the end
of func->groups[]/ipctl->groups[], and then
rzn1_pinctrl_parse_groups() returned -EINVAL, which aborted the probe.

After this change the malformed child is skipped while the groups are
built, so the probe succeeds.  rzn1_dt_node_to_map() still looks up
every child, so if a consumer pinctrl state references the node that had
no pinmux, the mapping still fails with -EINVAL, which seems the right
outcome for an invalid DT.  Silently skipping the node there would lose
the mapping without an error.

So I'd prefer to leave rzn1_dt_node_to_map() as it is.

Thanks,
Guo Zihao
