Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744607;
	b=3fds9pTGFwkBgibeABVfg99RlZiYzLmtbIebXIScgPj5g34sR0BkxuTsXgK5zMZKOPoV
	 XeJMIMz7iw36W4f55B6PHgej4/Vj+Nl2PiQwto72HqLBBObdC5fD/hLedSXlqkNVid5Pn
	 K0bhxTf/+Cdj8iqNZQXlcx+UlYnpPbDDEWpBIkWktrfsZ9vNt4nBhzXhI7huSEBRhzNP4
	 A+4upO9sy7Ha/3Je1903oOyUTXSRqrTDBMEjCKXKUGV/Womrpqoj/aF55XfoQU0wiqzar
	 Q52U+D4WYtM75YOV/lTzsMimgkL4UDoos1cuyzSDrPT1WRHf8NKvDDjzlP+6WJ0MbDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744607;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kc/yRkoWrGfFM85I7csMmoPothWh/lgAVvQGDig60/k=;
	b=JFubsEzIrOFAFssKoN0VQfN6lvhgEmvZQsdrccSo/REvmEooKNJFA77wq0K3AssH6TTY
	 N+VmRSwK+mugbYQjBuw++M6JhBvgc1MFbWa00W2UxXh3ffLh+JZTQ39Sw/jCA19V+j9cR
	 Kv79nyajZ6OBGuWGcEYIyn7B0lIUAxWfNjvJ0ErHTtE88ut58NHcM0F8PVEVSjT9jpmfU
	 3ggo05QvAPfNu4gD5aenYOs5EMBEEJiGLhpVWS6XrtU6FDXgFYuoAXKPOi6r9eHq5slhH
	 Acf9IG20dxaNowW1bY91wC2uL7d4+RNe01d6rl0djCWQtBsBBVyRNZQ9OLhtZPtxGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=V6gUKAvT;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD01606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 19:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD01606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=V6gUKAvT
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 858815F484;
	Thu, 31 Dec 2026 19:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc/yRkoWrGfFM85I7csMmoPothWh/lgAVvQGDig60/k=;
	b=V6gUKAvTW5NJ+Aaq6Nz8t/r5abUEjorQpYLv9tNWO4vt//EhkYh6c9dtyJE1I++E/v57Jf
	h9ax6amCbEmgeJhdWqQ6zIxV6BxV5QdEG4GpkI1JdJxloCj0am95/X3YWaWZtprcuyOpb/
	jQaHptXgKsoEjbImlvvgX7MhkuIEPTc=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:16:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 4/6] drm/nouveau/dp: restart lost links with a modeset
 on GSP-RM
In-Reply-To: <sashiko-outbox-292080@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292080@kernel.org>
Message-ID: <ca011f61ae4b4edb52f10d0aef47b6cb@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:47 +0000, sashiko-bot@kernel.org wrote:

> Does this recovery path silently drop DisplayPort MST link loss on 
> GSP-RM?

Yes. On GSP-RM a lost MST link is left as it was before this series,
when the link check didn't run at all: the root connector probes as
disconnected in MST mode, and the CRTCs are on the MST connectors.
Restarting it would take a single commit resetting every CRTC on
the topology, as you say. Without GSP-RM, MST links get the in-place
retrain back. I have no MST hub to test with, so v3 only says this
in the commit message.
