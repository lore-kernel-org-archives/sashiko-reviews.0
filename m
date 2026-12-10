Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928159;
	b=FU1GPPaWfMH3U1Q2q3/O4fZAePhbqtF9651m/gIXoq/5OCJ41/sPrsUkuHwrpxLOX8TF
	 urrHWC0ekOE+sItwylga1QivYd0BQOPBL22eLESR7tMvYx6V8A/pnnbpK5lx/TZWgDxs9
	 3LceV/XqjOz5umM7MTFVF7CCpSPmOzTR1LKZcx6A2iCreLhcA78Fi65bko8hSUJZOrEWn
	 ZfJQaBTy5mprUWDRgiA8cbtjJ+a0HjqVlKA+xbY1qclOS+fa7YfalsPqY0+Mluu3qOFte
	 2lG+RtzPOclLo+ofpnuOhxJ3jj2ul/jvaZotlgbevh6ln+fGn2ZE5DzMIqYtp8pyyqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928159;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=/RbVhs/6cuqKf8YeBelLTbnO7Ck3gOXiy8zsaW2NcYE=;
	b=pzu/1P/Zmpt5d2aoh++vBhazDWKoaZ/gcyRZnXecn9a9L+O/jsUdS7xwax4sUPDqgNT7
	 S8hOQ2BgIY1L+r1kXEKed4iPgtM3fhbTJJxJstMzLTblb3Rs24IatiJzqd/Y2AnmGrmds
	 6XB8iPGKFKWWDOJpMIrldIugorLROrq86PvZL8qCEuCpnvmiwr+qk6YyPXWRE2xYla/W9
	 Rtl406Cmc5NFraZrckd1XZ2uwnAsQJuKUXJaJGYcHT0daMCEkrhdsDo/G02ixWH3eBtAQ
	 EVVKVnhjTe6R1UQ+hinLDkD/bCTXkRQt03zwYjHhv8/GvigMIE8+lBpnlif9b1QB4PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=X2d081BR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E733C606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 18:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E733C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=X2d081BR
ARC-Seal: i=1; a=rsa-sha256; t=1796928157; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eVghrz8wtWrEwo4Ppf4ZTB6y5l/aFRToQU6D5unxBA8HmCMdmHnyP++M7qIqZlUFTjCCIaK7ypankqCL4yegEQeoHe22S1WBA67ALq7y9OF9XEPlQkvWM4j7S2pjqJI0wHV2TafuCwowDNgRZGpiFUjMluoap2SwKanOxLBJtRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796928157; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/RbVhs/6cuqKf8YeBelLTbnO7Ck3gOXiy8zsaW2NcYE=; 
	b=aNkm4fpz4q02kl7KRlIISnOBmLi6bWLNqbuvMemeu5mDnmFz6jtem3G/RXyUSkF/QAzLQ0AsMlMRtwncNfmn0wOEHBmg2Cti8i1Eh8UHAktwBpI6pFaLFYGVxem+g300gA6VCeqlbNJuZoUr7Tyy80qe7S3yyFFbvtCyc4CtIoE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=X2d081BRS3H6BC4gqk4aowAuO0M6qqw5qgkM++bQ9k21a5Sl2O1Thj05XPJGg/74Mz02V2lvdbsS1oMY5r2MyRTSF+9e4fS9Vr6Y4ibQlc4lGlzu2eh8CuePKWk7ptL4AGJHoxluV0p8qpcUeMXVnLIrw0VikFxzqwplG6uzaU2Q41TGEuBKRR7sZK7vX3LjUeemFsaLMHWqjcReqhyLW1Moia5/NUvm4+CIUVVxEUCovQagblHRFa7JIDQZRug9FCnaYbPR2SYp1P+Z6s8Hu7OVl6Qxh3yItcycup7Oium2wppe64K9Y31pk0NMh0uyuc/EpmB/tN3Ud8tZFRRf7Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=/RbVhs/6cuqKf8YeBelLTbnO7Ck3gOXiy8zsaW2NcYE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796928155519877.0462611529057;
	Thu, 10 Dec 2026 10:42:35 -0800 (PST)
Message-ID: <e24f31f58f16b5a664391af794f604e33856ddf5.camel@rong.moe>
Subject: Re: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev, Adrian Ambrozewicz
	 <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <sashiko-outbox-260834@kernel.org>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
	 <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
	 <sashiko-outbox-260834@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 02:37:31 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Adrian,

On Thu, 2026-12-10 at 10:43 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] leds: multicolor: Cc stable on guard() cleanup breaks pre-6.5
>   LTS backports
> --
>=20
> commit d756470bbb2b929459144f85b4991eac6570ca5e
> Author: Rong Zhang <i@rong.moe>
>=20
> > leds: multicolor: Adopt guard() for mutex
> >=20
> > Using guard() makes the code more readable and robust, as well as makin=
g
> > future changes easier, so adopt it.
> >=20
> > Signed-off-by: Rong Zhang <i@rong.moe>
> > Cc: stable@vger.kernel.org # needed by "leds: multicolor: Refuse multi_=
intensity writes while sysfs is disabled"
> > Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
>=20
> [Severity: Low]
> Will tagging this guard(mutex) conversion for stable without a version
> constraint break pre-6.5 stable backports?
>=20
> include/linux/cleanup.h and guard(mutex) were added in v6.5 by commit
> 54da6a092431 ("locking: Introduce __cleanup() based infrastructure"),
> while drivers/leds/led-class-multicolor.c dates back to v5.9 in commit
> 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition"=
).
>=20
> Backporting this commit (and commit "leds: multicolor: Refuse
> multi_intensity writes while sysfs is disabled" on top of it) to active
> pre-6.5 stable trees such as 6.1.y will fail to build, and a pure cleanup
> does not match Documentation/process/stable-kernel-rules.rst.
>=20
> Ordering the bugfix before this cleanup using the existing err_out path
> would let it backport cleanly without tagging a refactoring for stable;
> otherwise, the stable tag needs a v6.5+ version constraint.

Usually cleanness is preferred over backportability, as it's always
possible to submit a dedicated backport patch afterward. Thus, I'd
suggest adding a v6.5+ version constraint to PATCH 4 with a comment
separated by `---' stating that it will be backported to v6.1 in a
dedicated patch.

Thanks,
Rong
