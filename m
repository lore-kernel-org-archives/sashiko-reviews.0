Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720924;
	b=iYdR3RRvYyk6YQjGwghL8rB//3FVDnHnkJ5R3xCaaQyDXn05UMoTiKEEtuhhInweUwix
	 +S9Hvk5eDPpvwj2O4LPpzbyoFY+HuCYo2k6fw6Eyf9grAZtj/pOqMt2VyKDzibKY0rjez
	 tF2v+gvxB9w+uww/Za7LbaQ5ANPnGhcMU3+GubSDJBNZEpL04+MOQyQJHYPZMDndTnXwM
	 CPYJIhgfud5EFl8Kk166SPMg6T5yBBLjZajeXsrDcPYCuTNy6e73BwAb2uSPYjMmsn1Xd
	 kkbZKvgpjJigjjpidDQ6df+Z9cEYEhiVJ6I6Be48E0zSY1qOVtCgCP4lpiGmX9P2Hrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720924;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
	b=5fTznUrXJ3ACtHMSoHJabNO4kcfp6KvMRHLTSvERvHDgcgexWO4+aD6GuwaPf1UssXbx
	 vlSHQ8OLjovf0XhWuR+TtKZrRVP2aJACLV8ByIMYfOZ35U7V79y9lZg1fbyMZJmvo7pbD
	 ZsjTyyG+yLep7bJ2yMGXlBv5u7NGbYCInvXn3ONRij4fxY2SUS1Qfor9e0kQkavXzCvJr
	 Xgf1CboCJGxuFzhtOmW+UPDKLdjTfmln8ttOPeKcx7uXV2dYEUcBhpd2H1Vh9lBmZxZ3o
	 PzC4wD8fFW31aWnTA4ydl35x4rasEuOvWWonikQtjkasXKpnSXGwgBKwXAssjMfXpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s2WD7q3w;
	arc=none smtp.remote-ip=91.218.175.237
Received: from out-237.mta0.migadu.com (out-237.mta0.migadu.com [91.218.175.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DD2606A687
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 12:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DD2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s2WD7q3w
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798720916; v=1; x=1799325716;
 b=s2WD7q3wSb674a2/BZB7GAi5SE4M6XnyvrfLcpJnvyi2GMbpw7+nwFh/0QkJnq3clgGA2MC9
 53elfx0Cr1d6qu+hoCkIzSVU03QkbpiUARH6iQXQEEgX0UJ1RKSbnV3o28k1mowKZNIwU6PpKiN
 P6oFqzq6UZJzyp/bnu6OW3xI=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8a2613e8fbb03caf;
	Thu, 31 Dec 2026 12:41:56 +0000
X-Mizu-Trace-ID: 8a2613e8fbb03caf
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYXCLFVFOVK.2KFC5WYTV6FPS@alps1.migadu.com>
References: <sashiko-outbox-293918@kernel.org>
In-Reply-To: <sashiko-outbox-293918@kernel.org>
Subject: Re: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Cc: <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "David Collins"
 <david.collins@oss.qualcomm.com>, <linux-kernel@vger.kernel.org>,
 <trijalsaha2012@gmail.com>
To: <sashiko-reviews@lists.linux.dev>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:41:56 +0000

On 12/31/2026 01:21 PM, sashiko-bot@kernel.org wrote:
> Does spmi_gpio_bus_park() release SDATA too early?

Google's SPMI driver [1] also releases SDATA just before pulling SCLK
low. I couldn't verify whether the specification requires SDATA to
remain driven low through the falling edge, so I'd prefer to leave
that as is unless there is a reason to change it.

[ ... ]

> Is the 16-bit address byte order reversed here for extended long commands=
?

I think the address order is correct. Google's driver sends the upper
byte first for both reads and writes. For example, the S5910 driver [2]
reads register 0x020e to check the low power mode. Swapping the bytes
would give 0x0e02, outside the range the driver allows.

[1] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/spmi/spmi_bit_bang.c
[2] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/misc/s5910/s5910.c

Best regards,
Luka Gejak
