Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964852;
	b=rWtzs1WoPql1xvP1cPddbHDeqPSElKw5+YGjD38k2fxZkblAYMVic/alNkst1VCgISzw
	 n4Evz38XuFlRerVUJdV1UlD8GyeONdi+S2ozhUigoxN4NY5PRkh7dogu3+EXUIK2MZOnT
	 OTgYuntvz5kInLpQe2uooIIqwVtcT7DrEtYhGCxktWJQ3E0sZKLy7IWUi1LryhTxkvEJZ
	 5WX9dB7CxsLPhu3ixouIuJcmaV5mR/HaW/F7OgHbK6Ud0Jlo0rro41IpoRR7GFal7yPpN
	 YrPUm8cT5NsLejIJNXfZhlzZWOdHmP1T4AxA53VufnVpHx6r/NJYHX8qeEuizedQB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
	b=J6Gonm23v7Zgrzh7JcI9NzgqBrP4CwafLiaFiUUAyk7AqooNVmrZWYkvwg5nebYusEa3
	 W3NFVwOs29k5DbUEFa80y92H+MKRWbzi0x3ZX7SsIzLQjLPS6By1C9GBlCaHAGPyzHDq3
	 r36EBPFsS0vZ9nbjzjweUMFMG/UmjDpn1FFgrs+KNnDOQOUqJA058QEPBl9Qd3GQSxXov
	 K3oFqFEX1YkkTNYTSV97W8ILZjb/0EcJHbG+ESTRyD0oJg9WFOgdS9eFFKtaKFIyFJRRe
	 Y9bvfMCKVG/6dVYnGkkID4RhT51tr+Nl4sNNAZdA4zHClgw7MpMZyhf3GpWHtmezgog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04Cwlzs+;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5364606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 18:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5364606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04Cwlzs+
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so662797a91.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 10:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964851; x=1798569651; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=04Cwlzs+WWoLDMXIKKB68aCsB2Drg4a6iAIdEM2gYlFbpir7Y3QEaX0GJu5H/pC94t
         OQoEuvOHEjEKy0xRMU41pNmGA9FFlP0ojArGidrw9maFd96MGq0Q4snz9V09aV58bb+q
         xnJDjaWQziLr+5+x1eN7GUetRhBCvGG6HU2sI4/nz1354yX+c9eBh9zGNbxk8C8fFfgp
         yKVBaez2GtMx4G3dJhCsgx93YIfcKaiYnZPpoiNlfDQ0l62gB8sdoiLVCDBmF5eFLAef
         TP13qqbp51qZNCOItkJUYjJzpUgyN0KfPx4wGOTWht7ZTAIgcsrrzWjIMCwLGmBAOVlI
         i/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964851; x=1798569651;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=hZDZ7txsJOh1aLP/LhBfxKn5m6BsbHaHJXauOqqjxPgoSYGD9V7h675f5abNh0zHRJ
         NShU18mRH8eo8f9rYMKurcv335TU/f5vE562Hp6ROTVsz7we0HUMa6F2r2rfMzHCCeeV
         I7sLnq11asn6mIpEWvaFOpBVfolJLz+IyUT4o2Po4YZeSuDLQC0r3ZOPUdJkB2ML2tMf
         YoXz4X+8BNVU5UgGEThU9+hR+OctzOw/UyVAH4tqZs502YxqUcjt9ylaBDRgKYXSjckr
         zJjREAUlF1l7SN+2yRpj0q3mfcFNiKNzzFmQa8Rjhvi3YQltsQiBfQVvjtaXAHW8JckV
         +YQw==
X-Gm-Message-State: AB4q+uGHxF6mVrF3YECKFZUCpx2/b8pqEJEt58H1HoXm8BVEkPWoXtGr
	lyW8rux4lld8ZPtsU9/fYIrm7pzsPyPL0zynd10KbBaXxZki495Ug8miW0f6F4yVWwoLpA==
X-Gm-Gg: AZFdTZdNVOp5CxOKVt3c7IQSPI3oKguiQnS4bxdeVGHWJIAcw02ZCjRtxVGrHSB+Ytq
	oK01XnCY43BX/PCKts8ELKt9xDGYraQeRisOXT239hB/0bAvnqTRfqyY8sJjpTfqldtNMIXu3Dd
	U0eT4bV/AfO7R21mLK7gsX4nZs6X5daYOOEWyiVWZVjc4n0DTJzk8iHPsHeluxIBQazljRVRgkC
	ES2F1i8IUX6p8eddWKqsbIL3W8A6IwFmEYJl1RBUXoMZKEbEcJ2nPlrA8yPcBdLUdYtEEyClRHg
	sZYHBmr7gjKyxgmuKqDQ14lza8GyT/RLxwwF0G4sEDRa1SjytVMXEGyupOQ7Vy2kk9OCkE2vjqt
	gTseW5JiGCXPaY8YM1Pr1uUXFdxMASvOjta3oGUY5BZYFEUzgx8ZGATBXKE/RZMrcsypbLEUgxN
	TVn3KC2V0k2+RROpG+TDH6XBq6UARTR2dXk/+NurM8B04WyvBjAaLazt/XR3thF+KAO354rKtdp
	lF+3W/Sr9et37mxm8ZkWwWDbFfGveIm5P25/oPr/RZK/ZtpYp57HOgW+qPp3Fov0b9NcE+zHpTT
	72ajqj3xL6DG0bXQKD0RoqYMJRgRPpZ9JX1NEix6kg9MhkVduIjMWvLeM7VqX00=
X-Received: by 2002:a17:90b:524d:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3bbbb4c6805mr2553240a91.36.1797964850760;
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm18050439a91.7.2026.12.22.10.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
 <sashiko-outbox-283369@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartdY8De-C4RV6VyN3pHyOm9A";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 00:57:04 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:
> Since the zte,zx297520v3-socsys DT node is a flat syscon node, the power
> domain driver can bind to it directly for now and migrate to MFD without a
> DT ABI change once a second subsystem child driver is added.

I think this would work for me as long as switching to the MFD parent/child 
setup when I introduce the ethernet resets doesn't cause problems. I think the 
MFD and pmdomain changes will have to be properly synchronized, otherwise 
we'll have two drivers fighting over .compatible="zte,zx297520v3-socsys".
--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqxCgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiSFoQAKXzhIzTy89CCzyjjzFC
x404n3hs8B0m/U3Tsfe7n31rve4BQNP2sxe4ZGIz/skHGr1xtRbj4bBWnm/wkLc/
rKadPY1Ov33mDoi6DDnQJFJp330Yp+4AwvqD+fTn9E9n9Ps647ZBAYIQGB4BGZLc
RJYJtV8xupeCh6wgWRntjBG5yhywn7iVrE4Op6tU6x+wALpOsHv2QrpLMW1G39vG
zgEUFzaptsu5RDHjCAzAm8VYIfUySzBIR8FdgCxAy/go74igT9Nd5j5iRSJQpYwH
sYZHIY9AgrEl2Pyin8IV0bo97BTeTb3I01BaDNIdANokmb3VxylLuOXkNlbABxDC
YyC8d/mV3QKAnXC9oNVBL5hmKpns2J4ZWm6vKJsl66QUfw6WSrOyWtWN+hG0QzYW
mZG0sE8TYQpRBmVmjE93Odr05x1p0oSRKGNKDmW1pohlBHydL+SYELL++ign5Uh2
J137rx4YARBOCwkBIFmap3U820ElHq/YpwB0Scdsj3sPkktDKTIJUM1A6+Yr0ZcW
3PRdbDSCSehhRp8AhZuAAuxv7mtkHG0xfzAkUDMyvJXLQQThfsNbR3Es9mYD7PN1
eXkT2bzLAvaZ0xK8lXD4pNPmPxwzqi9947DqY/Vfiigs/a8Ci6WlKSYa9kX1DQj7
GpaaM9uk7A5p8718068X+YvU
=U2lJ
-----END PGP SIGNATURE-----

--nextPartdY8De-C4RV6VyN3pHyOm9A--



