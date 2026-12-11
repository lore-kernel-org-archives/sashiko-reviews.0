Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026527;
	b=jj9vm7tG61+fNxCp9nYgxlnsblt/xl3dBXXv90ya+7Dua7Me7zXwM1Nc3p93vsEXxf5X
	 MDDxoS14udcQu4yv10E7SRznhGsBWF4s/ezS2AFpcSusAiU2hgq4zen4gXfHvF1MxQE1q
	 cEJ3YguboEF1vdi/82X5M/1pIDGk9xJ4qz1YZ+0jsec1v2Bp/BK8BP3sIm17Zf0VaNcf9
	 3TDVv0tqiYpJNEpfOy14FNWKK4CrNatiRRaVnkKhAooELtLCxhx8bW/B2ntG6z9leYJaA
	 JntqUgax0Iljzo5eGj4MriyP4rVxoi+7PbA/am3o2AehhTqL87CTSu5xsLhtTgMBY1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026527;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=;
	b=GgwE86TP1W/LZ1/vMkUIcBfnEWIOVIGZshaNM+95gTGTp2qA/6X7T4k2CH3eU0+1rYll
	 0rtrZg75DUD4RXSqxSQ5jnzw7xo+yRa6+SRCiRBOb1Ywvo6K3jHPJvHFHHCYwHIBuddbP
	 DCAo8aAClM6qe4QPtdRqQI6CXN3zHkNHjyDgQL86jPH1PH929esEbFswcMXJe1WVumRuH
	 2gBZS4U0il/U0qtMd+xar+qJHzWy6yg5jSErMuY7k6ApTAsL7FL2R2ZPInGNMLy+5x6Jr
	 ffGH5CuFAq0uQrIJxMniG7eT62jYTSPxQPtD+sidPUSCywB7K3XfoIQdSvPtDPpQDHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="gEro2H/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBA6606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=gEro2H/f
ARC-Seal: i=1; a=rsa-sha256; t=1797026522; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Gi/+p0w4YgP0c+RUMgKgLaJjPJlq2t6iHYEjj7jIIovvqYpVmw37ugnBxxDDum0nZUJsMu4G/jRD4ZW1m9cbm+Zd6lMAQC3eVgURxwE+fqFjPT8EX29pAHsNzJrtoXHMqIxrtCDOhUAxRMfy2HQYT2sTn4zZrUFz2anTmBwInnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797026522; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; 
	b=QQ7EOYyNAiNfaNbpoGrqdd1QbykVBZR0AAnDF6jfLHXxOLtCHB8ie81foO4YLp3GexnWzCOtQYG6A3oHLGMkYxmSghMzhltqgfOAzGAJrX63lEH0Z6xtBCpilldpfJqarEyTvEvgvmWCR4RB01rBIuDeYe7vPaa9LAvJtS2YyZo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=gEro2H/fUv6gfNCqetszqTicATeTJtVYwGIsQTz2xiVvPFmYJUWPC8D+EAlnWrtHlUBLAbDkXoimkjAJc4dGUZy0LyiUQOZWUnCQG83E4PlJYhaVZQQQREXUBsHAC2synV08ZlbLsEtQVg1fyNHZyTwcjaybqUH9LUA7ImUzh1M=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797026518010657.0078253553837;
	Fri, 11 Dec 2026 23:01:58 +0100 (CET)
Date: Sat, 12 Dec 2026 00:01:56 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261211-re-sashiko-meson-pm-v2@iav.lv>
In-Reply-To: <sashiko-outbox-264487@kernel.org>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <sashiko-outbox-264487@kernel.org>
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

Thanks. The broken_l1ss_resume, freeze_noirq with force and the
readback after the bit 12 pulse are real; fixed in v3, which will also
use dev->pm_domain.

The shared PHY reset on resume is real for a dual-port AXG (S400). I
have no AXG board; I'll look at keeping that reset out of the resume
path.

The double deinit after a failed resume is in dw_pcie_host_deinit(),
common to DWC drivers; not addressed in this series.
