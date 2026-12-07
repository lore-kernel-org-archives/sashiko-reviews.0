Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627193;
	b=lbSOo1Y8SB44R6JmqxoOrc61G1LYwlqOby7nlpwTcdMOoAlKinnu8LNJOZ/XEuj8bk3f
	 Uy+QUhT1YOs5LRI2B4YBXoit6pgZUR42thWGmwRt5chEOFwtRii6Hrr0/T9mD15333rNZ
	 XIctmi8Za8xog4aTD8Qgf/l+YJ5SoiObcIN1N0o9+I/qH1lQivHrfzFlki/ZFMmaPSN5E
	 hzvMhRjUljOHwYrFguxhgap0289uS1QrrMZx1sfcKFeMp/IWGzp4NthAD8dhlTgjYANJ1
	 KbE5pIjCSimI5QxhLuQhvWXxKiHJFosPDkJFgwYTKnJ2QQqrhGRrUqY4xDiX86IFlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627193;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GOtCq+VJGlKNJl2029vwLbEUsCRWPgxZ9k69cU58Ul4=;
	b=AmJCZRD+rCMbO/d71idyzNqJ0OrEl3vgwRFJPX4c7qbC2rbyC+uT9LOCYGJrjWuN/iZa
	 W2Xpbl0Hiv7HVcjMg9T+G+3NmLob4J7/4r+rPA9cyimhQ1ngy/iIwgk6+nVX/vGeuoAnW
	 xRA+BAcCzK1mDOWmka575nPP7Fm727oZ+LRws27t3hiIsaJiF26GOol62Gt7zRwL5JDhp
	 jK7jN7Fkx01KLjDUIXV7ruCBTzVIwezB5Ol9okqYfASK/de4s+duiqLQoDMBXBHTGnhVJ
	 8DI6K2d5Tckl79KbJTz48rLr6iNxSgK6tv7j+MUeo5+jrwgvhLFJ+WSf73M2c/liyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=O7sfF+OM;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D598606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=O7sfF+OM
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xaSnv-00050t-46; Mon, 07 Dec 2026 02:06:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=GOtCq+VJGlKNJl2029vwLbEUsCRWPgxZ9k69cU58Ul4=; b=O7sfF+OM4l9oAXeQCAV9
	aTj423F24t6VETbkTPK+nF/gD6Crax0EiFhUQma1YI3p5Tzd9ScaZ25HZhJgO4v1BQAZZMXGzgdop
	YCp1XvW7j7md/idFjwG8UW9Q+B8uPmCSlTk8clexD7JWTeUnGOYwNP0iIsdkzSFoR4KeLWWpRVYIR
	0dQ6rH2PGE1j9/yrCbKFx6LMqxxXVh0yPzE9e7fTOwYamNeC70XdCcYDqpu/JI5fNV/4nZlRpHmMf
	emiIfO3VBimQixY/ihhSw7JpCLL4dfKbiIR7mne6toSo/X8agMpuLc3OyacJrIWPeBFdh1Z0sRZhA
	fF66uAYHBuSWiA==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <sashiko-outbox-253419@kernel.org>
Date: Mon, 07 Dec 2026 12:36:10 +0530
Message-ID: <87pkvdsh7h.fsf@gnu.org>
References: <87y0a1vbsx.fsf@gnu.org> <sashiko-outbox-253419@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> From: sashiko-bot@kernel.org
> Date: Mon,  7 Dec 2026 06:49:02 +0000

> [Severity: Low]
> Should the kernel-doc comment for drm_fb_helper_set_par() be updated now
> that drm_fb_helper_hotplug_event() no longer calls it?  It still says
> the function is called "later on through the hotplug callback."

Yes, it should end at =E2=80=9Cwhen registering the driver=E2=80=9D. I=E2=
=80=99ll fix it in
the next version, if the maintainers ask for one, or it can be fixed
when the patch is applied as well.
