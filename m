Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397105;
	b=Y4UcAEzPlQU4WpISft/hnSmAkNT4alD9uZsnP8v7V0v9RxtjizAfppvbYRnNxSpZNKSQ
	 rVv5m/eP4N5CFIqOOmMZU4hg1NZbIR8by9Mz9HP/aw51LPai1y+Qkukyg2dUcLCxrOMzZ
	 rRjp3VtbjOrCtQcFYSN3fmmWn0FXP8cMvK5DvTY65R3MMrZUlFQg9XBlnlFdMwgcxXqvO
	 qMkvccF1l4Hkfmdpi/qUp52+XbT+SHcwKjBieaGdbfHXuaUDiYjGJF95TRxRb2GDfxH+w
	 F4ZtZ6ZgGljzwcXNXT6hvbBWbM6KaxYpEEVLTA9gvVRQCubKUEwzF4JQ7TRldJpblPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397105;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rvwfYz7R5dQm2u12n/Uo1tTcTvaeSrOb6Q1RHQnr4gE=;
	b=DcHTcx3XO08HGrxTgJt7FzJRYYF1BZUbkYXkrHZ6HBTasVT3bPlXcblE2nKfnsA8scOv
	 ENZvEcgYSCvYmxJzU4puzYNIYmTZmBFo9Nr7Y53Ru5xRHuEvcVmmK3x+Lt0LdGbg3OzFa
	 UdA8ljwIhsTprub7sUQS7ufbBMXAzgqKbzzZnJm8g8fwjfmxNffrqPWe/TFhmXwWM86iW
	 8VudBJrd2Gt53F6WQ98kF9oAGcqU96p1grICFyc2I9OGLegxeKCHQkX/NLaFZCg/KbEUJ
	 UYD71G0czPL4XOJv+WwSfkzp+zOEo7MdolLWbev8ndqrhj8ja67gfoR5ozMtkMHMkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=X7b8Rnwn;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4619C606A320
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 18:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4619C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=X7b8Rnwn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798397102; x=1798656302;
	bh=rvwfYz7R5dQm2u12n/Uo1tTcTvaeSrOb6Q1RHQnr4gE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=X7b8RnwnRzW+UBPrZHJuY3MlSe6KoDk5rhbd1WnataCvaUpwWYRmMM1GwdTtZ5FT/
	 UucCPFq9Tz9y2bJKABhHWxIdI6ELAQpwvE+DpYirwwAVJm+AtYJmKsHUvTTI/uJpT2
	 vz0LIRLMMJjr4nWVlPqw+BPHaZHDfwGsF6n39Yx7MshRkmqqH919N3T4NjJNdTaC54
	 Uu2nCrPCqVUKCtu/BpddK5hbcNbwV9fvh0v3y0SGCUmhp/a4j8Wa7p905OJ/9sUkr5
	 yItSSUy6ZhqkIR9iPMJsLU894495B+KOHIXEE3bbwqusiWQAjc4wMxEOYLaADJFY37
	 Ui53LDQpqPpMg==
Date: Sun, 27 Dec 2026 18:44:59 +0000
To: sashiko-reviews@lists.linux.dev
From: =?utf-8?Q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com, "jikos@kernel.org" <jikos@kernel.org>, "bentiss@kernel.org" <bentiss@kernel.org>
Subject: Re: [PATCH 1/2] HID: input: ignore D-pad usages in System Control collections
Message-ID: <Wr_K6NRag2cPtUCnuRbiFaV1RstsH9Qmd9yS_aszyzZZvFNmV6XW35DUNzwyMxJHDT1f5DtEeZDlG8l_93wxhyOOd_8d-LnkyP9x6dvOeCE=@protonmail.com>
In-Reply-To: <sashiko-outbox-289672@kernel.org>
References: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com> <20261227-hid-system-control-dpad-v1-1-018ad89630cc@protonmail.com> <sashiko-outbox-289672@kernel.org>
Feedback-ID: 3433771:user:proton
X-Pm-Message-ID: cb4064927965e76b9ec319f6305250c0b13fd3e5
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

> Does jumping to ignore here leave a stale non-zero usage->hat_dir?

Yes. I reproduced it through uhid by remapping these usages with
EVIOCSKEYCODE. The new key either gets no events or is never released.

I will move the check before the switch in v2. With that change, the
remapped keys work.
