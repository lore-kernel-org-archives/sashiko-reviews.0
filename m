Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283027;
	b=qPy89BhjEdsp6ZOLvOOJH8iM37viDGx1454xt0uZXYstkjRHGgPWCjoP9xVZK1VpMuMK
	 ZT3+haEZ5UwLT8Q2g5DWkzXiS8n+hkeTVYBjGZF+5SeCj0v004AgQHzx79ZsE8g7isZoW
	 HVVPQ6axMBe8NqhIChrJievl2hTpqQQS8apE9J8NcXZjVRkMvSsXOFSm7JLdhSZWUgm6S
	 8BlxsZjH1ar+KuGBLf71KmTDiY4P5qoewC1LmLpcz93OcuLCJmcx8RxusClHHWd1I7MW2
	 D8d75slzYZs0hWzSqT6l2CWRS2/Gg9UdpJ+h6j0VuIR4XTnMIlSeNU+9XW6EY66tDiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283027;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=Z7QrScldwrJQSKdZ3st/wJQE+3VQbNlL1fUDwbRoxSs=;
	b=lPC0u3Q3XQ9rfKlWJ/47OWbGnYP00Ja5Hb95YRlFKjxfGaufOpwJ20lp32t8LZLhg2H7
	 XtGqQBA9N9D9sZq9HOXMcL9/XYXSV6PYfLnu1Q3CD7fsVHhzNdDyUIQwjWNtHxB/DzgtU
	 3u4+p+hiaHHje841SpOEraEuDqBxUQ78z9pvgVtpsi+82F6C/cx6PNo85uqd1axGf3Cpx
	 0AHbzYt32qxhbBfBFaIwCsgjoZ1cgi04tmNrnGiJPxXnjo5fB5catnvTohd3tydJxcCQY
	 xr5h2vuG/gQPNxlqx1GNxO7kSgb/n4LBr4UTHMLt7WaqT6Cy+mEyQCWQm6vqhjRR7yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=ZRmICv8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.107
Received: from sender5-pp-e107.zoho.com (sender5-pp-e107.zoho.com [165.173.182.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD265606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 07:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD265606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=ZRmICv8p
ARC-Seal: i=1; a=rsa-sha256; t=1796283014; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BMlLPb5VdhfPOpuYGPKev55qsm2c0zKSGzb1/haxmnJZEvU4edJJlsUOoRRaUDvgauHLU/zU+fTa6cHMU7bxm75JOK/fGrbaOeA9b8PGSxMSs6ahZi/x1FT264hv75JkRvTSegVMltIRnX+JhHFHwFyyi6xBYO4aPGAInfA2Oh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796283014; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Z7QrScldwrJQSKdZ3st/wJQE+3VQbNlL1fUDwbRoxSs=; 
	b=WQWJqtL7VzdTQtZe+uvw2Ki1rhymIKyHPsdS/Jpg7Dgjv5wuWp3cxllf6FILPvEIZZRPj/vRxarPBDS95iUXizE/XZ+76HEvJVBRAOUk3907+Jx2Ab7EQNHtDVMsNAC5SeFxq+Kif/8dC8V6RZrIrmb8lSFpMRw1hxpw4pq4vow=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=ZRmICv8pVd8JNxejiNn+zxjqPl+C2p1eSrbvy2iNXe7yhBYFjFWaaAlQacqsksWeNSlp2CamcFRuJVeXn7AjOlycFLB/3nHV+q19zo9G6AW/5ceIZRz7k3TGpte779nbFLwes2FaOod2URNrayULUBuODabvxKN4KESHIerTD1yF0qk+O4Kkatn0WQ66b0zqbZXA+4Dla1BjPcZHys3+0oRP0uwEljL3/r4u1QSoBzamVdpMT+d9hqzx6BOXGhVnq8F7llYwGk10tuDJAX3usKZaUGK03khrDJLzn9A4LHW7N5Oc9RifIwKm9Tf5H0lDZhA/Bbn8oNrIXNIdIwdYTg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=Z7QrScldwrJQSKdZ3st/wJQE+3VQbNlL1fUDwbRoxSs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796283011435865.8657013774646;
	Wed, 2 Dec 2026 23:30:11 -0800 (PST)
Message-ID: <bbfb1cf8aa3b75d48961ecd62f48b7179b0c4b0e.camel@icenowy.me>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: ilitek, ili9488:
 make the port optional
From: Icenowy Zheng <uwu@icenowy.me>
To: Romain TISSERAND <romain.tisserand@gmail.com>, Krzysztof Kozlowski
	 <krzk@kernel.org>
Cc: Igor Reznichenko <igor@reznichenko.net>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Date: Thu, 03 Dec 2026 15:29:57 +0800
In-Reply-To: <20261202212408.3031755-1-romain.tisserand@gmail.com>
References: <20261109160706.2272332-1-romain.tisserand@gmail.com>
	 <20261109160706.2272332-2-romain.tisserand@gmail.com>
	 <20261110-comical-adder-from-saturn-8c8fbb@quoll>
	 <68b5a51d767248a71c050110d5faf6c50c964d50.camel@icenowy.me>
	 <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
	 <20261202212408.3031755-1-romain.tisserand@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

=E5=9C=A8 2026-12-02=E4=B8=89=E7=9A=84 22:23 +0100=EF=BC=8CRomain TISSERAND=
=E5=86=99=E9=81=93=EF=BC=9A
> On 11/11/2026 11:28, Krzysztof Kozlowski wrote:
> > Yes, the same for Qualcomm. So I actually wonder who needs the change h=
ere.
>=20
> Sorry for the late answer. The Allwinner sun6i-a31-mipi-dsi host needs
> it, and the PocketGo S30 of patch 3 uses that host (A33). Its binding
> has only the input port, no output port for a panel endpoint, and the
> driver finds the panel from the DSI child node with
> of_drm_find_panel(device->dev.of_node), as Icenowy described. Panels on
> this host are described that way upstream today, e.g. the PinePhone
> one in sun50i-a64-pinephone.dtsi, without a port.

Personally I would consider the panel without port practice legacy, see
[1].

Maybe it'd be better to allow ports at sun6i-mipi-dsi binding and add them
to allwinner DTs.

Thanks,
Icenowy

[1]
http://patch.msgid.link/dki5db5xizrwwijmjbnbx7irg6if24l7punctr2wx35j4toi5c@=
4rip7azwzt2k

>=20
> The S30 board devicetree is not posted yet; it will follow with the
> panel as a child of the DSI host in the same way. With the port
> required, it could not pass dtbs_check, as there is nothing on this
> host for the port to point at.
>=20
> The Rockchip and Qualcomm hosts keep linking their panel through the
> graph; panel-common still allows the port for them.
>=20
> Thanks,
> Romain
