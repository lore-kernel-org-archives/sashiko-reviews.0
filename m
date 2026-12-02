Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211485;
	b=XsVk5yi7TWHIfQLF5SB1jWuoJUzyCeW1cY37Jaf5p3D78wM/ce+LSYr5CimGlZ19bcO+
	 5gxET1LSN2VdQj0XZRv7JeZV7PEZ/IIbXYx7661dQtj6LO4h8/g2fzh43Lfsju7UmE53e
	 P72nZ7lqyV4JihOvyesZ4DQjH7I/bX3A1RyUWppi/RStbjRYTFZ9pmFgKnDWN5SBWCNbz
	 jP/PgHmADdJmvq/R3XpMkSqy9p22gFETeyeD6feldPf++PT3G3LJ//jHweY+QLX2dFigh
	 bpVRuf06XQ52ELQ84GRddt1cmjnenT9a3qKfsfwP5biAxZyOhbg3P8NdCnYlKCsCi9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
	b=p0eW9cegY92JO4I6xc+aZJkxKZ+HhXodIKiiArVTCi9poULNMayFAUpIk01kCVdmGJ2g
	 wGUeXUikBkC2mWbFlzSJmapKvCNArVQswoMG7/oU3WTxlHTJKstkRhgD79sRlH0T5/1JG
	 zW3WQRQPhC0//uXXxePBnc91rL+NGeAgveh7JnYJiPbDRGXVzeFWeYWKGz0Ndy2SHJWUG
	 FRz8bQjLpb7mYccsE/dEnSBDFMdCyOp/nv41dRgsm3w/opNHRdeAAd55by3+c1kdwiKCK
	 Fg2c+YjmcfCh6GatN+ubGIMfJENY7FxDgvxUTK573MOfqlBi+AyimLHeaMxc5TAhW3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io5hWwG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4E4606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 11:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io5hWwG6
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db6d4054eso14284181d50.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 03:38:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211484; cv=none;
        d=google.com; s=arc-20260327;
        b=Sb5VwPYWfpRBFh6/6JBg48GjxtNSOYAjl9LcQf+SDqmezbik6mRstcqvZ4RHaXRvwT
         je87Tz6d5A3k2ZLJ+pOOL2FRze3ZjK0toBqdatqhOQ4mK7Q2LatJ+HbhEnj4wM4TvT9y
         dPy70gvqhW/E/hR4WNoVe6hroARKuNPghtYTSyAWV+IlQiFyZLzPWLeugGanfifQaY4d
         4n/EYNt8//52ZFuM5YW9A6rnPcmPBOWhSujAQsGzIWP7IgE6rWWRNmmAQk4eSSsiOOJY
         9dYiw2d9m4Ee9XFmgKTk+YQGteocyLEWmzvWMNephYYenQUeaGA8dCECHefRhBL1vOqM
         avvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=QV3dqR+lMV4hfEGhpehNdvIF3BByRita11EI8zJNIfmV6bDf9GihNl0cPAyaoILAcc
         YGzBSa+7kEUEgsnYwga6jrWBkT5qR9GBz5F+yljorP7BWOQjw/3idD7rz1YcvJfxjn2+
         sR1UqNjpBDmu0NW9lH9qVqGhheAbwCKFunG1erj/5OYSe+cDp5VOzZ/txC4nvRi6M349
         /cAa5aBVeoj09dnyYyJdw4B5zctWhBvjicgsLNxxRAcij4YQSUQbWC/VLSYHzy6ehRHF
         kYQEIyBa3+Mo4gx0ik432pz3lpo7QZf1yOtjT2YSjqSL6uudGISBaSMfZAAKBK3i7Xcp
         QxVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211484; x=1796816284; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        b=io5hWwG6ccHicJ57INog2dD91T6wBLFLqxMGATuKnFespDCOYCgb1vLjiQ0LKkFnFp
         Zq2eB9kT4rY2E8l+NTOuKzaO7Vzedn0fFIDalhjwMU5Jt34I3ERfNB30jfsiWLTYt5HE
         cPUe7xQmhPJvJ3Zc21+rhXW8+rFvTyFjLEZRvEUAKXglVTseYBg62YN1tuLyEfNKaxqF
         nAgcRcYNKAsGtEcSAhdpcgLicHO6X4rrYOb+y86jIsISxq8E93Kad5lAXAZO3UYXXVD6
         HplaXIJ1N2EU4l/8bXyNk7onZfVph/+/8bmtAH0Dxw1qqI8AvYO024j8ihKDgwmxhsQk
         0cPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211484; x=1796816284;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        b=FF9iZZTUN4UaUS0QuK+unfPUrZfB6VDM1oPEtQDQtjucYpw8otZndmbF/fCUxHN0Yw
         duU5zR4Dt7vhHa4PXnbnN8uFUFC0VWbG/NXCa5B3HkKfJwLnywmaQOsEg9xXmBvrbpgw
         vYmXsKOjnVSFI2tP0XN3/BpRxMCGakYU0mRiqtd0zWcRKaDHOPuiDroBAawTXhHs+Zsc
         kGbRi98JLepAVSe9pae1QA53wuAEgDAF5x0go3U9sDLPNQjRP1gJmxqoC3En/Kg2wNHV
         0pLuzOFwVxL9C9kKd+/SLbtNOELStvQhgp8bj0akBYJIPj9mHzMH8uIBKWUbAq7m/2My
         HdJw==
X-Gm-Message-State: APuU4Z80GNlAMWqviLOMhUEiCGePtEp0/F9wCi93Xxa31soMOXWEPpwy
	aj0ZXd94YB1crlt4TGCRr1K/VNJ76ztXLekgDDnnWTDKJeqi4LjCohFZqptNFH2nfvebatu8xUM
	nhca1u/bbpsZ+jk371IAJuOr5nfG/RbTEHXFPKNvUUxGG
X-Gm-Gg: AZFdTZfesjDBrY3yZAscMpqfpfriiJn2B7Ah0eFHcstfmxi5UQqQJGrb8KUT5plv/L9
	ghyTFKwVh081OnguP8SCSv201QTYybX0sqySZWX18Q8B2o+e/3uQf4ZkZSrq5MupLkk7xuc31Jx
	Yhh1F9ff0ziStYithaOjtiliadhVgO5QOtRLAqqFLWzWGgh/iOpvKgOqW75Dr1ZMa4N/S4+tsJB
	FlohGIZZdLxXOXniMsp9eaW+xXZcghsxWrXPrNN/YAIaA6GPwDfpHIQ7bLquZSXjdkcgJUz0KCD
	BHCYG2Kl50V/KiqIY7igCLoEWusNtpd+pKLDj5OOh98UvtMPDC8ASkR/VRPSIlJvqQIMUCHrhqD
	UIKy4Rp6nwl9c84uDGJqj/70PoD6My6nXTuAAlTR1D7qKpgkRZhnaKPvvbLp8EJ+Ypne94D5DSL
	sqd4wdRyXXu7EPzA==
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id
 956f58d0204a3-67df43ce1f4mr17468411d50.31.1796211484200; Wed, 02 Dec 2026
 03:38:04 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202111032.981532-1-nithibert@gmail.com> <sashiko-outbox-245597@kernel.org>
In-Reply-To: <sashiko-outbox-245597@kernel.org>
From: Nicolas Thibert <nithibert@gmail.com>
Date: Wed, 2 Dec 2026 12:37:53 +0100
X-Gm-Features: Aa3M54oTLPc53s0jOsNq-mUMNi5atOFMIeR1_VpZml3_QSuNJCyrSWM8328Oa1U
Message-ID: <CAKA8V_8cGdSDz=GFRrwNjDhttiv4U95sJzehBD=EO7HnLwuhLQ@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_of: set UART_CAP_NOTEMT for ports with rts-gpios
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] serial: 8250_of: setting UART_CAP_NOTEMT skips uart_config
>   default flags
> - [Medium] serial: 8250_of: gating UART_CAP_NOTEMT on rts-gpios misses
>   native RTS em485
Thanks, both points are right: setting the capability before
registration drops UART_CAP_FIFO when there is no fifo-size property,
and em485 also drives the native RTS. I will send a v3 that sets
UART_CAP_NOTEMT after serial8250_register_8250_port() for all ports.
