Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546443;
	b=L/I6JSjlOpuTtYsUDfYDncYeqjDR0BT2VI6P+RSG7jQrHypFsvE+ektc9pxYZJ05z8dQ
	 eC8elQOMypbdt1ZtG5iTiayJ1JVgU8ocR8VqlyNDIHuX+0r1MaMEJsjfgpfDRLoDq4x8t
	 5WROvpE4dXESzAJhgk0DPxUGKTeLoSG8PAwKZFEgzkAUkkVzMgHLtDMkamx3vJzpvlzT9
	 C1kKoyInn/lSNAmyN/vw2/xIwcq5mc0SBE3Lh1pEBrqMYrGmTNUdurUVzJGw6XORzFtVa
	 6wYweU7sqVDjt32ZMSWW/PndJUAkagha7pJs35ru8DWizZBWI7HaEhEjh3e0yHiZJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
	b=CGjbJ8xozDRoDP+yPTWySvh47Skb21gYog1l7SD3iNMQ6BMg7wI/6LAEpMgBk9pK3MIh
	 8aHOPE3ozWyx8nxK3+5aNl11aZ9wKriV9UWOJqY+hbRFSEQps+o8fWAwkAIc8OE2ezlOv
	 wtGyydiny53Y7+2avbOpYbVDnvlini9ozMPrVs2tQoUjuLGyZi/Chik7SueU4oTtxstSG
	 zptm1UEfT9doVZ8lkY0vhcg+KFF3VnJUEf8KgQiJbO6G0GMP4shYnEGoF4CU37OrEOVBG
	 obR+emukYWbM30j8t+ea7QhOHBe6maS62XlZiqHP34Bori8antyhaED0kJKF5ekl/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TE4JRye4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A99606A32F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 08:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TE4JRye4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so20231305e9.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 00:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796546441; x=1797151241; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=TE4JRye4FoKbUVEQiFmAnjfT4ezoiJbQ0Ehg8i9l9wx/ysPQwDa8B390L6byIjaLml
         LXSXB9HwjqRyRupN9f1yK9AGCHwkrpDE1DSLgoO0+rG4SfVGCv7oRfsQMF7bTis/1nv6
         A1jpgLO82nNx9/gl+DeaHg8NbitywOiQkmRZRlP175Dv4TSSEExjTVECYqccCjKsAWFR
         t6g4UgBS15+x0/TxcuqkCE8FTwSH/VPrCntN9SwNATjEBJvoc0nfH5bAu1J1nnrm27Ul
         7Q2x/1szQB0IpFjQpWhb67YU/W3edZyviHx43LiPQxFR88acHi9JyE1ND5eX729jNirX
         bEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546441; x=1797151241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=yBrvmItjEgA96jLv3oDVEhMi69OVTpxJp1Y46eKlm5/TH+AiJNNxbTX5HoHC//+2fg
         uEIDseSH4qnl6EF07nVMKbuER3nBBiW9pp0gh+OmoVu08nb3ZyIOG827RHERpPvynD0q
         56aun69KtxFC5yl683j+sgOonvOWvu7k+PSnNocgf95xNbj5XxqbzA4DZon/wno+enj4
         75QYRbDrg/pfgHbSYTkNtsCQ/P32BdL9jflnsUJ6D8xc0lsDefxBMg9kxBSCQk/ZdeE/
         baHHj0pr6l/oii7ar/w+/R/YeB4AOxsgdw1dj3cJE3RRWOLNzpft2D5D/sblOEAxQG8D
         156g==
X-Gm-Message-State: APuU4Z954fdkKH2QM36/mhmbNR6Q3gME4At2oqJ95TQtTG2AO8mP1hEd
	+8DRfb4NGgWlYAAVLzWk88OZZ3oFmw/mhT3Xmr+chrBuxFQ+Aj2Icbnm7gGHRoDfG6ExHrBIBJs
	2bZFdJjA=
X-Gm-Gg: AZFdTZdqbkpNa5HB+jqI/PQfa0NVAM2y2D6HXwrjCn8bAsflCNJV3Fihq6NLjtUmgfk
	bXQsoT8ig8v7Bg19VFU5Dlyo6Qd7YHQIXYfvOWZ8ywK5D+oq7H/Px4EIMntVpJjuvWzpiZ83Kw6
	4dQlBB6T20Xn0jUGx9Db1J7JeQdOOjvoniX2logue1ToweEFE1KDFwqvuaOc3TG+ygP+s4STmHn
	ZroVL3NA5elNfUPjsrjTbeqsQm4Nndi0OFcQB4C4QvcPnLJPJPVZtxGmGWEAZhvw8j0TK0FqPzj
	yHdK5Mxb97R6f0kU29Yo3NieD1OIyc5GJOki2i3Hic/9MF2VK5b0MwojT8X+SB7MVgkqIQjJyZZ
	HQomkG7nDY7xnM4G6qRd5oUOoMTAQNjEyuMhNm7GwmhNzOXwQIHU+d6akOciXaH8dqPNzR6cGMv
	3hs5/9YvpX5716lLrbLOf4gYzqQHGLj3wEQ2PnxNqX6W29+IUqctsfyW+k01/fpZhlDFjhDudCR
	CATL5ygCnkqpn8kzZGR2FQqg/ob91xi8agNw5teV6hb3aRQwSe9j8AH7eCeob1a7wAwL54IC4BW
	78PjAoXtFFmomko08WooK9p1TTJmuu9a
X-Received: by 2002:a05:600c:1391:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bbeb8b9ce7mr148592185e9.19.1796546441042;
        Sun, 06 Dec 2026 00:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe06edeb7sm496949875e9.11.2026.12.06.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:40:40 -0800 (PST)
Date: Sun, 6 Dec 2026 09:40:38 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Nicolas Schier <n.schier@fritz.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	nsc@kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axUdTMwqtxHSXJzn@monoceros>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
 <sashiko-outbox-251721@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vc763435hkjfrqw6"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251721@kernel.org>


--vc763435hkjfrqw6
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 04:00:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kbuild: m68k: Fixes trailer cites merge commit instead of
>   introducing commit
> --
>=20
> commit 758b9e4b902b32f5076a4e81338eb88b1bff6e51
> Author: Nicolas Schier <n.schier@fritz.com>
>=20
> > kbuild: m68k: Use target specific temporary files
> >
> > Use target specific temporary files in possibly concurrently run
> > targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> > breakage.
> >
> > A later beautification may provide a central cmd_strip macro in
> > scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> > here.
> >
> > Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> > Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> > Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> > Signed-off-by: Nicolas Schier <n.schier@fritz.com>
>=20
> [Severity: Low]
> Should the Fixes tag cite 1da177e4c3f41 ("Linux-2.6.12-rc2") instead of
> 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")?
>=20
> Commit 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles") only
> merged arch/m68k/Makefile_mm back into arch/m68k/Makefile after
> 66d857b08b8c ("m68k: merge m68k and m68knommu arch directories").  The
> shared vmlinux.tmp rules were already present in the initial git import.

At first I thought that Sashiko is wrong here as the two different
Makefile snippets merged in 281eff5322fd cannot be active at the same
time, but indeed arch/m68k/Makefile_mm has the two conflicting targets
and in 1da177e4c3f41 the same issue exists (in arch/m68k/Makefile).

Best regards
Uwe

--vc763435hkjfrqw6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsVH4MACgkQj4D7WH0S
/k4iOwf/UwhAtHZVRumFSVsFgjdGkhVk7bK1D//NJpzeBkB+dz/R9xXG0gjlJ3E3
F1Of3bPfgRv5PUxVY4AVGOi0oJNQeFRVX+S+jQs6kaOnuWn9paXNy8+MQgdXJ8Fd
2oAGMsmB9GMK2HOjQot7wiTjQLkr6Le5PoaOMpnF9bnomOv2m0YRnDoWHn68AtyE
IvAX0CJY/jnqn6wm36J+0REpAC6/Qny0ruLnoAlxcg9c37p0OohsVWOT6UcVyl/6
GMZvoOjcPA6M/dBwLwPaSHeeQwQ3CkiNCXLzx8OMsIHv+VBJMEVnUaBvC7oQokKY
9UsBvacl4n3wBzWrPnrT3hDzRMSWTQ==
=wIll
-----END PGP SIGNATURE-----

--vc763435hkjfrqw6--
