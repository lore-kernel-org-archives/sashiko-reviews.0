Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390070;
	b=aFEn1FKBZbTFF2UNyL7RIcaJjWrfZ/qrF8wK6ChkQyCIrVr7qKmZ7dvbzb3+WBfn9TMU
	 coQN6qTiuh1kfctPVzakW5nFHvk1mlw/wJBug06AhxTw/bRFtIqQ+UbF1Ls4hxxmShMiY
	 iZ3P0RWJ3ssubMW1YbM22clhNFfiq7+aCAc9fxhn/v9wyhSTK86VVxfHn3TYFw5AkwCS/
	 6IJECbmffUm8irdv4S5nYp1a3Jj6WVmj6IappJgwOFd3xOtkrH+eGb56qH8YhbOcIIglX
	 v8AXZyp2DJZEHe/HYfX2cOl81RpTmRP4BOHMIVCTVh8QEC7nIhdT2lfHrb/R7HRj0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
	b=Ha2E5azw5YPelGSVDCkffHigm4awznnyhDxs0PvQmwCe5ohkxQOqZ2k32V3ilaFRXHn+
	 Xjj+DrHhGyFCO+CSQgrpNtoTUws5Jddn0XGHNTjI26WFfGwAE4tXE79bW7uEcCEgGS0pL
	 ELhoYsCCPZ+gpP0vg11XUM3AxQ83TwUAJYv/d0sbdMdmEI+f62BjYRY5fZfECIN/1bmYa
	 LPcdOk7NS3QlQkH87dHCI4ytr/7K+bPmKLImBsP2t2/F8J+p1R/JhKLTqPpn7XLs1hH1K
	 DOJs4Jmh73fM/F5D0v8t0vKRFhv0FEctxu1ZmxoidZwzMNG7io7HLVSfm7O3UsnPmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yLGeLqgW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3734606A337
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3734606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yLGeLqgW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so7244625e9.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796390068; x=1796994868; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
        b=yLGeLqgW9T+cE/sY/Xut3xv52NrcsUTOROXSY5biL2VgY7l6qYCXVpEezM688NF+bl
         8g9D8Hc4jDW00dslRe1S7EfZHg2hCaj4eKWI/m91TgOt8dbD5AS4Onmhe76EzEdOVRx+
         jusyDtartwwE4pXuC26szEYc4w318Q1/CWTDSPb87NbgQFgbmO3GYdfsXl3yppXgBaLM
         +ugt1hm9huxryUdCVcQvKwCcRq4OcaHujo5URuPlFWhOFswQB6XheXtRvyy8nC9+TZgh
         JDnRhWTkcJClrqUHq4uhqlH3S2OUp99uamkLLPk9dJVfNy76UEa9QhBdRaYfIaO8IqpG
         2kjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390068; x=1796994868;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
        b=cxqqKjcLlxkwJyr9fMjrGaDsTvraL1pfwL/mBydlUu0R880uFZH1J0lauPSZL4KpFi
         3fVqhrPYeCu4Hmto77xc4lmvO82GiZ1r0Wx3BFqVQnQxIo826UMQqi7R7DW0PNHRv8fN
         6iOUtrdOuvaFPn0ChiTkk7IBWsBEbqFqHLIZXYbMW9cOyvJuaIo7QFR0AvaHlGJdYwrN
         dJfb7hVCfqV6Fp+Km7zFdbrfphCqFE4g0gmGNMSPULG8LdLmVz+DyjLPOGwkrob9HYz/
         B4OjozN/YuUaodoFoorlCj2AQlF1ezRUDcA3G1JzecNvPVk1cODlFS2TqYKE1IwTjcRF
         J+JQ==
X-Gm-Message-State: APuU4Z/YxZZrV+UYNBH3eR524ARtGJG+9ZbDWSkdkbjAiRbBHjCS1RiX
	lGrD8vSGrXrgY37pRbyjvXjnvyr2bUxdD9MN+d5blScU1bWUt77xxjcPJmTldD0kP9NnNFr9a3D
	Nl395mp7GMg==
X-Gm-Gg: AZFdTZchX1sNqESv6XgnB2IKPkfmVugDh7Ql7EYtFc5BtKhyaYw3v4dHIDVBNQrltAi
	RW1n6b9Yogs/KknlDvmcJAgbS5AeZBul0I6D6PQmhzE4oMDd39ryeI5oHOXvZfRXPYGN3SwRTte
	QadU8KBMj3gKfSWvc9mGdXEj+NS6PED3xDVwXaLjQEjTO3h1/w6dtaXsgPdPDX+QbGKU2Khdm08
	zSmKx6xpBbItzZ4jyn12HqXj5J3whx/HtfA8GTwBDoMcbFYMjZx9fxB9PSL6ylfqs3bspI/wEYP
	kzxxyU91DsOusdERNReCCoEQ7pTJMtg/aZI/8fgNx9HmUMc4MtAe1BPhc1iBq16kHbPdVzyjOVx
	OczamTU0JkvTQtXoHHJCM97mwtzQEZx1SIyaQkwyIMTOB6rHvrwMitx7PuR05vTc2h+WH/nbXYO
	r3kNTynXTbD+FSvj+DQNiH2dr4lnYP9s3bX8HXD8jFHnoidk9gzI9fJh+lyOdQlj8h4VGqb4/tl
	QhErR3tsJXiKadE4W9+sNOS0JLrg2PvfigmOEqOIESFF4yV9ONgdj7OT6Gy7MOAQgoUHgCJI4ps
	hIbagctIo2maBGZtGbIHMbdMUUZVbs/mMQ==
X-Received: by 2002:a05:600c:4692:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bbeb8cf4acmr36410565e9.9.1796390068319;
        Fri, 04 Dec 2026 05:14:28 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm156946265e9.10.2026.12.04.05.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:14:27 -0800 (PST)
Message-ID: <51ffffb6535a8401711a7f69df76e55390f0b4ba.camel@linaro.org>
Subject: Re: [PATCH v2] usb: typec: tcpm/tcpci_maxim: report BC1.2 current
 limit
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Date: Fri, 04 Dec 2026 13:14:46 +0000
In-Reply-To: <sashiko-outbox-249664@kernel.org>
References: <20261204-tcpci-maxim-bc12-v2-1-3c8ccacc9bdd@linaro.org>
	 <sashiko-outbox-249664@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 11:15 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this single read of TCPC_VENDOR_BC_STATUS1 permanently latch a 0 mA
> current limit when BC1.2 detection is still in progress?
>=20
> ...
>=20
> Could max_tcpci_get_current_limit() poll TCPC_VENDOR_BC_STATUS1 with a
> timeout until detection completes, as tcpm_get_current_limit() in
> fusb302.c does?

This is already addressed on the DT side for gs101-pixel-common.dtsi
(the only in-tree user of maxim,max33359 / maxim,max77759-tcpci) by:

  arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time
  https://patch.msgid.link/20261125-gs101-bc12-completion-time-v1-1-8fed7a3=
a7f43@linaro.org

That patch adds `sink-bc12-completion-time-ms =3D <500>;` so TCPM uses its
existing delayed transition before entering SNK_DISCOVERY rather than
sleeping inside get_current_limit() as fusb302.c doesn. It is already
queued in krzk/next/dt64 (commit 9fc107eb9860) and present in
linux-next (next-20261202) - it simply isn't in the usb-testing tree
yet.

Cheers,
Andre'
