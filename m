Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395312;
	b=yT+R0wLvjHO6dnSCSkxKwCPDkjPd3PNJuvIF5FWoRG3U2jzFf1gJCrIW8KyvBCl49IK/
	 WIyji+kZu8Hx6i0YxCA6Fg0Bpr5ePoWBSCPK73CGFylPZf+fIzhB5CrBRFT+tRFx0VXMP
	 p8l2txTxHj5292T/8ZHv97AkwYKlDSTx7XcEdiE6DGHtMweKFhOZaLKUHPpkGZXsyGBbJ
	 gaW/6TkMpaqtB/JlxEBRw6kUB01uEDB28WQbM3GdQE1StmTdJcrkZQz2pHlUgBLIT+dKz
	 ydtpqxnKQGf2p4BugfMBJr2hvMJr5ix2oAjTqBYvHF7BRuQjH41oLv6ds/WZS00BdEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
	b=mapyo5nhl0C9ymJV6mSRMDKdj5dboa+JUFOQNZ0/JGBu647igy3pNeJkTgAkfVBT2Aw/
	 71DLw+rI2+0Ox/f5crA23eA9SIg5j/URkZPIHFzHrLikFbSLO88hxDAH89FWJWjTQ4JWF
	 chNNzTfzEJXzKSfgWmWlb3qwKSVDMO7eeO+le8KY9NfzWSp58kIrYl7lSFID7V3lVcGMd
	 xbN1ug52ccAiCHBCKFbbfyL48U9e1TfJpR48+e+l7diUQWqZubhJ2TpUbczWDVwd8Oj/P
	 Kb/Vt56m0cta8SjXYB9GvKNFZNfGkybMoznhgfz2mg6RKGg52tDMl9ugpLu9TLclk2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV9AMN4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C1B606A320
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 18:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C1B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV9AMN4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so31106155e9.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 10:15:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395311; cv=none;
        d=google.com; s=arc-20260327;
        b=jBaEF7kJDq5mnxpo5fJXlzuD+OUiSNeZVFv8iz2i20OLvnYL8Z1daRLa9byPPeNQkQ
         VLq+OAHn86jXm5KWr2ypp6GTn3yQk7gnlmS0lGpEvytcM5Vg6fklw8qszlLOFxn83EqH
         xEp9cKREyMuTQVg4+95ArYDGcqOiQ1n9mopgjBtBw6jIdI1s1oAhoLOYCapJRsHUSwgw
         otmMInqM72Cq9HHYJpZcYWGPjgJCKy41X6v9VG/fXPSaoK7AyySHxy4IE1gt+tkGyiRm
         hnsb7a1ZXoOJ56y6EqIu32Ijw5mSFqRQJaaOGxUyO9Q5xJQgaxYV6I1huMloq3VylhiH
         QFCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        fh=RU8nSI2EijC2y8B6rypEW77WbkjZMPjN4LQs4UIPXKo=;
        b=speWPgSy3a2lSyOkzpJBIWdFNs4GUefaSR58KYOBulM78hZVS4JRX7EpXX8DSMHnLw
         gvQYH3uyRJRsGZVLYiUe/t4mATSyhzJTHNM1AcogCeYjk4nhjXBDJacR2kQpbfyozWOt
         I6P5njiTSS/ZD9ESAQ1HUdormWT3LS/4eY8vsGw54x8DzKbwNAAr1Iqi36aQzXozizyT
         8+tqRMXYZ3Vwixp1EfIsddDrZolP5lQbMYufKJ9X2lOYG1/I91n3WJdOLZg9jyRUvT3b
         cqHhJ4G+QhCHyHZON2GG1+NJW7HRjb4nNLFrcedOaYZTCBQiY2NCZX6VZ76bra60VW/6
         BR/w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395311; x=1799000111; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        b=VsV9AMN4cUXQJW6oWqAWHA0ep5EqaTcdSFoYLU9EgHzqMjjLRrRroLL5swmjRZNDrJ
         IsP/eMEIkmIsZbOLKIddn3ruhh2nhbkykTP2caRism2/Wo698UFrLwAnH7JeKR+qZk/A
         sIr7KU8jc1n0x1yFj+Zt/r3ilXEbFvk+j9LwaAstTzkwcKkXlc2NOu9MIgyxjMR3vd3W
         ZSLtJA2K4hiN6xAbnf+RtqdxjpucgC9AXBrhoYg9ESlDp9SgHx4mQzBuulfevYl3kPih
         KUEa3rCjTxlSajqhkGRUxxN4oJ0IISCnr34Y8i35JurnxT/jtd+FAHKk9G0S1X4zLAIY
         T8mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395311; x=1799000111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        b=x1reqg/kcwvf9tlmQNMMMdNqJbYY/s5rcu0dKZ0rDWRy2YDOdT5/PwH28zzVIKkEIg
         ZkohBU40BJlqDIsDKmiflcx7RBtso+1epexNLy2C0yB4ShXiYtMhqvbA0pfPd6BB9sF/
         owRGvrS/Aie/yNHmPo/rzmcIDYGTXlbb780EKg4Vu9GjsMy36GKFG06d2BmnLFoFSL2s
         f3gtnWZfoefAbJhi09kDAPkFUvUCN56DBOApqDX9qt3ownPlcIKONl43fp9xC2jg3hRQ
         Cf5qjk2g7TC2pLugnoMKPM6kPbOZIYo9LT3YoGLo0CpnjnyeHHmCGfFbu3yZZVu1FpCu
         w9vw==
X-Gm-Message-State: AB4q+uEKR2CkYbQUBc4672/v2Kfg1h3dcAbzAOwr4Of7m+L+Nlu1iIkq
	ed8AOMj9Wy5eBVp6bhOKsVb6udD0MSj+99N0j9Uk8Q031mVBC4m/a+Qt8r4PagEcCzn9WES4xWj
	tI5l96shV07/vGE+VEO5vwlKA3k8oszJTD+uX
X-Gm-Gg: AZFdTZc/wcJeihJG7D2fCO4rD06xQvCt6IlD30VpKGMCnKtei8uVwiFzkzrUXTDq6wH
	sy+mB2f4LE/4MUN/H9N/+cNCDTYpIKvALzHAFo2ROIyP/q+5bIbDPe+VRo8E6gy90xHLxe+74gH
	r4bfp0/9bPk6nwJT2WGP50jJjyUXc5yz7L7Q+QYz05TH3zt1vfnVKmIyu/dLPWPS79S9yCg582x
	ZohoQiotyVL8vTUrf5HzopOKuHGin2KQ03RzOyAOTEXUJttMXhddn8GO+bAYDcnS++yVkKP9VWZ
	pzF6U7gRlDUH8Nfl0NiivYK0M+JFUyIljaxpZJO4TSBb7GiwTfjMucFtKM7JrgE21zsomkqBUj6
	MSbWx1DlkpKuO1IVlIuAa26im7KMbgGV8nxCCODKu4YhE6s7hUJC6yUVQIeHQZkh1bQ4DPG0SW9
	dUphDlu1+9nvzZEvakTPsY8+8781kQ3EL0sL3EV6V9u8+Wtns6e7q+aYQX/thYadP3+iuYMsbxX
	EWejF5Lym9Dy1TtO9uEyCFPzVAl+q1Ih0KmtVkM2g==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id
 5b1f17b1804b1-4bf341a0169mr33177765e9.28.1798395310723; Sun, 27 Dec 2026
 10:15:10 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-286612@kernel.org>
In-Reply-To: <sashiko-outbox-286612@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Sun, 27 Dec 2026 18:14:44 +0000
X-Gm-Features: Aa3M54oXNvbNbJWxbN1aJjvFOLTQUY7a4NfMR1WmI09FL3SAEaepqf-Cra9lRak
Message-ID: <CA+V-a8t4TVxcUMfuA=m6yOGxVcym0GzU8ttczkHm9Sj_1BOUSQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS
 mode 6 setup
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 23, 2026 at 10:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dts: renesas: unused pinctrl header in
>   rzt2h-n2h-evk-ethss-mode6.dtsi
> --
>
> commit c008276176fe0ecf6f077156df37bb61688d5610
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
>
> This patch moves the shared ETHSS mode 6 Ethernet configuration out of
> rzt2h-n2h-evk-common.dtsi into a new rzt2h-n2h-evk-ethss-mode6.dtsi and
> includes it from both the RZ/T2H and RZ/N2H EVK board DTS files.
>
> > diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi=
 b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> > new file mode 100644
> > index 0000000000000..3a66b7d95de20
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> > @@ -0,0 +1,85 @@
> > +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +/*
> > + * Ethernet configuration of the RZ/T2H and RZ/N2H EVK boards with ETH=
SS in
> > + * mode 6 (default): GMAC0 is the CPU port of the Ethernet switch, whi=
ch
> > + * controls ETH0 and ETH1, GMAC2 controls ETH2 and GMAC1 controls ETH3=
.
> > + *
> > + * Copyright (C) 2026 Renesas Electronics Corp.
> > + */
> > +
> > +#include <dt-bindings/net/mscc-phy-vsc8531.h>
> > +#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
> > +#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
>
> [Severity: Low]
> Is the dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h include needed her=
e?
>
> This file only references pinctrl nodes by phandle and does not use any o=
f
> the RZT2H_* pinctrl macros.  The GMAC pinctrl definitions stay in
> rzt2h-n2h-evk-common.dtsi, which already includes this header.
>
Agreed I will drop it.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.16=
9970-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D2
