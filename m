Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878714;
	b=VEvG6eid/5b9Vc4bHN4KcD/rHFon0DuLTHnSC1UjrFz+k4SLYRZDafgVLq0vYfMqEMAA
	 KVwTFV42OE2ksaTqql9VCdJoCrhM5MaIkEbx6WfV7srQ/YtfDx1ev27c5UImKRNaqRFJF
	 xO6ar8rXfeFZ9P3TwSsEuMnVIzuU2BalnTGkphb4hY0YfRjxQ/yzCaN7DlcjOh0Y6o9W0
	 /maft/J5HzHBjMXf5C/PYOedpAlZbpwbTk+ROToSBGSkq9W4TUVnBjCdEgEqRy3H6ORl8
	 Hb0noqyHuN1uL/1WgbDQ1ccTWH2PS2YvRt+UGxjhjV3X7YraqRufov4S5qMUQu7JZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878714;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=GnESFIGdDqs/THWQY0OSedZ9jDO3FeyrIRKnrsuMONw+NpT9R+6jPAJXu7Xe1X0dT6PG
	 nacvFBnK887UaC0K/ap1q7zc9RBiNMYO6sgDgN54K74Qw6a/nbipNpPsihZwgOIesQ/0A
	 lJ+iyFLQN9/Fa5LzR1lNfvsBnHOsfLEPiugQ6ssCg9nMNXnmyL9AWYx4Y1jyPa37ISvjn
	 p3aw2ZWi6dpkbCY3BJyT0ewR5uI4tEAqdvcX4wtGWuO/BMhe9yPX1pZZfEdVODk4XeCgO
	 A28wNlG53wWI4t1frkWOP9bPaRYdYyTyrjatC8xZybo23KFk8NQ/hdyO73ytFuuWb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BD8606A695
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BD8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9F9B54E41A74;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56BD260360;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD524103C1CEB;
	Mon, 21 Dec 2026 19:45:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=aoNXGMN4/VfBQzyFqEOd1vwQD13ciMtcUENHLiA1vYf6kdk6h+BfA4pByaK/KaCRSIeetv
	UO6zUAsLiI+WAdw6RCNjIAsdPr4fyIqCMjgPM7+Fo4mOjAHnFU5P4jZmdoxxZuuJzBqymI
	wjsRVcpt4dhC92HChSYLx2xsa35gRttaux32oHMF9sY8by4AAnyT9Pe9z/TTq4+OE7fCim
	T9FNkDsgmKLksvxgPz/x+gFdTY60ejh9V2U1WgLzsEW9i+6wrBFrU2sbP14wR2KUHB/X6x
	TcGC9uRS6GHtXayivr0V/P3tX6Bo9NxIk8YJFa23JRXiWiajVOdsC2p+/0npdw==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 19:45:10 +0100
Message-Id: <DNQMT99154UV.10WX8TW91P599@bootlin.com>
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 18/21] MIPS: KVM: make the CP0_Count hrtimer expire in
 hard interrupt context
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281678@kernel.org>
In-Reply-To: <sashiko-outbox-281678@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:19 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: KVM: commit message misstates VZ vcpu_load() as timer
>   cancel site
> --
>
> commit 5fac22dfc180d903bf6250931eac0a6d2c237a2e
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>
> This commit switches the MIPS KVM comparecount_timer hrtimer to hard
> interrupt context and replaces hrtimer_restart() with
> hrtimer_start_expires() using HRTIMER_MODE_ABS_HARD.
>
>> comparecount_timer is cancelled with irqs disabled, from
>> kvm_arch_vcpu_load() and the VZ vcpu_load()/vcpu_put() callbacks.
>
> [Severity: Low]
> Does the VZ vcpu_load() callback actually cancel comparecount_timer?
>
> kvm_vz_vcpu_load() only calls kvm_vz_restore_timer() ->
> _kvm_vz_restore_stimer(), which updates GTOffset and Guest.CP0_Cause
> without touching comparecount_timer.
>
> The other VZ path that cancels it with irqs disabled is
> _kvm_vz_restore_htimer() via kvm_vz_acquire_htimer(), which calls
> kvm_mips_freeze_hrtimer() under local_irq_save().

Indeed, message is slightly off. It isn't

   comparecount_timer is cancelled with irqs disabled

but

   comparecount_timer can be cancelled with irqs disabled

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

