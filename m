Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647794;
	b=TNCrmKECkMRouAAh3kCyPb6CfVWSDWfB1iu2sX8RqTLyAbfOIexhy8zH6oCBVZAS2T4H
	 sMjzc3PTx9/jCCWeGdC8GqIvDWhOW5NC2VfYYxuT7+W0GFtf2Quc8tzibXvIRSA5WlYo5
	 miQx+2is8moP6OCdrE+Sibd2aN22ruyqJYLQoN+Q2na3i+OLuCSezCuTO7i7MUdqPTWbm
	 XyDCeRM0YJecmuP/PFP1BL9nl4g/GbEWDIGhnuRC7PmImQhaQy4D8H8t3BgkpGZ00fidY
	 PrzfuyKzvH5UqnAq0V8cYN9tWwoSEM/RNcG5nuSCQCg5PuBYw3dwO2GZkfByY0WI8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
	b=2dMZP4lXw7Jo1xipVFyvbqvmJEdBTk2bHRZJ+nWQCsEVmmsPx2d1xm+56wInMElUpjPa
	 IyjSyaVrPZ+vSWTQMXLkaFMEoloDSg3YEDIAoriqrGBu4neeCRm/79WYr0PScHIrAwV+E
	 bMPC+O1On8SUKdA4dGgwAa1XZwIEvZT4eXiuuiLtNowEengkPD59yA32YjLaWmNYdEame
	 9jIBPoiw4pECHqfCC5kEM7TSMP2/OYYi2Rr3SlV/dRvhWqcTL4JL8oied4ZI2W3Sy7RGQ
	 mdB7IoMZdyDazt2o95/fnjNW3cbNpCV046zTPJ1/KHT3lMepoo9uP0D7uz6prS7aqkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bsh4G7cU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03398606A33E
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 12:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03398606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bsh4G7cU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so3517041f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 04:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796647792; x=1797252592; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
        b=Bsh4G7cUMGLW+JQmICR28BmiFzplyFKU9rxi1cVWP399c7XkPiN25879WTyJ2qdhtq
         9FHngqr/1Yce4YGfnQkgp3aymtjN5HDYVlPR3KUXSDLqYekxAefWpDD7Pcxl7UVDKYrO
         QF7Bhr7q/5F8Bp8P07mlePwT1djZuf1lxcii2izcQbsPnvASRWEDdINYQ/7iZpCwy43y
         iSSqmozHdSK73ssRGzeATghbZYovZtm17cfyUraedy+lh7KveTB30fmWCCBVKKHPqARv
         HQfcNrU8duKrqLpyCQavojRIJQBqmHo0+fkT1fmZTPWVyLGXC+t5w/55f67dCCYj3Hvf
         UMjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647792; x=1797252592;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6NJkKOZSEfxrmtPUC3ouJwPmB0Y+i6DcC/NFIieD3M=;
        b=Z/5XJ2U6NABoLvZUXmzjl03JV+yhXImZoRGdJgyLjMFo6vzeZFhvfAZP7rFqLz1q98
         aY2vsz/ePJgvJmO7cdGkYFMUzkBfNCuhXYMKI/ADibsbKXqhj8TYsnaLF7TM0A0shJX9
         igeZXLfhnovxMjtn4iD39HJ418B7aw3fPxNU/Eb6YuytUPSO/RlN57xQRnPToyHU+P4c
         upPW75J/1LwvDycveOUCvSlskczxPjhB3Xp46ADGolgNQoFQmyrwttX2L+69WdzwJvu7
         S1IGJqrPG8CYnPpsIlzelFDclsQssdkGs6awtr82QFMPevyohhHA09FML7JpmTj2XSAM
         n1Qw==
X-Gm-Message-State: AB4q+uFMJJdZsb7ei2A1+RJRWo/6sEkrHFSt66S9WWRpZ0JBr7xwIwVP
	G3gLp57b2DDSnhB4rvOxfb39QoDTek4ntWRaHgCIp56ZWw+5wQ34u+fJyhODIhCA6gDYjl60Ozg
	v72w37yfK
X-Gm-Gg: AZFdTZehaN9eRlSxUGu35Mh9u4K1zQVSbg2hNDUIxp2O7FcTle5DCCH42y7C6/28nxc
	h3VzZxElHVYdk1YwuicZPWuCi4P9ulosyxAmTRmP7TME3tkfUXC2z690Ihk+wVRtBxCZ55WuewF
	fKKPpcFWwS4Y9J9jzkBkcmMKnt3ILbEj0caK34O4kqyR9tGySPMATl6rhqDbPzhfCeQX4zSe05v
	eaTYb/jVyn0lEDXx5ftneT5v4e93ls+DDw/KKh5A1Mkkr1KmoaVOkyHqXEUGnrPGPuY2OzVPK4r
	5aodPlzPGspEl62FbdnJUGoV4EFLM4s0eqZCO/NDXbeLomyjZcg7x6/vntAqHyLP9scfc10Qu/z
	t1vjZreW6c+fb7krYvN4SMJ7KPsEzPKGD5PYLYoVu1y9LC4vTmUFeqT9Tj5w5xg4fHMlhk6JTHF
	Ak9hKqL26XmT/tlMej4/nnPQNf6mqTVz0QV/xrMKbbXpYO/UOfUr3Du8QDpCVHUzgEGMCL6elvH
	I7d9BKGnUlmDs4yeimeZqHhYnbnYbobgR3zN3bKIOHLwMSc1a92VqAbKe9UnAwjPNUpEu4UQdDe
	4/1312n/QLg2Ze+AmxvWgHnx8qewhHtjtw==
X-Received: by 2002:a05:6000:1863:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4d7a60838bcmr10018544f8f.23.1796647792172;
        Mon, 07 Dec 2026 04:49:52 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm26325011f8f.8.2026.12.07.04.49.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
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
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:49:50 +0100
Message-Id: <DNEIHKT74LT3.10T1H68EWRUMV@9elements.com>
To: <sashiko-reviews@lists.linux.dev>
Cc: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH net-next 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
 <sashiko-outbox-252978@kernel.org>
In-Reply-To: <sashiko-outbox-252978@kernel.org>

On Sun Dec 6, 2026 at 11:52 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: net: define shared use-ncsi locally instead of
>   common schema
> --
>
> commit 64ca7fbf8bf4b9236398ebe24531e0386f1fbffd
> Author: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This commit adds the devicetree binding schema for the HPE GXP UMAC
> Ethernet controller and its MDIO bus, supporting both external SGMII
> PHY and NC-SI configurations.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
>
> [ ... ]
>
>> +  use-ncsi:
>> +    type: boolean
>> +    description:
>> +      Whether the device should use NCSI. Only one of the MACs can
>> +      support NCSI, and it requires a physical connection on the
>> +      board to be present. This property being set implies that the
>> +      physical connection is present and should be used.
>
> [Severity: Low]
> Should use-ncsi be moved to ethernet-controller.yaml instead of being
> defined locally here?
It could, I would like to see what the maintainers thoughts are about
it though.
>
> Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
> defines the same generic boolean use-ncsi property and also references
> ethernet-controller.yaml.
>
> Promoting it to ethernet-controller.yaml, like commit db2d2de1c2a8
> ("dt-bindings: net: move ptp-timer property to ethernet-controller.yaml")=
,
> avoids duplicating a shared property across individual bindings and lets
> this schema keep only its device-specific description.
