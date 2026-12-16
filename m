Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448641;
	b=1AoXw54Db69LfdafSPYPzvPMCV93auYHCnoQliu58Zb2ivazPJAvhCnTthJlOWd+lNR1
	 vecF4NwxJlkDeGH75N+V993eeub0JKVDydsalCQT2POGWntrYYQvTUBXydww7NTJasRNH
	 rJ393U4vVG4nkUifLS4uqMjoPDSEQd9R5STZ18Q1UMgrxsB9GpsGja2Sl03cNThVTJ6jE
	 D81/GLP1AnzRaJg+Rc1Fr00/JCA3GWpsaY1Hw3CHsfRJkvmaNE0yaljl/9PWUBQraSCbY
	 jRSuTLRqHdLhiyyrDxlMhD/g3P/L02+5u4aQsORENyVmzKPZcicFHyzs4NlAVH9nP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448641;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bm6KtNuS/3Z4SLhCUejQGtlYF9Q8S8LqIyuKNK07Acg=;
	b=IOZYiNoEp1TxFGIxId7yzSB3j3RgPTPkNJbmI0GkWHf2WTOMt0RoaJB6R6u8XYFPkC1v
	 IZ93rBKxTzSI2tH3urWOBnTl/UYWPMBlRioFtqUQ5raqbDWjNnQKc7tuVgauq4upRKxUI
	 gKx2gIhVM+NZLHz4zqoFlht0aojlGvKfypxlMdiCOiJkTYyS3t2HYKJa+O3V+LlcmgrFJ
	 6nychBGobn5jcREmzamIoRj022CRMzD6PIEXBB0xqe+Di2qcZ7UN+b1QMju3idvp+Qq+8
	 V7kSS/oFWldGZhKqrSCOSREQNFS0Sn4rZWITmQt6oRrOwg+yEztP4tAT3QDF7yq3oQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FE3606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 19:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id A442410F68;
	Wed, 16 Dec 2026 20:17:18 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 8DAF2603E03F; Wed, 16 Dec 2026 20:17:18 +0100 (CET)
Date: Wed, 16 Dec 2026 20:17:18 +0100
From: Lukas Wunner <lukas@wunner.de>
To: sashiko-reviews@lists.linux.dev
Cc: Priyank Rathod <rathodpriyank@google.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI/DPC: Avoid NULL pointer dereference if Root Port
 has no subordinate bus
Message-ID: <ayLjvi9WbHka_9Zp@wunner.de>
References: <20261216182630.3258667-2-rathodpriyank@google.com>
 <sashiko-outbox-273650@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-273650@kernel.org>

On Wed, Dec 16, 2026 at 06:34:44PM +0000, sashiko-bot@kernel.org wrote:
> > +++ b/drivers/pci/pcie/dpc.c
> > @@ -205,7 +205,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
> >  				first_error == i ? " (First)" : "");
> >  	}
> >  
> > -	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
> > +	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
> > +	    !pdev->subordinate)
> >  		goto clear_status;
> >  	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
> >  			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
> 
> [Severity: Low]
> Does jumping to clear_status here also skip logging
> PCI_EXP_DPC_RP_PIO_IMPSPEC_LOG when pdev->subordinate is NULL?
> 
> When pdev->dpc_rp_log_size >= PCIE_STD_NUM_TLP_HEADERLOG + 1, the ImpSpec
> log register is read after the TLP log without using pdev->subordinate or
> flit_mode.  Jumping straight to clear_status drops that diagnostic before
> PCI_EXP_DPC_RP_PIO_STATUS is cleared.

Looks like a valid observation.

Thanks,

Lukas
