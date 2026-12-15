Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374438;
	b=4kpPAwXn3CxugaMvsPgrR2xnsStlPLS69Ho6TbmQf50YX9OPVfXAK8AhfoAgfLzuQ8U5
	 IYQARUDkkyYHLrpGNwSwhFxvVhMXTQqz6w1ih25XwooI42XIaACtgZBVYZ6DGdMgaidkd
	 vyYkaxoAiO35AflESgdLrDyZr6/9i683ZwmC1/Ze65/oSZnEAdvo2MdLNL3QCeRkU6jPb
	 wm4/kDuQi7VeNBCUu2JbPzttdwPc7xbgjHE4hnUh9sW7lHsYEN9pdtFcvYTZAyqaJWlLf
	 /zcH2gobSR26HmPrrgBdtVWMPAK9iucUu9NgAkIMNSnjID+ZfFSiVqBN/6p6aE1HNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
	b=du7BZ+x661mUwc0PPJOsFFGVGnsZVkg470NolzvNOiq+DyN/2MHAvlynS/C1uM++1jFf
	 +DM47shwPBMEjOpu9p3ccdguadsG5Gs8YfCEMA29WB5nNnqAaEsF7elbyXKLY+66Fu6An
	 xe567zRSoxKHoOKFLLtkBQykS9EzdcdYefv3eEm4PlD3BpiMKhiL1QRdXswsoilkxIMiD
	 /NYyCfYDzvxE6YHKaNoNXg3Tn0SOC74310vljssrIZkqN8Wg0DcWCx8errscHjyRe9T7E
	 eFpUmgSBwSVByRbaPGPUkYR0xrDIED+68TS9p2UV5q06Q4h05owmJwBOVcIKGlumIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8DDnktX;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E232E606A338
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E232E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8DDnktX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso952534f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374432; x=1797979232; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=T8DDnktX0s7hQL3KbD0uNzWzg9sLyLGkltzE0i+eTX1P6J26e+deyZrsC61ziO/0Qe
         ma/I/+AGfPjzLRPzJ46LEUPCTBEulKtTdMfnCO9Y3jo7lOcIHbFsq+uUj+lc4z4EO6Zc
         twSBQYrd9iEDYSsW36wZm2SlDO9Vv3C4h8TGTX0QHxAUAh16FnrQL8KC9v7gVRrNW8i2
         hqnRWD9lWq92Lg9DedtYbL/kK33NXx20vyLClNSWIUyVXhx9K596KvrHzpJSoSZ6irRy
         hORQMvPnh+ikaGaZsbUEtXRy344umQkwXy8MnWZ8Bn++SDfnl/ztdP+lqUKFLf0fDfZ7
         qX+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374432; x=1797979232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=1nV0ycECByDDjDg/IOIgV/2W4Qaod0g/d6y7W6qtFa//ubh6OSpq68HoQDcQN/yhJI
         cK0zZudw3a6jKuUcTEXMgdRtDK9yFAkRAD4N3p9OpNIqEk+A2NAArRqRt+4JayB1HeuV
         g1QKmZ4YRfSXnTvyTn0ObJf4MKmbmWUFJZY/Dga+VGnH9rdo06OoOwHxcONz43SrAdC6
         WE425tQVBLBYzAVeL462Lt+aOL2MBp9/SB+fiYvL4A4hzWGV3ZXa9bmdzvpIRoB4B5y0
         7Ew/gETMVj8WgTBGbJ4GSyXWu9uke/AFu9UKhBuhgi9/mJWW29/0kn4LHXB0aIHNvOvq
         ZehQ==
X-Gm-Message-State: AB4q+uG6+AvKRbqxsEvxSABibLIw2pz3hckUGv5TMc2oxny1J9aFFPU4
	ALR/vd9m9N8vJvqZAQ43AlJeNBM64ApysWLOgF8PvMsZFjlZicc8awKBtCQLs2Td
X-Gm-Gg: AZFdTZcffJirc0vOKdqOR6Dax8dFaTQIvWsefzQGmaYXx0x7ox4wD2Ni47d8JqVjt0o
	Y3guSpUrfB4zm9bluEo2YwkMBReR57JATptWKPfxLSTlBRIUQT8PAsox0iyHyocL4O0qHvnm3Ik
	/+7BHdmcimPmPPyJXsyT1dFWODqzWhIKjgAzXwXS7TyE086DBOlz+pfAONTIXJbbEEdN7C07FWs
	vSJ6GYQs3JqxYope5B0EIRY6x+YhbFbn+AjgelW2cT8KK5lWpTrmVEVfJUycyoCsKCY5hMJlud3
	GO1uOT2BUei1nuQef/AZ//rn2hxfbV0O1kuDDE+473SpIAF1LV3nUuJWKbpfmN3ZfS8TQeUzPjy
	01MRkN4jPLPtW8cRwZfK84tb2XHAN0GLBc6yKUn3+5P93Phw2eW+OJoXkurcWeyxRC0abLnrBs4
	64q+kRvUFUJQlcf2gdA6UDamRNSsnMRJ4P8Cat0xX0mtmlgI3e2VTOFELTUKwc0UTS4M55CwaO5
	+N421t6H4RhMfOJ8JKOAxduGLDiBAu5tM6ikPr8HVqj6okwhasLVUYeCRNtsED0/0E4upny8rL9
	3B3LozWdOZR3BTAAFPJlg6kV6HUfZmSvD2eQnMZazqnOPv0=
X-Received: by 2002:a5d:694e:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ea7de5ffd0mr488496f8f.49.1797374432526;
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c756sm1345673f8f.25.2026.12.15.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 21/25] wifi: brcmax: add DMA, buffer memory and RX status ring
Date: Tue, 15 Dec 2026 23:40:31 +0100
Message-ID: <20261215224031.182527-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266750@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-22-wafgo01@gmail.com> <sashiko-outbox-266750@kernel.org>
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

Thanks, fixed in v2:

- A buffer whose status stays at len 0 is dropped after 100 polls in a
  row and counted as RX error, NAPI does not poll forever.
- NAPI mask race: same fix as in patch 17.
- brcmax_sts_skip() is gone. A dropped frame keeps its PHY status, so
  the later MPDUs of the same A-MPDU keep their signal.
- The unused BMC_CMD_TYPE_* defines are removed.
- The dma.c and bmc.c header comments are fixed.
- BMC descriptor of the second template area: the value is 0x3000 |
  0x54, as before, now written as a constant.

Not changed:

- SWIOTLB: this SoC has no swiotlb, and the CPU does not write the
  buffer before the sync.
- 2 KiB RX buffers: I do not announce A-MSDU in A-MPDU. Bigger buffers
  or RX over several descriptors come later.
- Full buffer sync, wmb() and rcvptr write per poll, STS reads: later,
  after I measured it.
- STS stamp: invalid entries already clear their sequence, the u32
  stamp wraps only after 2^32 entries.

Wadim
