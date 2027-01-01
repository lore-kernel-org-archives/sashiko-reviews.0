Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820948;
	b=k8yx8s0v9na3PL+Ns2N+FBP7zAkoaa4O8Jq6fa+G8ts5uhWwrJRjCJXhsQy1hdktsEwW
	 1zi+uXyI5hn50w8i2zCKTplgwNw6vBTmBhzc+oxLSrjQSJ0zQymz2S0do/PVM9GKwQobI
	 a0sBWx5Jc7mMstzQJbiiUnKpsE0fF6VyTxS9nNEQCY64KmaZ9Tpr2ITA/YcaEYenQ6/OC
	 3W9OHNQbRb/2fk8sMP1wuGiiAPvzDt+mKdzb1EMF16sM6PGvCLjtdnzcAKZrTLuAHCF15
	 +dsSDPtzPmFLi2RoqeD3Slq7YW8CHDNAIcetrMJVvQQGmEdtmwtDmTixy4SuQSAZAxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820948;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-Rspamd-Queue-Id;
	bh=ADng3Znf8CgDL14f0w9xH9fQ2QeXF8QWhVjfc1SVHFE=;
	b=TbuEoqVbCLFZXZAP1X+uJTucvkJtAif1ZUs0G235NUK5cjJMB9E/kZtXYewXcIbRrANW
	 ctPq1NJUuTdctzCEBp2eva4KlgZZR/YfuUekSzamtOhkiu04AgODa6TRcjH9wGBVuV2bI
	 pgrK98Oo7u4EaX0i53sI3Dv7MmTq9Ir+9G5zEQ2kb+m9HvgQPC/Fw9P8+4QtF+mRswgEF
	 vpFTJkZMFIdA3ir1LaHK4/SyfyXtdo6GqiHhmHguBVitKzbLmjlk0qToOYNk3+d/61XPz
	 QqwpnqOt6vHuem/0PJ/eY55Fj39ouANBrhz/M3i7sMecna0UHcEh5JvIAZf6Qs973iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=sM5jSJO3;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F826606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 16:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F826606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=sM5jSJO3
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k18QK5W9WzKvwD;
	Fri, 01 Jan 2027 17:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1798820937;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ADng3Znf8CgDL14f0w9xH9fQ2QeXF8QWhVjfc1SVHFE=;
	b=sM5jSJO3d4vOgwjQPm4DQkk6rnn9g+PQGzfC2Oa6r3dzyWdFEQYXFGr4EM5n3JH54C/rRG
	MFmoOiOxYZhb/nWiIId+WIrh+GDfV0OBVup/k+s7yQTjR/JPBQpq7qVAKAQyhylD1Q5fln
	Z8ruFZ/wjifz3HTd7FA78M++z5o/y/0iQfRhhgGbc87s4Pwadh8V9yNXNl0hULMJZSYSsK
	Mo+5neqC0UX99SFYy+hgOqSbpxt8zIe546//SA2KqkfCnJd6z8EhbkmrbOeSlNPQF5/+g9
	Gc68oFOZdBgB+7VrNftU9/E0l6WZWBQMHWI18IL3JQj26qlPbbguz9qdul4b3w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
Date: Fri, 1 Jan 2027 16:28:57 +0000 (WET)
From: Hugo Sales <hugo@hsal.es>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org, "bhelgaas@google.com" <bhelgaas@google.com>,
	"lukas@wunner.de" <lukas@wunner.de>
Message-ID: <1072678948.266196.1798820937328@app.mailbox.org>
In-Reply-To: <sashiko-outbox-294283@kernel.org>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <sashiko-outbox-294283@kernel.org>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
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
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-Rspamd-Queue-Id: 4k18QK5W9WzKvwD

On 12/31/2026 9:39 PM WET, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does this lockless READ_ONCE(ctrl->state) introduce a KCSAN data race with
> plain writes to ctrl->state?

The race is benign. state is a single byte, and no_hotadd is set under
state_lock before the wait, so a hot-add has either already set
POWERON_STATE or sees no_hotadd. By default, KCSAN doesn't report this
either (CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=y).

> Using WRITE_ONCE() for updates to ctrl->state and updating the @state_lock
> comment in drivers/pci/hotplug/pciehp.h would keep the lockless read paired
> cleanly.

pciehp already reads state without the lock in a few other places, so I'd
rather not change all the writes in this patch. Bjorn, Lukas, I can add
WRITE_ONCE() and update the comment in a v2 if you prefer that.

Hugo
