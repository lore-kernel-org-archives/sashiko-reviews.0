Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303531;
	b=MNqkbeepudPscghICW75e7SlGMxb9nQE57VxV0mTtQEsQFd0BIS4WMNF0/9jItDcIZyY
	 oUC2vtdiR5bzvsxZ00ow5H2Z0G6DwnqxOXuBmtt0o8t3xfs2QuBfMIz27hTVITaZnurSD
	 56qYuAedVmHhzHoIOl8NBijeVOTWFOzh8lGN199g4ajI6tbAcZPO51V2H41cXnTatkwdp
	 k0bSZt0cH9tkw0MFXUhJehdEtUx68qBZTbYEcWiA8QVLK7In0D0oEEt1v3mTywGTGGfjm
	 1YWAoPtHaUjK+L/HIDcKx0TdqBr6jVmc96Z1iLSryQrZQpoT0ihJ7lCjJxi5l9z6PHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303531;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=IA0469XouXP7eF9QtOdCk/AmgBDcJ3Bomn+8ZhQTqwM=;
	b=jmMISpFa1j2+/22eV8FoNaF7zZWugI2oA4HTCuNajX7fEv1rvz4dh8fvBjMwsPBjvPcU
	 rxyRi4DndMrlrg7Otn9VSFO6eleqvOSRTMYiKNyCCScJHRjhjc5S2i4OxmuJbuJTaRewj
	 19Jtp1rc5OLj+hgfa1x6C7LxkcK9zXyiMxdmEfFeRhWxHatmyLjtGRYIFXCWx0jpoEOJV
	 xP/1HnNdXjGlDtl8Bs7bkkqr2+ZzOygi/qE9adNLnbB6Jnq4uLzLb05vK5V0a+OrBA/1L
	 jEN4I/t2lHxFhacbmun3FwMU1LHRtcBbAJC9qvzy/C0eD9TYb/TD2s9SpjE1RCuffBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="HEAfe/yJ";
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08739606A330
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 13:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08739606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=HEAfe/yJ
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CE401C06C8;
	Thu,  3 Dec 2026 13:12:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 1326620025;
	Thu,  3 Dec 2026 13:12:01 +0000 (UTC)
Date: Thu, 3 Dec 2026 08:11:57 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, "Antoine
 Tenart" <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Message-ID: <20261203081157.4150cbf3@gandalf.local.home>
In-Reply-To: <undine-1796263434843269538-24408f00819fcaf0@undined.local>
References: <20261202162333.168965-1-atenart@kernel.org>
	<sashiko-outbox-246248@kernel.org>
	<20261202134534.45108fef@gandalf.local.home>
	<undine-1796263434843269538-24408f00819fcaf0@undined.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Stat-Signature: mmen5pyadg8ysr3y1u3aefsmgxcu3fbx
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 1326620025
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/8xKXnMyXhe9e3lKZzzTnCrwukFHrI9ng=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=IA0469XouXP7eF9QtOdCk/AmgBDcJ3Bomn+8ZhQTqwM=; b=HEAfe/yJ0GqARMRmpHIHQErVYWwyU3lOgGWzljcEaeCXClnkzHESksjcbCTOCq3ncrusyOgU09tmj0OaXhTNL9db2CoG8eVH+o3COAMqqhqzSUShtwPDlfq1Lkf3NS/5qgMT2w2gx3WXnwTnAYAh5/UqYUjbL2ZAyuhb6uHeqq0=
X-HE-Tag: 1796303521-420229
X-HE-Meta: U2FsdGVkX1/i2+1NXFdvzALo9QGZs18KkJ0eoFaapIN3UJeKqeWzxwSulRe9g9Aoe5qQzsG487359JeAbeYLZuIl10mfBhC4l6OZLgjW55Z41NS8JpZUThZHeqHdIvt8ZKGodXo787kjwsQlE2naBSN5OzXejIFuDy6nsWcdBwgzHSJlvtMVR+XYu+67lfi2WV+/eXRYdjW3SIYrUVXHRhPuXNrHGZlOUL1EMdj/U0G937idDP6CwtMArA+/VCisUvZZaw32AF4Tmys07jHFj1M7h46I6nyUtUXlDvDWjtgwEoKeUdmOMU2Bft5UEKCVjGGTlDHu6sbtWnU9pZBEHDvbC29B/URJ

On Thu, 03 Dec 2026 11:03:54 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Yes, we need to solve this. Hmm, to solve this issue we can take 
> guard(srcu_fast_notrace)(&tracepoint_srcu) in all probe event handlers?

I'm actually looking at removing tracepoint_srcu and using
guard(rcu_tasks_trace)() everywhere. It looks like that is basically the
equivalent to tracepoint_srcu.

-- Steve
