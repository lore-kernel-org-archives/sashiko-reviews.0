Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374428;
	b=ebHiIFxgryFILuVdjbnEMJvMiArp4Ax4d3PbSKniVY8qqjl2WYjnf6TW/K19SB6TYYBt
	 Ffw5SOHx4jM7q0Bv282MjB9uxt5f70C5ffg1/LMOTNdISW7V/BSutiENDFXXjlqFFZ2og
	 2NPlzbrc8ITfYRlcW+fgMG3oghM7N6QMW+Jt4t68AsSAmloDeHav7FfwSJC+CIbKNl3Xz
	 7QFmA35Rw4eGcoAeWiUVRZIGMXaV0PCbQV4uCGdPIoxcyzAMtn7ObiKjMjkuad+g7SKEU
	 l4P5KetO9YY7qnkZdqzVHjPwn4/bU5E3EdBNknrGL+sEhAnFazwA00tAIEhbTLCSpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
	b=LDZ7nFMwSaWYbCdxW79M4i9csApKR2WrJlDqV/3bNdbRZ1xLKWJwSiXJ+F5f9zbxrZgh
	 RRoDJjASebsHrTOMXY0Rvpq7eKgTJWocUyKHqHzbYcvag9KikrqPbgSimrCTs+aVJtvHV
	 lzkkDZwhe4I3PtDwnZrVq2YIIE+5YB0+dkT0UKMYsYZ7jNLISeKjardpbjzWsS8Zlv3eZ
	 n4D2ovgpL6F0T/4cQwI6hgcLorNwTdRe4PMtXOozHOXs+dgN1iJfH0Kw8KRGl+r9rZCgi
	 /doPur6GYcJj7DBDVQLFBog/JcTRLBjYbLMmaRsb5VwCpvJAK0MplFbOuQ3AVqarXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucsxeikt;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEBF606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEBF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucsxeikt
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so796606f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374426; x=1797979226; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=Ucsxeikt4bVdJFF0h0E0jBtoMV6ihisRheOAJGVdT/mV8sBAFX+0N/BSH4wcKav02l
         8Dx+JsfTuaIPB1qjxtR+fEZMknplcstTq6JJ9nJH/2S1/2wWbApV3QsVXUpS3k6AqB7D
         pPS+imtCkgY/uc8fhDLBwxGAWGr4tvp7iR+mu5H+NFsRV356A0IlJXMkyPtwnOVOgJul
         8lzuSLi788tMus0AIFL/kq5IYaJKHvzoyOO/uHIC5t7jN4xlENFaEYtwdrljF5tHTMn4
         92gp4VltWvu8iYk/hmJJJHGflPs69+7QmV/ZuN5SZt19zMKagz9mXCQGbhMs5No69I04
         fQ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374426; x=1797979226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=nGcmZH8mNLHxE+4et4eSMqevf/D/j3R6d3sX9WWomezHQf93zKn/7TV8cJqaJVDhcV
         njL0m2hhLAh8BipTCVqtE9j8XrPbgrzVy/bdS+WtQNPw00V9QW+XW2UEUIqjkDpwR66b
         vX34Gtb7LUoMxUJ8VsJgG42CN9V5T6faim09j6cd6MTeDgdhJgaaWYlWSQMKGE2IKQDP
         qHLJ1aMCGZCazhFh23k2tH46p1KTNkPnou8Z3Iz9ceocDPYkeHZFK+cEv7B63Qz51sNX
         66UtPCvQAg1zJaQCtp7ZbAvLR/BKytxxgPlZZFqSywV/ye77UbT8e4E8U2fKpi0Umuf4
         4vsg==
X-Gm-Message-State: AB4q+uH77rB4wN+5llt+FDb1iQpAyxJ0sdj6cZwLwJHqnLWZlI9EDgQP
	rFfqPo2TCNVxvF67UylPM1Ilfdcbgz6ihgpwxJeEsbSoSTOBnxs2AtmYPa8aVIjY
X-Gm-Gg: AZFdTZdxHx4QAzTwH3VdRW4mSPY9QT/vareyCv009dBHqpj5Gb/J1Iu3SZE+NjFvcXS
	ZxUNihXVn7i16KH9m/wqCelYUpP2NFihUlHvMq6ebhuimBGezjnKbefhrWnhgqulF+uogHJ5IMD
	g45pBZDzs87o6rYnxCoUw+vuUY0S89ijqrJOmJl49QiZThZtBLzmrvpjdNMiK0ep56lDmTS7O0H
	JdVCshi6c84+ArSe+4gYsuGuwE+EkLGE1A9oxAQMItkPaqiJqn76JNpb1Y5IM98vnTxKs+6hWc1
	NoEbVuSOLlI/6ELvBG4v6H0hgB8Rp2SPeI1p6PC4G0FyjsQ1zkUMKaGHmyZYbmJXsPf8XbeZz0N
	Sc/K+IndG6gENACMQ4g+rcggP0pVLhX39jtWSA79JJrstA6HR3zWQbk5YwfBq5hgQ58gm8KrEuA
	2LfallRkVb6HNQ+7vUMK+wY6CkGLDaaGAOv2w/L9GtNhFb7R/xrzsooPOP2f76gxWlf4HbOYBaI
	MSlkE6LBQDOblBC5oac8n43nRA5EwgshTMOKT2ylUCGpWrZt7phXfajN97EiAzerlPm7OgJh5pa
	8eKa/d+Acg2e+MVXn5dtMs5wqA==
X-Received: by 2002:a05:6000:40c8:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4ea5cfa0fd1mr1399107f8f.57.1797374426231;
        Tue, 15 Dec 2026 14:40:26 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm1545027f8f.29.2026.12.15.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 19/25] wifi: brcmax: add RX calibrations and noise measurement
Date: Tue, 15 Dec 2026 23:40:23 +0100
Message-ID: <20261215224023.182441-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266747@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-20-wafgo01@gmail.com> <sashiko-outbox-266747@kernel.org>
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

- brcmax_c2c_dac() always runs TX2RX and restores the AFE override on
  the error path, brcmax_c2c_setup() clears it on error too.
- noise: INT_MIN is the "no result" marker inside, so -101 dBm is a
  normal reading now.
- brcmax_rxiqcal() is dropped from v2 (it had no caller outside debug
  code), so the two iqcal points are gone. The tone code that is left
  is in tone.c.
- brcmax_dccal() stops after an rx_part() error, before the pulses.
- brcmax_dcoe_done() masks DCOE_ST(c, 2) with 0xf.
- The RFSeq and tone polls use read_poll_timeout(), they run under a
  mutex.
- div_u64() on the 64 bit sum in brcmax_rx_iq_est().
- D11_MACCOMMAND is written with read-modify-write.

Not changed:

- RADIO_TIA_DC2 bit 12 on slice 0: the vendor driver clears it after
  the DCOE cal on both slices too (it sets it only on 5 GHz). The end
  value 0xc00 is the same as stock on both slices.
- noise and rssi files (late completion after a timeout, bx->lock held
  up to 1 s): debugfs only, it happens only when somebody reads them.
- Plain read of bx->intmask: only the GP0 path and irq_off change it,
  aligned u32.

Wadim
