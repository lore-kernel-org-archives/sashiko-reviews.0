Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227713;
	b=zIxrKucuaoULrcirauGXAVyQyIO+nED0qgtz/WjOvtZ9ijYa82yuoY+JDGmg3bD/nkzp
	 h2DEwjP8MoJII03is53fKHXx/l2vf4Ox1a8qJyPgEsKN6KpZpUang+rcf2bus49UscvmX
	 9sxK9UbZMotxsokp1egUAS6BmDIDHBkCJAbnQn4Bvw6T35plxtwgRXCWxV2Tyo0KTmIoL
	 pOGw6No0peQXhKG7LxHOwkJx+NEZrw4lWmbYFtZXpgUFO0MOLZZ2Vf/ecwqaialR6qale
	 y0/p2ACpfFU1ZO5FWZou6rjpVSRbDLU/SiSx5u1thgZGc74DEpIrBm0u30uFmu5KClg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
	b=qOhNEM03ZQyT7Wgz1inHnITkw7opgA5/VE57OvssiXB3SfTOEIPb/Xe9whfWClWOwDl5
	 S3/xff1cPS4YyM5BHi9NJYNgMhNYPHL7QdEC5whifXUlrKT89iLdrCI10NmWpz80oBZKK
	 AvKMr/nTaDOXlMfLTGMqNb3I2MNWNNxLxTxatqQCdwT/AfCG3GsDAbB3XIByGhXftcjie
	 //qanofLYXunp9MlR2mpaVBKQCDIzThb2GefilrxytzxlPvrdFwCUiJ9jN419+qj3JdHi
	 HY6MRpNFm4IqvM8UGKhpc4IWtIO12ZfmBwovIoK0fOWnast8RLkY+ihgDu/9jNFzgGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmB5YHtW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F58D606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 16:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F58D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmB5YHtW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8469159f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 08:08:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227712; cv=none;
        d=google.com; s=arc-20260327;
        b=axGCE8TFDavsAeiYZ8zs0B8xC9mqRIwg4XAA2UpzDwdmdvWLixIA+erWZFiSJWi3Cb
         izZKRNSmuqPQf8jB4epVQQgiqjse8OntKeVOEmi/ghtrLv0UempTjavH+HEQW1iRtgt8
         xMa6T1SpFbIXPTbtV1ll/HKLHbi5xPoRC5z0V4irQr/YPon6MTvPiD21OvxkPxyPoToH
         SfzHxg7KrR+L7MCNdEsuUCx3Ud7cs/ZuBn6A7EQLXqFdlydw8xa4ahDd8FhV81mcvECH
         nZ3n6cZbsPiY0fxlT0VUAIrPcDIJ8EnER5a3FeCXImKn8pSLQototwzwq2QH27IRnd8N
         r7aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        fh=xZZS7BdmdzV32Nns7oPyv6Qu0SCWGydMrtDSc6gKJbQ=;
        b=q+6f3q1DDrrK2aPLf1OSZCicFCam8MT0qP6UAxEpxHRm8tWcM60J77VYee4Hy4pz13
         YadizroBOqAa8oXojOMLgv83c1UF52TFlB2w/zZMpLSSJAQlwpDoyR6t0ZSF6s4nukbN
         w/OS47khNmTZmSA4n/M27U2BEv2tJuQIJphvCbRVPCJEr61yXJxGFNy2qV1otaS96fxj
         YEBJM11spPq9N1g/VnEnIJJv50ax4sQyfcu+iji6gsk/BTqnXivickvnf5yguS+L5f6V
         gu3GhliVerkzycdo1iEOkDcUAdQgNnLFqCUgjoIOw6lduIefUHe9sztahIndpuiZajHm
         yUlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796227712; x=1796832512; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        b=DmB5YHtWVmfE63+L6YgiUHUdn7ZTRiUT8/uU0Ci810hIQm0SrGC7x2HJLzqEFBU3v2
         aCetX4X7k47F06+ugqJDjlGlsleJIW6MEqPsbyiSblyZ8b+A9nhwm2c1s6yhr9g7hsin
         u0hfdj610H4/gFsVz/wqAp6SEBty/lq/Kns4Sr/VL/nHJv8RVbmQgeRXIBulf5j/pe3b
         xgGzB+eMmso6brh7eGNqK4NOFtFncoRbhO2CdiATl+NiL9FPnZEoFauP4HXbvh1kNuRa
         NRL8vZnHtmMCTbwCUICfY6CJmGWzuW1c4GeDNZ8C1ms5ik1oG4o1OgaHXHrr2kagFSj+
         uTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227712; x=1796832512;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        b=QZlHfPmGoNdUIGnA8MN/zfsRNzpkFeRZZhd8hx6L6B7tKGh5k3u1mJn2wOLafZLQml
         /6c153V2uQa/AIp2hRrbRTFuBOUUOTydzRtUOzq1zvcixLOVPq0hS0CZBgolxlKs1k9R
         0CKFI90YmzbqmDE5oe82LxI0iLg3pi+psXycpkiPacQQiW/qai6E5YNcjlxvwVG63nT9
         6afJAOriYugivNbJzy/1AktrOiWT78jv/x3BZ4FUD3OsZEfGyS6tfL4f9rlfFT19vqQM
         vSqEroovCSXVvLglhIqgfYtqvH+TDduhI+dfyrQhW5n7tuNZ6qVwO/b2cNJpD3epsxai
         Pp7g==
X-Gm-Message-State: APuU4Z9mUfEE8S80w1IFUjvFTYENxl4I6mNhuAm/DcT43XVbzEpe5uhA
	faQ8vX307Nh1ksSAss1lQRC/8jcn/HtwgVJAtn7XiChfvyjeKp2VGad7rHj684ipcPYzViYOmWW
	1pk+KoKaQCtkEObYS7qlKg6lPi7ECPSHje7RZJZ/abA==
X-Gm-Gg: AZFdTZeyQfn6wUkD/g9CENRNQ7SyXEehf4A9SyFS61b5mqBRAYqK8HZY6PA2T8YrJBj
	e+uYgvss0LHxe76bukNFNVbUacTaFBedacM/YDR7pRp2kU3+jvwvH6epNcaQxrLwMnYUFnAFsyM
	BGsizYVxXCeFnnIYC6vZaV5xmiLfsFH7xnOLn09KvRHv6twAWndBHE3hCVCQaFEt8KoMZLIc0Dq
	YJc1/rAZBZmlKAkRrG2ywCG6vOFjH8S2emkT2hPrGpH5c2CuA4JDFE39Y1j1gQU9JuLfGhvvDbH
	PEei1TEwoZ58fXCuP3Y8idL3rnGyTHivg25ULjCQH+6IZ1HnQJQvHrnqjL4yZDjEiAKZcYemrtS
	y48m+aT2nDDYP65SkOsf2rEdGNmH/DPbPbP1XCah4W2P2Vbs0VG3/PGtfCHA=
X-Received: by 2002:a05:6000:2997:10b0:4a4:d03b:ef34 with SMTP id
 ffacd0b85a97d-4abb0e46a3bmr63361877f8f.17.1796227711749; Wed, 02 Dec 2026
 08:08:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202153345.165581-1-loreferro01@gmail.com> <sashiko-outbox-246151@kernel.org>
In-Reply-To: <sashiko-outbox-246151@kernel.org>
From: lorenzo ferrari <loreferro01@gmail.com>
Date: Wed, 2 Dec 2026 17:08:20 +0100
X-Gm-Features: Aa3M54pEnEll_h50dd4Mg7kNiihgvhvV-F-PSsuqUGvfQkintzRnn2zx4_WRVus
Message-ID: <CABA5Sf4Ur6gj35k-N3rs=uB0kay8O+yyXZBAqLNjktbsorVYNA@mail.gmail.com>
Subject: Re: [PATCH] usb: phy: Link consumers to the PHY device in the devm helpers
To: sashiko-reviews@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026, sashiko-bot@kernel.org wrote:
> - [High] usb: phy: self-deadlock on unbind or probe error via
>   usb_phy_link_consumer()

Confirmed. I reproduced it in QEMU with a consumer that registers its
own usb_phy_generic in probe() and unregisters it in remove(), as
mtk_musb_probe() and sunxi_musb_probe() do: unbinding the consumer now
hangs in device_links_unbind_consumers(), waiting for its own device
lock.

> - [High] usb: phy: broken managed link to phy_class device in
>   usb_phy_link_consumer()

Right as far as I can tell from the code: on Tegra the usb_phy device
is a generic PHY class device that is never bound through the driver
core, so the managed link starts DORMANT.

Greg, please drop this patch. A managed device link in the generic devm
helpers is not safe for consumers that own their PHY device. I will
rework the fix and send a v2.

Thanks,
Lorenzo
