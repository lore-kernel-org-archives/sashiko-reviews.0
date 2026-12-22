Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972580;
	b=449Hza5+VAU4sECji1BtcRUxgXR2tDI6i0bci//MAtuWmdO6bnppVjeZ6hxjn5MXiolD
	 SlxC8tCDQEkzwY2Hfhl7301rB0pzvLOCdhTxytCJJ2n18Ky4u1j4vtt+If5/JARoeBzPw
	 VjoqzQzaoIDtzcbzifwDHyvkyLAouyv4E49FcpDKf3mxydXEtHPKxwSjvYe5ZPhcAKSXe
	 5fIuj3gOyp9Y/eqZ79cobYdoi/WBFm14EYYo82IaUPg2OqmAqs+JUtM7XX0XZ9su6MtsR
	 JLkOGlAbUAoaTGlOjCxdKkSLXPI1JSexG0fgl6h6gA6A6bFt0M57BcLCkWeveswcYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
	b=tza6DtFyrUPGQi9EIqJqAcF5XVzcV3e66eXs1G4wdds1WiTHwAX45c281DXkLLQFwPVQ
	 U6hkhXsE4jz+/SMKWQvjq8C17Vglsd6boZMsPVEVL8KegFNm1zQKrO8u/BZppUEY+tthP
	 2zRgY6eeEs3DsAVBK8gs1vxeph+n9ybQbYlRt6BJMK/gSoO/+dT/INmzxX4ovQ3ZMWy88
	 cyWGi/O5Klwww5XpG5UX4eCye7y0vGeh5LxmBmU/dGOwva25DkHRXr/NnXGCS3Sjq5Gna
	 sQhRbpFzTurctHK5FSnRgEpy9mLehITHTGWLMyWYVwF6iEG7sMe70frh0oJ6CXad3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbOqO7JM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE816606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE816606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbOqO7JM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso11871865e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972578; x=1798577378; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=tbOqO7JMeeCnEwOgl/TXLLAVlt2kWA/iz+EC+F7on+3ug1HD/LKVGoXzi0g0Wjaoeu
         FouIqawJzYel8eatGzcb8tXdmC0XnEBDhxL4+jwMVE8+YQ4sAZi+p4QqGzkerz/CK2sI
         47j4sYOEJ25ssHamMahxpqPYFSBzF/NyfGGyYeYi29O/Bd47b0EgK+jenDXEogYUup/s
         HaeNBRvR00jCdFTZT0vEfOBfJ3AqGq0T8t5RBFLC9pgRMOb5lIzBmbzCfnJd5jLOyU01
         Hdta/HrEBrPPvlGe2vmohRdrGvJ5YAx2O9ZMzfrInibVYDps/lebxxgVKEVGQJ50aS17
         ZVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972578; x=1798577378;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=UHB4hZ59kSH2FPVZyYaIiQaCHWFObtz0mtY/1CwctTgb/Nk28KSnNSL8xy3bm1/kmh
         nYgaJkKF/Dp3NrJkXYeDkrc6j5jCKUDhG7BnvonuOpXGvxedvLgX8R/l6S/y+Us8ALs9
         GZLc4aMDR/1TbJJcGEXpxvNe5KxZageq+GXM5n5RUhux5JBoxu6M3vWONpZlEERykMbf
         IaOYwr1h2xpi7H12YLhklccGXIJ0Ezyr2gij1/1W9FAqDaKxfFHu0j8m+wUn2SQLVMA2
         Tqmgcq0QNQeqodVVUmYtVlJNeuGWoyCKgxOj/uoC/OCgnfvyE4XlpWPV0P6vk8OI0eLH
         b3Cg==
X-Gm-Message-State: AB4q+uGCOHPIiWgbPvWHA+viI5tmkxu1Vx6OKRUUOoA+FbhgcJnGFoQT
	oVTRGZuQAwvg/1ui8Js+Sqgnc2QkLqD1PZgLFYMJI5Qg1VPYlaLf+GtCo6MKEEtb04tJJgu1JnB
	4VQBhTNk=
X-Gm-Gg: AZFdTZfljCP7lgqbpZvDFqt4VlTwSfygfEE3Ldb2vm62Jx8ACEuN+Tc0GbHo27edq9i
	4lyydEd2fk53aQRODvO1f6hapZADJyCp0ZAcfy38zWrk2JzM3pFwWZrv2M0dsbjLuBYUGgUAjdK
	fy09iXSwtwOy1dQ/ta8hv2iIFso5dKnjBsmRQ7Ty9CzqKYrRsJ2lOvUDy/JL/YmWejN/wDA4zRz
	yiGqQ9kI6RbGF08f+kdeyVjdTvlNlO+APvSQ1T7+IU2my7cFHkOC/z/Et3Q6ihlkdy6y32xUyxT
	Mb0npccMHj9Dej3XYaelF45OotOIb1gWwf2PoWmO+gDs+i36DnFiSunipQnFYTuvIRoa+7av3gS
	GW49fnEYQ5kspNBWhf6XHHvfDKIaSLqGjbm7T1DWKj3EwNss00Q82E2IOCDwCDo0mvzQ8sDa6d/
	CMQGvBTYNBVzUugw2P8OIKvcXEVaVR1Wd2VmcU3IMQHAUFQtiWhIpvZrMpZCdBnBBOjRPlCgay1
	q0cb4NVN8AUGu+f7W3TwD9Iw5OSdoCfAZ8ZxG6L12X9Tglih0efjcrU43jjKibsV/jLsEzs7Twt
	oSnhlRMjh6tjYL7fGHxopMVe+x8ePKbAIQNrFILrQ2OabZ/+zAxvrLM=
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr63716245e9.24.1797972578303;
        Tue, 22 Dec 2026 12:49:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18903674f8f.27.2026.12.22.12.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:49:37 -0800 (PST)
Message-ID: <3c44c05076b69e6622b2d001ca1c6db96c038abf.camel@linaro.org>
Subject: Re: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:50:24 +0000
In-Reply-To: <sashiko-outbox-284920@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284920@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, 2026-12-22 at 20:20 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Medium]
> Can activating runtime PM here open a use-after-free on gphy and an unmap=
ped
> MMIO access if google_usb_phy_probe() fails after typec_switch_register()=
?
>=20

Thanks for the review.

As noted on patch 2/4, this stems from the same trade-off of registering
both typec_switch and of_phy_provider without framework-level consumer
draining on unregister. Once runtime PM is moved ahead of PHY creation
here, the only remaining steps after typec_switch_register() that can
fail are small GFP_KERNEL allocations in devm_add_action_or_reset() and
devm_of_phy_provider_register().

Cheers,
Andre'
