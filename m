Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797561060;
	b=qhpwU9ap9fUhKW7bWj6vBXvDS60dAccAtHZl+Bodu8Y/pcN8chio0qRln+Yo0uGAIAsA
	 8ipKmmLlK1C8b1f0rDtNvQoEZil84d4blj09JpSJLBdPUsvg7TR3iZ1IK9O/lq+yaI4wm
	 VoxB7EkATKQIkyAnalcy8/fHGnOWMQSNupK7GPBiQ8+/wBNxZGhorp82JzJghnBuNRl3z
	 ekuZdEHvzAfB22nFuFWzu9jVdxOrD6oBsOMaHrdPyZK8zbFa4PMMZnvn7qfNCaNCDaWvX
	 kLqb6eDyeHnR1mMPz0W5nd8Kjuv0Rff8vUBwoXyNvx/Of0fRq3kxsbkj7/O7QIvJPMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561060;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AbyP4/zKGVWHLCNGoTwUuqGcdn9IFoQTziTIkfEdy2w=;
	b=s+Q8aM0MZMe26205fJvf4OTEAJoCI6gqjsb/O6eUuEusU8N+Sc7SJG48nhODpogDnS+Z
	 d2LCtZvu86kyxMU3kRKYAYvg28zcyV6ThUy7KQ1xgx8Krj0dnK1n2qyU/B5AqdMsHSM1b
	 ZH/36Afl6xm3z6iBRvjE42hajLrKGpHeWiH067TcsgftO55ltLY43mlMRjG/Xa1LJTvNb
	 8LYhA5Qov5X8ico6IFFwXfWOTNtUsZ9nIHxHtZOV1vdC+I8qz+jK+dYyRS+ksOulc+L+m
	 YgRAfokAkQ9Vxe96ThTk7VJPgXxhUtIJdPc8kddy8OrV833h5IULFBPzIJ8PXqwo4rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ej2IFZnu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7398606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 02:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7398606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ej2IFZnu
ARC-Seal: i=1; a=rsa-sha256; t=1797561049; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=LpEqjqU3Xc07qeeZVN2zj5zsNjDAYgPO5qE1x+zUw1TUlC5wYVAf5f7wiwGl1x4C3UcEBkMs6fucV+4rYyiouhWvuR/g4NpqGzdYfv6sk46d5bi9+eMl3aTmutWDiCOksI/c12TlKAirzKYv+f7o1JW8Sif60VpUjevZoyg/8SM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797561049; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AbyP4/zKGVWHLCNGoTwUuqGcdn9IFoQTziTIkfEdy2w=; 
	b=K9RWwvp5FC8qX1WEWRpauflsx4H/eSTwAizVO0hrwQkpk78fFlomReu638iWKuR7rMhT+hsRVrep8PBVckWUKyC8uQstBj9ib4zOgsGikb4Llw/sHQ7rftl+HkOOxGTk6AsIkYMr7Y2pjIpj1FaG0xiiiq6SZMReGKMw0Rq9srI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ej2IFZnuZdWwBH3r2Cs52+gMMAZDrJjtwk6IGESnWvWt9Oq97MDXbxRDiqGKsj20urXSgb+LODQloKPTky5t6cZIA65qj2dQ+mQsjIYq1JXSWTR9lQWVlWJOavyx4kHzLDZ2pT8KMyW7uH0DW2Rt+eQcGp3GzVxahb6uQMuZryE=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=AbyP4/zKGVWHLCNGoTwUuqGcdn9IFoQTziTIkfEdy2w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797561045798328.6846258690638;
	Fri, 18 Dec 2026 03:30:45 +0100 (CET)
Date: Fri, 18 Dec 2026 04:30:43 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 1/2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261218-042348-re-d402508d@iav.lv>
In-Reply-To: <sashiko-outbox-276518@kernel.org>
References: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv> <20261218-b4-rockchip-pcie-hib-v3-1-07d30efb6636@iav.lv> <sashiko-outbox-276518@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 01:28 +0000, sashiko-bot@kernel.org wrote:
> Does rockchip_pcie_restore_noirq() leave vpcie12v, vpcie3v3, and vpcie1v8
> physically off after hibernation?

Same as on v2 [1]: resume never cycled these rails, and cycling them
failed 2 of 2 resumes on Kobol Helios64. Not changed.

> Will rockchip_pcie_restore_noirq() leave perst_gpio configured as an input
> in hardware?

Right, when the boot kernel does not probe this driver.

> Can legacy_irq remain unmasked in GICv3 during restore when
> rockchip->powered_down is already true in the hibernation image?

Right, when the boot kernel probed the driver and left the port up.

I will fix both in v4, after the review of v3.

[1] https://lore.kernel.org/r/20261211-re-sashiko-rockchip-hib-v2@iav.lv

Igor
