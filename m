Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329676;
	b=FMYB3rRdxP6PI2oO9VNU0I/cx05+BeMxPeuQZ3Casa3K91ZOX6THHL7HyJH1BWWiGLOz
	 LWPdib82PWwQMkaDmK6qYnN4C5ekrle6ICQ0Ki+qtdIfFzX7ydXQiBwj+NU/BZ50Fhj9R
	 b2f/ziw88JhknVvCtghp3LOp7+Gx3kvy2Lt0SOYefd0VRmI9pObkqJBiRl/D+I1bWqSkn
	 oXh15ysfoP+juetWGUdmtJYT5v1KseylptOofATDahOD0JNxiCFD41b+uiFfNyVuBrs5x
	 Cy6stdCvDWjwdQUval0BAEb7hdb80SMF6Ov0L/X4pdnXzBnFXM9jWtHR6tqc6vO2f0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
	b=AnieXMXXZs2omDuF/+LbGpnx2k6ok0pt5dB4avf25JRqqrwxtsOF6eHoPURlVvmcGg5T
	 TkA84GuXkSAISatp3WodGRmhr/PHrJpUK0O+cLQfcubK2m5ucCsbHaOMXLQIHlmr8kwzB
	 GuhTho2VWomjDG1UIL7c0qfVg6Ng5s43bdoxRndIIbUmkthZXTNNdK8VUum4E6pOZUDC3
	 qr3mjqmmnxHnPI63s0nCDADzCTYqNRFgp5dKfuPZ5tFkS61icQQX0xx4RhJ9ovlVV8ItF
	 UvxIkxz0cpVMQhON2Wtv/7R44cnB0v4wdeTZPAKoBXVw0OXzEI9pq6r3Q2qQzNmc6IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBR8bvwH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4943D606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4943D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBR8bvwH
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so673194d50.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329675; cv=none;
        d=google.com; s=arc-20260327;
        b=j5p1/o1vRAwU1iti3kvhw6e4uam106Xex7EtPhXzNolfxxqph2dEhFpTLQTMQp3d9a
         tkQn5G44e4givc3SR4xzSVU5Wb0R/ft+FAc3ATRqnt8O4WAb5W9YLnb3u/z/A1g5EL92
         5WY2td62LyhQjDfE5gTNZRZf8AaLQfpK4FgyQL2Qp2eRrMRQmJiTPlcEhH6Cx6zUoPQh
         Dzvse0P7lMoqeJThi9x0SoCJ+58+RfDGrlSG4jNtuOAwM9Gn40fOV2rSehfI2TVSNFuS
         j5Ji1YYumO269yE2Pl0/J3jmrOz6PTaqbR8oQBuWqlUFhnwE6QyugkTjX22w1UIODw4e
         tkRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Ps8C44xCj0zcJuURUBOTttPVaO8hwXfB/slZHRR+883EDwBoQyTYtiIlpGR+arHHEs
         wr4ELUPeQZO9bapwr9m33WrT2X5yygkCxiwydZBC2ol/J2AD6GJw/cZYa+27j5aLjWk/
         lzIeX3Ny9X3El6kuGoh7bN1FjnY1i+MHhU7WQfgiVnVALVbuLVAz0JCQ8/rTVOhSPHnz
         Qh5DKgFxCshM7RrljlDaBWeOuObXP77YTn79H+stG4dNZG9kZxv7/KWS4vB5PnEmhvJo
         hVs0Lgayrns85bqDQTt9hbTiDsK2lV0YqkZhmDeEIWHcP/g+akkdVUIVpzK44JIdoSPA
         ddiA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329675; x=1797934475; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=oBR8bvwHGgEYLtuInxLtko+VsqTJ/sx0un8sK9Aiq9cqZk1/9o7HusVO/pDMeZhsEe
         NNcRkXDtCCOxRwzMs3PFeJ9lKiU7PIzIotncwHXb/wp3/nechjxyxBQYBRnIuI1gdO0P
         uJcP1EaCgJveyke8tkUuJTUyYnOSvMgizDxKTg566B+3vmflinhpPPSEwZ+HysdjcT74
         D0AjHc5bnEkm48wFE7MHKBVAwzqLQSGwm142jqwThetyws9bRtuFGIHbCd+e9fYNt1Ex
         P57d9W73hYS9KyUrqKNcaWhc4ACcWpjVTopOgjYNPbHuebpzBhx9SqNYsSNbf1aAzuF4
         Pw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329675; x=1797934475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=c+kK/ZksS4rknXQpc4OMIHfUkftzGLe8ITY/q8oqczXtWfpJOwhsrnAH4eKbVi0Syr
         P+YjbfcfuDc1OswqX06f2dodhjTi5kSunUMQ6BandiTh1xLaHtqsd8+ttMqTTVPLXpkH
         04JpIX9dp6QuzqZU7h5IL3XcqL+jSDiXB14NekQw1yMw48PYCft/Q/n6Yoc02c3vX890
         t4EagqqiwxkElB6H9hflHBzSowRS8Q1CrIkEyA3pc5jIwDqtANQRxJCV8C3MoDCipGl2
         nRSn3Pzus9U98FdRVltPASs54FPFNkV49G+sRcWMnkWAkCNfrZzLBeIQryDeOphE0FaP
         M45Q==
X-Gm-Message-State: AB4q+uHpa85o2M7p+HWrWTUdI4ItqIyqQN11L8/B+AHMRBrzf7zLNUTR
	jUOoH974WBZLrwglpy5nHCFrAQELBpjdcVIZECdkybYGlKtJhGeZ10RFqu/Ydh2Tahi2VNyeM+Z
	9rJq94ZXmva/TTFu+CezYcdActh3byEZXfrlB
X-Gm-Gg: AZFdTZe2GkPVOJQf71M1bEodoKZsCR5KDFUAwPs0mMhbf127FnItkzjAfXmeNBMb85E
	M6YN7p9N5htplnuCKAPkZx4p+e918vdpOANCA2PeFPZ5z1GTKIXkWLUHDlU9NPiloDIRwONgoXi
	J6gCLThyw+PwHDlBgWqkAYQDAz4EbzBYC8S7SIHdHwhF6YGhJd4Kvqt2mAaZJDWXSW4jZoywF/K
	AtNrzDwTHyzI806fpC9Ogbo/G1IgWh6rD/lgSkZCLArtizKNRrYoPwroI9yJgXYJsUsdO17ssN+
	4MoaCzm0c8q2HKI9tsI6w2bndVv7RLj2kGiVYTI10hshLueoP15dg/+2sEg9FGIRGzC96sBh6w1
	3gimHyvVefgU986n/TobCEaAK3CGQRwPa6Jdo6hIZWRYtzZUrAsZDQM+CRJnv6tsWNLcWxlGcxt
	gn5oWdnuFg19ahv0kztr42phcX3gbjWzDkigvB3FwKwrc32rf+v1eyzGxA5z1gOcTOElSAD3hrb
	Kj4qJ/QpbZa95xGHFJmMIH+5U0SoGfgDSjtwzSFNYHKwWe2W+2pzLQJ63d02Igl
X-Received: by 2002:a05:690e:480b:b0:67d:b096:d45 with SMTP id
 956f58d0204a3-68067e2b6b1mr1755826d50.48.1797329675369; Tue, 15 Dec 2026
 02:14:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:09 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 04:14:08 -0600
In-Reply-To: <sashiko-outbox-267503@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com> <sashiko-outbox-267503@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:34 -0800
X-Gm-Features: Aa3M54rtbHovL2Tn3SMvC2j_28yRXm1XWnCsYVhrdcYtQTVyZ5YQvbxrlmIy2R0
Message-ID: <CAKb52UQ4ShS9fgnxFhYNzdWeJbzUQuFdX7-ShOerc1yUpkpW_Q@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/6] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Is checking mac->hwlro_ip_cnt on only the single net_device sufficient
> on dual-GMAC HW LRO SoCs?

Thanks. A per-MAC rule count cannot tell us whether the shared HW
LRO rings still hold aggregates, including ones for another MAC.
Forcing RXCSUM on also makes the requested and active features
diverge.

I dropped the generic change for the next revision. MT7620 has no
HW LRO. Only on MT7620, the RX path checks the receiving device's
RXCSUM setting and the IP and L4 error bits in RXD4. Bit 23 alone
was also set on bad UDP packets on my WE826-T2. The GDM1 checker
follows RXCSUM on feature changes and on reopen.

The existing descriptor test and LRO rule handling stay in place
on other SoCs. I have no dual-MAC HW LRO test results.

Thanks,
Gleb
