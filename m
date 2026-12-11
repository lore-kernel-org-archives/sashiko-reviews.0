Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796963387;
	b=EygjpoTHnLfdTAyI9AvPNl2FSoaZ9XpdY3jTiQlmjWIFTzCMxqf/i/y8l8cpUvdJe+Ht
	 28l/SKbfLD9Ih3NRUgD3D6nUZIAEmw4sTPAK4qw+UWKIlhZrSeF+63u6hilfcAVfBHKDn
	 kENkROos4lFN1zG2VeJvrgyOmiZWx7PKXe3D+H9JpEvRIvEoBtG9OirfP85e3BSDO0zlO
	 ppA5Amad8+miOOMCTPz2tjy4UTHZvvgt3XbRxWHEXBgaQWfu8BDVKdpjcwkyGxwJSmFC3
	 Hh8b2Nko03qjYYezhaYxFSi4rDGOaIVbEUCErxqjlaWyp1Z4AeBp6l78WazooldSx7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963387;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=;
	b=yxJ64Mu77Jflell5Mozp6JiuYYFJT/BAKw95llph+Y5JTT25x8jq7krlnymssEucN6m1
	 oBBliucVhSqqYfUyMAOvUplBqS3/VEqfQalSSUSZcktjYqnHnIgG/f9lhz2uekamacGfx
	 /PAGn27BtpU9fsA3nfLn9J86j1dDS9JQTJHFbCPO2+ZFDxoK4lfQ82tQpf14gXM7tQfX7
	 ZX0b9DnhYZBq+e5JDAi1Lks2SjsvOZ6J6haqXQNtYDIYTnuLhnq0lgyMN8g/A2hXOSC3d
	 ywoet+dmJRw1Y6TwQ2/JBohJgiGZonaD7gYQibvgRRakiURmIEYMQ9dRP999/kYGX9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=GVazz3fk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4DE606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=GVazz3fk
ARC-Seal: i=1; a=rsa-sha256; t=1796963375; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=WFrnUhjDGygQt8Jim4PbwWkEO/2me39+EBIBRpk7gGpS/Sswn8DgANkZZ9nRkA8OKTpCvrfAeu41yOJzgvQico3HFbc/Cwy0C0Y5omAkolX0ANZJTFI2VPBwDMER1k6vU1RPqO0Gnbny6YoFOhEcyW0EfH0tSchoBrtvSVyDfpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796963375; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; 
	b=MC31jatjFbvnuSG8IQEZkunLzNpod/3z77evX4mLLVCDIQ7AxDt9oe1lOE4tWijdIdvMaoQdDztSZSsh4xGurFyNIA4I7W1nuS3jXo+H6u6W0qMj+EUECDioDMr7zI3wvqUT1efTHCvnThS2SmjzPdGRndshlzEDGOPyCiLAXNI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=GVazz3fkMm/xHn2Z8duY54hGg1/giAykU4Iw/UrpkVOW6FtquLX4PzON3E8VMD/zKS3nWTeWRkW199bDiLoa3tKMWrrvQepqvS/EPJf1CDHSglNpkh6JL9AT9ae3UTRZZjgOfD6VrSXkGy07s19UrLzo97Y3c25sSctwu7LkeUg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17969633725641017.2844883964166;
	Fri, 11 Dec 2026 05:29:32 +0100 (CET)
Date: Fri, 11 Dec 2026 06:29:30 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Brian Norris <briannorris@chromium.org>, Anand Moon <linux.amoon@gmail.com>, linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261211-re-sashiko-rockchip-hib-v2@iav.lv>
In-Reply-To: <sashiko-outbox-262559@kernel.org>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv> <sashiko-outbox-262559@kernel.org>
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

1 (other rails on restore): restore leaves vpcie12v/3v3/1v8 alone, as
resume always did in v1 and in mainline. Cycling them is what Anand's
diff did on suspend; on Kobol Helios64 that failed 2 of 2 resumes with a
gen1 training timeout, as the JMB585 got power back while PERST# was
still asserted. Not changed here.

2 (unbound endpoint in D0): mainline sends PME_Turn_Off unconditionally
and fails the same way. Making the L2 timeout non-fatal is a separate
change.

3 (chained INTx during restore): right, the restore teardown opens this
window. v3 will disable the parent interrupt before the teardown and
enable it after resume.
