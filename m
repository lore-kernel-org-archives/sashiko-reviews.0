Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472855;
	b=t+aqfk8u3ZSOWBOgjB4zJYH9/i7tYFAiTDGRAzcLhMTIBuz4CVAb0p6TEdQvW7gIJG9l
	 ESH+w32y0UhAxxSOfraEf4/nHNTgLN7hGINlBdHfZzAox1ttOu7ABXMVg5mMLC15UpkFk
	 Gt6hhCTLHO3C5SrY4ZgQLzzkYEPl//CMyS/GU4WH+LlNuaTUvC4YoGPXp6abUhDeEpmsu
	 KItqAECEowjW+NEmIj0hNk2jncgSTA8PM00LIQ5uaqytUxhbcKmZC6r1eDYKj9WETcsjZ
	 UeaqA5jdjsztrIFyGoYH6hW4W9PeR3j6JOoiaRUCBT76P3OLqA6b30Ij8jtXZkIZ5xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
	b=jGUfRrYkclLNwFkrtMahnhp3IRdJG+RWijqQ6qZKUPhsxvUn1wdjYcwTLZoIbYKeca27
	 XaUlg3ynPSCkv7+BpIIa4k7zQA41n1bK5avuR7Zw6DCHwzY0CWiuVLFjta/m1aH8JN499
	 RDuopJQVok/iGM0+M21scjPvuEK0PjGl7IOU90juHqH2m6i5v2cutbe/lXWe7lOt4WBcY
	 OGBCbo54b15YlSEp5OjqQ4yyBFHcFetGyCodNfAfNiF8s6CwK+fv70df8fm89u0XzHyPy
	 EKS+nh3/bEkIL7YVIAFNwbZ9+r8BaxxIiVdhVPm8aZoxWoIP8ZZJN4W/oJNFcgeOkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYyNXF0N;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EEF606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 02:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EEF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYyNXF0N
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13c91257dso178831a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 18:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472855; x=1798077655; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
        b=MYyNXF0N4orluQ/03sF8RG2FMIT+GcdIwLFbObySYtVhQlFk9uWeOfH7dDa31ZG/25
         4+THjR1d4W9PH+Xc4h8Tz6WzEv3Xq7ilhAw7HBk/av5pvQwc8aGyoKw+zIefR+xn5Ay9
         9XaQWRFlWQxtUYhA5uf8FlTppjwSW9YKa6J6UhWtx+1iwOmnwVj+U68dMHrmzx5j7ZMg
         CgK3EdvfMQ1LSJM4ZehdwuDGU860JckLatHjI3gJ5nCu01fCvseURyAVHtZEUtEmR5Ll
         /wI2kT092N2zqMiVV2eWdhwwlZKwRK5e8jy2wycD45lVPQh3HRjh/ey9GglGtM5/IAP9
         JxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472855; x=1798077655;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
        b=rgivcZbKlIOiOSu7XpWp2fREAdtITcEqEt2IAUBnysGaOw6dJy4k5jbGusAFlWtTDi
         8BeTDBJYSCLu4SoJEQSTzrdtNHPfKD1GsOJU9hVFez73TkJfUvfMbQzOLnpOmnzqQqjo
         5m+g8J1opG72ct9nHCWErVG7uoR3nDyhcKTQaahR65cex4EO+RsXQeOJ5UBweXFpAlAW
         VveiQ8o5ZbtdOwrvlwiIb+vD6IL+KHENp/dh40OKSF6xFv2IHAanQyUmFe13NHB2tWbF
         pxPNIywM/lsvnUxKnV6NMN4gstRFizLKWrMuj34ur7MAJILciKn/cTqGny8+4C/5xWwX
         m+eA==
X-Gm-Message-State: AB4q+uHnki9NvsVvi7ZsY1sm+zy8Ic9apx43clzxJwK65Rdhku0Tldga
	8ODpTmlitDgCA/MyF+BnPn3WQzwEQDtEQV4xXOnL/du4IDs8W+Z2T/gZ8nMd5tfqs5nj+Z3FSal
	KMf4mCnZttTdVZHZRjTgRSlz8TIToxBv1qxWoQvnHsDQhkmobgn1CtMFtoKNz1rXPtB+ut7u6ZL
	IWCVMfUIoqnfcIpEiHJm0m5cCx/djBquDSFBoKfFP2jYslCMpFkLb5+I1bmHx22EicBLpERnXaZ
	h0y+lUeiM/1Sg==
X-Received: from pjm8.prod.google.com ([2002:a17:90b:2fc8:b0:3b7:f0bf:666e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2705:b0:3b9:48fe:a18e with SMTP id 98e67ed59e1d1-3b96fe5b787mr162433a91.22.1797472854197;
 Wed, 16 Dec 2026 18:00:54 -0800 (PST)
Date: Thu, 17 Dec 2026 02:00:52 +0000
In-Reply-To: <sashiko-outbox-274299@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <sashiko-outbox-274299@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217020052.2356407-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/portdrv: Restore Bus Master on slot reset
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:04:43PM -0800, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this check of dev->is_busmaster race with a concurrent
> pci_enable_bridge() call on the same port?
>
> report_slot_reset() holds pci_bus_sem and device_lock(&dev->dev) on the
> bridge, whereas a subordinate enable path such as vfio_pci_open_device() ->
> vfio_pci_core_enable() -> pci_enable_device() -> pci_enable_bridge(dev)
> calls pci_set_master(dev) without taking either lock:
[...]
> is_busmaster and state_saved also share the same 32-bit bitfield word in
> struct pci_dev.  pci_restore_state() clearing dev->state_saved concurrently
> with __pci_set_master() setting dev->is_busmaster is a non-atomic data race
> that can overwrite is_busmaster back to 0 before the check runs.

Thanks. I think this one's pretty narrow: portdrv already calls
pci_set_master() at probe for any port with services, so is_busmaster
is already set before recovery on those. The window is only there for
a service-less port whose Bus Master is first set by a child's
pci_enable_bridge() at the same time as slot_reset.

That race (and is_busmaster sharing a bitfield word with state_saved)
exists today without this patch; today Bus Master just stays off after
slot_reset no matter what. Serializing pci_enable_bridge() seems like a
separate fix, happy to look at it if folks think it's worth it.

Thanks,
Priyank
