Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457206;
	b=jtiqDoBVcjyh1RM6qYKHrxFwt/HeSKBO5D4ghHx5C/e7AQjYrXm+t79SqO47KWi3efWD
	 GDXFR0/xToXi5/EcSf6BZbi+lDGIzjj/2UvfOKhUE0e97MOUTcLme1GAmsX0EPxk+pqWS
	 JqC5GdcDmgDf3eiVl3gYNBxsmUsG+3AuxGITjYq1PcdAQQEGaWTOM+yq2Ra50h0QqqJLm
	 /haKU2AtWCRMQri28PIlM7MulJFjxw44v6v9N5dimXVb2gjGRgbiPeHFDa8fYH/0saIGA
	 gMycTrz4/RmnkOY9VyZ8mLx8JqBbThEqI+DuWqIildDvTT4KKBo0hIynw+HBWrSgqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
	b=fyYxiBUbpW6rpC0oAf76vb1gYxiEKK+CczdhaUgWKjZ/mgV2cQJ5ioq38+HIqHn6vwXT
	 wxLIlyN3JRprN3ww+ko7AY5Vw3NA8X7U6mEc9geDDbPpCNWdr6Qr905/hKRDqpHVLIUNs
	 xGHrTC/9vo5lxbHQIxPOMRkaKzZ/bOaPjhJlVseIyxALx+a+7PK+eRLpR4u/A05XGCecJ
	 qBoJ0ZFe3uF33mj/tbWKVh+l1D6pfk91u5VhJmArRvQh9Gux/Nq5c14WuBFkCFyWv/tA+
	 JdW6G2bIAFpi7D+EJnH6RvwvMLN4x3oWP6yNe0avSfbPPu78qlLS6G/2CT00KGh8t6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnpjBDN+;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AA5606A33F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 21:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AA5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnpjBDN+
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so21535266b.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 13:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457204; x=1798062004; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
        b=pnpjBDN+ahytE2Q2gRCQqBb5p3uwJJSKgen4q1gi2vTX76tv5s5HL8jRwa+3A5qWeM
         y87a7Vhv0AV4PlN9myabr3NlUTne6Fc6cKFo9vE3I84NTwe/n6ZCwC8XIgFAAFVmcOL7
         w+kFkT7y8MfbyDclU2or8Mqmcf50Z5tHSDRIWfmOipm/zFEJ6Svw/UrcmDR0OA5/TKTQ
         hkTcSI7ky41sP3etep5J1ufuGyRxiKh77FXE8LbUEoiM7obJtBJUKTGXm0w8pnImdTPP
         rop/4svnc0AbfqYAH9WddM42ikk96PlJkFNDDBl4Le9qLUQsh9ZephwM0FJr0d3I8/3M
         ZkXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457204; x=1798062004;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
        b=QCo31j3h2xwjki55smobpv67d2ddDbF2C2FQNbBU2O3cnYPb4BeclbO1ccFZg58L1k
         pClSZycWuybuxkgcDjSwzba0uY/CxQvF08iZeeoDsXfK2PxnMguZcLc/RLOOfsx+IwNR
         nMbxCv/PKvyFbBQj6yEiTaBhFMc3P7ylbmy+i9crMfeeoIEbunz6UEoy8ieIvubsZHpF
         pOBTcf9zFeCcbTfIeZngnxx4M32p/z5715u+F5LC34V87Ys1mC2fghepvt76qZPG92It
         HGhsUcdglH1IEL+iccS1XEcq1zfkeMAJ8S/w+fUAqQKrvlLrb80kjJ+aUx/JRTP4Im/P
         jqug==
X-Gm-Message-State: AB4q+uFt59TrWWjd2h5tty48/jWAjOSbkw0PFUy5HNR4i+si2aq0Eh+2
	PgGDZzHHAygQ2y0dy7ttMXtjhBX0Sj/xLXUv9e/2VIMXbvzRNAZZPIrE
X-Gm-Gg: AZFdTZfWGX8okq4owUFQKIkSvNpurb4BvsSmNQzkyBLXnyszyo5zPfnuf06bgGxGDKn
	O3cD50raxqtcwqxxrQCTI60NErG5X/rN1BRGAUPBrGxoCDnxKfUSKnDI1TVz8x3FVVuSj7mpf4/
	IQoKYFVOHMJ6FcEtZQrbbtA9KSw4nlxG9CyzHCTKrhTRhTEcUY7WmNnlfqbWeBROkP0LEgpRAlW
	XuL2VumqlOTBA9ERWaG3Enn1KoAXE5WXwrS8ypQ3lIAU2qUNZ8Z6KiEtWJY42J5cXn9syXUPLll
	GNb8MSL7da98bnisGfEfeH9WzOWro4bDgTApNVRXHm9peNHmu8CPNZ3BU5wPEVIr+XVz0G9G1dO
	sLYAq5HJvFwl/rWAj2BucJfLJd4jei/d+xq/8SxfyuuqX7wi0Px9M1F+T4NNHKt6N/3ZI48kJen
	+K9IG+1Cd+1yGH++3pb7N/CEJuX/v6hRIeqlwbgKD3N3mJX+oB9p3I00eJBjbCRi7qeFblcAOEP
	AwJlT69cFjyVL8VLjD1PSwcVsQorp3qmGcwtQiV1mf7XBU2b0Zh9khL7OoH/5XjloHsB1vsZ2iQ
	9k/oglzduL6TEivmhHpva7owiTXHdk8keKIsPmHDWSEwSTJQ4y2CP9TO16PUMKvzMRp8
X-Received: by 2002:a17:907:86a5:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c569fba06f9mr2241166b.13.1797457204283;
        Wed, 16 Dec 2026 13:40:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm113915566b.48.2026.12.16.13.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:03 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH net-next v4 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:03 +0100
Message-ID: <20261216214003.273100-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179744672143.3136.16042228815257545875@kernel.org>
References: <20261213104515.2030408-1-wafgo01@gmail.com> <20261213104515.2030408-3-wafgo01@gmail.com> <179744672143.3136.16042228815257545875@kernel.org>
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

Thanks for the review. Fixed in v5 unless noted below (same points as
the sashiko-bot review of 2026-12-14):

- [High] .shutdown: added, it closes the netdev, so the DMA is stopped.
  Tested with reboot while the interfaces are up.
- [Medium] open leaks the new rings: the DMA is stopped now before the
  rings are allocated.
- [Medium] leaked TX skbs pin the sockets: skb_orphan() them before the
  rings are leaked.
- [Medium] RDMA_PKTBUF_SIZE: on this SoC the register reads as 0 and
  ignores writes (checked with devmem), so I can not program it, and
  the "reset value" comment was wrong. The bound is UMAC_MAX_FRAME_LEN,
  which follows the MTU, and max_mtu keeps RSB, pad and frame inside
  the 2048 byte buffer. Frames that hit the limit are truncated by
  UniMAC, not split.
- [Medium] IP header at 2 mod 4: RBUF_4B_ALGN is bit 2 here (the RSB
  mode field is only bits 1:0). Enabled, the RX path skips the 2 byte
  pad. Tested with TCP/ICMP.
- [Medium] relaxed read-backs: now readl().
- [Low] EEE/PM bits: no longer set.
- [Low] RXCHK_SKIP_FCS: no longer set, UniMAC strips the FCS.

pw-bot: cr
